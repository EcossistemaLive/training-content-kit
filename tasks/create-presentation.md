# Task: Create Presentation — Apresentação de Treinamento (HTML)

## Metadados

```yaml
task: createPresentation()
agente: Prez (presentation-creator)
versao: 1.0.0
modo_padrao: interactive
output: PRES-{titulo}.html
pre_requisito:
  - brand-config.yaml
  - outline aprovado (ou brief de entrada)
```

---

## Objetivo

Gerar uma apresentação de treinamento completa como arquivo HTML auto-contido com navegação por slides, identidade visual do cliente e conteúdo estruturado.

---

## Execução

### Etapa 1 — Verificar pré-requisitos

```
[ ] brand-config.yaml existe
[ ] Brief ou outline fornecido
```

---

### Etapa 2 — Leitura do brand-config

```
bg_color        ← brand.colors.background
primary_color   ← brand.colors.primary
secondary_color ← brand.colors.secondary
text_color      ← brand.colors.text
font_display    ← brand.typography.display
font_body       ← brand.typography.primary
logo_url        ← brand.logo.url
company_name    ← brand.company.name
voice           ← brand.company.voice  ← define tom do copywriting
```

---

### Etapa 3 — Definição do tipo de apresentação

Pergunte (se não informado):
1. **Tipo:** onboarding / treinamento técnico / comunicado / executivo / outro
2. **Título da apresentação**
3. **Público-alvo** (cargo/função)
4. **Duração estimada** (ex: 30 min, 1h)
5. **Facilitador** (nome/cargo — aparece na capa)
6. **Data**

---

### Etapa 4 — Validação do outline

Se outline existir → exiba e confirme.
Se não existir → gere estrutura mínima de slides baseada no tipo:

```
Slide 1: Capa (título + subtítulo + logo + facilitador + data)
Slide 2: Agenda (o que veremos hoje)
Slide 3..N: Conteúdo por seção do outline
Slide N+1: Checklist / O que aprendemos
Slide N+2: Próximos passos + Contatos
Slide N+3: Encerramento (obrigado + logo)
```

---

### Etapa 5 — Geração do HTML

Gere o arquivo HTML com:
- CSS com variáveis de brand-config
- Cada seção = `<section class="slide">` com altura 100vh
- Navegação por teclado (←→) e botões na tela
- Indicador de progresso (dots ou barra)
- Número do slide atual
- Modo fullscreen (botão F)
- Tom do copywriting baseado em `brand.company.voice`
- Máximo 6 bullets por slide
- Logo visível na capa e no encerramento

---

### Etapa 6 — Salvamento

Arquivo: `PRES-{titulo-kebab}-{data}.html`
Localização: `outputs/{cliente}/presentations/`

---

## Pós-condições

- [ ] Arquivo HTML gerado e salvo
- [ ] brand-config aplicado
- [ ] Navegação por slides funcional
- [ ] Capa e encerramento presentes
- [ ] Tom de voz adequado ao brand-config

---

## Critério de Aceitação

A apresentação deve funcionar offline no browser, sem dependências externas, com navegação correta entre slides e identidade visual do cliente aplicada.
