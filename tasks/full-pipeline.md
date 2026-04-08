# Task: Full Pipeline — Brief → Todos os Formatos

## Metadados

```yaml
task: fullPipeline()
trigger: /training-pipeline
versao: 1.0.0
modo_padrao: interactive
outputs:
  - POP-{codigo}.html
  - PRES-{titulo}.html
  - DOC-{titulo}.docx
  - DECK-{titulo}.pptx
pre_requisito: nenhum (pipeline faz o onboarding completo)
```

---

## Objetivo

Executar o pipeline completo de criação de material de treinamento, do zero até todos os formatos solicitados, passando pelo onboarding de marca, planejamento de conteúdo e geração dos documentos.

---

## Fluxo do Pipeline

```
[1] Brand Intake (@brand-intake)
    └── Coleta identidade visual → brand-config.yaml

[2] Content Planning (@content-planner)
    └── Define tipo + tema + público → outline.md

[3] Geração Paralela (conforme formatos solicitados)
    ├── [3a] POP HTML          (@pop-creator)
    ├── [3b] Apresentação HTML (@presentation-creator)
    ├── [3c] Documento Word    (@doc-creator)
    └── [3d] Deck PowerPoint   (@slide-creator)

[4] Validação Final
    └── Confirma que todos os outputs foram gerados
```

---

## Execução

### Fase 1 — Brand Intake

Execute a task `brand-intake.md` completa.
**Gate:** brand-config.yaml deve existir antes de prosseguir.

---

### Fase 2 — Briefing do Material

Pergunte:
1. **Qual tipo de material?**
   - POP (Procedimento Operacional Padrão)
   - Onboarding de Funcionário
   - Treinamento Técnico
   - Comunicado / Processo Novo
   - Apresentação Executiva

2. **Tema/título do material** (ex: "Abertura de Caixa", "Onboarding — Assistente de Vendas")

3. **Público-alvo** (cargo/função)

4. **Quais formatos deseja gerar?** (selecione todos que se aplicam)
   - [ ] POP / Página HTML interativa
   - [ ] Apresentação HTML (slides no browser)
   - [ ] Documento Word (.docx)
   - [ ] Deck PowerPoint (.pptx)

5. **Tem conteúdo/texto base para usar?** (pode colar ou fazer upload)

---

### Fase 3 — Content Planning

Execute `@content-planner *plan [tipo] [tema]`.
Apresente o outline ao cliente e aguarde aprovação.
**Gate:** Outline deve ser aprovado antes de prosseguir.

---

### Fase 4 — Geração dos Outputs

Para cada formato selecionado, execute a task correspondente:

| Formato | Task | Agente |
|---------|------|--------|
| HTML POP | `create-pop.md` | `@pop-creator` |
| HTML Apresentação | `create-presentation.md` | `@presentation-creator` |
| Word (.docx) | `create-doc.md` | `@doc-creator` |
| PowerPoint (.pptx) | `create-slides.md` | `@slide-creator` |

Em modo YOLO: execute todos em paralelo após aprovação do outline.
Em modo interactive: execute sequencialmente com confirmação.

---

### Fase 5 — Relatório Final

Exiba resumo dos outputs gerados:

```
✅ Pipeline concluído para: {nome_empresa}
📁 Material: {titulo}
📍 Localização: outputs/{cliente}/

Arquivos gerados:
  ✅ POP-{codigo}.html
  ✅ PRES-{titulo}.html
  ✅ DOC-{titulo}.docx
  ✅ DECK-{titulo}.pptx

Próximos passos:
  - Revisar cada arquivo antes de usar com o cliente
  - Para edições: use o agente correspondente com *revision
  - Para nova versão: execute /training-pipeline novamente
```

---

## Pós-condições

- [ ] brand-config.yaml gerado e salvo
- [ ] Outline aprovado pelo cliente
- [ ] Todos os formatos solicitados gerados
- [ ] Arquivos em `outputs/{cliente}/` organizados por tipo

---

## Critério de Aceitação

Todos os arquivos selecionados devem existir em `outputs/{cliente}/` com identidade visual correta e conteúdo baseado no outline aprovado.
