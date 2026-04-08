# Training Content Kit

**Squad AIOS para criação de materiais de treinamento, onboarding e POPs**

Versão 1.0.0 · Autor: Cléber Donato · Ecossistema Live

---

## O que é este projeto

O **Training Content Kit** é um squad independente do AIOS para consultores que precisam criar materiais de treinamento e documentação operacional para seus clientes. Ele é completamente **agnóstico de marca** — o cliente define as cores, fontes, logo e tom de voz, e todos os documentos gerados saem com a identidade visual correta.

### Formatos de saída suportados

| Formato | Agente | Uso ideal |
|---------|--------|-----------|
| HTML interativo (POP) | Opi | Procedimentos consultados no celular/tablet no trabalho |
| HTML apresentação (slides) | Prez | Treinamentos apresentados em projetor ou tela |
| Word (.docx) | Docu | Manuais impressos, enviados por email, editáveis |
| PowerPoint (.pptx) | Kira | Decks editáveis para facilitadores |

---

## Início Rápido

### 1. Configure a marca do cliente

```
/training-brand
```

Nova (agente de brand intake) vai guiar você pelo onboarding de identidade visual. No final, salva um `brand-config.yaml` com todas as configurações.

### 2. Crie um material

**POP (Procedimento Operacional Padrão):**
```
/training-pop
```

**Apresentação de treinamento:**
```
/training-presentation
```

**Documento Word:**
```
/training-doc
```

**Deck PowerPoint:**
```
/training-slides
```

**Pipeline completo (todos os formatos de uma vez):**
```
/training-pipeline
```

---

## Estrutura do Projeto

```
training-content-kit/
├── squad.yaml                        # Configuração principal do squad
├── README.md                         # Este arquivo
│
├── agents/
│   ├── brand-intake.md               # Nova: coleta identidade visual
│   ├── content-planner.md            # Pix: estrutura conteúdo e outlines
│   ├── pop-creator.md                # Opi: gera POPs em HTML
│   ├── presentation-creator.md       # Prez: gera apresentações HTML
│   ├── doc-creator.md                # Docu: gera documentos Word (.docx)
│   └── slide-creator.md              # Kira: gera decks PowerPoint (.pptx)
│
├── tasks/
│   ├── brand-intake.md               # Workflow de onboarding de marca
│   ├── create-pop.md                 # Workflow de criação de POP
│   ├── create-presentation.md        # Workflow de criação de apresentação
│   ├── create-doc.md                 # Workflow de criação de Word
│   ├── create-slides.md              # Workflow de criação de PPTX
│   └── full-pipeline.md              # Pipeline completo (todos os formatos)
│
├── templates/
│   ├── brand-config.yaml             # Template do arquivo de marca
│   ├── pop-structure.md              # Estrutura padrão de POP
│   └── onboarding-outline.md         # Estrutura padrão de onboarding
│
└── outputs/                          # Pasta de saída (criada automaticamente)
    └── {nome_cliente}/
        ├── brand-config.yaml
        ├── pops/
        ├── presentations/
        ├── docs/
        └── slides/
```

---

## Fluxo Recomendado

### Para um novo cliente

```
1. /training-brand     → Configura identidade visual
2. @content-planner    → Cria outline do material
3. /training-pipeline  → Gera todos os formatos
```

### Para um cliente com brand já configurado

```
1. @content-planner *plan-pop [processo]   → Outline do POP
2. /training-pop                           → Gera o POP
```

### Para onboarding de funcionário completo

```
1. /training-brand                         → Brand do cliente
2. @content-planner *plan-onboarding [cargo]
3. /training-pipeline                      → Gera HTML + PPTX + DOCX
```

---

## Agentes do Squad

### Nova (@brand-intake)
Coleta identidade visual do cliente. Ponto de entrada obrigatório para novos clientes. Gera o `brand-config.yaml` que todos os outros agentes leem.

### Pix (@content-planner)
Arquiteta de conteúdo. Transforma briefings em outlines estruturados para treinamentos, POPs e onboardings. Deve ser acionada antes de qualquer agente criador.

### Opi (@pop-creator)
Cria POPs como páginas HTML interativas com sidebar de navegação, alertas visuais e checklist. Ideal para procedimentos consultados durante a execução.

### Prez (@presentation-creator)
Cria apresentações HTML com navegação por slides, suporte a fullscreen e identidade visual do cliente. Ideal para treinamentos ao vivo.

### Docu (@doc-creator)
Cria documentos Word (.docx) com cabeçalho/rodapé, logo, sumário automático e estilos consistentes. Ideal para manuais e documentos formais.

### Kira (@slide-creator)
Cria decks PowerPoint (.pptx) com layouts variados, identidade visual e notas do apresentador. Ideal quando o facilitador precisa editar os slides.

---

## Tipos de Material Suportados

| Material | Agente principal | Formatos |
|----------|-----------------|---------|
| POP — Procedimento Operacional Padrão | Opi + Docu | HTML, DOCX |
| Onboarding de Funcionário | Prez + Kira + Docu | HTML, PPTX, DOCX |
| Treinamento Técnico / Processo | Prez + Kira | HTML, PPTX |
| Manual de Usuário ou Sistema | Docu + Opi | DOCX, HTML |
| Comunicado / Novo Processo | Prez | HTML, PPTX |
| Apresentação Executiva | Prez + Kira | HTML, PPTX |

---

## Pré-requisitos

- AIOS v2.1.0+
- Python 3.8+ com `python-docx` e `python-pptx` (para outputs DOCX/PPTX)
- Node.js 18+ (para scripts AIOS)

```bash
pip install python-docx python-pptx --break-system-packages
```

---

## Diferença para o Squad Comms (Live Consultoria)

| Squad Comms | Training Content Kit |
|-------------|---------------------|
| Identidade Visual hardcoded (Live V6.0) | Brand agnóstico — lê brand-config.yaml |
| Foco: atas + apresentações de reunião | Foco: POPs + treinamentos + onboardings |
| Output: HTML (scroll vertical) | Output: HTML + DOCX + PPTX |
| Agentes: secretary + presentation-creator | Agentes: 6 agentes especializados |
| Uso interno (Live Consultoria) | Uso com qualquer cliente |

---

## Inspirações e Extrações

Este projeto foi construído a partir da experiência acumulada nos seguintes squads do AIOS:
- `squads/comms` — pipeline ata → apresentação e agente `presentation-creator`
- `squads/design` — conceitos de design system e tokens de marca
- `.aios-core/prompts/presentation-creator.md` — arquitetura do gerador HTML (adaptada para brand-agnostic)
- `.aios-core/prompts/secretary-minutes.md` — estrutura de coleta e transformação de conteúdo

---

*Training Content Kit — Ecossistema Live · Desenvolvido por Cléber Donato*
