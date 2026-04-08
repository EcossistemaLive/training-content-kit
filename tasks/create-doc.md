# Task: Create Doc — Documento de Treinamento (.docx)

## Metadados

```yaml
task: createDoc()
agente: Docu (doc-creator)
versao: 1.0.0
modo_padrao: interactive
output: DOC-{titulo}-v{versao}.docx
pre_requisito:
  - brand-config.yaml
  - python-docx instalado
  - outline aprovado (ou brief de entrada)
```

---

## Objetivo

Gerar um documento Word (.docx) profissional para treinamento, POP ou manual, com identidade visual do cliente, cabeçalho/rodapé, sumário automático e estilos consistentes.

---

## Execução

### Etapa 1 — Verificar pré-requisitos

```bash
pip install python-docx --break-system-packages
```

```
[ ] brand-config.yaml existe
[ ] python-docx disponível
[ ] Outline ou brief fornecido
```

---

### Etapa 2 — Leitura do brand-config

```
primary_color   ← brand.colors.primary       (cor dos Heading 1)
secondary_color ← brand.colors.secondary     (cor dos Heading 2)
font_primary    ← brand.typography.primary   (fonte dos títulos)
font_body       ← brand.typography.body      (fonte do texto)
company_name    ← brand.company.name         (rodapé)
footer_text     ← brand.document.footer      (rodapé completo)
logo_path       ← brand.logo.filePath        (cabeçalho — arquivo local)
```

---

### Etapa 3 — Definição do documento

Pergunte (se não informado):
1. **Tipo:** POP / Manual / Onboarding / Política / Relatório / Checklist
2. **Título do documento**
3. **Versão** (padrão: v1.0)
4. **Responsável** (nome/cargo)
5. **Data de criação**
6. **Incluir página de rosto?** (sim/não)
7. **Incluir sumário automático?** (sim se >5 seções)

---

### Etapa 4 — Geração do script Python

Gere e execute o script `generate-docx.py` que:

```python
from docx import Document
from docx.shared import Pt, RGBColor, Cm, Inches
from docx.oxml.ns import qn
import yaml, datetime

# 1. Carrega brand-config.yaml
# 2. Cria Document()
# 3. Configura margens (2.5cm)
# 4. Adiciona cabeçalho (logo esq + título doc dir)
# 5. Adiciona rodapé (company_name + versão + página X de Y)
# 6. Aplica estilos: Heading 1 (primary_color), Heading 2 (secondary_color)
# 7. Adiciona página de rosto (se solicitado)
# 8. Adiciona sumário (se solicitado)
# 9. Preenche o conteúdo do outline seção por seção
# 10. Tabelas com formatação consistente
# 11. Caixas de alerta (tabela 1 col com borda colorida)
# 12. Salva em outputs/{cliente}/docs/
```

---

### Etapa 5 — Confirmação e salvamento

1. Exiba o nome e localização do arquivo
2. Execute o script
3. Confirme geração bem-sucedida

---

## Output

```
outputs/
└── {nome_cliente}/
    └── docs/
        └── DOC-{titulo-kebab}-v{versao}.docx
```

---

## Pós-condições

- [ ] Arquivo .docx gerado e abre corretamente no Word/LibreOffice
- [ ] brand-config aplicado (cores, fontes, logo)
- [ ] Cabeçalho e rodapé presentes
- [ ] Sumário funcional (se solicitado)
- [ ] Estilos Heading 1/2/3 consistentes

---

## Critério de Aceitação

O arquivo .docx deve abrir sem erros, exibir a identidade visual correta e ter estrutura de estilos consistente (Heading 1/2, Normal, tabelas).
