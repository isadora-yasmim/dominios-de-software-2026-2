# Consolida os documentos da 2ª etapa em um HTML único e gera o PDF (issue #109).
# Uso: python scripts/gerar_pdf.py  ->  docs/entrega/Documento_Arquitetura.pdf
import html, os, re, subprocess, sys
from pathlib import Path
import markdown

ROOT = Path(__file__).resolve().parent.parent
A = "docs/arquitetura/"
M = A + "5-modelagem/"
SECOES = [
    ("1. Introdução", [A + "1-introducao/Introducao.md"]),
    ("2. Stakeholders e preocupações", [A + "2-stakeholders/Stakeholders_e_Preocupacoes.md", A + "2-stakeholders/Matriz_Rastreabilidade_Arquitetura.md"]),
    ("3. Requisitos não funcionais, mecanismos e decisões arquiteturais",
     [A + "3-rnf-mecanismos/README.md", A + "Decisoes_Arquiteturais.md"]),
    ("4. Ambiente operacional web",
     [A + "4-ambiente-web/Browser_Servidor_HTTP.md", A + "4-ambiente-web/Ciclo_Requisicao.md",
      A + "4-ambiente-web/Sessao_Estado.md"]),
    ("5. Modelagem C4 – N1 Contexto",
     [M + "n1-contexto/DImp-01_Implantacao.md", M + "n1-contexto/DPN_Processos_TO_BE.md",
      M + "n1-contexto/DCdu_Casos_de_Uso.md"]),
    ("5. Modelagem C4 – N2 Containers",
     [M + "n2-containers/DPac_Pacotes.md"]
     + sorted(p.relative_to(ROOT).as_posix() for p in (ROOT / "docs/modelagem/casos-de-uso/completos").glob("UC-*.md"))
     + [M + "n2-containers/PIhc_Prototipos_IHC.md"]),
    ("5. Modelagem C4 – N3 Componentes",
     [M + "n3-componentes/DCmp_Backend.md", M + "n3-componentes/DCmp_Frontend.md",
      M + "n3-componentes/DCD_Diagramas_Conceituais.md", M + "n3-componentes/DDC_Dicionarios_de_Classes.md",
      M + "n3-componentes/DSeq_Componentes_Parte_1.md", M + "n3-componentes/DSeq_Componentes_Parte_2.md"]),
    ("5. Modelagem C4 – N4 Código",
     [M + "n4-codigo/EOBD_Esquemas_Operacionais.md", M + "n4-codigo/DCla_Backend.md",
      M + "n4-codigo/DCla_Frontend.md", M + "n4-codigo/DSeq_Operacoes_de_Classe.md", M + "n4-codigo/CTR_Contratos_de_Operacao.md"]),
    ("Referências", ["docs/entrega/Referencias.md"]),
    ("Apêndices",
     [A + "Padroes.md", "docs/entrega/apendices/Apendice_II_Prompts_IA.md",
      "docs/entrega/apendices/Apendice_III_Reunioes_e_Comunicacoes.md"]),
    ("Tabela artefato × autor × revisor", [A + "Autoria_e_Revisao.md"]),
]

AUTORES = ["Ana Luísa Pereira dos Santos", "Davi Augusto Ferreira de Carvalho", "Isadora Yasmim da Silva",
           "Júlia de Souza Nascimento", "Verônica Ribeiro Oliveira Palmeira"]

docs = [p for _, ps in SECOES for p in ps if (ROOT / p).exists()]
doc_id = {(ROOT / p).resolve(): f"d{i}" for i, p in enumerate(docs)}


TMP = Path(os.environ.get("TEMP", ".")) / "pdf_imgs"
TMP.mkdir(exist_ok=True)


def comprimir(img):
    from PIL import Image
    try:
        im = Image.open(img)
    except Exception:
        return img.as_uri()
    im.thumbnail((1100, 1400))
    if im.mode in ("RGBA", "LA", "P"):
        bg = Image.new("RGB", im.size, "white")
        im = im.convert("RGBA"); bg.paste(im, mask=im.split()[-1]); im = bg
    out = TMP / (str(abs(hash(str(img)))) + ".jpg")
    im.convert("RGB").save(out, "JPEG", quality=55, optimize=True)
    return out.as_uri()


def render(path, did):
    src = (ROOT / path).read_text(encoding="utf-8")
    if path.endswith("Autoria_e_Revisao.md"):
        # No PDF entra só a tabela artefato x autor x revisor (seção 3), sem a coluna de critério interno
        tab = re.search(r"^## 3\. [^\n]*\n(.*?)^---", src, re.S | re.M).group(1)
        linhas = []
        for l in tab.split("\n"):
            if l.startswith("| **"):
                l = l.rstrip("|") + "|||||"
            elif l.startswith("|---"):
                l = "|---|---|---|---|---|"
            elif l.startswith("|"):
                l = " | ".join(l.split(" | ")[:5]) + " |"
            else:
                continue
            linhas.append(l)
        src = "# Tabela artefato × autor × revisor\n\n" + "\n".join(linhas)
    md = markdown.Markdown(extensions=["tables", "fenced_code", "toc", "sane_lists", "attr_list"],
                           extension_configs={"toc": {"slugify": lambda v, s: did + "-" + re.sub(r"[^\w-]+", "-", v.lower()).strip("-")}})
    body = md.convert(src)
    base = (ROOT / path).parent

    def fix_src(m):
        u = m.group(2)
        if re.match(r"[a-z]+:", u):
            return m.group(0)
        return f'{m.group(1)}="{comprimir((base / html.unescape(u)).resolve())}"'
    body = re.sub(r'(src)="([^"]+)"', fix_src, body)

    def fix_href(m):
        u = html.unescape(m.group(1))
        if re.match(r"[a-z]+:|#", u):
            return m.group(0)
        tgt = (base / u.split("#")[0]).resolve()
        if tgt in doc_id:
            return f'href="#{doc_id[tgt]}"'
        rel = tgt.relative_to(ROOT).as_posix() if str(tgt).startswith(str(ROOT)) else u
        return f'href="https://github.com/isadora-yasmim/dominios-de-software-2026-2/blob/main/{rel}"'
    body = re.sub(r'href="([^"]+)"', fix_href, body)
    body = re.sub(r'<pre><code class="language-mermaid">(.*?)</code></pre>',
                  lambda m: f'<div class="mermaid">{html.unescape(m.group(1))}</div>', body, flags=re.S)
    title = re.search(r"^#\s+(.+)$", src, re.M)
    return (title.group(1).strip() if title else Path(path).stem), body


partes, sumario = [], []
for sec, paths in SECOES:
    itens = []
    for p in paths:
        if not (ROOT / p).exists():
            continue
        did = doc_id[(ROOT / p).resolve()]
        t, b = render(p, did)
        itens.append((did, t))
        partes.append(f'<section class="doc" id="{did}"><div class="sec-tag">{sec}</div>{b}</section>')
    if itens:
        sumario.append(f'<li><span class="sec">{sec}</span><ol>' +
                       "".join(f'<li><a href="#{d}">{html.escape(re.sub(r"[*`]", "", t))}</a></li>' for d, t in itens) +
                       "</ol></li>")

capa = f"""
<section class="capa">
  <div class="topo">
    <div class="inst">Universidade Federal de Goiás</div>
    <div class="disc">Instituto de Informática · INF0296 – Domínios de Software (2026/2)</div>
  </div>
  <div>
    <h1 class="titulo">Documento de Arquitetura e Desenho Detalhado</h1>
    <div class="sub">Sistema Web de Feedback e Gestão de Competências</div>
    <div class="tarefa">Parte III – Especificação arquitetural</div>
  </div>
  <div>
    <div class="autores"><div class="lbl">Autores</div>{''.join(f'<div>{a}</div>' for a in sorted(AUTORES))}</div>
    <div class="prof"><div class="lbl">Docente</div>Profa. Adriana Silveira de Souza</div>
  </div>
  <div class="rodape">
    <div>Repositório: <a href="https://github.com/isadora-yasmim/dominios-de-software-2026-2">github.com/isadora-yasmim/dominios-de-software-2026-2</a></div>
    <div>Goiânia, dezembro de 2026</div>
  </div>
</section>
<section class="sumario"><h1>Sumário</h1><ol class="toc">{''.join(sumario)}</ol></section>
"""

CSS = """
@page { size: A4; margin: 18mm 16mm 18mm 16mm; }
body { font-family: 'Segoe UI', Calibri, Arial, sans-serif; font-size: 10.2pt; line-height: 1.45; color: #1f2933; }
.capa { height: 245mm; display: flex; flex-direction: column; justify-content: space-between; text-align: center; page-break-after: always; }
.capa .topo { border-bottom: 2px solid #1e3a5f; padding-bottom: 14px; }
.capa .inst { font-size: 13pt; font-weight: 700; color: #1e3a5f; text-transform: uppercase; letter-spacing: .06em; }
.capa .disc { font-size: 12pt; margin-top: 6px; color: #3e4c59; }
.capa .titulo { font-size: 25pt; line-height: 1.25; color: #1e3a5f; margin: 0 10mm 12px; border: 0; padding: 0; }
.capa .sub { font-size: 15pt; color: #3e4c59; }
.capa .tarefa { margin-top: 10px; font-size: 11pt; color: #52606d; }
.capa .autores { font-size: 11.5pt; line-height: 1.7; }
.capa .autores .lbl, .capa .prof .lbl { font-weight: 700; color: #1e3a5f; text-transform: uppercase; font-size: 9pt; letter-spacing: .12em; }
.capa .prof { margin-top: 14px; font-size: 11.5pt; line-height: 1.7; }
.capa .rodape { border-top: 2px solid #1e3a5f; padding-top: 12px; font-size: 10.5pt; color: #3e4c59; line-height: 1.7; }
.sumario { page-break-after: always; }
.toc { list-style: none; padding: 0; }
.toc > li { margin: 10px 0; }
.toc .sec { font-weight: 700; color: #1e3a5f; font-size: 11.5pt; }
.toc ol { margin: 4px 0 0 18px; padding: 0; }
.toc ol li { margin: 2px 0; }
.toc a { color: #1f2933; text-decoration: none; }
.doc { page-break-before: always; }
.sec-tag { font-size: 8.5pt; text-transform: uppercase; letter-spacing: .12em; color: #7b8794; border-bottom: 1px solid #cbd2d9; padding-bottom: 3px; margin-bottom: 8px; }
h1 { font-size: 18pt; color: #1e3a5f; border-bottom: 3px solid #1e3a5f; padding-bottom: 4px; margin-top: 4px; }
h2 { font-size: 14pt; color: #1e3a5f; margin-top: 18px; border-bottom: 1px solid #d9e2ec; padding-bottom: 2px; }
h3 { font-size: 12pt; color: #243b53; } h4 { font-size: 10.8pt; color: #243b53; }
h1, h2, h3, h4 { page-break-after: avoid; }
a { color: #1d4ed8; text-decoration: none; }
table { border-collapse: collapse; width: 100%; margin: 8px 0 12px; font-size: 8.8pt; page-break-inside: auto; }
tr { page-break-inside: avoid; }
th { background: #1e3a5f; color: #fff; text-align: left; padding: 4px 6px; }
td { border: 1px solid #d9e2ec; padding: 3px 6px; vertical-align: top; }
tr:nth-child(even) td { background: #f5f7fa; }
img { max-width: 100%; max-height: 225mm; display: block; margin: 8px auto; page-break-inside: avoid; }
p > img + em, p > em:only-child { display: block; text-align: center; }
code { font-family: Consolas, monospace; font-size: 8.6pt; background: #f0f4f8; padding: 0 3px; border-radius: 3px; }
pre { background: #f0f4f8; padding: 8px; font-size: 8pt; white-space: pre-wrap; border-left: 3px solid #1e3a5f; }
pre code { background: none; padding: 0; }
blockquote { border-left: 4px solid #9fb3c8; margin: 8px 0; padding: 2px 12px; color: #3e4c59; background: #f8fafc; }
hr { border: 0; border-top: 1px solid #d9e2ec; margin: 14px 0; }
td, th, p, li { overflow-wrap: anywhere; }
td code, th code, p code, li code { overflow-wrap: anywhere; word-break: break-word; white-space: normal; }
pre { overflow-wrap: anywhere; word-break: break-all; }
.mermaid svg { max-width: 100% !important; height: auto; }
.doc, .sumario, .capa { max-width: 178mm; overflow: hidden; }
.mermaid { text-align: center; margin: 10px 0; page-break-inside: avoid; }
"""

out_html = ROOT / "docs/entrega/Documento_Arquitetura.html"
out_html.write_text(f"""<!DOCTYPE html><html lang="pt-BR"><head><meta charset="utf-8">
<title>Documento de Arquitetura e Desenho Detalhado</title><style>{CSS}</style>
<script src="https://cdn.jsdelivr.net/npm/mermaid@10/dist/mermaid.min.js"></script>
<script>mermaid.initialize({{startOnLoad:true, theme:'neutral'}});</script>
</head><body>{capa}{''.join(partes)}</body></html>""", encoding="utf-8")

chrome = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
pdf = ROOT / "docs/entrega/Documento_Arquitetura.pdf"
subprocess.run([chrome, "--headless=new", "--disable-gpu", "--allow-file-access-from-files", "--no-pdf-header-footer", "--disable-pdf-tagging",
                "--virtual-time-budget=20000", f"--print-to-pdf={pdf}", out_html.as_uri()], check=True)
print("ok", pdf, pdf.stat().st_size)

# Chrome grava as imagens sem compressão JPEG: recomprime para caber no limite de 10 MB do SIGAA
from pypdf import PdfReader, PdfWriter
w = PdfWriter(clone_from=str(pdf))
for page in w.pages:
    for im in page.images:
        try:
            pass
        except Exception as e:
            pass
w.compress_identical_objects(remove_duplicates=True, remove_unreferenced=True)
w.write(str(pdf))
print("comprimido", pdf.stat().st_size)
