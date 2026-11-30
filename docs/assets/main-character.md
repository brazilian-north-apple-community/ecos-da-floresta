# Bento — personagem principal

Spritesheets PNG extraídos do projeto BNAC poc, preservados sem redimensionamento. Os tempos abaixo são os usados atualmente em `ForestScene.swift` na POC.

## Arquivos e animações

| Asset no catálogo Xcode | Estado | Dimensões da folha | Grade | Dimensões de cada frame | Tempo por frame | Duração do ciclo | Loop |
|---|---|---|---|---|---|---|---|
| BentoIdleAnimated | Idle | 2172 × 724 px | 4 colunas × 1 linha | 543 × 724 px | 300 ms | 1,20 s | Contínuo |
| BentoWalk | Caminhada | 2172 × 724 px | 4 colunas × 1 linha | 543 × 724 px | 160 ms | 0,64 s | Contínuo |
| BentoMeditation | Meditação | 2172 × 724 px | 4 colunas × 1 linha | 543 × 724 px | 300 ms | 1,20 s | Contínuo |

Os arquivos estão em `EcosDaFloresta/Assets.xcassets/<nome>.imageset/`, junto aos respectivos `Contents.json`.

## Reprodução e proporções

- Ler da esquerda para a direita, repetindo a sequência 1 → 2 → 3 → 4 → 1, sem espaçamento entre células.
- Recortar a largura em quatro partes iguais; manter a altura completa. Em coordenadas normalizadas, cada frame tem largura 0,25 e altura 1; as origens X são 0, 0,25, 0,50 e 0,75, com Y = 0.
- Aplicar filtragem `.nearest` na folha e nas texturas recortadas, evitando interpolação que suavize os pixels.
- Preservar a proporção 543:724 (3:4) de cada frame. As dimensões reais não são 128 × 128 px; não comprimir para uma célula quadrada.
- Manter enquadramento e ponto de apoio entre frames. A POC usa tamanho de 69 × 92 pontos e `anchorPoint` de (0,5; 0,525), valores de referência para integração.
- Para olhar à esquerda, a POC espelha horizontalmente o mesmo sprite. Não há folhas separadas por direção nesta entrega.
- Nas transições de estado, substituir a animação anterior para evitar ações concorrentes.

## Integração no app

Esta entrega reúne somente os assets do personagem e esta documentação. O catálogo ainda deve ser adicionado aos recursos do target no Xcode durante a integração; o código de reprodução das animações será tratado em outra entrega. Adaptar a reprodução a entidades e componentes GameplayKit, conforme a arquitetura do repositório.

## Validação

As três folhas foram comparadas byte a byte com a origem; dimensões PNG e referências dos JSONs foram verificadas. A reprodução no app de destino ainda depende da integração. Não foi executado build para esta entrega de arquivos e documentação.
