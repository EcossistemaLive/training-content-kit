# Task: Create POP — Procedimento Operacional Padrão (HTML)

## Metadados

```yaml
task: createPOP()
agente: Opi (pop-creator)
versao: 1.0.0
modo_padrao: interactive
output: POP-{codigo}-{titulo}.html
pre_requisito:
  - brand-config.yaml
  - outline aprovado (ou texto de entrada)
```

---

## Objetivo

Gerar um Procedimento Operacional Padrão (POP) completo como arquivo HTML auto-contido, com identidade visual do cliente aplicada via brand-config.yaml.

---

## Execução

### Etapa 1 — Verificar pré-requisitos

```
[ ] brand-config.yaml existe em outputs/{cliente}/
[ ] Outline ou texto de entrada fornecido
```

Se brand-config ausente → instrua a executar `/training-brand` primeiro.

---

### Etapa 2 — Leitura do brand-config

Carregue os tokens de marca:
```
primary_color   ← brand.colors.primary
accent_color    ← brand.colors.secondary
bg_color        ← brand.colors.background
text_color      ← brand.colors.text
font_primary    ← brand.typography.primary
logo_url        ← brand.logo.url
company_name    ← brand.company.name
footer_text     ← brand.document.footer
```

---

### Etapa 3 — Coleta de informações do POP

Se não fornecido via outline, pergunte:
1. **Título do procedimento** (ex: "Recebimento de Mercadorias")
2. **Código do POP** (ex: POP-LOG-001)
3. **Setor responsável** (ex: Logística, Financeiro, Atendimento)
4. **Responsável pela execução** (cargo)
5. **Periodicidade** (diário, semanal, sob demanda, etc.)
6. **Versão** (padrão: v1.0)
7. **Data de vigência**

---

### Etapa 4 — Estruturação do conteúdo

Monte a estrutura do POP com base no outline ou nas informações fornecidas:

```
1. Objetivo
2. Escopo e Aplicabilidade
3. Materiais e Ferramentas Necessários
4. Passo a Passo (enumerado)
5. Pontos de Atenção / Alertas
6. Registro / Evidência (se aplicável)
7. Histórico de Revisões
```

Para cada seção, confirme o conteúdo em modo interactive antes de gerar.

---

### Etapa 5 — Geração do HTML

Gere o arquivo HTML único aplicando:
- CSS com variáveis de brand-config
- Sidebar de navegação com âncoras
- Passo a passo com números grandes e ícones
- Alertas com cor de destaque
- Checklist ao final (checkbox estático para impressão)
- Header fixo com logo e título
- Footer com `brand.document.footer`
- Meta tags (viewport, charset)
- CSS @media print para versão impressa

---

### Etapa 6 — Confirmação e salvamento

1. Exiba o nome do arquivo a ser salvo
2. Confirme localização: `outputs/{cliente}/pops/`
3. Salve o arquivo

---

## Output

```
outputs/
└── {nome_cliente}/
    └── pops/
        └── POP-{codigo}-{titulo-kebab}.html
```

---

## Pós-condições

- [ ] Arquivo HTML gerado e salvo
- [ ] brand-config aplicado (cores, fontes, logo, rodapé)
- [ ] Estrutura completa (objetivo → histórico)
- [ ] Responsivo e funcional em mobile

---

## Critério de Aceitação

O arquivo HTML deve abrir corretamente no browser sem dependências externas e exibir corretamente a identidade visual do cliente.
