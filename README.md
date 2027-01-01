# Mods do Wardlight

[English](README.en.md)

Aqui tem tudo para você criar coisas para o Wardlight: modelos prontos para
copiar, exemplos que funcionam, as texturas do jogo e uma guia. Dá para começar
sem saber programar.

> O Wardlight ainda não foi lançado. Hoje ele está com os testadores, e o que
> está aqui pode crescer a cada atualização.

## O mod é seu

**O mod que você faz é seu. O servidor que você abre é seu.** A PavioGames não é
dona deles, não pede direito nenhum sobre eles, não precisa aprová-los e não
pode proibi-los. Você escolhe a licença, o preço e onde publicar.

Por isso eles são também responsabilidade sua. A PavioGames não fez, não revisa
e não garante mods nem servidores de outras pessoas, e não responde pelo que
eles fazem, cobram ou mostram. Quem instala um mod ou entra num servidor faz isso
por escolha própria.

## Por onde começar

| Quero... | Vá para |
|---|---|
| fazer o meu primeiro mod | [Seu primeiro mod](#seu-primeiro-mod), logo abaixo |
| mudar a cara dos blocos | [Pacotes de textura](docs/guia.md#pacotes-de-textura) |
| ver um mod pronto | [`mods/exemplo/`](mods/exemplo/) |
| saber tudo que um mod pode usar | [a guia](docs/guia.md) |
| pedir ajuda a uma IA | mande a ela o link deste repositório; as regras dela estão em [`AGENTS.md`](AGENTS.md) |

**Mod ou pacote de textura?** O pacote só troca imagens. O mod acrescenta coisas:
blocos, comidas, receitas, sons e regras.

## Seu primeiro mod

Um bolinho de frutas que esquenta quem come. São três arquivos de texto.

1. **Baixe este repositório:** botão verde **Code** → **Download ZIP**.
2. **Copie a pasta** `mods/modelo/` e chame a cópia de `bolinho`. No `pack.txt`,
   ponha o nome do mod e o seu.
3. **No `things.txt`, a comida:**

   ```
   [item bolinho]
   name = Berry cake
   name.pt = Bolinho de frutas
   kind = food
   food = 3
   color = #A04060
   ```

4. **No `recipes.txt`, como se faz:** três frutinhas, perto de uma fogueira.

   ```
   berries 3 -> bolinho 1 | near campfire
   ```

5. **Crie um `init.lua`** com o que acontece ao comer:

   ```lua
   function on_eat(coisa)
       if coisa == "bolinho" then
           blocks.warmth(blocks.warmth() + 1)
           blocks.say("Quentinho!")
       end
   end
   ```

6. **Compacte a pasta em .zip** e ponha no jogo:
   - **Celular:** na lista de mundos, **Mods** → **Adicionar .zip**.
   - **PC:** solte a pasta (sem compactar) na pasta de mods do mundo. A guia diz
     [onde ela fica](docs/guia.md#onde-os-mods-ficam).

Pronto. Mude os números e veja o que acontece. Se algo der errado, o jogo mostra o
nome do mod e o erro na tela, e os outros mods continuam.

## Onde publicar

**Onde você quiser:** o seu site, o GitHub, a itch.io. O
[Nexus Mods](https://help.nexusmods.com/article/104-how-can-i-add-a-new-game-to-nexus-mods)
e o [CurseForge](https://docs.curseforge.com/docs/getting-started/setting-up-your-game)
aceitam jogos novos, mas o Wardlight ainda não tem página neles.

**Aqui não guardamos mods de outras pessoas.** Este repositório tem só os nossos
modelos, exemplos e a guia. Achou um erro neles ou ficou em dúvida?
[Abra uma issue](https://github.com/PavioGames/wardlight-mods/issues).

Duas dicas para quem publica:

- use só imagens, sons e textos seus, ou que você tem permissão para usar;
- diga que o mod é seu, e não oficial da PavioGames.

## Para quem instala

Um mod não lê nem apaga arquivos do aparelho, não acessa a internet e não roda
programas: o jogo foi feito para impedir isso. Mas ele pode mudar bastante o mundo
em que está. Antes de instalar, copie o mundo, e baixe de quem você confia.

## O que tem em cada pasta

| Pasta | O que tem |
|---|---|
| `mods/modelo/` | um mod vazio, para copiar |
| `mods/exemplo/` | um bloco, uma comida, receitas e um script em Lua |
| `mods/exemplo-wasm/` | um script em C, compilado para WebAssembly |
| `texturas/modelo/` | um pacote vazio, para copiar |
| `texturas/base/` | texturas do próprio jogo, já em forma de pacote |
| `texturas/terreno-natural/` | um pacote pronto, em 64×64 |
| `nomes.txt` | os nomes das texturas que um pacote pode trocar |
| `tools/check.py` | confere o seu mod ou pacote antes de pôr no jogo |

## Licenças do que está aqui

- **Modelos, exemplos, scripts e ferramentas: [MIT No Attribution](LICENSE).**
  Copie, mude, venda, sem dar crédito nem pedir nada.
- **Pacotes de textura em `texturas/`: [CC BY 4.0](LICENSE-ART.md).** Use à
  vontade, dizendo de quem são.
- Os pacotes de voz em *Releases* são para o jogo baixar e trazem as licenças deles
  dentro.

Nada disso alcança o que é só seu: o seu mod tem a licença que você escolher.
