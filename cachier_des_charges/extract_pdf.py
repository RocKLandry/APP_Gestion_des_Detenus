import sys
import subprocess
try:
    from pypdf import PdfReader
except ImportError:
    subprocess.check_call([sys.executable, "-m", "pip", "install", "pypdf"])
    from pypdf import PdfReader

pdf_path = r"C:\Users\mland\Desktop\cours_flutter_isi\Flutter\app_gestion_detenus\cachier_des_charges\Systeme-de-Gestion-des-Detenus FINAL.pdf"
txt_path = r"C:\Users\mland\Desktop\cours_flutter_isi\Flutter\app_gestion_detenus\cachier_des_charges\specifications.txt"

reader = PdfReader(pdf_path)
text = ""
for i, page in enumerate(reader.pages):
    text += f"--- Page {i+1} ---\n"
    text += page.extract_text() + "\n"

with open(txt_path, "w", encoding="utf-8") as f:
    f.write(text)

print(f"Extracted {len(reader.pages)} pages to {txt_path}")
