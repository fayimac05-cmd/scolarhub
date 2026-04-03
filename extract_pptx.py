import sys
try:
    from pptx import Presentation
except ImportError:
    print("python-pptx is not installed")
    sys.exit(1)

prs = Presentation('C:/Users/fayma/Desktop/scolarhub/PP2026_SCOLARHUB_Compaoré Fadilatou_RIT2 .pptx')

for i, slide in enumerate(prs.slides):
    print(f"--- Slide {i+1} ---")
    for shape in slide.shapes:
        if hasattr(shape, "text"):
            print(shape.text)
