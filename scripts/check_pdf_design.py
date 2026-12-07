#!/usr/bin/env python3
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path


def run(*args):
    return subprocess.run(args, check=True, capture_output=True).stdout


def fail(pdf, message):
    raise SystemExit(f"{message} in {pdf}")


def font_size(node, fonts):
    return float(fonts[node.attrib["font"]].attrib["size"])


def find_text(nodes, prefix):
    for node in nodes:
        text = " ".join("".join(node.itertext()).split())
        if text.startswith(prefix):
            return node
    return None


def read_ppm(path):
    data = path.read_bytes()
    tokens = []
    offset = 0
    while len(tokens) < 4:
        while offset < len(data) and data[offset] in b" \t\r\n":
            offset += 1
        if data[offset] == ord("#"):
            offset = data.index(b"\n", offset) + 1
            continue
        start = offset
        while offset < len(data) and data[offset] not in b" \t\r\n":
            offset += 1
        tokens.append(data[start:offset])
    if tokens[0] != b"P6" or tokens[3] != b"255":
        raise ValueError(f"Unexpected PPM format: {path}")
    offset += 1
    width, height = int(tokens[1]), int(tokens[2])
    pixels = data[offset:]
    if len(pixels) != width * height * 3:
        raise ValueError(f"Unexpected PPM size: {path}")
    return pixels


def color_count(pixels, expected, tolerance=5):
    red, green, blue = expected
    return sum(
        1
        for i in range(0, len(pixels), 3)
        if abs(pixels[i] - red) <= tolerance
        and abs(pixels[i + 1] - green) <= tolerance
        and abs(pixels[i + 2] - blue) <= tolerance
    )


def validate(pdf, lang, theme):
    document = ET.fromstring(run("pdftohtml", "-xml", "-hidden", "-stdout", str(pdf)))
    fonts = {node.attrib["id"]: node for node in document.findall(".//fontspec")}
    texts = document.findall(".//text")

    if lang == "ru":
        summary = "Профиль"
        first = "Head of Engineering, который строит AI-native software factory:"
        second = "Руководитель разработки с 15+"
        roles = "Целевые роли:"
        bullet = "Честное разделение труда:"
        accent = (183, 197, 255) if theme == "dark" else (49, 94, 251)
    else:
        summary = "Summary"
        first = "Head of Engineering building an AI-native software factory:"
        second = "Engineering manager with 15+"
        roles = "Target roles:"
        bullet = "Honest division of labor:"
        accent = (183, 197, 255) if theme == "dark" else (49, 94, 251)

    core = "Ключевые компетенции" if lang == "ru" else "Core competencies"
    experience = "Chapter Lead — Rust & Agentic Engineering"
    samples = (
        ("summary", summary),
        ("first", first),
        ("second", second),
        ("roles", roles),
        ("core", core),
        ("experience", experience),
        ("bullet", bullet),
    )
    nodes = {}
    for name, prefix in samples:
        nodes[name] = find_text(texts, prefix)
        if nodes[name] is None:
            fail(pdf, f"Missing {name} typography sample")

    body_size = font_size(nodes["second"], fonts)
    for name in ("summary", "core"):
        heading_size = font_size(nodes[name], fonts)
        if heading_size < body_size * 1.35:
            fail(pdf, f"{name} heading does not match frontend scale: heading {heading_size:.2f}, body {body_size:.2f}")
    experience_size = font_size(nodes["experience"], fonts)
    if experience_size < body_size * 1.15:
        fail(pdf, f"Experience heading does not match frontend scale: heading {experience_size:.2f}, body {body_size:.2f}")
    bullet_size = font_size(nodes["bullet"], fonts)
    bullet_left = float(nodes["bullet"].attrib["left"])
    body_left = float(nodes["second"].attrib["left"])
    if not body_size * 0.9 <= bullet_size <= body_size * 1.1 or bullet_left < body_left + 5:
        fail(pdf, "List typography or indentation does not match frontend")
    if font_size(nodes["first"], fonts) < body_size * 1.05:
        fail(pdf, "Summary lead paragraph does not match frontend scale")
    first_family = fonts[nodes["first"].attrib["font"]].attrib.get("family", "")
    roles_family = fonts[nodes["roles"].attrib["font"]].attrib.get("family", "")
    if first_family == roles_family:
        fail(pdf, "Summary lead paragraph must use regular weight")
    if font_size(nodes["roles"], fonts) > body_size * 1.05:
        fail(pdf, "Target roles block has unexpected typography")

    page_text = run("pdftotext", str(pdf), "-").decode("utf-8")
    pages = page_text.split("\f")
    if pages and not pages[-1].strip():
        pages.pop()
    if not pages or any(not page.strip() for page in pages):
        fail(pdf, "Blank PDF page detected")

    info = run("pdfinfo", str(pdf)).decode("utf-8")
    page_size = next((line for line in info.splitlines() if line.startswith("Page size:")), "")
    dimensions = page_size.split()
    if len(dimensions) < 5 or float(dimensions[2]) >= float(dimensions[4]):
        fail(pdf, "PDF page is not portrait")

    raised = (32, 36, 43) if theme == "dark" else (229, 231, 223)
    border = (53, 58, 67) if theme == "dark" else (203, 208, 199)
    totals = {"accent": 0, "raised": 0, "border": 0}
    with tempfile.TemporaryDirectory(prefix="cv-pdf-design-") as tmp:
        base = Path(tmp) / "page"
        run("pdftoppm", "-r", "72", str(pdf), str(base))
        for image in sorted(Path(tmp).glob("page-*.ppm")):
            pixels = read_ppm(image)
            totals["accent"] += color_count(pixels, accent)
            totals["raised"] += color_count(pixels, raised)
            totals["border"] += color_count(pixels, border)

    minimums = {"accent": 10, "raised": 100, "border": 10}
    for name, minimum in minimums.items():
        if totals[name] < minimum:
            fail(pdf, f"Missing frontend {name} styling")


if __name__ == "__main__":
    if len(sys.argv) != 4:
        raise SystemExit("Usage: check_pdf_design.py PDF en|ru light|dark")
    validate(Path(sys.argv[1]), sys.argv[2], sys.argv[3])
