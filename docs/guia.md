# A guia dos mods

[English](guide.en.md) · [Voltar ao começo](../README.md)

Vale para a atualização 26, a última que os testadores têm.

- [Onde os mods ficam](#onde-os-mods-ficam)
- [O que vai num mod](#o-que-vai-num-mod)
- [Blocos e itens](#blocos-e-itens-thingstxt)
- [Receitas](#receitas-recipestxt)
- [Scripts](#scripts)
- [Pacotes de textura](#pacotes-de-textura)
- [Jogando junto](#jogando-junto)
- [O que um mod alcança](#o-que-um-mod-alcança)
- [Quando dá errado](#quando-dá-errado)

## Onde os mods ficam

Cada mundo tem os seus. Copiar o mundo copia os mods; apagar o mundo apaga os mods
dele.

- **Celular:** na lista de mundos, **Mods** → **Adicionar .zip**. O .zip pode ter
  os arquivos direto ou uma pasta com eles.
- **PC:** os mundos ficam na pasta `worlds/` dos dados do jogo (no Windows,
  `%APPDATA%\PavioGames\Wardlight\worlds`). O mundo `nome.hpw` usa a pasta
  `nome.hpw.mods/`: cada mod é uma pasta dentro dela.

## O que vai num mod

| Arquivo | O que é |
|---|---|
| `pack.txt` | nome, autor, versão, descrição e, se quiser, a licença |
| `things.txt` | blocos e itens novos |
| `recipes.txt` | receitas novas, e receitas do jogo tiradas |
| `textures/` | imagens PNG 16×16 dos blocos novos |
| `sounds/` | sons Ogg que trocam ou somam aos do jogo (`sounds/sfx/break.ogg`...) |
| `init.lua` | script em Lua |
| `*.wasm` | script compilado para WebAssembly, de qualquer linguagem |

Só use o que precisar: um mod pode ter um arquivo só.

## Blocos e itens (`things.txt`)

```
[block pedra_brilhante]
name = Glowing stone
name.pt = Pedra brilhante
color = #E0C860
accent = #8A6A20
texture = textures/pedra_brilhante.png
light = 1
tool = pick
tool_blows = 2

[item queijo]
name = Cheese
name.pt = Queijo
kind = food
food = 3
color = #F0D040
```

O nome entre colchetes é o que as receitas e os scripts usam: minúsculas, sem
espaço nem acento.

| Chave | Vale para | O que faz |
|---|---|---|
| `name`, `name.pt` | os dois | o nome em inglês e em português |
| `color`, `accent` | os dois | as cores, usadas também quando não há imagem |
| `texture` | bloco | a imagem; ou `texture.top`, `texture.side`, `texture.bottom` |
| `light` | bloco | `1`: ilumina como lâmpada |
| `transparent` | bloco | `1`: dá para ver através |
| `solid` | bloco | `0`: dá para atravessar |
| `blows` | bloco | golpes sem ferramenta; `0`: não quebra na mão |
| `tool`, `tool_blows` | bloco | a ferramenta certa e quantos golpes com ela |
| `drops` | bloco | o que dá ao quebrar, por exemplo `stone 2` |
| `kind` | item | `material`, `tool`, `food` ou `clothing` |
| `food` | item | quanto enche, de 0 a 10 |

As coisas do jogo também têm nome em minúsculas: `planks`, `stone`, `wood`, `stick`,
`flint`, `knife`, `raw_meat`, `berries`, `campfire`...

**Conte com umas 6 coisas novas por mundo,** somando todos os mods: é o espaço que
sobra no inventário.

## Receitas (`recipes.txt`)

```
stone 2, lamp 1 -> pedra_brilhante 2 | tool pick
berries 3 -> queijo 1 | near campfire
remove planks
```

Até duas entradas e uma saída. Se quiser, `tool` pede uma ferramenta e `near` pede
uma bancada por perto (`kiln`, `stove` ou `campfire`). `remove` tira as receitas do
jogo que fazem aquela coisa.

## Scripts

Lua e WebAssembly enxergam o mesmo jogo. Para começar, use Lua.

**Eventos:** o jogo chama estas funções, se você as escrever.

| Evento | Quando |
|---|---|
| `on_start()` | o mundo abriu |
| `on_tick(dt)` | o tempo todo; `dt` são os segundos desde a última vez |
| `on_break(x, y, z, coisa)` | o jogador quebrou um bloco |
| `on_place(x, y, z, coisa)` | o jogador pôs um bloco |
| `on_cut(x, y, z, coisa)` | o jogador cortou um bloco com a serra |
| `on_eat(coisa)` | o jogador comeu |
| `on_craft(coisa, quantas)` | o jogador fabricou |

**Chamadas:** em Lua, `blocks.nome(...)`.

| Chamada | O que faz |
|---|---|
| `get_block(x, y, z)`, `set_block(x, y, z, coisa)` | ler e trocar um bloco |
| `get_form(x, y, z)`, `set_form(x, y, z, forma)` | ler e trocar a forma dele (veja abaixo) |
| `player()`, `teleport(x, y, z)` | onde o jogador está, e mudar |
| `count(coisa)`, `give(coisa, n)`, `take(coisa, n)` | o inventário |
| `health([v])`, `food([v])`, `warmth([v])` | vida, fome e calor, de 0 a 10; com `v`, muda |
| `time([v])`, `day()` | a hora (0 a 1; 0,5 é meio-dia) e os dias passados |
| `say(texto)` | uma mensagem na tela |
| `set(ajuste, valor)` | `hunger`, `cold`, `walk` ou `jump`; 1 é o normal |
| `replace(sistema)` | desliga a `hunger` ou o `cold` do jogo, para o seu script cuidar |

**A forma** é um número: a forma, mais 8 × a direção, mais 32 se estiver de
ponta-cabeça. Formas: 0 cubo, 1 meio, 2 rampa, 3 degrau, 4 e 5 cantos de rampa, 6 e
7 cantos de degrau. Direções: 0 é +z, 1 é +x, 2 é −z, 3 é −x.

**Em WebAssembly,** as coisas são números (`thing_id("stone")`), os textos vão como
ponteiro e tamanho, e cada chamada é um import do módulo `blocks`. Um exemplo em C,
com o comando para compilar: [`script.c`](../mods/exemplo-wasm/src/script.c).

## Pacotes de textura

Um pacote só muda a cara dos blocos. Um mundo pode ter vários, e cada jogador
escolhe o seu.

1. Copie `texturas/modelo/` (vazio) ou `texturas/base/` (com as imagens do jogo).
2. No `pack.txt`, ponha o nome, o autor, a versão e o tamanho: `resolution = 16`,
   `32`, `64` ou `128`.
3. Ponha as imagens: PNG quadrado, desse tamanho, com um nome de
   [`nomes.txt`](../nomes.txt) (`stone.png`, `grass_top.png`...). O que faltar fica
   como no jogo. Um bloco de mod usa o nome dele, ou com `_top`, `_side`, `_bottom`.
4. Compacte em .zip e, no menu do mundo, **Texturas** → **Adicionar .zip**. No PC, a
   pasta vai em `nome.hpw.textures/`, ao lado do mundo.

Cada aparelho mostra o pacote até onde a qualidade gráfica deixa: Leve até 16, Médio
até 32, Bonito o tamanho do pacote. Um pacote de 128 abre num celular simples, só
menos nítido.

## Jogando junto

O mod roda só no aparelho ou servidor de quem hospeda. Quem entra não baixa arquivo
nem código: recebe só o que precisa para mostrar as coisas do mod (nomes, cores,
imagens pequenas, sons). Com os pacotes de textura é igual: quem entra escolhe um da
lista de quem hospeda, e quem hospeda pode travar todos num só.

## O que um mod alcança

Dentro do jogo, muita coisa. Fora dele, nada: sem arquivos, sem internet, sem
programas. Vale para todo mod, igual, e é o que deixa seguro experimentar.

- **Lua** tem as bibliotecas `table`, `string`, `math`, `utf8` e `coroutine`.
- **Um script que demora demais** para, e só aquele mod para com ele.
- **Não há shaders.**
- **Faça um pouco por vez:** um script que troca muitos blocos de uma vez pesa num
  celular simples. Divida o trabalho em vários `on_tick`.

## Quando dá errado

- **Antes de pôr no jogo** (com Python instalado):
  `python3 tools/check.py mods/meu-mod` ou `python3 tools/check.py texturas/meu-pacote`.
  Ele confere o `pack.txt` e as imagens.
- **No jogo:** o erro aparece na tela com o nome do mod, e o motivo vai para o
  relatório da partida, nas linhas `blocks: [nome do mod]`.
- **A coisa aparece só como uma cor:** a imagem não é um PNG 16×16, ou o caminho no
  `things.txt` está diferente do arquivo.
- **Não achou a resposta?** [Abra uma issue](https://github.com/PavioGames/wardlight-mods/issues).
