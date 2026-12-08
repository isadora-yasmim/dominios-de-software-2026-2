#!/usr/bin/env python3
"""Gera a matriz de rastreabilidade da arquitetura (#106).

Lê os artefatos do repositório e monta, para cada caso de uso e para cada
requisito, a cadeia RF/RNF/RN -> UC -> PIhc -> DCmp -> DCla -> EOBD -> DSeq/CTR.

Fontes:
  - docs/analise/Matriz_Rastreabilidade.csv (1ª etapa): requisito -> UC, telas e entidades
  - docs/modelagem/casos-de-uso/completos/UC-*.md: entidades do modelo ER de cada UC
  - docs/arquitetura/5-modelagem/n2-containers/PIhc_Prototipos_IHC.md: PIhc-nn
  - docs/arquitetura/5-modelagem/n3-componentes/DCmp_Frontend.md (Tabela 29): tela -> componente -> DCmp
  - docs/arquitetura/5-modelagem/n4-codigo/DCla_*.puml: classes de cada DCla
  - docs/arquitetura/eobd/V0*.sql: tabelas de cada EOBD
  - DSeq_*.md: campo "Referências" de cada DSeq
  - docs/arquitetura/Decisoes_Arquiteturais.md: rastreabilidade de cada ADR
  - CTR-*.md (#105), quando existirem

Escreve:
  - docs/arquitetura/2-stakeholders/Matriz_Rastreabilidade_Arquitetura.csv
  - as tabelas entre os marcadores <!-- gerado:inicio:NOME --> e <!-- gerado:fim:NOME -->
    de docs/arquitetura/2-stakeholders/Matriz_Rastreabilidade_Arquitetura.md

Uso (na raiz do repositório):
  python3 scripts/gerar_matriz_arquitetura.py
"""
from __future__ import annotations

import csv
import re
from collections import defaultdict
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
DOCS = RAIZ / "docs"
ARQ = DOCS / "arquitetura"
MOD = ARQ / "5-modelagem"
SAIDA_MD = ARQ / "2-stakeholders" / "Matriz_Rastreabilidade_Arquitetura.md"
SAIDA_CSV = ARQ / "2-stakeholders" / "Matriz_Rastreabilidade_Arquitetura.csv"

# Módulo do back-end de cada caso de uso (Referências dos DCmp-01 a DCmp-08)
MODULO_UC = {}
for faixa, dcmp in [((1, 2), "DCmp-01"), ((3, 5), "DCmp-02"), ((6, 12), "DCmp-03"),
                    ((13, 17), "DCmp-04"), ((18, 21), "DCmp-05"), ((22, 24), "DCmp-06"),
                    ((25, 30), "DCmp-07"), ((31, 31), "DCmp-08")]:
    for n in range(faixa[0], faixa[1] + 1):
        MODULO_UC[f"UC-{n:02d}"] = dcmp
# DCla de API e aplicação de cada DCmp do back-end (DCla_Backend.md)
DCLA_API = {"DCmp-01": "DCla-01", "DCmp-02": "DCla-03", "DCmp-03": "DCla-05", "DCmp-04": "DCla-08",
            "DCmp-05": "DCla-11", "DCmp-06": "DCla-14", "DCmp-07": "DCla-15", "DCmp-08": "DCla-18",
            "DCmp-09": "DCla-19"}
# DCla de cada DCmp do front-end (DCla_Frontend.md)
DCLA_FRONT = {f"DCmp-{n}": f"DCla-{n + 10}" for n in range(11, 20)}
# EOBD de cada script SQL
EOBD_SQL = {"V002": "EOBD-01", "V003": "EOBD-02", "V004": "EOBD-03", "V005": "EOBD-04",
            "V006": "EOBD-05", "V007": "EOBD-07", "V008": "EOBD-08", "V009": "EOBD-09"}
# Contrato de cada DSeq de operação (guia de padrões, Tabela 1: CTR-0n corresponde a DSeq-3n)
CTR_DSEQ = {"DSeq-31": "CTR-01", "DSeq-32": "CTR-02", "DSeq-33": "CTR-03"}

RE_ID = re.compile(r"\b(RF|RNF|RN|UC)-(\d{2,3})\b(?:\s+a\s+(?:RF|RNF|RN|UC)-(\d{2,3}))?")


def ler(p: Path) -> str:
    return p.read_text(encoding="utf-8") if p.exists() else ""


def ids(texto: str) -> list[str]:
    """Extrai IDs RF/RNF/RN/UC, expandindo faixas como 'RF-005 a RF-007'."""
    out = []
    for m in RE_ID.finditer(texto):
        pre, a, b = m.group(1), m.group(2), m.group(3)
        larg = len(a)
        fim = int(b) if b else int(a)
        for n in range(int(a), fim + 1):
            out.append(f"{pre}-{n:0{larg}d}")
    return out


def expandir_telas(texto: str) -> list[str]:
    out = []
    for m in re.finditer(r"T-(\d{2})(?:\s+a\s+T-(\d{2}))?", texto):
        a, b = int(m.group(1)), int(m.group(2) or m.group(1))
        out += [f"T-{n:02d}" for n in range(a, b + 1)]
    return out


def slug(titulo: str) -> str:
    t = titulo.strip().lower().replace("`", "")
    t = "".join(c for c in t if c.isalnum() or c in " -_")
    return t.replace(" ", "-")


def ancoras(arquivo: Path, prefixo: str) -> dict[str, str]:
    """ID -> 'caminho#ancora' para os títulos '#... <ID> – ...' do arquivo."""
    mapa = {}
    for linha in ler(arquivo).splitlines():
        m = re.match(r"^#{2,4}\s+((%s-\d{2})\b.*)$" % prefixo, linha)
        if m and m.group(2) not in mapa:
            mapa[m.group(2)] = f"{arquivo.relative_to(RAIZ).as_posix()}#{slug(m.group(1))}"
    return mapa


def link(id_: str, alvo: str | None) -> str:
    if not alvo:
        return id_
    destino = Path(alvo.split("#")[0])
    rel = Path(*([".."] * len(SAIDA_MD.parent.relative_to(RAIZ).parts))) / destino
    frag = ("#" + alvo.split("#", 1)[1]) if "#" in alvo else ""
    return f"[{id_}]({rel.as_posix()}{frag})"


def ordenar(xs) -> list[str]:
    def chave(x):
        m = re.match(r"([A-Za-z]+)-(\d+)", x)
        return (m.group(1), int(m.group(2))) if m else (x, 0)
    return sorted(set(xs), key=chave)


def secoes_referencias(arquivo: Path, prefixo: str) -> dict[str, list[str]]:
    """ID do item -> IDs citados no campo 'Referências' da tabela do item."""
    res, atual = {}, None
    for linha in ler(arquivo).splitlines():
        m = re.match(r"^#{2,4}\s+(%s-\d{2})\b" % prefixo, linha)
        if m:
            atual = m.group(1)
            continue
        if atual and linha.startswith("| Referências |"):
            res.setdefault(atual, []).extend(ids(linha))
    return res


def main() -> None:
    # 1ª etapa: requisitos
    reqs = []
    with open(DOCS / "analise" / "Matriz_Rastreabilidade.csv", encoding="utf-8-sig") as f:
        for r in csv.DictReader(f):
            reqs.append(r)

    # Casos de uso completos e entidades
    uc_arq, uc_nome, uc_ent = {}, {}, {}
    for p in sorted((DOCS / "modelagem" / "casos-de-uso" / "completos").glob("UC-*.md")):
        uc = p.name[:5]
        uc_arq[uc] = p.relative_to(RAIZ).as_posix()
        uc_nome[uc] = p.stem[6:].replace("_", " ")
        m = re.search(r"^\| Entidades do modelo ER \|(.*)\|\s*$", ler(p), re.M)
        uc_ent[uc] = re.findall(r"`([A-Z]\w+)`", m.group(1)) if m else []

    # PIhc
    pihc = ancoras(MOD / "n2-containers" / "PIhc_Prototipos_IHC.md", "PIhc")

    # Front-end: tela -> componente -> DCmp, e PIhc -> componentes
    front = MOD / "n3-componentes" / "DCmp_Frontend.md"
    pihc_front = defaultdict(set)
    tela_front = {}
    tab29 = False
    for linha in ler(front).splitlines():
        if linha.startswith("| Telas | Componente | DCmp | PIhc |"):
            tab29 = True
            continue
        if tab29:
            if not linha.startswith("|"):
                break
            cel = [c.strip() for c in linha.strip("|").split("|")]
            if len(cel) < 4 or cel[0].startswith("---"):
                continue
            comp, dcmp = cel[1].strip("`"), cel[2]
            for t in expandir_telas(cel[0]):
                tela_front[t] = (comp, dcmp)
            for pi in re.findall(r"PIhc-\d{2}", cel[3]):
                pihc_front[pi].add((comp, dcmp))

    # Âncoras dos itens
    dcmp_anc = {**ancoras(MOD / "n3-componentes" / "DCmp_Backend.md", "DCmp"),
                **ancoras(front, "DCmp")}
    dcla_anc = {**ancoras(MOD / "n4-codigo" / "DCla_Backend.md", "DCla"),
                **ancoras(MOD / "n4-codigo" / "DCla_Frontend.md", "DCla")}
    eobd_anc = ancoras(MOD / "n4-codigo" / "EOBD_Esquemas_Operacionais.md", "EOBD")
    dseq_arqs = sorted(MOD.glob("*/DSeq_*.md"))
    dseq_anc, dseq_refs = {}, {}
    for p in dseq_arqs:
        dseq_anc.update(ancoras(p, "DSeq"))
        dseq_refs.update(secoes_referencias(p, "DSeq"))
    dcmp_por = defaultdict(set)
    for p in [MOD / "n3-componentes" / "DCmp_Backend.md", front]:
        for d, refs in secoes_referencias(p, "DCmp").items():
            for r in refs:
                dcmp_por[r].add(d)
    ctr_anc, ctr_por = {}, defaultdict(set)
    for p in sorted(MOD.glob("*/CTR*.md")):
        ctr_anc.update(ancoras(p, "CTR"))
        for c, refs in secoes_referencias(p, "CTR").items():
            for r in refs:
                ctr_por[r].add(c)

    # Classes de cada DCla (domínio) e tabelas de cada EOBD
    classe_dcla = defaultdict(set)
    for p in sorted((MOD / "n4-codigo").glob("DCla_*.puml")):
        for bloco in ler(p).split("@startuml ")[1:]:
            nome = bloco.split("\n", 1)[0][:7]
            for c in re.findall(r"^\s*(?:abstract\s+)?(?:class|enum|interface)\s+\"?(\w+)", bloco, re.M):
                classe_dcla[c].add(nome)
    tabela_eobd = {}
    for p in sorted((ARQ / "eobd").glob("V0*.sql")):
        eobd = EOBD_SQL.get(p.name[:4])
        for t in re.findall(r"CREATE TABLE \w+\.(\w+)", ler(p)):
            tabela_eobd[t] = eobd

    # Tabela 12 do DCla do back-end: tabela do EOBD -> DCla (classe ou coleção)
    tabela_dcla = defaultdict(set)
    for linha in ler(MOD / "n4-codigo" / "DCla_Backend.md").splitlines():
        m = re.match(r"^\| EOBD-\d{2} \| (.*?) \| .*? \| (DCla-\d{2}(?:, DCla-\d{2})*) \|\s*$", linha)
        if m:
            for t in re.findall(r"`(\w+)`", m.group(1)):
                tabela_dcla[t].update(re.findall(r"DCla-\d{2}", m.group(2)))

    def tabela(entidade: str) -> str:
        return re.sub(r"(?<!^)([A-Z])", r"_\1", entidade).lower()

    # DSeq por UC e por requisito
    dseq_por = defaultdict(set)
    for d, refs in dseq_refs.items():
        for r in refs:
            dseq_por[r].add(d)

    # ADR por requisito
    adr_por = defaultdict(set)
    texto_adr = ler(ARQ / "Decisoes_Arquiteturais.md")
    atual = None
    for linha in texto_adr.splitlines():
        m = re.match(r"^### (ADR-\d{2})", linha)
        if m:
            atual = m.group(1)
        elif atual and linha.startswith("**Rastreabilidade:**"):
            for r in ids(linha):
                adr_por[r].add(atual)
    m = re.search(r"\| Requisito \| Característica ISO/IEC 25010 \| Decisões \|\n\|.*\n((?:\|.*\n)+)", texto_adr)
    if m:
        for linha in m.group(1).splitlines():
            cel = linha.strip("|").split("|")
            for r in ids(cel[0]):
                adr_por[r].update(re.findall(r"ADR-\d{2}", cel[2]))

    # ---------- cadeia por caso de uso ----------
    linhas_uc, sem_dseq_uc = [], []
    cadeia_uc = {}
    for uc in sorted(uc_arq):
        pi = uc.replace("UC", "PIhc")
        back = MODULO_UC.get(uc)
        comps = sorted(pihc_front.get(pi, set()))
        dcmp_front = ordenar(d for _, d in comps)
        dcla = set()
        if back:
            dcla.add(DCLA_API[back])
        for e in uc_ent[uc]:
            dcla.update(classe_dcla.get(e, set()) | tabela_dcla.get(tabela(e), set()))
        dcla.update(DCLA_FRONT[d] for d in dcmp_front)
        tabs = ordenar({tabela_eobd[tabela(e)] for e in uc_ent[uc] if tabela(e) in tabela_eobd})
        dseqs = ordenar(dseq_por.get(uc, set()))
        ctrs = ordenar({CTR_DSEQ[d] for d in dseqs if d in CTR_DSEQ} | ctr_por.get(uc, set()))
        if not dseqs:
            sem_dseq_uc.append(uc)
        cadeia_uc[uc] = dict(pihc=pi if pi in pihc else "", front=dcmp_front, back=back,
                             comps=[c for c, _ in comps], dcla=ordenar(dcla), eobd=tabs,
                             dseq=dseqs, ctr=ctrs)
        c = cadeia_uc[uc]
        linhas_uc.append("| " + " | ".join([
            f"[{uc}](../../{uc_arq[uc][5:]}) {uc_nome[uc]}",
            link(c["pihc"], pihc.get(c["pihc"])) if c["pihc"] else "—",
            ", ".join(f"`{x}`" for x in c["comps"]) + (" (" + ", ".join(link(d, dcmp_anc.get(d)) for d in c["front"]) + ")" if c["front"] else "") or "—",
            link(back, dcmp_anc.get(back)) if back else "—",
            ", ".join(link(d, dcla_anc.get(d)) for d in c["dcla"]) or "—",
            ", ".join(link(e, eobd_anc.get(e)) for e in c["eobd"]) or "—",
            ", ".join(link(d, dseq_anc.get(d)) for d in c["dseq"]) or "**sem DSeq**",
            ", ".join(link(x, ctr_anc.get(x)) if x in ctr_anc else f"{x} (#105)" for x in c["ctr"]) or "—",
        ]) + " |")

    # ---------- cadeia por requisito ----------
    linhas_req, csv_linhas = [], []
    cont = defaultdict(lambda: defaultdict(int))
    sem_dseq_must, sem_rastro = [], []
    for r in reqs:
        rid, tipo = r["ID"], r["Tipo"]
        ucs = ids(r["Casos de uso"])
        ucs = [u for u in ucs if u.startswith("UC-")]
        pis = ordenar(cadeia_uc[u]["pihc"] for u in ucs if u in cadeia_uc and cadeia_uc[u]["pihc"])
        back = ordenar(cadeia_uc[u]["back"] for u in ucs if u in cadeia_uc and cadeia_uc[u]["back"])
        telas = expandir_telas(r["Telas"])
        front_ = ordenar({d for u in ucs if u in cadeia_uc for d in cadeia_uc[u]["front"]} |
                         {tela_front[t][1] for t in telas if t in tela_front})
        back = ordenar(set(back) | {d for d in dcmp_por.get(rid, set()) if int(d[5:]) < 10})
        front_ = ordenar(set(front_) | {d for d in dcmp_por.get(rid, set()) if int(d[5:]) > 10})
        dcla = ordenar({d for u in ucs if u in cadeia_uc for d in cadeia_uc[u]["dcla"]} |
                       {DCLA_FRONT[d] for d in front_} | {DCLA_API[d] for d in back})
        ents = [e.strip() for e in r["Entidades"].split(",") if e.strip() and e.strip() != "—"]
        eobd = ordenar({tabela_eobd[tabela(e)] for e in ents if tabela(e) in tabela_eobd} |
                       {e for u in ucs if u in cadeia_uc for e in cadeia_uc[u]["eobd"]})
        dseq = ordenar(dseq_por.get(rid, set()) | {d for u in ucs if u in cadeia_uc for d in cadeia_uc[u]["dseq"]})
        ctr = ordenar({CTR_DSEQ[d] for d in dseq if d in CTR_DSEQ} | ctr_por.get(rid, set()))
        adr = ordenar(adr_por.get(rid, set()))
        cont[tipo]["total"] += 1
        for nome, val in [("uc", ucs), ("dcmp", back + front_), ("dcla", dcla), ("eobd", eobd),
                          ("dseq", dseq), ("adr", adr)]:
            if val:
                cont[tipo][nome] += 1
        if tipo == "RF" and r["Prioridade"] == "Must" and not dseq:
            sem_dseq_must.append(rid)
        if not (ucs or dseq or adr or back or front_):
            sem_rastro.append(rid)
        csv_linhas.append([rid, tipo, r["Prioridade"], ", ".join(ucs), ", ".join(pis), ", ".join(front_),
                           ", ".join(back), ", ".join(dcla), ", ".join(eobd), ", ".join(dseq),
                           ", ".join(ctr), ", ".join(adr)])
        linhas_req.append("| " + " | ".join([
            rid, r["Prioridade"],
            ", ".join(f"[{u}](../../{uc_arq[u][5:]})" if u in uc_arq else u for u in ucs) or "—",
            ", ".join(back + front_) or "—",
            ", ".join(dcla) or "—",
            ", ".join(eobd) or "—",
            ", ".join(dseq) or "—",
            ", ".join(ctr) or "—",
            ", ".join(adr) or "—",
        ]) + " |")

    # ---------- coerência entidade -> DCla -> EOBD ----------
    entidades = ordenar({e for es in uc_ent.values() for e in es})
    sem_classe = [e for e in entidades if e not in classe_dcla and tabela(e) not in tabela_dcla]
    sem_tabela = [e for e in entidades if tabela(e) not in tabela_eobd]

    # ---------- item f: campos das telas (PIhc, seção 10) x atributos do DDC ----------
    attrs = {}
    for bloco in re.split(r"^### `", ler(MOD / "n3-componentes" / "DDC_Dicionarios_de_Classes.md"), flags=re.M)[1:]:
        attrs[bloco.split("`", 1)[0]] = set(re.findall(r"^\| `(\w+)` \|", bloco, re.M))
    texto_pihc = ler(MOD / "n2-containers" / "PIhc_Prototipos_IHC.md")
    sec = texto_pihc.split("## 10.", 1)[1].split("\n## 11.", 1)[0] if "## 10." in texto_pihc else ""
    ligacoes, divergentes = 0, []
    for linha in sec.splitlines():
        if not re.match(r"^\| T-\d{2}", linha):
            continue
        cel = [c.strip() for c in linha.strip("|").split("|")]
        ents = re.findall(r"`(\w+)`", cel[1])
        for alvo in re.findall(r"→ `([\w.]+)`", cel[2]):
            ligacoes += 1
            e, _, at = alvo.partition(".")
            ok = (at in attrs.get(e, set())) if at else (alvo in attrs or any(alvo in attrs.get(x, set()) for x in ents))
            if not ok:
                divergentes.append(f"{cel[0]} → `{alvo}`")

    # ---------- item e: classes do ECBD (DDC) citadas em algum DSeq ----------
    texto_dseq = "".join(ler(p) for p in sorted(MOD.glob("*/DSeq-*.puml")))
    fora_dseq = [c for c in attrs if not re.search(r"\b%s\b" % c, texto_dseq)]

    # ---------- saída CSV ----------
    with open(SAIDA_CSV, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.writer(f, quoting=csv.QUOTE_ALL)
        w.writerow(["ID", "Tipo", "Prioridade", "Casos de uso", "PIhc", "DCmp frontend", "DCmp backend",
                    "DCla", "EOBD", "DSeq", "CTR", "ADR"])
        w.writerows(csv_linhas)

    # ---------- saída Markdown ----------
    blocos = {}
    blocos["por-uc"] = "\n".join([
        "| Caso de uso | PIhc | Componentes de tela (DCmp) | DCmp backend | DCla | EOBD | DSeq | CTR |",
        "|---|---|---|---|---|---|---|---|", *linhas_uc])
    blocos["por-requisito"] = "\n".join([
        "| Requisito | Prioridade | Casos de uso | DCmp | DCla | EOBD | DSeq | CTR | ADR |",
        "|---|---|---|---|---|---|---|---|---|", *linhas_req])
    lin = ["| Tipo | Requisitos | Com UC | Com DCmp | Com DCla | Com EOBD | Com DSeq | Com ADR |",
           "|---|---|---|---|---|---|---|---|"]
    for t in ["RF", "RNF", "RN"]:
        c = cont[t]
        lin.append(f"| {t} | {c['total']} | {c['uc']} | {c['dcmp']} | {c['dcla']} | {c['eobd']} | {c['dseq']} | {c['adr']} |")
    blocos["cobertura"] = "\n".join(lin)
    pend = [f"- Casos de uso sem DSeq: {', '.join(sem_dseq_uc) or 'nenhum'}.",
            f"- RF *Must* sem DSeq (direto ou pelo caso de uso): {', '.join(sem_dseq_must) or 'nenhum'}.",
            f"- Requisitos sem nenhum elo na arquitetura (UC, DCmp, DSeq ou ADR): {', '.join(sem_rastro) or 'nenhum'}.",
            f"- Entidades citadas nos casos de uso sem classe em nenhum DCla: {', '.join(f'`{e}`' for e in sem_classe) or 'nenhuma'}.",
            f"- Entidades citadas nos casos de uso sem tabela no EOBD: {', '.join(f'`{e}`' for e in sem_tabela) or 'nenhuma'}.",
            f"- Contratos: {', '.join(sorted(ctr_anc)) if ctr_anc else 'CTR-01 a CTR-03 ainda não existem (#105)'}."]
    blocos["lacunas"] = "\n".join(pend)
    blocos["item-e"] = (f"{len(attrs) - len(fora_dseq)} das {len(attrs)} classes do DDC aparecem em algum DSeq"
                        + (f"; faltam: {', '.join(f'`{c}`' for c in fora_dseq)}." if fora_dseq else "."))
    blocos["item-f"] = (f"{ligacoes} ligações campo → atributo conferidas contra o DDC; "
                        + (f"{len(divergentes)} sem atributo correspondente: {', '.join(divergentes)}." if divergentes
                           else "todas têm atributo ou entidade correspondente."))

    md = ler(SAIDA_MD)
    for nome, conteudo in blocos.items():
        ini, fim = f"<!-- gerado:inicio:{nome} -->", f"<!-- gerado:fim:{nome} -->"
        if ini in md and fim in md:
            sep = "" if nome.startswith("item-") else "\n"  # dentro de célula de tabela, sem quebra de linha
            md = re.sub(re.escape(ini) + r".*?" + re.escape(fim), lambda _: f"{ini}{sep}{conteudo}{sep}{fim}", md, flags=re.S)
    SAIDA_MD.write_text(md, encoding="utf-8")
    print(f"Matriz gerada: {len(linhas_uc)} casos de uso, {len(linhas_req)} requisitos.")
    for p in pend:
        print(p)


if __name__ == "__main__":
    main()
