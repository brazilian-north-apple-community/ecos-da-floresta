# Ambiente — assets e animações

Entrega de 24 imagens PNG e respectivos metadados Xcode, extraídos do projeto BNAC poc e preservados sem alterações. O mapa da fase 1 será criado e entregue posteriormente.

## Catálogo

| Asset | Dimensões em pixels | Conteúdo e uso observado na POC |
|---|---|---|
| EcosGround | 576 × 384 | Atlas de terreno; o código utiliza um recorte de grama de 64 × 64 |
| EcosTree | 1536 × 256 | Folha recortada em 8 colunas de 192 × 256; o fallback usa somente a primeira |
| EcosBush | 1024 × 128 | Folha recortada em 8 colunas de 128 × 128; o fallback usa somente a primeira |
| EcosSheep | 768 × 128 | Fauna disponível no catálogo; recorte e animação não definidos em ForestScene |
| Trees1 … Trees8 | 192 × 256 cada | Oito imagens individuais usadas como frames da árvore animada |
| Particle FX55 … Particle FX66 | 192 × 192 cada | Doze imagens numeradas de efeitos, disponíveis sem reprodução definida em ForestScene |

Os arquivos estão em `EcosDaFloresta/Assets.xcassets/<nome>.imageset/`. Preservar os nomes e os arquivos Contents.json para os devs poderem carregar as texturas pelo catálogo.

## Árvore animada

- Ordem: Trees1 → Trees2 → Trees3 → Trees4 → Trees5 → Trees6 → Trees7 → Trees8 → Trees1.
- Duração por frame: **150 ms**, conforme o código da POC; ciclo completo de **1,20 s**, em loop contínuo.
- São arquivos separados; cada imagem inteira é um frame de 192 × 256 px.
- Usar filtragem `.nearest` e manter o mesmo tamanho, proporção e ponto de apoio entre os frames.
- Na demo, o código reconhece nós chamados `arvore_Trees`, inclusive descendentes, aplica a animação e ajusta a profundidade pela base da árvore. O arquivo .sks sozinho não executa esse comportamento.

## Efeitos e outras folhas

Particle FX55–66 é um conjunto numerado de imagens; o código da POC não define se devem ser usadas como uma única animação, quais os tempos ou se há loop. Esses parâmetros precisam ser definidos na entrega de código correspondente. Não reutilizar automaticamente o tempo das árvores nesses efeitos.

EcosTree e EcosBush são recortados como folhas, mas o fallback da POC exibe somente a primeira coluna de cada um. Não há reprodução de animação dessas folhas nesse código. EcosSheep está incluído como recurso disponível de fauna, sem animação especificada nesta entrega.

## Demo de referência — não é o mapa da fase 1

O arquivo [MapaFloresta.sks](reference/demo/MapaFloresta.sks) foi mantido exclusivamente como **demo para testes iniciais**. Ele fica na documentação, fora dos recursos do app, e não deve ser adotado como layout da fase 1.

O arquivo contém três nós de árvore chamados `arvore_Trees` e referência à textura Trees1. Na POC, o chão é montado separadamente em código; esse .sks não representa um cenário completo. O mapa definitivo da fase 1 será entregue separadamente pelo responsável pela criação do cenário.

Para consultar a demo, abrir o arquivo no editor SpriteKit do Xcode. Não adicioná-lo ao target de produção como mapa da fase 1.

## Recorte de terreno usado nos testes

O código da POC utiliza o seguinte retângulo normalizado no atlas EcosGround: X = 64/576, Y = 256/384, largura = 64/576, altura = 64/384, com divisão em ponto flutuante e coordenadas de textura SpriteKit. O recorte mede 64 × 64 px e é exibido como tiles de 64 × 64 pontos, com filtragem `.nearest`.

A demo de código repete esse tile em 19 colunas e 15 linhas, de -9 a 9 e de -7 a 7, com Z = -1000. Os lagos de fallback são blocos coloridos gerados em código, sem imagem própria. Esses valores descrevem os testes iniciais e não especificam o mapa da fase 1.

## Integração e arquitetura

Esta branch entrega imagens, metadados e documentação. O catálogo deve ser registrado nos recursos do target na integração, juntamente com o catálogo do Bento. O Contents.json da raiz é idêntico ao da entrega do personagem, permitindo reunir os imagesets no mesmo catálogo.

A reprodução deve ser implementada com SpriteKit e componentes/sistemas GameplayKit conforme AGENTS.md. Não é necessário transportar a ForestScene inteira da POC. Nenhum código de animação ou alteração de GameScene faz parte desta entrega.

## Origem e validação

Os assets foram extraídos do catálogo da BNAC poc; a POC contém um pacote de referência Tiny Swords (Free Pack). Não foi localizado um arquivo de licença nesse pacote local; a origem e os termos específicos dos assets de terceiros ainda precisam ser registrados antes da distribuição. Esta documentação não atribui uma licença nova às imagens.

Foram verificadas a igualdade byte a byte das 24 imagens e da demo em relação à origem, as dimensões PNG, as referências dos JSONs e a estrutura do arquivo .sks. Não houve alteração visual ou redimensionamento. Build e teste no app de destino dependem da futura integração dos recursos e do código.
