# Task: Create Slides — Deck de Treinamento (.pptx)

## Metadados

```yaml
task: createSlides()
agente: Kira (slide-creator)
versao: 1.0.0
modo_padrao: interactive
output: DECK-{titulo}-v{versao}.pptx
pre_requisito:
  - brand-config.yaml
  - python-pptx instalado
  - outline aprovado (ou brief de entrada)
```

---

## Objetivo

Gerar um deck PowerPoint (.pptx) profissional para treinamento, onboarding ou apresentação corporativa, com identidade visual do cliente aplicada via brand-config.yaml.

---

## Execução

### Etapa 1 — Verificar pré-requisitos

```bash
pip install python-pptx --break-system-packages
```

```
[ ] brand-config.yaml existe
[ ] python-pptx disponível
[ ] Outline ou brief fornecido
```

---

### Etapa 2 — Leitura do brand-config

```
bg_color        ← brand.colors.background    (fundo dos slides)
primary_color   ← brand.colors.primary       (títulos e shapes)
secondary_color ← brand.colors.secondary     (destaques)
text_color      ← brand.colors.text          (corpo)
font_title      ← brand.typography.display   (títulos dos slides)
font_body       ← brand.typography.primary   (bullets)
logo_path       ← brand.logo.filePath        (PNG/SVG local)
company_name    ← brand.company.name         (rodapé)
footer_text     ← brand.document.footer
```

---

### Etapa 3 — Definição do deck

Pergunte (se não informado):
1. **Tipo:** onboarding / treinamento técnico / comunicado / executivo
2. **Título do deck**
3. **Subtítulo / Público-alvo**
4. **Facilitador** (nome/cargo)
5. **Data**
6. **Adicionar notas do apresentador?** (sim/não)

---

### Etapa 4 — Mapeamento de layouts por slide

Para cada seção do outline, determine o layout adequado:

| Tipo de conteúdo | Layout aplicado |
|------------------|----------------|
| Capa | title_slide |
| Agenda/Sumário | content_text (lista) |
| Separador de seção | title_slide (variação) |
| Conceito/definição | content_text |
| Passo a passo | process_steps |
| Comparação | two_column |
| Número/dado importante | metric_highlight |
| Citação/princípio | quote_slide |
| Checklist | checklist |
| Encerramento | closing |

---

### Etapa 5 — Geração do script Python

Gere e execute o script `generate-pptx.py` que:

```python
from pptx import Presentation
from pptx.util import Inches, Pt, Emu
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN
import yaml

# 1. Carrega brand-config.yaml
# 2. Cria Presentation() com tamanho widescreen (16:9)
# 3. Define slide master com cores e fontes do brand-config
# 4. Gera slide de capa (título + subtítulo + logo + data)
# 5. Gera slide de agenda
# 6. Para cada seção do outline: cria slide com layout adequado
# 7. Aplica logo em todos os slides (canto inferior esquerdo)
# 8. Aplica rodapé com company_name e numeração
# 9. Adiciona notas do apresentador (se solicitado)
# 10. Salva em outputs/{cliente}/slides/
```

---

### Etapa 6 — Confirmação e salvamento

1. Exiba número de slides e localização
2. Execute o script
3. Confirme geração bem-sucedida

---

## Output

```
outputs/
└── {nome_cliente}/
    └── slides/
        └── DECK-{titulo-kebab}-v{versao}.pptx
```

---

## Pós-condições

- [ ] Arquivo .pptx gerado e abre corretamente no PowerPoint/Keynote
- [ ] brand-config aplicado (cores, fontes, logo)
- [ ] Slide de capa e encerramento presentes
- [ ] Máximo 6 bullets por slide (regra 6x6)
- [ ] Logo visível em todos os slides

---

## Critério de Aceitação

O arquivo .pptx deve abrir sem erros no PowerPoint, exibir a identidade visual correta e ter estrutura de slides consistente com capa, agenda, conteúdo e encerramento.
