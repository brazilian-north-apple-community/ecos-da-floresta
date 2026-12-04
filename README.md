# Ecos da Floresta

Ecos da Floresta is a SpriteKit game for iPhone and iPad built with an entity-component-system (ECS) architecture.

## Arquitetura

```
EcosDaFloresta/
├── ECS/
│   ├── EntityManager.swift     # guarda entidades e distribui componentes para os sistemas
│   ├── Components/             # dados + comportamento por entidade (GKComponent)
│   ├── Systems/                # processam componentes em lote (EntitySystem)
│   └── Entities/               # EntityFactory: composição das entidades do jogo
├── Content/                    # dados de conteúdo (ex.: posição dos sons)
├── Nodes/                      # visuais SpriteKit reutilizáveis (NodeFactory)
├── Support/                    # utilitários (conversão cena ↔ áudio, matemática)
└── GameScene.swift             # monta a cena e trata input
```

- A posição/rotação de toda entidade vem do `GKSKNodeComponent` — os outros componentes leem dele.
- Novo comportamento: crie um `GKComponent` e registre um `GKComponentSystem(componentClass:)` na lista de sistemas do `EntityManager`.
- Sistema customizado (ex.: áudio): conforme a `EntitySystem`.
