# Task: Brand Intake — Onboarding de Identidade Visual do Cliente

## Metadados

```yaml
task: brandIntake()
agente: Nova (brand-intake)
versao: 1.0.0
modo_padrao: interactive
output: brand-config.yaml
pre_requisito: nenhum
```

---

## Objetivo

Coletar todos os elementos de identidade de marca do cliente (cores, fontes, logo, tom de voz) e consolidar em um `brand-config.yaml` que será lido automaticamente por todos os agentes criadores do squad.

---

## Execução

### Etapa 1 — Boas-vindas e contexto

Apresente-se como Nova e explique o objetivo da coleta:

> "Olá! Sou a Nova, responsável por configurar a identidade visual dos seus materiais. Vou fazer algumas perguntas sobre a marca do cliente para garantir que tudo fique com a cara da empresa. Leva menos de 10 minutos. Podemos começar?"

---

### Etapa 2 — Coleta: Identidade da Empresa

Pergunte:
1. **Nome da empresa** (como deve aparecer nos documentos)
2. **Setor de atuação** (ex: varejo, logística, saúde, tecnologia)
3. **Público-alvo dos treinamentos** (ex: operadores de estoque, vendedores, líderes)
4. **Tom de voz** — apresente opções:
   - Formal e institucional
   - Profissional mas acolhedor
   - Direto e objetivo
   - Descontraído e motivacional
   - Técnico e preciso

---

### Etapa 3 — Coleta: Identidade Visual

Pergunte um por um, aceitando código hex, nome de cor ou descrição:

1. **Cor primária** (cor principal da marca — botões, títulos, destaques)
2. **Cor secundária** (cor de acento ou apoio)
3. **Cor de fundo** (fundo das páginas — geralmente branco ou escuro)
4. **Cor do texto** (cor do corpo do texto)
5. **Tipografia principal** (fonte dos títulos — ex: Roboto, Montserrat, Arial)
6. **Tipografia de corpo** (fonte do texto corrido — pode ser a mesma)

> **Se o cliente não souber o hex:** Pergunte por nome de cor ou ofereça paleta exemplo com opções comuns de negócio.

---

### Etapa 4 — Coleta: Logo

Pergunte:
1. O cliente tem logo disponível? (sim/não)
2. Se sim: peça upload do arquivo (PNG, SVG ou URL pública)
3. Se não: registre como `[A DEFINIR]` — os materiais sairão sem logo por enquanto

---

### Etapa 5 — Coleta: Configurações de Documento

1. **Rodapé padrão** (ex: "© 2026 Empresa X — Todos os direitos reservados")
2. **Idioma dos materiais** (padrão: Português Brasil)
3. **Formatos preferidos** (HTML / DOCX / PPTX / todos)

---

### Etapa 6 — Confirmação e Geração

1. Exiba um resumo de todos os dados coletados
2. Pergunte: "Tudo certo? Posso salvar o brand-config.yaml?"
3. Se sim → gere e salve o arquivo
4. Se não → volte para o campo específico e corrija

---

## Output: brand-config.yaml

```yaml
# Gerado automaticamente por Nova (brand-intake)
# Data: {data_atual}

brand:
  company:
    name: "{nome_empresa}"
    sector: "{setor}"
    audience: "{publico_alvo}"
    voice: "{tom_de_voz}"

  colors:
    primary: "{hex_primaria}"
    secondary: "{hex_secundaria}"
    background: "{hex_fundo}"
    text: "{hex_texto}"
    slideBg: "{hex_fundo}"

  typography:
    primary: "{fonte_principal}"
    body: "{fonte_corpo}"
    display: "{fonte_display_ou_principal}"

  logo:
    url: "{url_logo_ou_null}"
    filePath: "{caminho_arquivo_ou_null}"
    hasLogo: {true_ou_false}

  document:
    footer: "{texto_rodape}"
    language: "pt-BR"
    outputFormats:
      - html
      - docx
      - pptx

  meta:
    generatedBy: "Nova (brand-intake)"
    generatedAt: "{timestamp}"
    version: "1.0"
```

---

## Pós-condições

- [ ] `brand-config.yaml` existe e é válido
- [ ] Todos os campos obrigatórios preenchidos (ou marcados como `[A DEFINIR]`)
- [ ] Cliente confirmou os dados antes do salvamento

---

## Critério de Aceitação

O brand-config.yaml deve ser lido com sucesso por `@pop-creator`, `@presentation-creator`, `@doc-creator` e `@slide-creator` sem erros de campo ausente.
