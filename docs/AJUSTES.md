# Ajustes do R36S PORT HUB (BETA)

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/menu.lua` | Menu com 6 opções na ordem pedida; "Configurações" substitui os itens soltos "Atualizar Catálogo" e "Música" |
| `src/ui/screens/settings.lua` | **Novo**: tela de Configurações (música, catálogo, runtimes) |
| `src/core/runtimes.lua` | **Novo**: gerenciador da atualização de runtimes e recuperação de atualização interrompida |
| `src/threads/runtimes_thread.lua` | **Novo**: download, validação por md5, backup, instalação e restauração |
| `src/ui/overlay.lua` | Painel de progresso, confirmação e resultado dos runtimes |
| `src/core/scan.lua` | Varredura ampliada: `.port`, `GAMEDIR=` dos scripts, capa do `port.json`, lista de todos os ports do cartão; pasta sozinha não identifica jogo |
| `src/core/manifest.lua` | ATUALIZAÇÃO quando a versão instalada é conhecida; lista de ports fora do catálogo; varredura com intervalo mínimo |
| `src/core/catalog.lua` | "Instalados" inclui os ports do cartão; campo `pm_name` |
| `src/core/covers.lua` | Capas por caminho absoluto (`port.json`); limpeza do cache de capas |
| `src/ui/screens/details.lua` | Página para ports que estão no cartão mas fora do catálogo |
| `src/main.lua` | Atualização do catálogo com resultado (novos/alterados/removidos); integração dos runtimes |
| `src/config.lua` | URLs dos runtimes, opção de URL dinâmica, pastas do PortMaster |
| `port/R36S PORT HUB.sh` | Informa ao app a pasta do PortMaster encontrada |
| `README.md`, `docs/CATALOGO.md` | Documentação das novidades |

## Gerenciador de arquivos

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/files.lua` | **Novo**: navegação pelo cartão SD, com as opções Extrair aqui e Instalar como port |
| `src/ui/screens/settings.lua` | 4º item, "Gerenciador de arquivos" (painéis compactados para caber na tela) |
| `src/threads/install_thread.lua` | Modo para arquivo local (sem download), modo "extrair aqui" (sem as regras de port) e exclusão do arquivo compactado só após sucesso |
| `src/core/installer.lua`, `src/ui/overlay.lua` | Opções do arquivo local e mensagens de extração |
| `src/main.lua` | Registro da nova tela |

## Autoria e exclusão de jogos

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/about.lua` | "Desenvolvido por LagdoLira" no topo da tela |
| `src/ui/screens/store.lua` | Em Meus Ports: botão X (Excluir jogo) e dica no rodapé |
| `src/core/uninstall.lua` | **Novo**: identifica com segurança os arquivos do jogo e monta o plano de exclusão |
| `src/threads/delete_thread.lua` | **Novo**: apaga os itens em segundo plano, revalidando cada um |
| `src/core/scan.lua` | Guarda as evidências de cada port (itens do port.json/.port, GAMEDIR), sem mudar o reconhecimento |
| `src/main.lua` | Confirmação, execução e atualização automática da lista |
| `src/ui/overlay.lua` | Aviso "Excluindo..." durante a remoção |

## Logo oficial

| Arquivo | Alteração |
|---|---|
| `src/assets/logo/logo_header.png`, `logo_menu.png`, `logo_about.png` | **Novos**: logo oficial sem o fundo branco, em tamanhos prontos para 640×480 |
| `src/ui/gfx.lua` | O logo em imagem substitui o nome em texto no cabeçalho de todas as telas e na função `G.logo` |
| `src/ui/screens/menu.lua`, `src/ui/screens/about.lua` | Posição do logo |
| `port/r36sporthub/logo.png`, `cover.png` | Logo em tamanho original e nova imagem do hub no EmulationStation |

## Áreas, categorias, brilho, START e BETA

| Arquivo | Alteração |
|---|---|
| `src/catalog/catalog.json` | Daytona USA Arcade e as entradas fictícias de exemplo removidos; catálogo embutido vazio |
| `src/core/categories.lua` | **Novo**: áreas (Ports de Jogos / Utilitários & Ferramentas), 19 categorias oficiais, apelidos e regra de área |
| `src/core/catalog.lua` | Cada port recebe área e categoria oficial; lista fixa de categorias (com contagem, mesmo vazias); filtro por área |
| `src/ui/icons.lua` | **Novo**: ícones retrô das 19 categorias e das 2 áreas |
| `src/ui/screens/sections.lua` | **Novo**: tela da Loja de Ports com as duas áreas |
| `src/ui/screens/store.lua` | Listagem por área (abas da área) e Meus Ports com abas por área; mensagens para listas vazias |
| `src/ui/screens/categories.lua` | Refeita: dois grupos, ícones, cores diferentes por área, rolagem |
| `src/core/brightness.lua` | **Novo**: brilho via brightnessctl (método do ArkOS/dArkOS), com reserva por sysfs, conferência do resultado e preferência salva |
| `src/ui/screens/settings.lua` | Item "Brilho da tela" com barra deslizante; START sem ação |
| `src/core/input.lua`, `src/main.lua` e as telas | START sem nenhuma ação (suporte mantido, reservado); atalho SELECT+START desativado; brilho reaplicado ao abrir |
| `src/config.lua`, `menu.lua`, `about.lua`, launcher, `gameinfo.xml`, `fetch.sh` | Versão BETA; "Loja Comunitária" removido |
| `tools/build.sh` | Pacote passa a se chamar `R36S-PORT-HUB-BETA.zip` |

## Pesquisa, favoritos, Central de Downloads, console e novidades

| Arquivo | Alteração |
|---|---|
| `src/core/categories.lua` | Testes de analógicos/botões/controles unificados em "Testes de controles", com 3 tipos; ids antigos continuam aceitos |
| `src/core/catalog.lua` | Campo `test_type`; ordenação por tipo; filtro de favoritos; campos de novidades (`added`, `updated_at`, `changelog`, `news`) |
| `src/core/favorites.lua` | **Novo**: favoritos persistentes (`favorites.json`) |
| `src/core/downloads.lua` | **Novo**: fila e histórico da Central de Downloads, em volta do instalador existente |
| `src/core/news.lua` | **Novo**: lista de novidades a partir dos dados reais do catálogo |
| `src/core/sysinfo.lua` | **Novo**: leitura das informações do console (somente leitura) |
| `src/ui/portrow.lua` | **Novo**: linha de port compartilhada (capa, estrela, tipo, selo INSTALADO/ATUALIZAR) |
| `src/ui/screens/search.lua`, `downloads.lua`, `news.lua`, `console.lua` | **Novas** telas |
| `src/ui/screens/sections.lua` | Atalhos Pesquisar, Favoritos, Novidades e Downloads |
| `src/ui/screens/store.lua` | Linha compartilhada, modo Favoritos e SELECT para favoritar |
| `src/ui/screens/details.lua` | Área, tipo de teste, estrela, SELECT e estado da fila no botão |
| `src/ui/screens/settings.lua` | Item "Informações do console" e lista com rolagem |
| `src/ui/overlay.lua` | Y = segundo plano; avisos rápidos para downloads em segundo plano |
| `src/main.lua` | Downloads passam pela fila; registro das telas novas |
| `src/ui/gfx.lua` | A fonte pixelada troca Á/Í, que ela não desenha bem, pela letra sem acento |
| `src/ui/icons.lua` | Ícones de pesquisa, novidades e download |

## Tela Sobre o Projeto

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/about.lua` | Novo texto de apresentação, logo do desenvolvedor no lugar do nome, botão "Canal do YouTube" (A), texto rolável e aviso de direitos autorais no final |
| `src/assets/logo/dev_logo.png` | **Novo**: logo Lag do Lira (só as margens vazias foram retiradas; proporção original mantida) |
| `src/lib/qrencode.lua` | **Novo**: gerador de QR Code em Lua puro (luaqrcode, licença BSD), usado para abrir o canal pelo celular |
| `port/r36sporthub/licenses/LICENSE.luaqrcode.md` | Licença da biblioteca de QR Code |

## Servidor FTP (Configurações > Servidor FTP)

| Arquivo | Alteração |
|---|---|
| `src/threads/ftp_thread.lua` | **Novo**: servidor FTP real em Lua (LuaSocket do LÖVE), numa thread do próprio app. Modo passivo (PASV/EPSV), login obrigatório, anônimo recusado, só rede local, raiz presa ao cartão SD (bloqueia `../` e links que saem dele), recebimento em arquivo temporário renomeado só no fim, confirmação no console para pastas importantes, nenhum comando do cliente é executado |
| `src/core/ftp.lua` | **Novo**: gerencia início/parada (manual), configuração em `ftp.json` (permissão 600, senha inicial aleatória), validação de porta/usuário/senha, porta em uso, teste de conexão real, atividade em tempo real, histórico `ftp_history.json` (sem credenciais) e avisos |
| `src/core/net.lua` | **Novo**: IP local/interface/Wi-Fi lidos de `ip`, do kernel (`/proc`) ou do LuaSocket, sem nunca usar 127.0.0.1 |
| `src/ui/screens/ftp.lua` | **Nova** tela: INICIAR, PARAR, TESTAR CONEXÃO, porta, usuário, senha (Y mostra/oculta), SALVAR CONFIGURAÇÕES, estado, IP, clientes, QR Code só com o endereço e aviso de segurança |
| `src/ui/screens/ftp_activity.lua` | **Nova**: abas ATIVIDADE FTP e HISTÓRICO FTP (cancelar transferência, limpar histórico com confirmação) |
| `src/ui/screens/ftp_help.lua` | **Nova**: COMO CONECTAR PELO CELULAR e PELO COMPUTADOR, com IP, porta e usuário reais |
| `src/ui/screens/textinput.lua` | **Novo**: teclado na tela reutilizável (texto e só números, senha oculta) |
| `src/ui/screens/settings.lua` | Item "Servidor FTP" com o estado atual |
| `src/main.lua` | Atualiza o FTP a cada quadro, mostra os pedidos de confirmação, pergunta antes de sair com o servidor ligado e o para ao fechar |
| `src/ui/gfx.lua` | Fonte pixelada também troca Ó, Ú e É pela letra sem acento |
| `src/dev/autotest.lua` | Comandos de teste `waitfile`, `touch`, `waitdialog` (só no pacote de desenvolvimento) |

## Ferramentas de manutenção e status do Wi-Fi

| Arquivo | Alteração |
|---|---|
| `src/core/tools.lua` | **Novo**: as 3 ferramentas integradas, que aparecem em Utilitários & Ferramentas → Todos e → Manutenção (selo INTEGRADO) |
| `src/ui/screens/sdanalyzer.lua` + `src/threads/sdscan_thread.lua` | **Novo**: Analisador do cartão SD (total/usado/livre, tamanho de cada pasta com navegação, 60 maiores arquivos). Só roda quando o usuário pede, em segundo plano, cancelável, somente leitura |
| `src/ui/screens/integrity.lua` + `src/threads/integrity_thread.lua` | **Novo**: Verificador de integridade (ÍNTEGRO / ATENÇÃO / ERRO) para ports do hub, PortMaster e cópia manual: script (vazio, #!, CRLF), pasta de dados (port.json/GAMEDIR/nome), pasta vazia, links quebrados, temporários, itens do port.json, itens instalados pelo hub, PortMaster e runtimes. Separa "confirmado" de "não foi possível confirmar". Somente leitura |
| `src/ui/screens/netdiag.lua` + `src/threads/nettest_thread.lua` | **Novo**: Diagnóstico de rede (Wi-Fi, nome da rede, IPv4, interface, gateway, DNS, sinal, teste de internet por IP e por nome, teste do GitHub por DNS/conexão/HTTPS). Estados CONECTADO, DESCONECTADO, SEM ACESSO À INTERNET, VERIFICANDO CONEXÃO, INFORMAÇÕES INDISPONÍVEIS |
| `src/core/net.lua` + `src/threads/net_thread.lua` | Leitura da rede em segundo plano (a cada 4 s) e funções de gateway, DNS, nome da rede (iwgetid/iw/nmcli/wpa_cli, o que existir) e sinal (/proc/net/wireless) |
| `src/ui/screens/menu.lua` | Rodapé da tela inicial: ícone + "CONECTADO / IP: x" ou "DESCONECTADO / IP: INDISPONÍVEL" |
| `src/ui/screens/store.lua`, `src/ui/portrow.lua` | Ferramentas integradas na lista (A abre a ferramenta) |
| `src/ui/screens/sections.lua`, `src/ui/screens/categories.lua` | Contagem das ferramentas integradas na área e na categoria Manutenção |
| `src/ui/screens/ftp.lua`, `ftp_help.lua` | Usam a leitura de rede em segundo plano |
| `src/main.lua` | Inicia/para a leitura de rede; registra as telas novas |

## Cadastro TEMPORÁRIO: Daytona USA (Arcade) — somente para teste

| Arquivo | Alteração |
|---|---|
| `src/catalog/catalog.json` | Cadastro temporário do Daytona USA (lista `games`, dados exatamente como enviados). **Para remover:** apague o item da lista `games` (deixe `"games": []`) |
| `src/core/catalog.lua` | Aceita `rip_url` como link de download (além de `download_url`) e lê os campos opcionais `platform`, `source` e `file_type` |
| `src/ui/screens/details.lua` | Mostra Plataforma, Origem e Formato do arquivo no topo da descrição, quando o catálogo informa |

## Central de Downloads em segundo plano (START)

| Arquivo | Alteração |
|---|---|
| `src/main.lua` | START agora abre a Central de Downloads (`App.open_downloads`): não duplica a tela, manda a janela de progresso para segundo plano sem interromper e respeita diálogos/confirmações abertos. Ao sair com downloads ativos ou na fila, pergunta antes |
| `src/core/downloads.lua` | Etapas Download/Extração/Instalação com estado e % reais, tipo de operação, tempo e velocidade média; histórico salvo com esses dados; arquivo local pula o download, "só extrair" pula a instalação |
| `src/ui/screens/downloads.lua` | Nova apresentação: capa/ícone, tipo, estado com %, barra, números reais, etapas, selo INSTALADO; A = progresso/tirar da fila; X = limpar histórico com confirmação |
| `src/ui/screens/menu.lua` | Opção "Downloads em segundo plano" abaixo de Meus Ports (7 itens) |
| `src/ui/screens/sections.lua` | Atalho Downloads usa a mesma central |
| `src/ui/overlay.lua` | Aviso do segundo plano indica o START |

## Ícones das categorias (imagens)

| Arquivo | Alteração |
|---|---|
| `src/assets/icons/*.png` | **Novos**: 19 ícones 64×64 (17 categorias + `games` e `tools` das áreas), brancos com fundo transparente |
| `src/ui/icons.lua` | Usa `assets/icons/<id>.png` quando existe, pintado com a cor da tela (área, selecionado, apagado); tamanhos grandes em escala inteira para a pixel art não distorcer. Sem a imagem, continua o desenho antigo (pesquisa, novidades, download e estrela seguem desenhados) |

## Daytona USA (teste final) e tela de detalhes

| Arquivo | Alteração |
|---|---|
| `src/catalog/catalog.json` | Daytona USA (ainda temporário): categoria `corrida`, descrição e `author` "@mpjsilvaa". Links de download e capa sem alteração |
| `src/ui/screens/details.lua` | Etiquetas de plataforma e INSTALADO; descrição organizada em DESCRIÇÃO e INFORMAÇÕES (Plataforma, Categoria, Port disponibilizado por, Espaço ocupado, Origem, Formato); "Espaço ocupado" = soma real dos arquivos instalados do port (script + pasta própria, sem runtimes nem outros jogos), recalculada ao abrir e após instalar/reinstalar; etiqueta de tamanho "?" não aparece mais |

## Print da tela (botão FN)

| Arquivo | Alteração |
|---|---|
| `src/core/input.lua` | Botão FN (`guide` no SDL) vira a ação de print (antes repetia o SELECT); F12 faz o mesmo no teclado. Botões sem função são anotados no log.txt |
| `src/main.lua` | Print em qualquer tela, até com janelas abertas: PNG em `<cartão>/print` (ex.: `/roms/print`), nome `print_AAAAMMDD_HHMMSS.png`, sem sobrescrever; o aviso rápido não aparece na imagem |

## Aviso inicial

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/disclaimer.lua` | Botão do aviso inicial: ícone do A + "PARA CONTINUAR", centralizados juntos (antes "CONTINUAR PARA A LOJA") |

## Versão 0.1 BETA, Atualização do sistema e catálogo limpo

| Arquivo | Alteração |
|---|---|
| `src/config.lua` | Versão **0.1 BETA** (`C.VERSION`) e número `C.VERSION_NUM = "0.1"` para comparar atualizações; `C.UPDATE_URL` (vazio até o link do GitHub ficar pronto) |
| `src/core/update.lua` + `src/threads/update_thread.lua` | **Novo**: verifica a última versão (Release do GitHub ou JSON), baixa com progresso real, confere tamanho/sha256, extrai, valida a estrutura e troca os arquivos com cópia de segurança e retorno automático em caso de falha. Dados do usuário não são tocados |
| `src/ui/screens/update.lua` | **Nova** tela: sem link / verificando / atualizado / nova versão (com novidades) / atualizando / instalada / erro |
| `src/ui/screens/settings.lua` | Item "Atualização do sistema" |
| `src/main.lua` | Atualização roda em segundo plano; downloads de ports esperam a atualização; sair durante a troca de arquivos é bloqueado |
| `src/catalog/catalog.json` | **Daytona USA removido**: catálogo embutido vazio, aguardando o link do catálogo no GitHub |
| `src/ui/screens/details.lua` | "Port disponibilizado por" não aparece mais |

## Apoio ao projeto (Pix) em Sobre o Projeto

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/about.lua` | START abre a janela "APOIE O PROJETO" com o QR Code Pix (gerado do código "copia e cola" informado, CRC conferido) e um texto pedindo apoio; atalho "START Apoiar" em destaque ao lado de "A Abrir canal"; B, A ou START fecham |
| `src/main.lua` | START usa a função própria da tela quando ela existe (só Sobre o Projeto); em todas as outras telas continua abrindo a Central de Downloads |

## Sistema de temas + Tema Xbox

| Arquivo | Alteração |
|---|---|
| `src/themes/default/theme.json` + `preview.png` | **Novo**: o tema original descrito em dados (cores idênticas às de antes) |
| `src/themes/xbox/theme.json` + `preview.png` | **Novo**: Tema Xbox (preto, cinza-escuro, verde #107C10/#52B043, botões A/B/X/Y nas cores do controle, cantos mais retos, fundo moderno sem scanlines) |
| `src/core/themes.lua` | **Novo**: lista temas inclusos e instalados (`user_themes/`), valida o theme.json, aplica sem reiniciar, salva em `theme.txt`, volta ao padrão se o tema salvo falhar; endereço do catálogo futuro |
| `src/ui/screens/themes.lua` | **Nova** tela Temas: lista com amostra de cores, pré-visualização (só a do item selecionado é carregada), descrição, "EM USO", A aplica; item BAIXAR NOVOS TEMAS informa que o catálogo ainda será configurado |
| `src/ui/theme.lua` | `T.apply_palette` troca as cores dentro das tabelas existentes (todas as telas mudam juntas); `T.style` |
| `src/ui/gfx.lua` | Cantos seguem `T.style.round`; fundo "retro" (padrão) ou "modern" (Xbox); scanlines opcionais |
| `src/ui/screens/settings.lua` | Item "Temas" (mostra o tema atual) |
| `src/main.lua` | Aplica o último tema ao abrir; registra a tela |
| `src/config.lua` | `C.THEMES_CATALOG_URL` (vazio) |
| `docs/TEMAS.md` | **Novo**: estrutura dos temas e formato do catálogo futuro |

## Logo própria do Tema Xbox

| Arquivo | Alteração |
|---|---|
| `src/themes/xbox/logo_header.png`, `logo_menu.png`, `logo_about.png` | **Novos**: logo verde do R36S PORT HUB (da imagem enviada; margens vazias retiradas, proporção mantida, mesmos tamanhos da logo original) |
| `src/ui/gfx.lua` | A logo vem do tema atual quando ele tem `logo_*.png`; senão, a original. Ao trocar de tema, as logos do tema anterior saem da memória |
| `src/core/themes.lua` | Detecta a logo do tema |
| `src/themes/xbox/preview.png` | Pré-visualização atualizada com a logo verde |

## Logos novas (Tema Padrão e Tema Xbox)

| Arquivo | Alteração |
|---|---|
| `src/assets/logo/logo_header.png`, `logo_menu.png`, `logo_about.png` | Substituídas pela nova logo rosa/ciano em escudo (Tema Padrão) |
| `src/themes/xbox/logo_header.png`, `logo_menu.png`, `logo_about.png` | Substituídas pela nova logo verde em escudo (Tema Xbox) |
| `src/themes/*/preview.png` | Pré-visualizações refeitas com as logos novas |

Margens vazias retiradas e proporção original mantida (1,48 : 1): 47×32 (cabeçalho), 110×74 (menu), 92×62 (Sobre).

## Indicador de bateria (rodapé da tela inicial)

| Arquivo | Alteração |
|---|---|
| `src/core/battery.lua` | **Novo**: lê `/sys/class/power_supply/` (bateria com `type` = Battery: `capacity` e `status`; carregador Mains/USB: `online`). Ignora baterias de periféricos (`scope` = Device). Sem `capacity` legível → indisponível (nunca inventa valor). Leitura de arquivos do kernel a cada 20 s, sem processos |
| `src/ui/screens/menu.lua` | Rodapé: Wi-Fi (sem mudança no funcionamento) + ícone de bateria e percentual no canto direito; 4 níveis (alta ≥75, média ≥40, baixa ≥15, crítica <15 piscando), raio quando carregando, "?" + INDISPONÍVEL sem leitura; cores do tema ativo |

## Ícone do direcional

| Arquivo | Alteração |
|---|---|
| `src/ui/gfx.lua` | O ícone "+" das dicas de botões virou um direcional (cruz com setas nas quatro pontas), na cor do tema. Só o desenho mudou; a navegação continua igual |

## Verificador do cartão SD (Manutenção)

| Arquivo | Alteração |
|---|---|
| `src/core/sdcard.lua` | **Novo**: lê o que o cartão informa em `/sys/block/mmcblkN/device/` (name, manfid, oemid, date, serial, type, hwrev, fwrev) e `/sys/block/mmcblkN/size`; traduz códigos de fabricantes conhecidos; gera pistas (fabricante zerado/desconhecido, data inconsistente, modelo genérico, série zerada). Somente leitura |
| `src/threads/sdspeed_thread.lua` | **Novo**: teste leve de velocidade: grava 64 MB na pasta temporária do hub (com fsync), lê de volta sem cache (leitura direta ou limpeza do cache; se nenhuma for possível, a leitura aparece como indisponível) e apaga o arquivo |
| `src/ui/screens/sdcheck.lua` | **Nova** tela: identificação, pistas e velocidade; L1/R1 trocam de cartão quando há dois |
| `src/core/tools.lua`, `src/main.lua` | Quarta ferramenta integrada em Manutenção |

Sem teste completo de gravação/leitura da capacidade (pesado para o R36S); a tela avisa que a capacidade informada não prova a capacidade real.

## Relógio

| Arquivo | Alteração |
|---|---|
| `src/ui/gfx.lua` | Cabeçalho de todas as telas mostra a hora (HH:MM) no canto direito; o texto de informação da tela fica à esquerda dela, com um separador |
| `src/ui/screens/menu.lua` | Tela inicial: dia da semana, data e hora no alto, à direita, acima do "Em destaque" |

A hora é a do sistema do console (fuso configurado no dArkOS), lida a cada quadro sem custo extra.

## Loja de Temas (EmulationStation)

| Arquivo | Alteração |
|---|---|
| `src/core/osdetect.lua` | **Novo**: identifica dArkOSRE, dArkOS, ArkOS, AmberELEC, ROCKNIX, KNULLI, JELOS e Batocera por evidências somadas, com versão e confiança; pasta de temas real; tema em uso no ES |
| `src/core/esthemes.lua` | **Novo**: catálogo (online > cache > cópia do app), filtros por sistema, registro de instalados, instalação em thread, desinstalação segura |
| `src/threads/estheme_thread.lua` | **Novo**: baixar, conferir ZIP, bloquear ZIP Slip/links, conferir espaço, extrair, validar theme.xml, backup, instalar |
| `src/ui/screens/esthemes.lua` | **Nova** tela: sistema/versão/confiança, filtros (Compatíveis, Populares, Recentes, Leves, Completos, Instalados), pré-visualização, VISUALIZAR, BAIXAR E INSTALAR, DESINSTALAR, escolha manual do sistema |
| `src/catalog/es_themes.json` + `catalogo-temas/temas.json` | **Novo**: catálogo com 41 temas verificados (galeria OGA, 640x480) |
| `src/core/tools.lua` | Loja de Temas como ferramenta integrada em "Ferramentas de sistema" |
| `src/config.lua` | `C.ES_THEMES_URL` |
| `src/main.lua` | Registro da tela; sair bloqueado durante a instalação de tema |
| `docs/LOJA_TEMAS.md` | **Novo**: detecção, formato do catálogo, fontes e regras de instalação |

## Loja de Ports: texto verde removido

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/sections.lua` | Removido o texto "+ N ferramentas integradas" do card Utilitários & Ferramentas (ficava por baixo do "A Entrar"); a contagem voltou à posição original, igual ao card de jogos |

## Loja de Temas: só sistemas com temas

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/esthemes.lua` | A escolha de sistema mostra só os sistemas que têm temas no catálogo (hoje dArkOSRE, dArkOS e ArkOS), com a contagem de compatíveis e experimentais de cada um. Quando o catálogo ganhar temas para outro sistema, ele volta a aparecer sozinho |

## Multilíngue (pt-BR, English, Русский) e nova abertura

| Arquivo | Alteração |
|---|---|
| `src/lib/i18n.lua` | **Novo**: idioma atual, `L()` (texto em português é a chave), `tr()` na hora de desenhar e índice reverso (troca o texto já montado de um idioma pelo atual, inclusive em MAIÚSCULAS). Nomes de botões nunca são traduzidos |
| `src/i18n/en.lua`, `src/i18n/ru.lua` | **Novos**: dicionários com todos os textos do app, incluindo o Aviso Importante completo |
| `src/core/prefs.lua` | **Novo**: `settings.txt` em `chave=valor` (`language`, `disclaimer_ok`, `music`) com gravação segura (temporário + renomear) |
| `src/core/music.lua` | Passa a usar `Prefs`, então não apaga as outras chaves de `settings.txt` |
| `src/ui/screens/splash.lua` | **Nova**: logo, nome, slogan, tag BETA e barra de carregamento real, que avança uma etapa por quadro |
| `src/ui/screens/language.lua` | **Nova**: SELECT LANGUAGE com bandeiras desenhadas. No primeiro acesso, as dicas aparecem no idioma destacado. Em Configurações, marca o idioma EM USO |
| `src/ui/screens/disclaimer.lua` | Traduzido. A confirmação fica gravada e o aviso só aparece uma vez. No primeiro acesso, B volta à escolha de idioma |
| `src/ui/screens/settings.lua` | Novo item **Idioma**, depois de Temas |
| `src/main.lua` | Idioma aplicado antes de carregar as telas. Nova sequência de abertura: splash → idioma → aviso → menu. `App.set_language` atualiza todas as telas abertas, os nomes de categorias e as ferramentas sem reiniciar. START (downloads) fica bloqueado na abertura |
| `src/ui/gfx.lua`, `src/ui/theme.lua` | `G.text`, `G.text_fit`, `G.wrap`, `G.tag` e as medidas de fonte traduzem antes de desenhar e medir. Fontes de reserva Inter com cirílico |
| `assets/fonts/Inter-*-Cyrillic.otf` | **Novas**: só o alfabeto cirílico, cerca de 41 KB cada (licença OFL em `licenses/LICENSE.Inter.txt`) |
| `src/lib/util.lua` | `U.upper` com cirílico. Unidades por idioma (Б/КБ/МБ/ГБ, с/мин/ч em russo). Novo `U.format_speed` |
| `src/threads/*` e chamadas | Cada tarefa recebe o idioma em `job.lang`, então as mensagens das threads saem no idioma certo |
| Todas as telas | Textos passaram para `L()`. Ajustes de layout para textos longos: rótulos do FTP, aviso do FTP, botão Apoiar em Sobre, teclas do teclado virtual, selo EM USO nos temas, motivo na Atividade FTP, teste de velocidade do cartão |
| `src/core/catalog.lua` | Campos opcionais `description_en/ru` e `short_en/ru` nos ports (`Catalog.text`) |
| `src/catalog/es_themes.json`, `catalogo-temas/temas.json` | Descrições em inglês e russo dos 41 temas |
| `docs/IDIOMAS.md` | **Novo**: como funciona, onde fica salvo e como corrigir uma tradução |

## Configurações reformuladas

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/settings.lua` | **Refeita** como central de categorias: 9 cartões em 3 × 3, com ícone, nome, descrição curta, estado atual e indicador de acesso. Só mostra estados que já estão em memória |
| `src/ui/screens/settings_cat.lua` | **Nova**: tela de cada categoria com interruptores, sliders, escolhas, ações e informações. Explicação da opção selecionada no rodapé e rolagem |
| `src/ui/settings_defs.lua` | **Novo**: definição das 9 categorias. Todas as opções executam ações reais |
| `src/ui/icons.lua` | 9 ícones novos desenhados em código (paleta, alto-falante, Wi-Fi, bateria, controle, download, disquete, sino, chip) |
| `src/core/sfx.lua` | **Novo**: efeitos sonoros gerados em código (navegar, confirmar, voltar, notificação), com liga/desliga e volume |
| `src/core/backup.lua` | **Novo**: backup e restauração por grupos (preferências, favoritos, FTP, históricos) na pasta `backup/` dos dados do app |
| `src/core/music.lua` | Volume da música ajustável e salvo (`music_vol`) |
| `src/core/battery.lua` | `B.details()`: tensão, saúde, temperatura e carregador, só quando o sistema informa |
| `src/core/sysinfo.lua` | `I.temperature()`: temperatura do processador (`/sys/class/thermal`), só se existir |
| `src/main.lua` | Notificações filtradas pelas escolhas do usuário (`App.toast`). Som nas ações e nas notificações. Animações (`App.pulse`, `App.animations`). Modo econômico em 20 FPS. `App.apply_restored` aplica um backup restaurado sem reiniciar |
| `src/ui/overlay.lua`, `details.lua`, `about.lua`, `menu.lua` | Pulsos e troca automática do destaque respeitam Animações e Modo econômico |
| `src/config.lua` | `C.ECO_FPS = 20` |
| `src/i18n/en.lua`, `src/i18n/ru.lua` | Textos das novas telas |

## Correção: música do menu na abertura

| Arquivo | Alteração |
|---|---|
| `src/core/music.lua` | A splash pedia a faixa principal antes de o áudio ser iniciado. O pedido ficava marcado como atendido, e a música só começava ao entrar numa tela com outra faixa (ex.: Configurações). Agora, se a faixa pedida ainda não foi aberta, ela é iniciada quando o áudio fica pronto |

## R36S Analog Tester integrado

| Arquivo | Alteração |
|---|---|
| `port/r36sporthub/tools/` | **Novo**: R36S Analog Tester 1.2 (LagdoLira), arquivos originais sem alteração, com o LEIA-ME |
| `port/R36S PORT HUB.sh` | O launcher passou a rodar em laço. Se o app pedir uma ferramenta (`conf/.run_tool`), ela roda com o app fechado e, depois, o app abre de novo com `PORTHUB_RETURN` |
| `src/main.lua` | `App.launch_tool`: confere downloads e FTP antes e grava o pedido para o launcher. Na volta, o app reabre direto na tela do teste (Configurações → Controles ou Loja) |
| `src/ui/screens/tester.lua` | **Nova**: o que o teste faz, como sair, botão ABRIR TESTE e o último relatório (com rolagem, nomes e estados traduzidos) |
| `src/core/tools.lua` | O tester aparece como ferramenta integrada em Utilitários & Ferramentas → Testes de controles |
| `src/ui/settings_defs.lua` | Controles: Testar analógicos e botões, Último relatório, Todos os testes, Mapa dos botões |
| `src/ui/screens/settings.lua`, `store.lua` | Volta para a categoria certa depois do teste |
| `tools/build.sh` | Script do teste com permissão de execução no pacote |

## Velocidade da internet

| Arquivo | Alteração |
|---|---|
| `src/threads/speedtest_thread.lua` | **Novo**: latência (TCP, mediana de 5), download (`/__down`) e upload (`/__up`) no `speed.cloudflare.com`, medidos pelo `curl`, com limite de 12 s por etapa |
| `src/ui/screens/netdiag.lua` | Nova seção VELOCIDADE DA INTERNET, preenchida etapa por etapa. **X** testa a velocidade. Mostra o último teste salvo (`speed_last` em `settings.txt`). Textos que faltavam traduzir agora usam `L()` |
| `src/ui/settings_defs.lua` | Rede e conectividade ganhou **Velocidade da internet**, com o último resultado. Ao abrir, roda o diagnóstico e o teste de velocidade |
| `src/core/tools.lua` | Descrição do Diagnóstico de rede atualizada |

## Analisador de Console

| Arquivo | Alteração |
|---|---|
| `src/threads/consoleid_thread.lua` | **Novo**: coleta somente leitura em 7 etapas: sistema, CPU, RAM, Device Tree (model, compatible, painel com sha1 da panel-init-sequence, display-timings, GPU), tela (DRM), bateria e armazenamento. Não lê números de série nem MAC |
| `src/core/consoleid.lua` | **Novo**: compara com a base, calcula diferenças em relação à referência do R36S (ROCKNIX: RK3326, 4× Cortex-A35, 1 GB, 640x480, sem eMMC), dá a classificação e a confiança, guarda o último resultado e exporta o TXT |
| `src/data/console_signatures.json` | **Novo**: 135 placas e 38 assinaturas de painel, com fonte e commit de cada uma |
| `src/ui/screens/consoleid.lua` | **Nova**: tela inicial, etapas da análise, resultado (abas RESULTADO e INFORMAÇÕES COLETADAS) e exportação |
| `src/ui/settings_defs.lua`, `settings_cat.lua`, `icons.lua` | Opção nova com ícone próprio em Informações do console |
| `tools/mkconsoledb.py`, `fdtparse.py`, `fdt2.py`, `fdt3.py` | Geração da base a partir dos DTB publicados |

## Correção: painel não identificado no Analisador de Console

| Arquivo | Alteração |
|---|---|
| `src/threads/consoleid_thread.lua` | No aparelho, `/proc/device-tree` é um link para `/sys/firmware/devicetree/base`, e o `find` não entra num link usado como ponto de partida. Por isso a assinatura do painel não era lida. Agora o analisador lê primeiro `/sys/firmware/devicetree/base` e chama o `find` com `/` no fim do caminho |

## Gerenciador de Wi-Fi completo

| Arquivo | Alteração |
|---|---|
| `src/core/wifi.lua` | **Novo**: pedidos ao NetworkManager do sistema pelo `nmcli` (estado, pesquisa, redes salvas, conectar, reconectar, desconectar, esquecer, rádio). A senha vai pelo editor do `nmcli` na entrada padrão, nunca na linha de comando. Tenta `sudo -n` se o NetworkManager negar permissão |
| `src/threads/wifi_thread.lua` | **Novo**: roda cada pedido em segundo plano |
| `src/core/wifijob.lua` | **Novo**: inicia os pedidos e guarda o último estado para as outras telas |
| `src/ui/screens/wifi.lua` | **Nova**: Gerenciar Wi-Fi (interruptor, conexão atual, abas REDES DISPONÍVEIS e REDES SALVAS, conectar/desconectar/esquecer) |
| `src/ui/screens/wifi_connect.lua` | **Nova**: conectar a uma rede (senha com mostrar/ocultar, CONECTAR/CANCELAR, estados da conexão, nova tentativa após senha errada) |
| `src/ui/screens/textinput.lua` | Modo `full`: maiúsculas/minúsculas, números, todos os símbolos ASCII, espaço, apagar, OK e cancelar |
| `src/ui/settings_defs.lua` | Rede e conectividade: opção Gerenciar Wi-Fi e as linhas rede Wi-Fi, tipo de conexão, sinal, gateway e DNS (atualizadas a cada 6 s) |
| `src/main.lua` | Telas novas registradas |
| `src/i18n/en.lua`, `ru.lua` | Textos novos traduzidos |

## Correção: Wi-Fi "desconectado" e sinal 0% no Diagnóstico de rede

| Arquivo | Alteração |
|---|---|
| `src/core/net.lua` | `wifi_iface` ignorava a ordem das interfaces e pegava a `p2p0` (interface virtual Wi-Fi Direct do driver Realtek, sempre "down"). Agora prefere a interface em uso, depois a que está "up", e deixa a `p2p*` por último. `signal`: o driver 8188eu informa 0 e -256 dBm em `/proc/net/wireless`; valores inválidos são descartados e o sinal vem do `iw dev <if> link` ou do NetworkManager (`nmcli ... IN-USE,SIGNAL`) |
| `src/threads/nettest_thread.lua` | Passa a interface com IP para a escolha da interface Wi-Fi |

## Desligar e reiniciar o console (menu Sair)

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/menu.lua` | A janela "Sair" virou uma lista: Sair, Reiniciar lista, **Reiniciar console**, **Desligar console** e Voltar. Desligar/Reiniciar pedem confirmação (CANCELAR vem selecionado) |
| `src/ui/overlay.lua` | Diálogo em lista vertical (`list = true`): rótulo + descrição, navegação para cima/baixo |
| `src/main.lua` | `App.power_request`: fecha o app pelo mesmo caminho do "Sair" (avisa sobre downloads, FTP, atualização e instalação de tema) e só então grava o pedido em `conf/.power` |
| `port/R36S PORT HUB.sh` | Depois que o app fecha: `sync` e `systemctl poweroff`/`reboot` (com `sudo -n`, com alternativas). Apaga pedidos antigos ao abrir; com pedido de energia, não reinicia o EmulationStation |
| `src/i18n/en.lua`, `ru.lua` | Textos novos |

## Capa, logo e fundo na lista de Ports

| Arquivo | Alteração |
|---|---|
| `port/r36sporthub/cover.png` | **Nova** capa 640x480 (logo, sol retrô e grade neon) |
| `port/r36sporthub/fanart.png` | **Novo** fundo 1280x720 sem texto, para temas que usam fanart |
| `port/r36sporthub/gameinfo.xml` | image, thumbnail, marquee (logo.png) e fanart |
| `src/core/esgamelist.lua` | **Novo**: ao abrir, coloca a entrada do hub em `/roms/ports/gamelist.xml` (ou só completa as imagens que faltam). Não mexe em outros jogos nem troca imagens já definidas; faz `gamelist.xml.porthub.bak` na 1ª alteração; grava com arquivo temporário |
| `src/main.lua` | Chama o passo acima na abertura e avisa uma vez |
| `tools/mkart.py` | Gera `cover.png` e `fanart.png` a partir do logo |

## Aviso importante em toda abertura

| Arquivo | Alteração |
|---|---|
| `src/main.lua` | O Aviso importante volta a aparecer toda vez que o app abre (antes, depois de aceito uma vez, não aparecia mais). A escolha de idioma continua só no primeiro acesso. Voltar de uma ferramenta (Analog Tester) não repete o aviso. Os avisos rápidos da abertura (tema, capa na lista de Ports) esperam o aviso ser confirmado para não cobrir o botão |

## Capa sem "loja"

| Arquivo | Alteração |
|---|---|
| `port/r36sporthub/cover.png`, `fanart.png` | Capa regerada: "PORTS, FERRAMENTAS E MAIS PARA O R36S" e "Downloads • FTP • Wi-Fi • Temas • Diagnósticos" (sem "loja") |
| `port/r36sporthub/gameinfo.xml`, `src/core/esgamelist.lua` | Nova descrição: "Central de ports e ferramentas para o R36S…". Se a entrada no `gamelist.xml` ainda tiver a descrição antiga escrita pelo hub, ela é trocada; descrições feitas pelo usuário não são mexidas |
| `tools/mkart.py` | Textos novos |

## Sem aviso da capa na abertura

| Arquivo | Alteração |
|---|---|
| `src/main.lua` | Removido o aviso "Capa do R36S PORT HUB adicionada…". A entrada no `gamelist.xml` continua sendo feita em silêncio |

## Gerenciador de arquivos: recortar/colar, excluir e extrair com pergunta

| Arquivo | Alteração |
|---|---|
| `src/ui/screens/files.lua` | **X** (ou **A** num arquivo) abre as opções do item: Extrair aqui e Instalar como port (só em ZIP/RAR/7z), Recortar, Excluir e Cancelar. **Y** cola o item recortado na pasta aberta (mover; nunca sobrescreve; não move pasta para dentro dela mesma). Excluir pede confirmação (CANCELAR selecionado) e avisa quando é pasta principal do cartão. Itens protegidos: raízes dos cartões, a pasta e o script do hub, PortMaster, `gamelist.xml` e o arquivo em extração |
| `src/threads/fileop_thread.lua` | **Novo**: move (`mv -n`) e exclui (`rm -rf`) em segundo plano, confere o resultado e faz `sync` |
| `src/ui/overlay.lua` | Extrair aqui não apaga mais o compactado sozinho: ao terminar, pergunta EXCLUIR / MANTER (MANTER selecionado) |
| `src/i18n/en.lua`, `ru.lua` | Textos novos |

## Controle do LED

| Arquivo | Alteração |
|---|---|
| `src/core/led.lua` | **Novo**: lê `/sys/class/leds`, ignora LEDs de carga/bateria e saídas que não são LED, junta vermelho/verde/azul de mesma função como LED RGB, descobre brilho (max_brightness) e efeitos (triggers do kernel: timer, pattern, heartbeat). Aplica, salva em `led.json`, guarda o estado original e restaura. Usa `sudo -n` se o sistema negar a escrita |
| `src/ui/screens/led.lua` | **Nova**: estado real do LED, ligar/desligar, cor (RGB), brilho (PWM), efeito, aplicar ao ligar, restaurar padrão; tela de "sem controle" com o motivo |
| `port/r36sporthub/bin/led_boot.sh` | **Novo**: usado só pelo serviço opcional; valida nomes e valores e escreve apenas em `/sys/class/leds/<led>/` |
| `src/ui/settings_defs.lua`, `src/ui/icons.lua` | Opção "Controle do LED" (com ícone) em Aparência e personalização |
| `src/main.lua` | Tela registrada; reaplica a escolha salva ao abrir |
| `tools/build.sh` | Permissão de execução do `led_boot.sh` |
| `src/i18n/en.lua`, `ru.lua` | Textos novos |

## Otimizador e manutenção do microSD

| Arquivo | Alteração |
|---|---|
| `src/core/sdmaint.lua` | **Novo**: partições (`lsblk` ou `/proc/partitions`, `blkid` para desmontadas), montagens e opções (`/proc/mounts`, `/dev/root` pelo `/proc/cmdline`), uso (`df -Pk`), ferramentas (procura também em /sbin), suporte a descarte (`/sys/block/<cartão>/queue`) |
| `src/threads/sdmaint_thread.lua` | **Novo**: analisar (du/find), duplicados (tamanho → hash do 1º MB → hash completo), integridade (montagem ro, dmesg, dumpe2fs/tune2fs, flags exFAT), fsck só leitura de partição desmontada (confere de novo antes), fstrim, sync, limpeza da pasta tmp do hub. Progresso real e cancelamento |
| `src/ui/screens/sdmaint.lua` | **Nova**: cartão, partições e as 7 ferramentas |
| `src/ui/screens/sdmaint_run.lua` | **Nova**: execução com progresso, resultados, plano de verificação por partição e relatório TXT sem sobrescrever |
| `src/ui/settings_defs.lua`, `src/ui/icons.lua` | Opção nova (com ícone) em Informações do console |
| `src/main.lua` | Telas registradas |
| `src/i18n/en.lua`, `ru.lua` | Textos novos |

## Verificador de compatibilidade dos ports

| Arquivo | Alteração |
|---|---|
| `src/core/compat.lua` | **Novo**: identifica o console uma vez (modelo, SoC, arquitetura, sistema, kernel, glibc, RAM, tela, gráficos, PortMaster e runtimes), guarda a impressão digital do ambiente (`compat_env.txt`) para saber se mudou, lê os requisitos do port (`compat` ou `attr` do PortMaster) e classifica (compatível, experimental, incompatível, não verificado), com cache por port |
| `src/ui/screens/compat.lua` | **Nova**: painel compacto + "ver detalhes da compatibilidade" |
| `src/ui/screens/store.lua` | Etiqueta de compatibilidade no painel do port em foco |
| `src/ui/screens/details.lua` | Etiqueta sob a capa, resumo na caixa de texto e **Y** para os detalhes |
| `src/core/catalog.lua` | Mantém os campos `compat` e `attr` do catálogo |
| `src/ui/overlay.lua` | Refaz a análise depois de instalar um port ou atualizar runtimes |
| `src/main.lua` | Detecção na abertura; tela registrada |
| `docs/CATALOGO.md` | Campos de compatibilidade |
| `src/i18n/en.lua`, `ru.lua` | Textos novos |

## Versão 0.2 BETA e varredura do projeto

| Arquivo | Alteração |
|---|---|
| `src/config.lua` | Versão **0.2 BETA** (`C.VERSION_NUM = "0.2"`) |
| `README.md`, `tools/mkart.py`, `port/r36sporthub/cover.png` | Número da versão (a capa foi gerada de novo) |
| `src/threads/install_thread.lua` | `avail` (espaço livre na extração) passou a ser variável local; antes vazava como variável global |
| `src/threads/runtimes_thread.lua`, `src/core/runtimes.lua` | A atualização de runtimes passou a usar o idioma escolhido nas mensagens de andamento (antes sempre em português) |
| `src/ui/screens/about.lua` | O texto "Apoiar" não passa mais da borda do cartão do YouTube em idiomas com palavras longas (em russo, "Abrir canal" ficou "Открыть") |
| `src/i18n/en.lua`, `ru.lua` | Textos que faltavam; entradas repetidas removidas |

## Data e hora

| Arquivo | Alteração |
|---|---|
| `src/core/clock.lua` | **Novo**: hora do sistema nos formatos escolhidos (12/24 h, ordem da data). Lê a diferença para UTC do próprio sistema (`env -u TZ date +%z`) na abertura, depois de trocar o fuso e a cada 10 minutos, porque um programa aberto não percebe a troca de fuso |
| `src/core/datetime.lua` | **Novo**: estado (`timedatectl show`, `/etc/localtime`, RTC, serviço ativo, última sincronização do systemd-timesyncd) e alterações (`timedatectl set-timezone/set-ntp/set-time`; sem timedatectl: link de `/etc/localtime` e `date -s` + `hwclock -w`). Tenta sem sudo e, se negado, `sudo -n`. Fuso validado na base IANA; números de data conferidos |
| `src/threads/datetime_thread.lua`, `src/core/dtjob.lua` | **Novos**: consultas e alterações em segundo plano |
| `src/ui/screens/datetime.lua`, `tzpicker.lua`, `datetime_edit.lua` | **Novas**: tela principal, escolha do fuso (regiões + pesquisa) e ajuste manual |
| `src/ui/settings_defs.lua`, `src/ui/icons.lua` | Opção "Data e hora" (com ícone) em Informações do console; datas exibidas no formato escolhido |
| `src/ui/gfx.lua`, `src/ui/screens/menu.lua`, `consoleid.lua`, `netdiag.lua`, `ftp_activity.lua` | Relógio e datas no formato escolhido |
| `src/main.lua` | Telas registradas; relógio confere o fuso periodicamente |
| `src/i18n/en.lua`, `ru.lua` | Textos novos |

## R36 Control no hub (LED de verdade) e aviso na Data e hora

| Arquivo | Alteração |
|---|---|
| `src/core/r36ctl.lua` | **Novo**: mesmos ajustes e comandos do "R36 Control.sh" do dArkOSRE: perfil do LED de aviso da bateria (`batt_life_warning/*.py` → `/usr/local/bin/batt_life_warning.py` + `batt_led.service`), gama, caminho de áudio (`amixer` + `ogage`), volume ao ligar e o `/etc/r36_config.ini`. Valores conferidos; `sudo -n` |
| `src/threads/r36ctl_thread.lua`, `src/ui/screens/r36control.lua` | **Novos**: execução em segundo plano e a tela |
| `src/ui/settings_defs.lua` | "Ajustes do console (R36 Control)" em Informações do console; "Controle do LED" (Aparência) abre essa tela |
| `src/core/led.lua`, `src/ui/screens/led.lua`, `port/r36sporthub/bin/led_boot.sh` | **Removidos**: usavam `/sys/class/leds`, que não controla o LED do R36S no dArkOSRE (o LED é um GPIO do serviço `batt_led.service`). Na abertura, o hub apaga o serviço `r36sporthub-led` se a versão anterior o tiver criado |
| `src/ui/screens/datetime.lua` | Aviso: com a sincronização ligada, o console acerta a data e a hora sozinho ao ligar com internet |
| `src/main.lua`, `tools/build.sh`, `src/i18n/en.lua`, `ru.lua` | Tela registrada, limpeza do serviço antigo, textos |

## Gerenciador inteligente do PortMaster

- Nova opção **Configurações → Downloads e atualizações → Gerenciar PortMaster** (não há categoria "Sistema"; a grade já está cheia). Opções: Instalar, Atualizar, Verificar instalação, Reparar, Verificar runtimes e Histórico de operações.
- Descoberta pelas fontes oficiais do PortMaster-GUI (`version.json` da release mais recente, o mesmo que o PortMaster usa; API de releases para canal, pre-release e sha256). Só a versão **estável** é instalada; alfa/beta são apenas informadas.
- Fluxo seguro: download temporário → sha256/md5 + teste do ZIP + caminhos + compatibilidade → extração temporária → backup → gravação por rename → md5 de cada arquivo → limpeza. Falhou? O backup é restaurado e conferido.
- Ports, saves, `config/`, temas, `autoinstall/` e `libs/*.squashfs` preservados (conferido ao fim da atualização).
- Runtimes: usa o atualizador existente; o resultado dele aparece na tela.
- Integração com a Central de Downloads (mesma lista, etapas, velocidade e histórico).
- Recuperação na abertura de operação interrompida.
- Arquivos novos: `src/core/pmcore.lua`, `src/core/pmmanager.lua`, `src/threads/pm_thread.lua`, `src/ui/screens/pmmanager.lua`.

## Loja de Temas: reconhecimento, ativação e ThemeMaster

- A loja lê as pastas reais de temas do dArkOS/dArkOSRE (`/roms/themes` via `/etc/emulationstation/themes`, `~/.emulationstation/themes`) e identifica cada tema pelo marcador do hub, `.git/config`, registro do ThemeMaster ou nome da pasta com `theme.xml`.
- Novos estados: ATIVO, INSTALADO, INSTALAÇÃO INCOMPLETA, DISPONÍVEL, NÃO VERIFICADO; origem: do sistema, do usuário, R36S PORT HUB, ThemeMaster.
- "Instalados" mostra todos os temas do console. Tema existente não é baixado de novo; atualização/reinstalação na mesma pasta.
- Ativar: ThemeSet do `es_settings.cfg`, aplicado pelo launcher com o EmulationStation parado (backup + conferência).
- Remover: com confirmação; nunca temas do sistema, o ativo, links ou pastas sem `theme.xml`.
- Catálogo online consultado no máximo a cada 6 h; sem internet, a loja continua com o catálogo conhecido e avisa.
- ThemeMaster analisado e aproveitado (registros, pasta configurada, galeria e imagens locais); interface e binários dele não são usados.
- Arquivo novo: `src/core/esthemes_scan.lua`. Alterados: `src/core/esthemes.lua`, `src/ui/screens/esthemes.lua`, `src/threads/estheme_thread.lua`, `port/R36S PORT HUB.sh`.

## Correção: tela preta ao ativar tema

- Ao ativar um tema, o console ficava parado numa tela preta: o launcher do hub é filho do EmulationStation, e o `systemctl stop emulationstation` encerrava o próprio launcher antes de trocar o tema e iniciar o EmulationStation de novo.
- Agora a troca roda numa unidade separada do systemd (`systemd-run` + `port/r36sporthub/bin/es_theme_apply.sh`), que sempre inicia o EmulationStation no final, mesmo se a troca falhar. O dono e as permissões do `es_settings.cfg` são mantidos.

## Loja de Temas com as fontes do ThemeMaster e escolha do tamanho de tela

- A loja lê a galeria OGA e as coleções do GitHub (as mesmas fontes do ThemeMaster) e junta com o catálogo do hub, sem repetir temas. Atualiza sozinha (no máximo a cada 6 h), com cópia para usar sem internet.
- SELECT: abas Sistema e Tamanho da tela (480x320, 640x480, 854x480, 960x544, 720x720), com quantos temas funcionam e quantos não foram testados em cada uma.
- Cada tema mostra se funciona na tela escolhida; novo filtro Coleções.
- Arquivo novo: `src/core/esgallery.lua`. Alterados: `src/core/esthemes.lua`, `src/ui/screens/esthemes.lua`.

## Registro de erros

- Novo `src/core/errlog.lua`: erros fatais, erros de tarefas em segundo plano e falhas mostradas na tela viram arquivos em `r36sporthub/logs/`, sem senhas, mantendo os 30 mais recentes.
- O launcher guarda o final do `log.txt` quando o app fecha com código de erro.
- Configurações → Informações do console → Registro de erros (quantidade e atalho para a pasta).

## Versão 0.3 BETA, README para o GitHub e guia dos catálogos

- Versão **0.3 BETA** (`C.VERSION_NUM = "0.3"`); capa e fundo da lista de Ports gerados de novo.
- `README.md` novo, para a página do GitHub (ícones, selos, telas, funções, instalação, catálogos). O manual completo anterior foi para `docs/MANUAL.md`.
- `docs/images/`: capa e capturas do simulador usadas no README.
- `GUIA_GITHUB_CATALOGOS.txt`: como publicar no GitHub e ligar ao hub o catálogo de ports/utilitários, a Loja de Temas do EmulationStation, os temas do hub (download ainda não ativo) e a atualização do hub.

## Verificador do cartão SD: classe de velocidade e atalho; varredura

- O Verificador do cartão SD (Utilitários & Ferramentas → Manutenção) continua no projeto e agora também tem atalho em Configurações → Informações do console.
- Nova linha **Classe**: lida do registro SSR do cartão (`/sys/block/mmcblkN/device/ssr`, quando o kernel informa): Classe 2–10, U1/U3, V6–V90, A1/A2. Cartão sem classe declarada vira pista; depois do teste de velocidade, gravação abaixo do mínimo da classe declarada também.
- Varredura: lint de todo o código (sem erros novos), traduções completas (en/ru), 25 telas abertas nos 3 idiomas sem erro, FTP 31/31 e testes do Gerenciador do PortMaster.
- Traduções: confiança da detecção do sistema e tipo do tema (leve/completo) agora traduzidos na Loja de Temas; texto do Verificador do cartão SD não passa mais da borda em russo.

## Desinstalar jogos, gerenciador de arquivos e R36 Control

- Meus Ports: "Excluir" virou **Desinstalar**. Além do registro do hub, port.json, .port e GAMEDIR, a pasta do jogo agora também é encontrada quando o script a cita de outra forma (`cd /roms/ports/...`, `gamedir=`, `PORTDIR=`) ou quando tem o mesmo nome do script. Sem pasta encontrada, só o script é removido (avisado na confirmação). A confirmação lista exatamente o que será apagado e como foi identificado; as proteções continuam (itens do sistema, pastas usadas por outro jogo, pastas montadas).
- Gerenciador de arquivos: **Colar nesta pasta** e **Colar dentro de <pasta>** no menu de opções (também com a pasta vazia, pelo item "voltar"); **Instalar como port** também para uma pasta já extraída com script `.sh` na raiz (copia para a pasta de ports, nunca sobrescreve, desfaz se falhar).
- Ajustes do console (R36 Control): só em Aparência e personalização (saiu de Informações do console).

## Transmissão e gravação da tela do hub

- Configurações → Rede e conectividade → **Transmissão e gravação** (`ui/screens/streamrec.lua`, `ui/screens/recordings.lua`).
- Captura só do canvas 640x480 do hub (`core/screencap.lua`); o canvas próprio só existe enquanto algo é capturado. Indicadores AO VIVO/REC desenhados depois da captura (não entram no vídeo).
- Codificação por blocos 32x32, só os que mudaram, RGB + zlib (`lib/tilecodec.lua`, LuaJIT FFI).
- Transmissão: servidor HTTP próprio em thread (`threads/stream_thread.lua`, `core/stream.lua`), portas 8090–8099, código aleatório por sessão, só endereços privados, Host numérico, só GET, sem arquivos, até 3 visualizadores, cliente lento recebe quadro completo quando alcança. Página com CSP restrita, somente visualização, reconexão e aviso de encerramento.
- Gravação: `threads/rec_thread.lua`, `core/recorder.lua`, `core/recordings.lua`. MP4 via ffmpeg (libx264 ultrafast ou mpeg4, MP4 fragmentado: o arquivo continua legível se o console desligar). Sem ffmpeg: `.r36rec` + `tools/converter_gravacao.html` (copiada para a pasta das gravações). Pausa sem contar o tempo pausado; para sozinha com o cartão quase cheio; finaliza ao sair do app.
- A atualização do hub não toca em `gravacoes/` nem `logs/`.
- Testes (simulador): página e fluxo por cliente Python (11/11: código errado 404, POST 405, Host por nome 400, quadros completos, aviso de encerramento) e pelo Chromium (imagem idêntica à tela, aviso ao encerrar); MP4 de 5 s conferido com ffprobe; .r36rec conferido e convertido para WebM no Chromium; pausa; telas nos 3 idiomas; FTP 31/31; Gerenciador do PortMaster.
- Não testado no R36S: custo da leitura do canvas na GPU Mali, presença do ffmpeg no dArkOSRE e uso de CPU da gravação MP4.

## Gerenciador de atualizações (0.4 BETA)

- Versão **0.4 BETA**. Configurações → Downloads e atualizações → **Atualizações** (substitui "Atualização do sistema"): Atualização local, Atualização via rede, Versão atual, Histórico e Gerenciar backups.
- Pasta `r36sporthub/update/` (criada com `LEIA-ME.txt`). Formatos ZIP/7Z/RAR identificados pelos primeiros bytes; ferramentas testadas no console (7-Zip do hub, 7z/7zz/7za, unzip, unrar).
- Módulos: `core/updater/` (manager, folder, formats, rules, integrity, backup, history), `threads/updater_thread.lua` (probe, analyze, install, restore, download), telas `updmgr`, `upd_local`, `upd_pkg`, `upd_history`, `upd_backups`; `ui/screens/update.lua` virou a Atualização via rede e usa o mesmo instalador. `threads/update_thread.lua` (instalador antigo) removido.
- Manifesto `update_manifest.json` com SHA-256 por arquivo; pacote completo sem manifesto aceito com identificação parcial (versão lida do `game.love`).
- Backup por atualização (3 mais recentes), diário `backups/.journal` e recuperação no lançador (instalação interrompida ou versão nova que não abre). `.restart_app` reabre o hub.
- `tools/make_update.py` (manifesto completo no build, base da versão entregue e ZIP incremental); `docs/ENTREGAS.md` com a regra de entrega.
- Testes (simulador, 7-Zip x64 no lugar do 7zzs arm64): ZIP, ZIP com pasta, 7Z, RAR (leitura), pacote completo sem manifesto, caminho `../` e `conf/` recusados, link recusado, versão incompatível, arquivo corrompido, arquivo que não é pacote, SHA-256 errado (mesmo tamanho), falha simulada no meio da instalação (restaurado), instalação, restauração de backup, download pela rede com SHA-256, confirmação na abertura, aviso de recuperação e restauração pelo lançador (interrompida e versão que não abre; backup inválido ignorado).
- Não testado no R36S: o `7zzs` arm64 do hub executando a partir de `/tmp`, e o ciclo real do lançador com o runtime do PortMaster.

## Novidades de cada atualização

- Manifesto com `changes` (o que mudou) e `fixes` (o que foi corrigido), além de `description`.
- Antes de instalar: a análise do pacote mostra quantas mudanças e correções há; Y abre a lista. Depois de instalar, Y também.
- Na primeira abertura da versão nova (depois do aviso inicial) abre sozinha a tela **Novidades** (`ui/screens/upd_notes.lua`, com rolagem). Se a atualização foi instalada por uma versão do hub que ainda não guardava as notas, a versão nova as lê do manifesto do pacote na pasta `update`.
- O Histórico guarda as notas; Y mostra as novidades da atualização selecionada.
- `tools/make_update.py incremental` aceita `--mudanca`, `--correcao` e `--notas`.
- Testado no simulador: notas na análise, depois da instalação, na primeira abertura (com e sem o arquivo de notas) e traduções.

## Tamanho do texto e conferência do modo econômico (0.4.1 BETA)

- **Configurações → Aparência e personalização → Tamanho do texto**: Pequeno, Padrão, Grande e Muito grande (esquerda/direita; A avança e volta ao começo). Vale na hora, sem reiniciar, e fica em `settings.txt` (`font_size`), que já entra no Backup e restauração.
- Só as fontes de texto (Chakra Petch e o cirílico da Inter) mudam: Pequeno −1 px, Grande +2 px, Muito grande +3 px. As fontes pixeladas (logo, etiquetas, botões, títulos em pixel) ficam fixas, porque só ficam nítidas no tamanho original.
- Para não haver texto sobreposto ou saindo da tela (`ui/gfx.lua`, `ui/theme.lua`):
  - quando um texto não cabe no espaço reservado, a fonte diminui sozinha, de 1 em 1 px, até o tamanho padrão; se ainda não couber, é encurtado com "…" (`G.fit`, `G.text_fit`, `G.text`, `G.fit_lines`);
  - caixas de texto com largura nunca usam mais linhas do que o tamanho padrão usaria;
  - linhas de lista com título e texto menor embaixo (`G.row_fonts`), espaçamentos fixos entre linhas (`G.step`), dicas do rodapé, cabeçalho, diálogos (os botões em lista crescem; o corpo diminui ou é encurtado para a janela caber na tela), descrições das Configurações e cartões da central de Configurações se ajustam;
  - telas de painel com posições fixas e muita informação ficam sempre no tamanho padrão: Servidor FTP, Transmissão e gravação, Loja de Temas do EmulationStation, análise de pacote de atualização, resultado do R36S Analog Tester, compatibilidade do port, painéis de progresso (instalação, runtimes, desinstalação), cartão do YouTube em Sobre o projeto e faixa do cartão no Analisador do cartão SD.
- No tamanho Padrão o visual não muda (comparação de capturas com a 0.4: só a tela Aparência, com a linha nova, ficou diferente). Exceção pequena: na central de Configurações, a descrição que não cabe em 2 linhas agora termina com "…".
- Ajustes pontuais para texto maior: rótulos das tabelas (FTP, transmissão, PortMaster, Informações do console, Atualizações, Diagnóstico de rede), nome do idioma ao lado de EM USO, lista de temas do hub, itens do Gerenciador de atualizações, rodapé do menu principal (dicas + rede + bateria).
- **Modo econômico conferido**: limita a tela a 20 quadros por segundo (normal: 30) e desliga as animações decorativas. Medido no simulador (Xvfb, desenho por software): menu principal 30,3 → 20,1 quadros/s e processador 29,9% → 19,8%; Central de Downloads 30,3 → 20,1 quadros/s e 27,6% → 19,2%. A preferência salva é lida ao abrir o app.
- Corrigido no modo econômico: três pulsos ainda animavam com o modo ligado (moldura da etapa atual nos painéis de instalação e de runtimes, botão do aviso inicial). Agora param junto com as outras animações. Barras de "carregando", cursor de texto e aviso de bateria crítica continuam, porque mostram estado.
- Arquivos: `src/ui/theme.lua`, `src/ui/gfx.lua`, `src/main.lua`, `src/ui/settings_defs.lua`, `src/ui/icons.lua`, `src/ui/overlay.lua`, `src/i18n/en.lua`, `src/i18n/ru.lua`, `src/dev/autotest.lua` e as telas `about`, `consoleid`, `compat`, `console`, `disclaimer`, `esthemes`, `ftp`, `integrity`, `language`, `menu`, `netdiag`, `pmmanager`, `recordings`, `sdanalyzer`, `settings`, `settings_cat`, `streamrec`, `tester`, `themes`, `upd_backups`, `upd_history`, `upd_local`, `upd_pkg`, `updmgr`, `wifi` e `ui/portrow.lua`.
- Testado no simulador (LÖVE 11.5, 640x480): 55 telas e diálogos capturados em Padrão e Muito grande (pt-BR), Muito grande em russo e Pequeno em inglês. Não testado no R36S real.

- Entregue como atualização incremental `R36S-PORT-HUB-update-0.4.1.zip` (só `r36sporthub/game.love`; versão mínima 0.4). Testado no simulador: análise e instalação pela Atualização local de um hub 0.4 (SHA-256 conferido, backup criado) e abertura da 0.4.1.

## Avisos do registro de erros (0.4.2)

- Tarefa em segundo plano que falha (`love.threaderror`): além de gravar o registro em `r36sporthub/logs/`, mostra um aviso rápido de erro que aponta para Configurações > Informações do console > Registro de erros. No máximo um aviso a cada 10 s; respeita a opção Alertas e erros das Notificações.
- **Corrigido**: a tela de erro fatal nunca aparecia. `main.lua` guardava `love.errorhandler` como tela padrão, mas no LÖVE 11.5 ela se chama `love.errhand` nesse momento; o tratador de erro falhava e o hub simplesmente fechava (o registro já era gravado antes). Agora a tela aparece, com o caminho do registro salvo.
- A tela de erro padrão do LÖVE só fechava com Esc (teclado). Agora fecha com START (ou qualquer botão de um controle sem mapeamento), depois de 1 s.
- Textos novos traduzidos (en, ru). Arquivos: `src/main.lua`, `src/i18n/en.lua`, `src/i18n/ru.lua`, `src/dev/autotest.lua` (comando `errscreen`).
- Testado no simulador: aviso em pt-BR e ru, aviso repetido suprimido dentro de 10 s, registro gravado em cada falha, tela de erro fatal desenhada com o caminho do registro e a instrução do START. Não testado: fechar a tela de erro com START (o simulador não tem controle) e o comportamento no R36S real.

## Central de Conteúdo e BIOS do Sistema (0.4.2)

- "Loja de Ports" virou **Central de Conteúdo** (menu: "Jogos, BIOS, utilitários e ferramentas"; no topo da Central: "Ports de Jogos, BIOS, Ports Utilitários e Ferramentas"). Três cartões: Ports de Jogos, **BIOS do Sistema** e Ports Utilitários e Ferramentas. Ids internos sem mudança (`store`, `games`, `tools`): favoritos, catálogo, histórico e atalhos seguem iguais. Novo apelido de seção no catálogo: `ports_utilitarios_e_ferramentas`.
- **BIOS do Sistema** (`core/bios.lua`, `core/bios_ref.lua`, `core/bios_db.lua`, `threads/bios_thread.lua`, telas `bios`, `bios_list`, `bios_pkg`, `bios_hist`): pasta pelo `retroarch.cfg` (ou o padrão documentado do dArkOS), tabela de pastas da wiki do ArkOS, reconhecimento pelo MD5 do `System.dat` do libretro (v1.19.0, commit 764ef77a9f52, 519 entradas), estados reais, download pela Central de Downloads (entrada externa, sem gerenciador novo), análise com extração temporária, instalação com backup, diário e conferência do MD5, restauração, recuperação na abertura e limpeza só do que o hub registrou.
- Central de Downloads: duas mudanças que só valem para entradas novas: `download_only` (download sem etapas de extração/instalação) e `screen` (A abre a tela da operação; o PortMaster continua abrindo a dele).
- Proteções: `r36sporthub/bios/` e `bios_url.txt` entram nas pastas de dados que nenhuma atualização substitui (`core/updater/rules.lua`, lançador e `tools/make_update.py`).
- `config.lua`: `C.BIOS_URL` fica vazio (o link do pacote é configurado em `bios_url.txt`, no cartão). `tools/mkbiosdb.py` + `tools/ref/System.dat` regeneram o banco de hashes.
- Testado no simulador (servidor local, pacote ZIP de teste com arquivos falsos e banco de teste via `PORTHUB_BIOS_TESTDB`): consulta da fonte, download com progresso na Central de Downloads, análise (reconhecida, nome conhecido, tamanho errado, duplicada, documento, não reconhecida, pasta de ROMs ausente, nome com maiúsculas diferentes no exFAT), instalação com subpasta `dc/` e cópia em ROMs/neogeo, substituição com backup, falha simulada no 4º arquivo (tudo desfeito, pasta criada removida), recuperação de instalação interrompida na abertura, restauração de backup, limpeza; telas em pt-BR, en, ru e Muito grande.
- **Não testado**: o pacote real de BIOS (o servidor de origem não é acessível daqui), extração de RAR (o simulador não tem 7-Zip/unrar), a leitura do `retroarch.cfg` e as pastas reais do dArkOSRE, e o R36S real.

- Entregue como `R36S-PORT-HUB-update-0.4.2.zip` (lançador + `game.love`; versão mínima 0.4). Corrigido no `tools/make_update.py`: o `update_manifest.json` ia sem permissões Unix e o leitor do hub desalinhava os tamanhos dos outros arquivos do pacote (o leitor em `core/updater/formats.lua` também passou a aceitar esse caso). Testado: análise e instalação pela Atualização local do hub 0.4, SHA-256 conferidos e abertura da 0.4.2.

## Atualização local, desinstalação e análise da bateria (0.4.3 BETA)

- **Atualizações**: depois de instalar com sucesso, o hub pergunta se quer excluir ou manter o arquivo de atualização (só aquele arquivo; nunca a pasta `update`).
- **Meus Ports**: a confirmação de desinstalação mostra o arquivo de inicialização (`.sh`) e a pasta do jogo que serão removidos.
- **Meus Ports**: se a pasta do jogo não for localizada, Y abre um navegador de pastas para escolher a pasta manualmente (só pastas dentro da pasta de ports; protegidas e links são recusados).
- Nova **Análise da bateria** (Informações do console): nível, estado, tensão, corrente, capacidade e carregador, com o tempo estimado para a carga completa calculado com os dados reais do sistema.
- **Corrigido**: no aviso importante, com letra grande o texto ficava cortado. Agora ele rola com o direcional e o botão PARA CONTINUAR fica sempre visível.
- **Corrigido**: na desinstalação, o registro do jogo só é removido quando todos os arquivos foram apagados; se os arquivos já não existirem, dá para só limpar o registro.
- Entregue como `R36S-PORT-HUB-update-0.4.3.zip` (só `r36sporthub/game.love`; versão mínima 0.4).

## Catálogo online oficial de ports (0.4.4 BETA)

- O hub agora busca o catálogo oficial de ports no GitHub do projeto (`ports.json`). Sem internet, usa o último catálogo baixado.
- URL em `src/config.lua` (`C.CATALOG_URL`) e cópia publicada em `ports.json`, na raiz do repositório.
- Entregue como `R36S-PORT-HUB-update-0.4.4.zip` (só `r36sporthub/game.love`; versão mínima 0.4).

## Link oficial de atualização e botão INSTALAR (0.4.5 BETA)

- O botão do port não instalado agora diz **INSTALAR** (antes BAIXAR).
- Atualização via rede ligada ao link oficial do projeto no GitHub (última Release). O hub lê a versão, as mudanças e as correções direto do pacote, sem baixar tudo.
- Atualização via rede: **Y** mostra as novidades completas antes de baixar.
- **Corrigido**: erro "Download incompleto: o tamanho do arquivo não confere" em ports cujo tamanho no catálogo é arredondado; agora vale o tamanho informado pelo servidor.
- Entregue como `R36S-PORT-HUB-update-0.4.5.zip` (lançador auxiliar `fetch.sh` + `r36sporthub/game.love`; versão mínima 0.4).

## Varredura de erros e traduções (0.4.6 BETA)

- Varredura: sintaxe de todos os 151 arquivos Lua, JSON, scripts .sh e
  gameinfo.xml; todas as chaves usadas em L() conferidas em en/ru;
  marcadores (%s, %d) e quebras de linha das traduções; abertura de todas as
  telas e categorias de Configurações em pt-BR, en e ru no simulador,
  procurando erros, texto em português sobrando e variáveis globais.
- Corrigido `lib/i18n.lua`: em pt-BR, um texto que já é chave em português
  podia ser trocado por outra chave com a mesma tradução em inglês
  ("Download" aparecia como "Baixar"; "Data" como "Dados"). Agora a chave em
  português sempre fica como está.
- Corrigido en: "Dados" (taxa da transmissão) era traduzido como "Data", que
  ao desenhar virava "Date". Agora "Data rate".
- ru: "Runtime" padronizado como "Рантайм" (antes "Среда", que também é
  "quarta-feira"); "Runtimes instalados" → "Установленные рантаймы".
- en: adicionadas as chaves "RUNTIMES" e "Runtime " (só existiam em ru).


## Vitrine EM DESTAQUE animada (0.4.6 BETA)

- Mesma caixa da tela inicial (posição, tamanho, borda, fundo e título
  iguais; conferido pixel a pixel que o resto da tela não mudou).
- Seleção só pelo catálogo: entram apenas itens com `"featured": true`,
  jogos e utilitários na mesma sequência, na ordem do catálogo ou pelo novo
  campo opcional `featured_order`. Acabou o preenchimento automático com os
  primeiros ports quando não havia destaques: agora aparece "Nenhum destaque
  no catálogo.". Depois de atualizar o catálogo, a lista é refeita (itens
  novos entram, removidos saem) e continua no mesmo item se ele seguir em
  destaque. Offline usa o catálogo e as capas em cache.
- Cada item: capa, nome, etiqueta JOGO/UTILITÁRIO (as mesmas cores da página
  do port), categoria e tamanho (o tamanho desce uma linha quando não cabe) e
  contador 2/4 no canto.
- Animação: saída deslizando e esmaecendo, entrada pelo lado oposto, brilho
  discreto que atravessa a capa ao chegar, moldura pulsando na cor do tipo e
  indicadores animados (o atual alarga e enche conforme o tempo até a próxima
  troca). Uma troca por vez; troca a cada 5 s.
- Esquerda/direita (ou L1/R1) no menu trocam o destaque e pausam a rotação
  por 8 s. A capa do próximo item é pedida antes (cache de capas).
- Animações desligadas ou modo econômico: sem rotação automática (como diz a
  opção Animações da interface) e troca manual instantânea, sem brilho.
- Arquivos: `ui/screens/menu.lua`, `core/catalog.lua` (`featured_order`),
  `i18n/en.lua`, `i18n/ru.lua`, `docs/CATALOGO.md`, `docs/MANUAL.md`.
- Testado no simulador: um e vários jogos, utilitários, alternância jogo ↔
  ferramenta, indicadores, capas, item sem capa, nenhum destaque, catálogo
  offline (cache), atualização do catálogo com destaque removido e novo
  utilitário, temas Padrão e Xbox, pt-BR/en/ru, texto Grande e Muito grande,
  modo econômico e animações desligadas.

## Correção: BIOS do Sistema fechava o hub sem link configurado (0.4.6 BETA)

- Erro relatado no R36S: ao abrir **BIOS do Sistema**, o hub fechava com
  `ui/gfx.lua:70: bad argument #1 to 'getWidth' (string expected, got nil)`.
- Causa: na versão publicada o link do pacote de BIOS fica vazio no código
  (`C.BIOS_URL = ""`, configurado no cartão em `bios_url.txt`). A tela tentava
  tirar o nome e o servidor de um link vazio.
- Correção (`ui/screens/bios.lua`, `core/bios.lua`): sem link, o painel mostra
  "Fonte não configurada" e onde colocar o link; "Baixar pacote de BIOS"
  mostra um aviso com o caminho do `bios_url.txt` e não inicia nada
  (`Bios.url_ok()`; a thread também recusa consultar ou baixar sem link).
  Textos novos traduzidos em en/ru.
- Testado no simulador: tela de BIOS sem link e com link no `bios_url.txt`;
  varredura de todas as telas em pt-BR/en/ru sem erros.
- Link oficial do pacote de BIOS definido no código:
  `C.BIOS_URL = https://archive.org/download/bios-r-36s/Bios%20r36s.rar`
  (o `bios_url.txt` no cartão continua podendo trocar o link).

## Capa dos jogos na lista de Ports do sistema (0.4.6 BETA)

- Antes a capa só aparecia dentro do hub. Agora, ao instalar um port do
  catálogo, o hub copia a capa do catálogo para a pasta do jogo
  (`<id>-cover.png/.jpg`; `ports/images/` se o port não tiver uma pasta só)
  e põe o jogo no `/roms/ports/gamelist.xml` do EmulationStation com nome,
  descrição, gênero, `image` e `thumbnail`. Sem capa no catálogo, usa a
  `cover.png`/`screenshot.png` do próprio port.
- Entrada já existente: só completa `image`/`thumbnail` que faltam; nada do
  usuário, do PortMaster ou de scrapers é trocado; outros jogos não são
  tocados; cópia de segurança `gamelist.xml.porthub.bak` e gravação atômica.
- O que foi feito fica no `installed.json`; a desinstalação pelo hub remove a
  entrada que o hub criou (ou só as tags de imagem que ele acrescentou) e a
  imagem copiada. Reinstalar recoloca a imagem.
- A mensagem de instalação avisa que o jogo aparece com a capa depois de
  reiniciar o EmulationStation.
- Arquivos: `core/esgamelist.lua` (`add_port`, `remove_port`),
  `core/installer.lua`, `core/uninstall.lua`, `core/covers.lua`
  (`disk_file`, `fetch_file`), `ui/overlay.lua`, `i18n/en.lua`, `i18n/ru.lua`.
- Testado no simulador: gamelist.xml com outros jogos (preservados e
  backup igual ao original), jogo novo com capa do catálogo, jogo sem capa no
  catálogo com cover.png própria, jogo com entrada do usuário sem imagem (só
  imagem acrescentada), reinstalação recolocando a capa apagada, desinstalação
  removendo só o que o hub criou; XML válido. Não testado no
  EmulationStation real do R36S.

## QR Code ampliado em Sobre o Projeto (0.4.6 BETA)

- Nas janelas **Apoie o projeto** (PIX) e **Canal do YouTube**, o botão A
  abre o QR Code em tela cheia (fundo branco, módulos maiores). A ou B
  voltam. Arquivo:
  `ui/screens/about.lua` (+ textos em en/ru).

## Correções da gravação e do atualizador; gravação a 30 FPS (0.4.6 BETA)

- **Gravação fechava com erro** (`threads/rec_thread.lua:93: attempt to index
  local 'img' (a nil value)`, relatado no R36S): a thread lia dois quadros
  seguidos e, quando o primeiro vinha vazio e o segundo chegava no meio,
  tentava liberar um quadro inexistente. Corrigido: só descarta quadros
  antigos quando o primeiro existe.
- **Gravação falhava sem explicar** (`Gravação: falha nil nil`): o fim da
  gravação agora informa quantos quadros chegaram e quantos foram ao ffmpeg,
  e a tela mostra "Nenhum quadro da tela chegou à gravação." quando for o caso.
- **Quadros da gravação**: 10, 15 ou 30 FPS. Ao escolher 30 aparece um aviso
  (usa mais o processador; no modo econômico a tela vai até 20 FPS).
- **Hub fechava depois de instalar uma atualização** (`core/updater/manager.lua:85:
  Could not read from file.`, relatado no R36S): depois de trocar o
  `game.love`, o app em execução não consegue mais ler o próprio pacote; ao
  voltar e abrir a Atualização local ele fechava. Agora, depois de instalar
  (ou restaurar um backup), A ou B reiniciam o app, e o gerenciador recusa
  novas operações até reiniciar.
- Varredura de traduções e de todas as telas em pt-BR/en/ru: sem erros novos.
- Arquivos: `threads/rec_thread.lua`, `core/recorder.lua`,
  `ui/screens/streamrec.lua`, `core/updater/manager.lua`,
  `ui/screens/upd_pkg.lua`, `ui/screens/upd_backups.lua`, `i18n/en.lua`,
  `i18n/ru.lua`, `docs/MANUAL.md`.

## Central de Configurações (0.4.7 BETA)

- A tela de Configurações passou de 9 para 18 categorias, em grade com
  rolagem (L1/R1 mudam de página, contador n/18 no rodapé). Novas categorias:
  Preferências, Idiomas, Catálogo de ports, Meus Ports, Servidor FTP,
  Favoritos e jogos, Atualizações do hub, Ferramentas, Diagnóstico e suporte e
  Sobre o projeto. Opções que já existiam foram reagrupadas, nenhuma foi
  removida.
- Novidades: tela ao abrir, comportamento do B no menu principal, restaurar
  preferências e aparência, atualização automática do catálogo (liga/desliga) e
  data da última atualização, ordenação das listas e dos favoritos, limpar cache
  de capas, avisos de downloads em segundo plano, repetir downloads com falha,
  espaço ocupado por port, instalações incompletas, verificação dos
  repositórios, histórico de erros de comunicação, avisos do FTP, jogos
  acessados recentemente, componentes do hub, exportar/importar configurações
  no cartão, histórico de backups, diagnóstico do aplicativo com relatório para
  o suporte, licenças e aviso importante em modo leitura.
- Segurança: confirmações de exclusão, desinstalação, restauração e
  atualização continuam obrigatórias. Comandos de verificação rodam em segundo
  plano e só leem arquivos. A senha do FTP nunca vai para exportações ou
  relatórios.
- Comunidade: por enquanto só o canal do YouTube; o link do grupo entra numa
  próxima versão.
- Arquivos novos: `core/netlog.lua`, `core/shjob.lua`, `threads/shjob_thread.lua`,
  `core/diag.lua`, `ui/screens/infolist.lua`, `ui/settings_extra.lua`.
  Alterados: `ui/settings_defs.lua`, `ui/screens/settings.lua`, `ui/icons.lua`,
  `core/backup.lua`, `core/errlog.lua`, `ui/screens/disclaimer.lua`, `main.lua`,
  `ui/screens/menu.lua`, `ui/overlay.lua`, `core/ftp.lua`, `core/downloads.lua`,
  `ui/screens/store.lua`, `core/update.lua`, `i18n/en.lua`, `i18n/ru.lua`.

## Tela inicial: rodapé da rede e troca do destaque (0.4.7 BETA)

- O rodapé mostra só o ícone do Wi-Fi: verde quando conectado, vermelho
  riscado quando desconectado e amarelo enquanto verifica. O IP continua em
  Configurações > Rede e conectividade.
- EM DESTAQUE troca manualmente só com L1/R1. Direcional e analógicos não
  mudam mais o destaque. Os ícones L1 e R1 aparecem na parte de baixo da caixa,
  ao lado dos indicadores.
- Arquivo: `ui/screens/menu.lua`.

## Aviso de versão nova na tela inicial (0.4.7 BETA)

- Ao abrir o hub, depois que a rede responde, o hub consulta em segundo plano o
  link oficial de atualização (lê só o começo do pacote, cerca de 256 KB).
- Se houver versão maior que a instalada, aparece no alto da tela inicial, entre
  a logo e a data, uma faixa com texto deslizante: versão nova disponível e como
  atualizar. O texto passa, some e recomeça. Com as animações desligadas, fica
  parado.
- SELECT na tela inicial abre a Atualização via rede, e o rodapé mostra a dica.
  Nada é baixado ou instalado sozinho.
- O aviso some depois de atualizar e reiniciar. Sem internet, ou com o link fora
  do ar, não aparece nada.
- Liga/desliga: Configurações > Atualizações do hub > Avisar quando sair versão
  nova (chave `upd_notify`, ligado por padrão).
- Arquivos: `core/updnotice.lua` (novo), `ui/screens/menu.lua`, `main.lua`,
  `ui/settings_extra.lua`, `i18n/en.lua`, `i18n/ru.lua`.

## NEON GRID — Gaming Dashboard (0.4.7 BETA)

- O tema verde e preto (id `xbox`, "Tema Xbox") virou **NEON GRID — Gaming
  Dashboard**, com identidade própria: nome, descrição, cores (verde neon
  #39ff88 sobre quase preto), fundo `neongrid` (grade em perspectiva e
  horizonte iluminado) e pré-visualização nova. Nenhuma marca ou recurso de
  terceiros. A pasta passou de `themes/xbox/` para `themes/neongrid/`.
- Migração: `theme.txt` com `xbox` (inclusive vindo de backup/exportação) é
  aplicado como `neongrid` e regravado. Ao voltar para a 0.4.6 pelo backup, o
  hub abre com o Tema Padrão (com aviso) e as preferências continuam.
- Com o NEON GRID, a tela inicial vira um dashboard (destaque, atalhos, jogos
  recentes, novidades do catálogo, painel lateral com SELECT) e a página do
  port ganha grade de informações e as ações Instalar/Iniciar/Remover/Favoritar.
  O Tema Padrão continua com as telas clássicas.
- **Iniciar** (novo): o hub grava `conf/.run_port` e fecha; o launcher aceita
  só um `.sh` existente na raiz da pasta de ports (sem `/` nem `..`), roda com
  `XDG_DATA_HOME`, `LD_LIBRARY_PATH` e `SDL_GAMECONTROLLERCONFIG` originais e
  sem as variáveis do hub e, ao sair do jogo, reabre o hub na página do port.
- Arquivos: `themes/neongrid/` (theme.json e preview.png novos; logos mantidas),
  `core/themes.lua` (aliases e migração, `style.layout`), `ui/gfx.lua` (fundo
  `neongrid`), `ui/neon_dash.lua` (novo), `ui/screens/menu.lua`,
  `ui/screens/details.lua`, `ui/icons.lua` (ícones set_store, set_grid,
  set_exit), `main.lua` (Iniciar, volta do jogo, migração na restauração),
  `R36S PORT HUB.sh` (`.run_port`), `ui/screens/themes.lua`, `i18n/en.lua`,
  `i18n/ru.lua`, `docs/TEMAS.md`, `docs/MANUAL.md`, `README.md`,
  `GUIA_GITHUB_CATALOGOS.txt`.

## Iniciar também no Tema Padrão (0.4.7 BETA)

- A página do port no Tema Padrão ganhou o botão **INICIAR** entre o botão
  principal e VOLTAR. Ele só aparece quando o port está instalado e tem script
  `.sh` na pasta de ports. Usa o mesmo fluxo do NEON GRID (confirmação,
  `conf/.run_port`, volta para a página do port).
- Com três botões, todos usam a fonte pixelada menor quando algum texto não cabe.
- Arquivo: `ui/screens/details.lua`.

## Biblioteca de jogos — etapa 2 do R36 Hub OS (0.4.8 BETA)

- Nova Biblioteca de jogos: lê o `es_systems.cfg` do console (126 sistemas no
  dArkOSRE-R36), procura as ROMs em segundo plano (`find`, até 3 níveis), usa o
  `gamelist.xml` para nome, capa e informações e abre o jogo com o mesmo comando
  do EmulationStation, pelo launcher (`conf/.run_game`), com o hub fechado.
  Volta para a biblioteca no mesmo sistema ao sair do jogo.
- Escolha de emulador/core por sistema e por jogo, favoritos e recentes próprios.
- Menu clássico com 8 itens (passo de 44 px); NEON GRID com 8 atalhos (2x4) e
  Biblioteca no painel lateral.
- Arquivos: `core/library.lua`, `ui/screens/library.lua`,
  `ui/screens/library_games.lua` (novos); `main.lua` (abrir jogo, volta, bloqueio
  comum com o Iniciar), `ui/screens/menu.lua`, `ui/neon_dash.lua`,
  `R36S PORT HUB.sh` (`.run_game`), `config.lua` (0.4.8), `i18n/en.lua`,
  `i18n/ru.lua`, `docs/MANUAL.md`.

## Modo R36 Hub OS no hub (0.4.8 BETA)

- Quando o supervisor do R36 Hub OS abre o hub (variável `R36HUBOS=1`), o hub
  vira a interface principal: o B do menu e o item "Sair" viram **Energia**
  (Reiniciar a interface, Reiniciar console, Desligar console), "Reiniciar
  lista" some, a versão mostra "R36 Hub OS x.y • 0.4.8 BETA" e o NEON GRID
  mostra "R36 HUB OS" no cabeçalho.
- O launcher (`R36S PORT HUB.sh`) agora sai com o código do app (o supervisor
  usa para contar falhas), não reinicia o EmulationStation no modo R36 Hub OS e
  aceita `--restaurar-ultimo-backup` (usado pelo menu de recuperação).
- Rodando como port no dArkOSRE normal, nada muda.
- Arquivos: `config.lua`, `ui/screens/menu.lua`, `ui/neon_dash.lua`, `main.lua`,
  `ui/overlay.lua`, `R36S PORT HUB.sh`, `i18n/en.lua`, `i18n/ru.lua`.

## Configurações reorganizadas (0.4.8 BETA)

- Cada opção ficou num cartão só, sem repetição. 17 cartões: Preferências,
  Aparência, Áudio, Rede, Servidor FTP, Catálogo, Downloads, Meus Ports,
  **Armazenamento** (novo), Bateria e energia, Controles, Informações do console,
  Atualizações do hub, PortMaster e runtimes, Backup, Diagnóstico e suporte e
  Sobre o projeto.
- Removidos: o cartão Idiomas (o idioma fica em Preferências; A abre a tela de
  escolha com as bandeiras, a mesma da primeira abertura) e o cartão Favoritos e jogos (favoritos e ordenação foram para
  Meus Ports e Catálogo; a lista de jogos acessados do ES saiu, a Biblioteca tem
  Recentes).
- Armazenamento reúne o cartão microSD (espaço de cada cartão), a memória RAM, o
  espaço ocupado pelos ports, o cache de capas, o Gerenciador de arquivos, o
  Otimizador do microSD e o Verificador do cartão SD, que saíram dos outros cartões.
- Informações do console ficou só com o que identifica o aparelho; a Análise da
  bateria foi para Bateria e energia, e rede e cartão SD saíram dela.
- Rede ficou com as linhas principais; interface, gateway e DNS continuam no
  Diagnóstico de rede.
- Ferramentas virou "PortMaster e runtimes"; Componentes do hub ficam só no
  Diagnóstico e o Verificador de integridade só em Meus Ports. O Gerenciador de
  atualizações (que repetia as outras opções) saiu do cartão Atualizações.
- Novas opções em Preferências: **Posição das notificações** (4 posições, com
  exemplo na hora) e **Aviso de nova versão do hub** (liga/desliga).
- Registro de erros: abre um leitor de texto no arquivo mais recente (rolagem,
  L1/R1 por página, esquerda/direita troca de arquivo) e B volta para
  Diagnóstico e suporte.
- Gerenciador de arquivos: nova opção **Copiar** (X ou A no item). Y ou
  Opções > Colar cola a cópia na pasta aberta; na mesma pasta ela ganha o nome
  "(cópia)". Nunca sobrescreve, confere o espaço livre e apaga só a cópia
  incompleta se falhar. Não cola dentro da pasta do hub.
- Arquivos: `ui/settings_defs.lua`, `ui/settings_extra.lua`, `ui/overlay.lua`,
  `ui/icons.lua` (set_storage), `ui/screens/files.lua`,
  `threads/fileop_thread.lua`, `ui/screens/textview.lua` (novo), `main.lua`,
  `i18n/en.lua`, `i18n/ru.lua`.

## Catálogo: nova tentativa automática (0.4.8 BETA)

- Se o catálogo online falhar na abertura sem o usuário ter pedido (ex.: o Wi-Fi
  ainda conectando), o hub tenta de novo sozinho a cada 20 s, só com a rede
  conectada, até 3 vezes, sem mostrar avisos. Para quando o catálogo online
  carrega ou quando "Atualizar ao abrir o hub" está desligado.
- O estado "Offline (cache)" virou "Cache (último baixado)": ele só quer dizer
  que o catálogo em uso é o último baixado, não que o console está sem rede.
- Arquivos: `main.lua`, `core/catalog.lua`, `i18n/en.lua`, `i18n/ru.lua`.



## 0.5.0 BETA — Redesign: Wii Blue Edition + Neon Grid Edition

- **Pastel Pop Edition** (novo, tema claro): inspirado nos menus do 3DS e do Wii U — moldura em degradê azul e roxo, fundo claro pontilhado com formas pastel, cartões brancos com bordas coloridas que saltam ao selecionar, barras em pílula e **tela inicial em carrossel** (`ui/carousel.lua`) com balão de informações do canal.
- Pastel Pop: tela inicial sem o EM DESTAQUE (os outros temas mantêm).
- **Vitrine de capas** no Pastel Pop (`ui/coverview.lua`): listas de Ports de Jogos/Utilitários, Meus Ports, Favoritos e jogos da Biblioteca com fundo da capa esmaecida, coluna de capas, nome grande com pílulas e painel com Detalhes, Descrição e Compatibilidade. Recortes de tela aninhados (`G.clip`) para capas dentro da coluna.
- Biblioteca: família própria de ícones de console (154 sistemas, arte original, `tools/make_system_icons.py` → `assets/systems/`) e ícones do próprio usuário em `r36sporthub/icones/sistemas/<sistema>.png` (o hub não inclui ícones de terceiros).
- **Biblioteca em prateleiras** no Pastel Pop (`ui/shelf.lua`): consoles em cima (ícones genéricos por tipo de aparelho, 8 novos na família de linha), jogos do console embaixo com miniaturas das capas do gamelist (120x160, cache de 14); cima/baixo trocam de fileira.
- **Wii Blue Edition** (novo): fundo azul profundo em degradê, cartões brancos arredondados, ícones azuis, seleção com halo azul e leve aumento; logos azuis próprias.
- **Neon Grid Edition** (NEON GRID atualizado): paleta nova (fundos #080B16/#10172A/#151D32, verde neon, ciano, rosa), cartões escuros com contorno neon pulsante e cantos de mira. Mantém a grade em perspectiva e as logos verdes.
- **Tela inicial em canais** nos dois temas (substitui o dashboard do NEON GRID): grade 3x3 com Central de Conteúdo (com o destaque), Biblioteca, Categorias, Meus Ports, Favoritos, Downloads, Configurações, Sobre e Sair; resumos reais; animação de entrada; L1/R1 trocam o destaque. Só o ícone do Wi-Fi (sem IP).
- **Cartões compartilhados** (`G.card`) na Central de Conteúdo, Categorias e Configurações; página do port com capa em destaque e ações nos dois temas.
- **Família de ícones de linha** (79 ícones, `assets/icons/line/`, gerada por `tools/make_icons.py`), pintada com a cor de cada tema.
- Informações do Console: bateria, rede/IP e versão do PORT HUB.
- Armazenamento: **Baixar todas as capas do catálogo** — baixa de uma vez, em segundo plano, as capas que ainda não estão no console (mostra quantas faltam e o progresso; A de novo cancela; troca de tela não interrompe).
- Aparência: atalho **Temas do EmulationStation**; Restaurar aparência volta ao Wii Blue Edition. Ordem dos temas: Wii Blue, Neon Grid, Padrão.
- Tema Padrão mantido (menu em lista). Nenhuma função removida; o painel NEON GRID antigo continua disponível como layout `dashboard`.

## 0.5.2 BETA — Neon Grid em painel verde, Tema Padrão de volta, teste de controles ao vivo, Reportar problema, selo NOVO, aparelho detectado e backup dos saves

- **Tema Padrão** (o original) volta a ser o tema da primeira abertura e o de **Restaurar aparência**. Quem já escolheu outro tema continua com ele.
- **Neon Grid Edition repaginado** (painel gamer escuro em verde, `layout: "xdash"`, `ui/xdash.lua`): Guia Rápido com as capas dos últimos ports abertos/instalados e atalhos (Meus Ports, Favoritos, Downloads); cartão de destaque **Continuar jogo** (último port aberto pelo hub) ou **Em destaque**; seis blocos grandes (Central de Conteúdo, Biblioteca, Categorias, Configurações, Sobre o Projeto, Sair).
- Listas de ports no Neon Grid em **grade de capas** (`style.list: "grid"`, `ui/covergrid.lua`), com o port escolhido em destaque no alto.
- O hub guarda os últimos ports abertos (`recent_ports` nas preferências).

- **Reportar problema** (Configurações > Diagnóstico e suporte): pergunta o que aconteceu (download/instalação, travou/fechou, outro) e junta num único `.txt` em `logs/reportar_problema_*.txt` o aparelho, o sistema, a RAM, o armazenamento, o PortMaster, o diagnóstico, os últimos 3 erros, o arquivo de problemas mais recente e as últimas linhas do registro. Sem senhas, até ~200 KB, guarda os 5 mais recentes. Feito para mandar no grupo do Telegram.
- **Selo NOVO**: ports com `added` nos últimos 7 dias (e ainda não instalados) ganham o selo nas listas, na vitrine (Pastel Pop) e na grade de capas (Neon Grid). A data de referência é a maior entre o relógio do console e o `added` mais novo do catálogo.
- **Aparelho detectado** em Informações do Console: nome e placa pela base de placas do Analisador de Console (Device Tree / `Hardware` do `/proc/cpuinfo`), ou o nome lido do sistema quando a placa não está na base. Linha **Tela** com a resolução real, avisando quando não é 640x480.
- **RAM do R36S corrigida**: o R36S tem 1 GB físico (2 chips DDR3L), mas o Linux mostra cerca de 975 MB porque o kernel e a GPU reservam uma parte. O Analisador agora usa a faixa visível de 920 a 1024 MB (`reference.ram_visible_mb`) e mostra "X MB visíveis no sistema (1 GB físico)". Placas de clone aparecem com 896, 640, 512 ou 384 MB.
- **Backup dos saves** (`core/savebackup.lua`): procura `conf/`, `savedata/`, `saves/`, `save/`, `userdata/` e arquivos `.sav/.srm/.save` dentro das pastas do port e guarda um `.tar.gz` em `backups/saves/<id>/` (5 por port). Em Configurações > Backup e restauração > **Saves dos ports**: A faz backup, X restaura o mais recente. Ao remover um port com saves, o hub oferece **BACKUP DOS SAVES E REMOVER**.
- **Teste de controles ao vivo** (`ui/screens/padtest.lua`): ao abrir "Testar analógicos e botões" (Configurações ou Ports Utilitários), aparece na hora o desenho do controle. Cada botão acende ao ser apertado e fica verde depois de testado; os dois analógicos mostram posição, valores, alcance máximo e o contorno do alcance; o painel "Dados brutos" mostra os eixos e os botões numerados do SDL. **Aperte FN** para voltar (desde a 0.5.4; antes era segurar SELECT + START, que no R36S fecha o app e por isso fechava o hub) e **segure L1 + R1** para o teste completo (R36S Analog Tester, com relatório), que continua em "Teste completo com relatório".

## 0.5.5 BETA — Atualizar a lista do EmulationStation ao sair

### Atualizar a lista do EmulationStation ao sair

- Se nesta sessão algum port foi **instalado** (modo port) ou **desinstalado**, ao sair do hub aparece "**Atualizar a lista de jogos?**": **ATUALIZAR E SAIR** (fecha o hub e reinicia o EmulationStation, o mesmo que "Reiniciar lista"), **SÓ SAIR** (a lista atualiza na próxima vez que o ES abrir) ou **VOLTAR**. Não aparece ao iniciar um jogo, ao desligar/reiniciar o console, no R36 Hub OS nem se nada mudou.
- Reiniciar a lista com o hub aberto não é possível: o ES só lê a lista ao abrir, o hub roda dentro dele e os dois não dividem a tela.

### Visual próprio por tema (Configurações, Categorias e Biblioteca) — `ui/themeviews.lua`

- **Tema Padrão:** cartões (visual original das telas).
- **Neon Grid Edition:** painel de console nas três telas — item escolhido em destaque no alto (ícone, nome, estado/quantidade, descrição) e grade de blocos com brilho verde embaixo (`ui/covergrid.lua`). Na Biblioteca, os consoles viram blocos (com os ícones do usuário, se houver) e a lista de jogos de um console vira grade de capas.
- **Pastel Pop Edition:** vitrine (`ui/coverview.lua`) em Configurações e Categorias — coluna de bolhas à esquerda, nome grande e painel branco com "Sobre esta área", "Estado atual" e "Nesta área" (opções da área) ou "Ports nesta categoria" (nomes reais do catálogo). A Biblioteca continua com as prateleiras.
- Nomes longos não são mais cortados no meio da palavra: a fonte diminui antes (`G.fit_lines` ignora caminhos e links).

### Tema novo: Sky Warriors Edition (`themes/skywarriors`, `ui/skymenu.lua`)

- Clima de menu de jogo de luta de anime, com **arte original do hub** (sem personagens, logos, símbolos ou nomes de séries): céu azul em degradê com sol suave, nuvens de cúmulo, ilhas e mar com brilhos no horizonte e ornamentos dourados de nuvem em espiral nos cantos (`background = "sky"`, desenhado em código em `ui/gfx.lua`).
- **Tela inicial** (`layout = "sky"`): logo num selo dourado, opções em **barras inclinadas azul-turquesa** com medalhão de ícone; a escolhida fica **laranja/amarela com aura de energia** pulsando; setas laranja de rolagem; painel com moldura dourada à direita com o resumo real, catálogo, espaço livre e descrição.
- **Configurações, Categorias, Biblioteca (consoles e jogos)** usam o mesmo visual de barras + painel de detalhes (`style.list = "bars"`, `TV.draw_bars` / `TV.draw_detail` em `ui/themeviews.lua`). Na lista de jogos, a capa do gamelist aparece no alto do painel. Texto branco com contorno escuro para ler sobre o céu.
- **Logo nas cores do tema** (`logo_header/menu/about/splash.png`): o "R36S" em dourado/amarelo, escudo com moldura dourada e fundo azul royal, "PORT HUB" em turquesa claro. Gerada a partir da logo padrão por `tools/make_theme_logos.py`.
- **Efeitos animados** (`ui/skyfx.lua`, arte original): nuvens andando devagar pelo céu (desenhadas uma vez em imagem pequena, leve no R36S); rastro de luz cruzando o céu a cada 11 s; faíscas subindo da opção escolhida nas barras; brilho de "carregar poder" ao apertar **A** (clarão, anéis e raios saindo da opção, por cima de tudo, então aparece mesmo quando a tela muda); **abertura com impacto** (energia juntando, clarão branco, ondas de choque, raios e a logo tremendo; a abertura dura no mínimo 1,3 s só neste tema). Com "Animações da interface" desligado (ou modo econômico), as nuvens ficam paradas e os outros efeitos não aparecem.
- Ordem na tela de Temas: Pastel Pop, Neon Grid, Sky Warriors, Padrão.

### Tema novo: Moonlight Blade Edition (`themes/moonblade`)

- Clima de anime de espadachim, com **arte original do hub** (sem personagens, armas, técnicas, logos ou nomes de séries): noite azul-escura quase preta com estrelas, **lua grande** com halo, névoa vermelha no horizonte, silhuetas de telhados e **traços de pincel de nanquim** com respingos vermelhos (`background = "blade"`).
- **Interface própria "tinta e papel"** (diferente do Sky Warriors):
  - **Tela inicial** (`layout = "blade"`, `ui/blademenu.lua`): **roda de selos** em volta de um **círculo de pincel (ensō)** que gira devagar; a opção escolhida fica no lado direito da roda (maior, com brilho vermelho e fagulhas) e aparece grande no centro do círculo. A roda gira pelo caminho mais curto. À direita, um **pergaminho pendurado** (rolos de madeira em cima e embaixo, faixa vermelha com o nome em pé, carimbo vermelho com a inicial, traço de pincel) com o resumo real, o catálogo, o espaço livre e a descrição.
  - **Listas** (Configurações, Categorias, Biblioteca e jogos; `style.list = "blades"`, `ui/inkview.lua`): **fileira de talismãs de papel** pendurados numa corda, com o ícone numa faixa de tinta e o nome escrito na vertical; o escolhido fica no centro, maior, com moldura e brilho vermelhos; números em selos vermelhos. Embaixo, um **pergaminho aberto** com carimbo, nome, pílulas, informações e descrição (na lista de jogos, a capa fica à direita do pergaminho). Esquerda/direita andam um, L1/R1 seis.
- **Logo** em preto, branco e vermelho (`tools/make_theme_logos.py --moonblade`).
- **Efeitos** (`ui/skyfx.lua`): brasas vermelhas subindo e pétalas caindo no fundo; fagulhas saindo da lâmina escolhida; **corte de energia** diagonal (branco com brilho vermelho e fagulhas) ao apertar A; **abertura com golpe de espada**: o corte atravessa a tela preta e as duas metades se separam revelando a logo. Sem efeitos com "Animações da interface" desligado.

### Ícones próprios por tema (`ui/icons.lua`)
- Um tema pode trazer a pasta `icons/` com PNGs pelo nome do símbolo (`games.png`, `settings.png`...). Quando existe, o hub usa esse ícone (sem tingir) no lugar do símbolo padrão; o que faltar continua com o padrão. Nenhum tema usa ainda.
- Os temas Kaiju, Ninja, Showa Kaiju e Golden Cosmos foram testados e removidos a pedido; quem estava com um deles salvo volta ao Padrão.

### Trilha própria por tema (`core/music.lua`, `core/themes.lua`)
- Um tema pode trazer `music/main.ogg` (aviso e tela inicial), `music/nav.ogg` (lojas, listas, configurações) e `music/download.ogg` (durante downloads/instalações). Ao trocar de tema a música troca na hora; a faixa que o tema não tiver continua sendo a do hub.
- Sky Warriors ganhou trilha própria (músicas enviadas pelo autor, convertidas de Opus para OGG Vorbis 44,1 kHz, volume igualado ao das faixas do hub): **main** = "Beyond Super", **nav** = "Limit Breaker", **download** = "Legendary Energy".
- Para ocupar menos espaço, cada música virou um trecho que se repete sem emenda: o corte cai exatamente numa batida (ritmo detectado), o fim e o começo do trecho foram escolhidos por serem parecidos e a emenda tem um cruzamento de 0,35 s. main = 48 s (112 batidas a 140 bpm), nav = 67 s (160 batidas a 144 bpm), download = 58 s (128 batidas a 129 bpm). As três juntas passaram de 8,3 MB para 2,2 MB.

### Conquistas ("funções descobertas") e nome do usuário
- Em Configurações a categoria se chama **Meu perfil** (ícone novo `set_profile`): "Nome do perfil" (A renomeia), "Conquistas" (abre o álbum, mostra X de N) e, embaixo, a lista das conquistas.
- **Temporadas** (`Achievements.SEASONS`): cada conquista tem `season` (padrão 1). Temporada 1 = "Primeira Jornada" (0.5.5); o álbum mostra a temporada no título.
- `core/achievements.lua`: lista das conquistas (`DEFS`: id, nome, descrição, dica, carta em `assets/achievements/<id>.png`, cor, grito), estado salvo em `achievements.json` (data em que liberou) e o nome do usuário nas preferências (`user_name`). `Achievements.unlock(id)` libera só na primeira vez.
- Primeira abertura (ou enquanto não houver nome): depois do aviso inicial o hub pergunta "Como você quer ser chamado?" no teclado da tela (até 20 caracteres, com espaço). Cancelar = pergunta de novo na próxima abertura.
- Comemoração (`ui/achv_popup.lua`, em qualquer tema, uma vez por conquista): a imagem da carta pula no canto com raios girando, o grito da conquista (ex.: "INSTALADO!") e a faixa "CONQUISTA DESBLOQUEADA" com o nome. Some sozinha em ~3,5 s e não bloqueia os botões.
- Configurações > **Conquistas** (logo depois de Preferências): nome do usuário (A troca), progresso (X de N), "Ver cartas" e a lista das conquistas (bloqueadas aparecem como "???" com um enigma: dicas em forma de charada, sem dizer onde fica a função).
- Tela de cartas (`ui/screens/achievements.lua`, `ui/achv_card.lua`): nome do jogador e barra de progresso no alto, coleção de cartas (bloqueadas com cadeado), detalhes da escolhida (data em que liberou e descrição), A mostra a carta grande, X troca o nome.
- Conquista 1 — **Primeira instalação**: libera ao terminar a primeira instalação de um port (janela "Port instalado!" ou instalação em segundo plano); a carta é a imagem do personagem fazendo joia enviada pelo autor (recortada, com contorno de adesivo). Substitui o "joia" que antes aparecia em toda instalação no tema Padrão.
- **Raridades** (`Achievements.RARITY`, moldura em `ui/achv_card.lua`): Comum (prata), Incomum (verde, fio de luz), Épica (roxa, brilho pulsando e gemas nos cantos), Lendária (dourada em degradê, reflexo correndo e faíscas) e Única (borda arco-íris girando, brilho holográfico na arte e estrelas orbitando). A faixa da raridade aparece na carta, nos detalhes, na lista das Configurações e na comemoração. Cartas bloqueadas não mostram a raridade.
- As imagens nunca são cortadas: na carta aparecem inteiras sobre o fundo de raios; as que têm fundo (`fill = true`) ganham borda branca de adesivo, as recortadas ficam com o contorno próprio.
- **A numa carta liberada** abre a imagem inteira em tela cheia (`ui/achv_view.lua`), com a entrada e os efeitos da raridade: Comum aparece suave; Incomum sobe com pulinho, brilho verde e faíscas subindo; Épica explode do centro com ondas roxas, aura pulsando e orbes girando; Lendária com clarão dourado, raios de luz girando, reflexo passando na imagem e faíscas na moldura; Única com raios arco-íris, moldura arco-íris girando, brilho holográfico, chuva de confete e estrelas orbitando. Embaixo: raridade, nome e data.
- Conquistas atuais (imagens enviadas pelo autor, reduzidas para 420 px de altura; textos, balões, onomatopeias e numeração de página das imagens foram tirados no recorte das margens da página ou apagados com preenchimento automático (OpenCV inpaint), sem cortar a arte):
  - **Primeira instalação** (Comum, "INSTALADO!"): termina a primeira instalação de um port.
  - **Detetive** (Comum, "ACHEI!"): primeira pesquisa que encontra algum port (`ui/screens/search.lua`).
  - **Multitarefa** (Incomum, "TERMINOU!"): um download em segundo plano termina (`ui/overlay.lua`).
  - **Arrombador** (Épica, "ABRIU!"): instala um arquivo digitando a senha no teclado da tela (`ui/overlay.lua`).
  - **Explorador** (Comum, "UAAAU!"): abre a Central de Conteúdo (`ui/screens/store.lua`).
  - **Hora de jogar** (Comum, "BORA JOGAR!"): abre um jogo pela Biblioteca (`main.lua`, `App.launch_game`).
  - **Até logo** (Comum, "VOLTA LOGO!"): sai do hub pelo menu Sair (`ui/screens/menu.lua`).
  - **Poliglota** (Incomum, "BONJOUR!"): troca o idioma (a primeira escolha não conta; `App.set_language`).
  - **Dedos de aço** (Incomum, "GIROU TUDO!"): testa todos os botões no teste de controles (`ui/screens/padtest.lua`).
  - **Fã número 1** (Lendária, "FÃ Nº 1!"): hub aberto em 7 dias diferentes (`Achievements.track_day`, preferência `achv_days`).
  - **Carta de amor** (Comum, "FAVORITO!"): marca o primeiro port como favorito (`core/favorites.lua`).
  - **Guardiã** (Épica, "PROTEGIDO!"): termina um backup (`ui/settings_defs.lua`).
  - **Conectado** (Incomum, "CONECTADO!"): conecta no Wi-Fi pela tela do hub (`ui/screens/wifi_connect.lua`).
  - **Ressurreição** (Lendária, "ERGA-SE!"): restaura um backup (`ui/settings_defs.lua`); a imagem mantém o balão "ERGA-SE." a pedido do autor.
  - **Arrancou pela raiz** (Comum, "ARRANCADO!"): desinstala um port (`core/uninstall.lua`).
  - **Arrependido** (Comum, "NÃÃÃO!"): cancela um download (`ui/overlay.lua`).
  - **Velocista** (Incomum, "VOANDO!"): termina o teste de velocidade (`ui/screens/netdiag.lua`).
  - **No osso** (Incomum, "SOCORRO!"): hub aberto com a bateria em 10% ou menos, fora do carregador (`core/battery.lua`).
  - **Contrabandista** (Épica, "DE ONDE VEIO?!"): instala um port de arquivo local (`ui/overlay.lua`).
  - **Mecânico** (Épica, "CONSERTADO!"): termina a manutenção do cartão SD (`ui/screens/sdmaint_run.lua`).
  - **BIOS em dia** (Épica, "GANHOU VIDA!"): instala uma BIOS (`ui/screens/bios_pkg.lua`); imagem deitada, mostrada inteira.
  - **Colecionador** (Épica, "COLEÇÃO!"): 10 ports registrados como instalados pelo hub (`ui/overlay.lua`).
  - **Atualizado** (Lendária, "ATUALIZADO!"): primeira abertura depois de atualizar o hub (`main.lua`, notas da atualização).
  - **Repaginado** (Incomum, "QUE ESTILO!"): troca o tema na tela de Temas (`core/themes.lua`, só quando o tema muda de verdade e é salvo).
  - **Deu ruim** (Épica, "DEU RUIM!"): primeiro erro gravado no registro de erros (`core/errlog.lua`, `M.problem`).
  - **Mestre do FTP** (Lendária, "TRANSFERIDO!"): primeiro arquivo enviado ou recebido pelo servidor FTP (`core/ftp.lua`).
  - **Apoiador do projeto** (Única, "VALEU!!"): amplia o QR Code do Pix em Sobre o Projeto (`ui/screens/about.lua`).
  - **Lenda do R36S PORT HUB** (Única, "LENDA!"): conquista final, libera sozinha quando todas as outras estão liberadas (`Achievements.check_final`, marcada com `final = true`; conferida a cada conquista nova e ao abrir a tela de cartas).
- Conquistas liberadas quando o hub está fechando (Hora de jogar, Até logo) ficam guardadas (`unlock_later`, preferência `achv_pending`) e a comemoração aparece na próxima abertura, depois do aviso.
- **Som de conquista** (`core/sfx.lua`, `S.achievement`): gerado em código (sem arquivo), no estilo dos consoles atuais — "whoosh" de entrada, sinos de cristal (síntese FM) subindo em arpejo e eco. Muda com a raridade: Comum 2 notas; Incomum 3; Épica arpejo + acorde grave; Lendária arpejo maior + brilho cintilante; Única arpejo longo, acorde cheio, brilho e "pling" final. Segue a opção "Som das notificações" e o volume dos efeitos. Gerado na primeira vez de cada raridade e guardado na memória.
- Comemorações em fila: se várias conquistas liberam juntas (ex.: a última conquista + a Lenda), uma aparece depois da outra.
- Ícones novos de linha: `set_trophy`/`trophy` e `lock` (`tools/make_icons.py`).
- Autoteste: `achvreset` (zera as conquistas), `achv [id]` (libera e mostra uma janela de exemplo) e `achvdemo` (cartas de exemplo das 5 raridades, só na memória).

### Meu perfil, temporadas e o Mascote (exclusivo de quem completa o álbum)
- **Mascote** (`core/mascot.lua`, desenho `ui/mascot_view.lua`, tela `ui/screens/mascot.lua`): arte original feita em código. Libera quando a conquista final (Lenda) da Temporada 1 é liberada; antes disso, Meu perfil > Mascote mostra uma silhueta e "??? Algo especial espera quem completar o álbum".
- Espécies: Slime, Robô, Gatinho, Fantasminha, **Caveira das sombras** (crânio com olhos acesos envolto em labaredas de sombra roxas; carta Ressurreição) e **Dragãozinho** (asas batendo, chifres, barriga clara, baforada de fogo quando feliz; carta Colecionador). Todas com volume pintado em camadas (contorno, degradê de luz, luz de recorte e brilho especular) para parecerem 3D sem pesar no console. Cada carta libera um item: espécie (Slime = Lenda, Robô = Mestre do FTP, Gatinho = Carta de amor, Fantasminha = Deu ruim), cores (cartas comuns + Arco-íris da Lenda), acessórios (incomuns + Coroa do Apoiador), auras (épicas) e efeitos (lendárias + Moedas do Apoiador).
- Vive no canto inferior direito, em cima da barra de dicas, em todas as telas, só na inicial ou escondido (R1 na tela do mascote). Some na abertura, no teclado, no teste de controles e durante a comemoração de conquista.
- Dia a dia: cumprimenta pelo nome do perfil (bom dia/tarde/noite; "Senti sua falta" depois de 3 dias), dorme de 1h às 6h, pula e comemora em instalações e conquistas, fica preocupado com bateria baixa (15%), assusta com erros, fica triste ao cancelar download. Pisca, respira e olha em volta.
- Tela do mascote: A carinho (corações), SELECT dança, Y dica do hub, X renomeia (padrão "Bit"), R1 onde aparece; cima/baixo escolhe a categoria e esquerda/direita o item (itens bloqueados mostram a carta que libera).
- Nível e experiência: abrir o hub +5, port instalado +10, conquista +20, carinho +2 (até 5 por dia).
- **Conquistas assinadas**: `achievements.json` guarda a lista + uma assinatura (hash com o identificador do aparelho: /etc/machine-id ou serial do /proc/cpuinfo). Arquivo copiado de outro console é ignorado (guardado como `achievements_invalid.json`); arquivos antigos sem assinatura são aceitos e assinados.
- Autoteste: `achvall` (libera todas) e `mascotset slot=id`.

### Outras correções da 0.5.5

- **Teste de controles:** sair agora é **segurar B por 5 segundos** (barra de progresso no painel). FN e um toque em B contam como teste (17 botões).
- **Tema Wii Blue Edition removido.** Quem estava com ele volta ao Tema Padrão automaticamente (`M.ALIASES`).
- **Apoie o projeto:** a janela mede o texto antes de desenhar; com fonte grande ela cresce e "Obrigado pelo apoio!" fica sempre abaixo do texto.
- **Biblioteca > console:** **R2** alterna a ordem dos jogos entre **A-Z** e **Adicionados** (data do arquivo no cartão, mais novos primeiro). Vale nos três temas (no Pastel, nas prateleiras) e fica salva (`lib_sort`, volta ao padrão em "Restaurar preferências").

## 0.5.4 BETA — Senha digitada no console, arquivos TAR, ordem A-Z/Recentes e FN no teste de controles

### Senha digitada no console

- **Senha digitada no console**: se nenhuma senha salva funcionar num arquivo local (Gerenciador de arquivos ou "prontos para instalar"), em vez do erro abre o teclado na tela ("Senha do arquivo"). OK tenta de novo só com a senha digitada; senha errada reabre o teclado com "Senha incorreta"; CANCELAR mantém o arquivo. Quando funciona, o hub pergunta se quer **salvar no `senhas.txt`** (SALVAR / NÃO SALVAR) para usar sozinho nos próximos arquivos. Se outra janela estiver aberta (ex.: "Instalar todos"), aparece um aviso para instalar de novo e digitar a senha. A senha digitada não vai para o histórico de downloads nem para logs.
- Arquivos cuja lista nem abre sem a senha certa (7z com nomes criptografados) também aparecem em "prontos para instalar"; a lista se atualiza sozinha quando uma instalação termina com a tela aberta.

### Arquivos TAR

- O hub agora instala e extrai **.tar**, **.tar.gz/.tgz**, **.tar.xz/.txz** e **.tar.bz2/.tbz2** com o `tar` do sistema: no Gerenciador de arquivos (tag TAR, TAR.GZ...), em "Prontos para instalar" e nos downloads. O formato é reconhecido pela assinatura do arquivo; caminhos perigosos (`/`, `../`) são recusados e o espaço livre é conferido antes de extrair. TAR não tem senha nem partes.

### Ordem de visualização na Central de Conteúdo

- Botão **X** na Central de Conteúdo (listas de ports e categorias) alterna a ordem: **Padrão** (ordem do catálogo) → **A-Z** (nome) → **Recentes** (recém adicionados, pelo campo `added` do catálogo, mais novos primeiro; sem data vai para o fim). A barra de botões mostra a ordem atual e um aviso confirma a troca.
- A escolha fica salva e é a mesma de Configurações > Catálogo > **Ordenação das listas**, que ganhou a opção "Recém adicionados" (Tamanho e Instalados primeiro continuam lá). Favoritos mantêm a ordem própria; em Meus Ports > Instalados o X continua sendo Desinstalar.

### Teste de controles: FN para voltar

- Na tela "Teste de controles", **FN** volta para o hub (um toque; se já estava apertado ao abrir, precisa soltar antes). SELECT + START não é mais usado ali: no R36S essa combinação é do sistema e fecha o app. O FN saiu da contagem de botões testados.

## 0.5.3 BETA — Senhas e arquivos em partes, origem do port e capa do pacote

### Teste de controles ao vivo

- A/B/X/Y desenhados no padrão do R36S (estilo Nintendo): **X em cima, A à direita, B embaixo, Y à esquerda**.
- O direcional não acende mais ao mexer o analógico: com controle conectado, o teste usa só o que o controle informa (antes também contava as "setas" que o hub cria a partir do analógico esquerdo para navegar nos menus, e as teclas do gptokeyb).

### Arquivos com senha e em partes (`core/archives.lua`)

- **Senhas automáticas**: ao instalar ou extrair um `.zip`, `.rar` ou `.7z` com senha, o hub tenta sem senha e depois as senhas dos grupos de ports (**R36SPORTSBR**, **R36XBR**, embutidas) e as do usuário em `<pasta do hub>/senhas.txt` (uma por linha; `#` = comentário). Para o 7-Zip testa a senha num arquivo pequeno do pacote; para nomes criptografados, na listagem. Sem senha certa: aviso explicando onde colocar a senha. As senhas não vão para logs nem para o "Reportar problema". ZIP com senha usa o 7-Zip do hub (sem ele, `unzip -P`).
- **Arquivos em partes**: `jogo.part1.rar` (ou `part01`), `jogo.7z.001`, `jogo.zip.001` e ZIP dividido (`jogo.zip` + `jogo.z01`...). Escolher qualquer parte instala a partir da primeira, como no PC; o Gerenciador de arquivos mostra "RAR • N PARTES" (tamanho somado) na primeira e "PARTE n" nas outras. Ao excluir depois da instalação, todas as partes saem juntas.
- Configurações > Downloads > **Senhas de arquivos compactados** mostra quantas senhas há e onde fica o `senhas.txt`.

### Origem e capa dos ports instalados de arquivo local

- **Origem**: a senha dos grupos é o nome do grupo; o hub guarda de onde veio o port (`local_sources.json`) e mostra "Origem: grupo do Telegram R36XBR" + link ao terminar a instalação e nos detalhes do port local ("Instalado no console • Telegram R36XBR").
- **Capa do pacote**: se o pacote traz uma imagem (nome com cover, capa, boxart, box, poster, folder, portada ou screenshot; PNG/JPG até 4 MB, até 2 níveis dentro da pasta do port), o hub a coloca no `gamelist.xml` (com "Baixado do grupo X." na descrição), seguindo as mesmas regras das capas do catálogo (nunca troca imagem já existente). O EmulationStation e o hub (que agora também lê o `<image>` do `gamelist.xml` para ports locais) mostram a mesma capa.


### Atalho "prontos para instalar" (`core/pendports.lua`, `ui/screens/pendports.lua`)

- Arquivos `.zip`, `.rar` e `.7z` (inclusive em partes, contados como um) soltos na pasta de ports, como os baixados do Telegram, são detectados. Só entram os que têm um script `.sh` na raiz ou numa pasta logo abaixo; o update e o pacote completo do próprio hub (`update_manifest.json`, pasta `r36sporthub`) e o PortMaster ficam de fora (a lista é lida com as senhas salvas, sem extrair nada; resultado em cache por nome, tamanho e data).
- **Meus Ports** mostra no topo "N arquivo(s) prontos para instalar" (selo INSTALAR). Na tela: **A** instala um, **Y** instala todos (Central de Downloads, um de cada vez). Senhas, partes, origem do grupo e capa do pacote são tratadas pelo instalador; depois de cada instalação o arquivo compactado (e todas as partes) é excluído.
- A tela inicial avisa uma vez por sessão: "N port(s) na pasta ports prontos para instalar".

### Créditos do port (`porthub.txt`)

- Quem faz o port pode pôr um `porthub.txt` ao lado do `.sh` (ou dentro da pasta do jogo) com `desenvolvedor=`, `grupo=`, `link=`, `versao=`, `data=`, `descricao=`, `agradecimentos=` (todas opcionais; aceita também `Chave: valor`, sem diferença de maiúsculas ou acentos; `#` = comentário).
- Ao instalar, o hub lê o arquivo, move-o para dentro da pasta do jogo (para não ficar solto na pasta ports) e mostra desenvolvedor, versão, data e agradecimentos na mensagem de instalação e nos detalhes do port (Meus Ports). No EmulationStation, preenche `<developer>` e usa a descrição.
- O `grupo=` vale como origem quando o arquivo não tinha senha. Sem `porthub.txt`, o hub usa o `porter` do `port.json` do PortMaster, quando existir.

## 0.5.5: tradução russa removida

O hub agora tem só português (Brasil) e inglês.

| Arquivo | Mudança |
|---|---|
| `src/i18n/ru.lua` | Removido (cópia em `archive/ru_0.5.5.lua`) |
| `src/lib/i18n.lua` | Russo saiu da lista de idiomas. Novo `I18N.migrate`: quem estava em russo passa para o inglês |
| `src/main.lua` | Na abertura, a preferência "ru" salva no console vira "en" |
| `src/ui/screens/language.lua` | Tela de idioma só com Português e English (bandeira russa removida) |
| `src/ui/screens/battery.lua`, `src/lib/util.lua` | Unidades e tempo em cirílico removidos |
| `src/core/catalog.lua` | Lê só `description_en`/`short_en` do catálogo (campos `_ru` são ignorados) |
| `src/ui/settings_extra.lua`, `src/core/achievements.lua`, `src/i18n/en.lua` | Textos que citavam o russo atualizados |
| `README.md` | "Dois idiomas" |

As fontes Inter com cirílico continuam (88 KB) para mostrar nomes de ports que tenham letras cirílicas.

## 0.5.5: perfil, álbum em pasta de cartas, aniversário e tempo de jogo

- **Meu perfil**: saiu a lista de cartas (bloqueadas/desbloqueadas). Entraram **Foto de perfil**, **Aniversário** e **Tempo de jogo**.
- **Álbum de cartas** (`ui/screens/achievements.lua`): visual de pasta de cartas colecionáveis, com duas páginas de 4 bolsos (8 cartas por vez), argolas e plástico. L1/R1 viram a página; passar da borda com o direcional também vira. Sem ano nem datas: a tela de álbuns (com ano e lançamento) só aparece quando houver mais de uma temporada.
- **Foto de perfil** (`core/profile.lua`, `ui/screens/avatar_pick.lua`): lista os avatares de `assets/avatars` e da pasta `conf/love/r36sporthub/avatares` (imagens do usuário, PNG/JPG). Aparece em Meu perfil e no rodapé do álbum.
- **Aniversário** (`ui/screens/birthday.lua`): dia e mês. No dia, o Nexo dá parabéns e libera a carta **Feliz aniversário** (única, opcional: não conta para a carta final "Lenda").
- **Tempo de jogo** (`core/playtime.lua`): jogos da Biblioteca e ports abertos pelo hub. O launcher grava início e fim em `conf/.play_time`; na volta o hub soma em `playtime.json`. Sessões abaixo de 10 s ou acima de 24 h são ignoradas. Aparece nos detalhes do jogo/port, em Meu perfil (com ranking) e nas falas do Nexo.
- **Nexo**: ao voltar de um jogo comenta a partida (e tira onda quando joga muito ou repete o favorito); troca a fala na hora ao mudar de tela ou aba (antes esperava 4 s); falas importantes ficam 4 s antes de serem trocadas; fica escondido no álbum para não cobrir as cartas.
- Arquivos: `src/main.lua`, `port/R36S PORT HUB.sh`, `src/core/achievements.lua`, `src/core/assistant/init.lua`, `src/core/assistant/brain.lua`, `src/ui/settings_defs.lua`, `src/ui/screens/settings_cat.lua`, `src/ui/screens/library_games.lua`, `src/ui/screens/details.lua`, `src/ui/assistant.lua`, `src/ui/gfx.lua`, `src/i18n/en.lua`, `src/dev/autotest.lua`, `src/assets/achievements/birthday.jpg` e os novos acima.

### Foto de perfil com avatares online (DiceBear)

- `ui/screens/avatar_pick.lua`: abas (L1/R1) "Meus" + Pixel, Robôs, Personagens e Carinhas. As miniaturas vêm pela internet (cache das capas); A em "Aplicar foto" baixa só aquele avatar para `avatares_online/` (fica no cartão e funciona sem Wi-Fi).
- `core/profile.lua`: `P.ONLINE`, `P.online_list(estilo)`, `P.apply_online(item, cb)`. API: `https://api.dicebear.com/9.x/<estilo>/png?seed=<nome>&size=128` (PNG até 256 px). `PORTHUB_AVATAR_API` troca o endereço nos testes.
- Licenças dos estilos em `port/r36sporthub/licenses/AVATARES-DiceBear.txt` (Pixel Art, Pixel Art Neutral e Lorelei: CC0 1.0; Bottts: livre para uso pessoal e comercial).
- Não usamos a galeria do xperience-app.com: são avatares de personagens de marcas (Star Wars, Muppets, Bluey...), sem permissão de uso.

### Conquistas de tempo de jogo

- Três cartas novas com as artes enviadas: **Tempo de jogo** (1 h somada, Incomum), **Tempo de jogo extenso** (10 h, Épica) e **Tempo de jogo lendário** (50 h, Lendária, opcional: não conta para a carta final "Lenda").
- Liberadas em `core/playtime.lua` (`PT.check_achievements`) sempre que uma sessão de jogo é somada. Imagens em `src/assets/achievements/playtime_1h.jpg`, `playtime_10h.jpg` e `playtime_50h.jpg`.

### Easter egg: Lyro, o mascote

- Mascote do projeto: **Lyro** (raposinha azul com a bandana de invasor pixelado). Carta `mascot_lyro` (Única, opcional, não conta para a "Lenda"), imagem `src/assets/achievements/mascot_lyro.jpg`.
- Como liberar: na tela **Sobre o Projeto**, digitar ↑ ↑ ↓ ↓ ← → ← → B A. Com a sequência em andamento, o B e o A são "engolidos" (não saem da tela nem abrem o canal). Repetir depois só mostra "O Lyro manda um oi de novo!".
- No álbum aparece como bloqueada com a dica: "Um código antigo, digitado na página de quem criou tudo, chama um amigo peludo."
- Código em `src/ui/screens/about.lua` (`S:action`).

### Visualizador de conquistas em carrossel (substitui a pasta de cartas)

- Componentes analisados: `ui/screens/achievements.lua` (tela), `ui/achv_card.lua` (desenho da carta), `ui/achv_view.lua` (carta em tela cheia), `core/achievements.lua` (dados; não mudou).
- `ui/screens/achievements.lua` reescrita: carta escolhida no centro (140x210, proporção 2:3, inteira), duas de cada lado menores e escurecidas, setas laterais, deslize animado (desliga no modo econômico). Barra de progresso geral no topo com "X de Y liberadas (Z%)" e a foto/nome do perfil.
- Painel separado abaixo: nome, descrição (ou o enigma), raridade, data de liberação e número "NNN / TOTAL". O texto desce de fonte até caber, nunca é cortado.
- Controles: ←/→ (ou ↑/↓) troca a carta, L1/R1 pula 5, A abre a carta em tela cheia (como antes), X troca o nome, B volta.
- `ui/achv_card.lua`: nova opção `bare` (sem nome/etiqueta) usada só nas cartas pequenas do carrossel; as outras telas não mudam.
- Usa as cores do tema atual (testado no Padrão e no Neon Grid). A versão em pasta de cartas ficou em `archive/achievements_pasta_0.5.5.lua`.

### Repositório do código continua público

- O repositório `liralflsti-wq/r36s-port-hub` não vai mais ser fechado: fica público. A licença própria (desde a 0.5.3) continua valendo: ver o código é livre; copiar, modificar, redistribuir ou reaproveitar precisa de autorização.
- Textos ajustados: `src/config.lua` (comentário), `GUIA_GITHUB_CATALOGOS.txt`, `publicar.sh` (comentários) e `README.md`. Nenhum link mudou: catálogo, atualizações e Releases continuam no repositório `r36s-port-hub-catalogo`.

### Ajustes pedidos depois do teste no console (0.5.5)

- **Detalhes do port instalado** (`ui/screens/details.lua`): botões na ordem **Iniciar, Desinstalar, Reinstalar/Atualizar, Voltar** (no Neon Grid: Iniciar, Desinstalar, Reinstalar, Favoritar). Abaixo dos botões, no lugar do destino, a linha **Tempo de jogo** do port (tempo, sessões e última vez).
- **Tela de tempo de jogo** (`ui/screens/playtime.lua`, nova): resumo (total, jogos, sessões, favorito) e ranking com medalhas e barras; A abre o port no catálogo. Meu perfil > Tempo de jogo abre ela.
- **Teste de controles**: segurar B por **3 s** para voltar (antes 5 s).
- **Fonte do texto** (Aparência e personalização): 6 opções — Chakra Petch (padrão), Atkinson Hyperlegible, Barlow, Titillium Web, Kanit e Ubuntu. A fonte nova é reduzida automaticamente se for mais larga que a Chakra Petch, para caber nas telas. Pixeladas não mudam. Preferência `font_family`. Licenças OFL/UFL em `port/r36sporthub/licenses/`.
- **Primeiro acesso**: idioma → nome do perfil → aniversário (B pula) → Aviso importante. O assistente fica quieto até o aviso.

### Ajustes de 25/11 e 29/11 (0.5.5)

- **Espanhol** (`src/i18n/es.lua`, novo): tradução completa (4.313 textos), na lista de idiomas com bandeira da Espanha desenhada (`ui/screens/language.lua`). `lib/i18n.lua`: idioma `es`, ñ/Ñ nas maiúsculas e reserva no inglês para texto sem tradução. As etiquetas de raridade usam `I18N.upper` (antes "COMúN").
- **Textos novos traduzidos** (inglês e espanhol): tela Pasta dos ports, motivo do erro do catálogo e mensagens da Central vazia.
- **Powkiddy X55** ("arquivo corrompido" ao instalar): se o `unzip` não existe ou é o do BusyBox, o ZIP é extraído com o 7-Zip do hub; se o `unzip` falhar, tenta de novo com o 7-Zip. O 7-Zip é copiado para `/tmp`, `/dev/shm` ou `~/.cache` se a pasta do hub não permitir executar (`threads/install_thread.lua`).
- **muOS / RG35XX H** (ports não aparecem): o launcher descobre a própria pasta e usa ela como pasta dos ports; nova tela **Pasta dos ports** para escolher à mão (`ui/screens/portsdir.lua`, `conf/ports_dir.txt`, `port/R36S PORT HUB.sh`).
- **RG40XX H (Knulli)**, **RG35XX H** e **Powkiddy X55** na base de placas (`data/console_signatures.json`) e na tabela de aparelhos do README.
- **Catálogo que não carrega** (relato de usuário no ArkOS 2.0, hub 0.5.4, "Catálogo embutido • 0 ports"): o catálogo remoto está correto (66 ports); a falha é na rede do console. Agora: espelhos jsDelivr e github.com, tempo limite de 60 s, wget se o curl falhar, e o motivo (ex.: "rc=6 nao achou o servidor (DNS)") na Central e no Diagnóstico (`threads/fetch_thread.lua`, `bin/fetch.sh`, `core/diag.lua`, `ui/screens/store.lua`).
- **Resolução da tela** (`core/display.lua` e `ui/screens/resolution.lua`, novos; linha em Aparência e personalização): no primeiro acesso o hub reconhece a tela sozinho (sistema de vídeo e, se falhar, `/sys/class/graphics/fb0`). Se não reconhecer, depois do idioma aparece a tela "Não foi possível reconhecer as dimensões da tela..." e é preciso escolher uma resolução. Ao testar uma resolução: se o sistema recusar ou a tela não ficar no tamanho pedido, a anterior volta na hora; se aceitar, há 15 s para confirmar com A, e sem confirmação a anterior volta sozinha. Só a resolução confirmada é salva (`resolution` em settings.txt); um teste interrompido (`resolution_try`) é descartado na próxima abertura, e uma resolução salva que deixar de funcionar volta para a automática. A interface continua desenhada em 640x480 e é ampliada para a tela.
- **Nexo com gestos mais naturais** (`core/assistant3d/anim.lua`): gestos novos — aponta para o conteúdo da tela esticando o braço (sem dedo) e dando dois toquinhos no ar, aponta para cima, apresenta com os dois braços ("olha isso"), sim com a cabeça, não com a cabeça, dá de ombros e comemora com soco no ar. Todos têm antecipação (recua antes), passam um pouco do ponto e voltam como mola, e a cabeça e os olhos acompanham a mão. A fala alterna gestos das duas mãos, ele respira, olha em volta e mexe os olhos sozinho. Os comentários de tela variam entre apontar, apresentar e apontar para cima; instalação pode virar comemoração; cancelar e desinstalar fazem "sim"; partida curta dá de ombros (`core/assistant/brain.lua`, `core/assistant/init.lua`). O modelo 3D do Nexo não mudou.
- **Mãos do Nexo** (`core/assistant3d/anim.lua`): com a mão baixa, o punho azul fica para cima e a mão pendurada (antes parecia de cabeça para baixo). Quando a mão sobe num gesto, o punho gira para baixo sozinho.
- **Reconhecimento do console para a resolução** (`core/display.lua`, `ui/screens/resolution.lua`, `main.lua`): o hub lê o nome do aparelho no Device Tree e procura primeiro na base de placas (`data/console_signatures.json`, 138 placas com a resolução de cada uma: R36S e clones, R36H, R36H ProMax, R36 Ultra/Ultra X, R36 Max/Max 2, XiFan, Powkiddy...) e depois numa lista de consoles conhecidos (Anbernic RG CubeXX, RG Cube, RG34XX, RG35XX, RG40XX, RG28XX, RG353, RG503, RG351, RG552; Powkiddy X55, RGB30, RGB20SX, RGB20S, RGB20 Pro, RGB10 Max 2/3, RK2023; TrimUI Smart Pro e Brick; ODROID-GO). A tela de Resolução mostra "Console reconhecido: <nome> • tela de LxA" e marca a resolução DO CONSOLE. No primeiro acesso: se o sistema não informa a tela, usa a do console; se informa outra diferente da do console, testa a do console com a confirmação de 15 s (sem confirmação, volta a anterior) e segue para o nome. Se nada for reconhecido, pede para escolher.


## 0.5.6 BETA (em andamento)

> Seção refeita em 01/12 a partir do update de teste 6 (a pasta de trabalho anterior foi perdida). O código foi recuperado inteiro do pacote; o texto abaixo resume as mudanças.

- **Catálogo e downloads que nunca terminavam em alguns ArkOS** (ArkOS 2.0, ArkOS AeUX "R35S/R36S fix by lxc", R36 Ultra com ArkOS4Clone): o download ia para segundo plano e o `fetch.sh` esperava com `wait`, que nunca voltava quando aberto de dentro do hub. Agora o curl/wget roda em primeiro plano (`run_fg`), com o PID gravado para o cancelamento. O `fetch.sh` também roda com as bibliotecas originais do sistema (`PORTHUB_LD_ORIG`/`PORTHUB_LD_SET` exportados pelo lançador; `LD_PRELOAD` removido). Confirmado no R36 Ultra com o teste 6.
- **Catálogo:** tempo limite de 30 s e 2 tentativas por endereço, mais uma tentativa só por IPv4 (`FETCH_IPV4=1`). O Diagnóstico mostra "Ainda tentando baixar o catálogo online (há N s)". Rastro opcional em `fetch_trace.txt` (`FETCH_TRACE`); a função de rastro se chama `ftrace` (nos testes 2 e 3 se chamava `tr` e quebrava a leitura do tamanho, e os runtimes falhavam com "sem tamanho do pacote").
- **Log:** cada download (fora capas) registra pedido, resultado e tempo.
- **Port baixado pela metade dava "arquivo corrompido"** (Horizon Chase, 321 de 467 MB): sem tamanho do servidor, uma queda no meio parecia fim de download. Se o arquivo ficou abaixo de 95% do tamanho do catálogo, o hub retoma de onde parou (até 3 vezes); se a extração ainda falhar, o erro é "Download incompleto" (`threads/install_thread.lua`).
- **Tela preta com música ao voltar de um jogo da Biblioteca** (R36S Soy Sauce, START+SELECT): o lançador espera o emulador fechar (até 8 s) e mais 1 s (`wait_display_free`).
- **Tempo de jogo** somado logo no começo da abertura (`PT.finish(true)` no `love.load`); as conquistas de tempo continuam no fim da abertura.
- **BIOS em RAR acusado como danificado** (`Unsupported Method`): o 7-Zip do sistema lista RAR mas não extrai. O 7zzs do hub é tentado em `/tmp`, `/dev/shm` e `~/.cache`; o log mostra `Atualizações: 7-Zip do hub` com o resultado; sem ferramenta, a mensagem diz que o pacote não está danificado (`rar_codec`).
- **`bin/7zzs` ausente** em consoles que só receberam updates incrementais. `tools/make_update.py incremental` ganhou `--incluir CAMINHO`; **o update da 0.5.6 deve sair com `--incluir r36sporthub/bin/7zzs`**. Confirmado no R36 Ultra com o teste 6 (BIOS em RAR instalado).
- **Foto de perfil: avatares próprios no lugar dos online.** Saíram as fotos online (DiceBear) da tela "Foto de perfil". No lugar entram os 20 avatares do pack R36S PORT HUB, em `src/assets/avatars/` (256×256 com fundo transparente, ~1,4 MB no total): abelha robô, aranha DJ, astronauta lunar, caçadora cyberpunk, cavaleiro cogumelo, coelho corredor, coruja bibliotecária, dragão bebê, esqueleto pirata, feiticeiro de gelo, gato mago, golem de cristal, mecânica steampunk, paladino dourado, piloto mecha, pinguim aviador, samurai, sapo guerreiro, tubarão surfista e vampira gótica. (O primeiro pack, de 12, foi trocado por este antes do lançamento.) A tela virou uma grade só, sem internet: primeiro os do pack, depois as imagens da pasta `avatares` (FTP).
  - **Quem atualiza usando uma foto online:** `P.migrate()` (chamado em `App.disclaimer_accepted`) tira a foto, apaga a pasta `avatares_online/` e abre "Foto de perfil" obrigatória (`required`): B e X ficam bloqueados até aplicar uma foto. Se faltar o nome do perfil, a tela do nome vem antes e a da foto logo depois. A preferência `avatar_pick_needed` guarda o pedido até a escolha, então ele volta na próxima abertura se o hub fechar antes.
  - Removidos `P.ONLINE`, `P.online_list` e `P.apply_online`; novos `P.migrate()` e `P.is_hub_avatar(path)` (`core/profile.lua`, `ui/screens/avatar_pick.lua`, `main.lua`, en/es).

## Próxima versão (em andamento, depois da 0.5.6)

- **Acelerador de downloads** (Configurações > Downloads > "Acelerador de downloads", ligado por padrão). Ports e o pacote de BIOS com 16 MB ou mais são baixados em 4 partes ao mesmo tempo (`C.DL_ACCEL_CONNS`), uma conexão por parte, e juntados no fim — o archive.org limita a velocidade por conexão, então várias conexões somam velocidade.
  - `fetch.sh get` com `FETCH_CONN=N`: pede 1 byte (`-r 0-0`) para achar o endereço final, o tamanho e se o servidor aceita partes (206 + `Content-Range`). Sem isso, ou abaixo de 16 MB, ou numa retomada, faz o download normal.
  - Sem `wait` (o que travava no ArkOS): cada parte roda em segundo plano e grava o próprio código em `ARQ.rN`, o PID do curl em `ARQ.kN` e os dados em `ARQ.pN`; o script só confere esses arquivos a cada segundo.
  - Parte que cai continua de onde parou (até 6 retomadas). Se nada chegar em 45 s, mata as partes e faz o download normal. Ao juntar, apaga cada parte depois de copiar (pico de ~1/4 a mais de espaço); o hub só liga o acelerador se houver essa folga.
  - Cancelar: durante o acelerador o `ARQ_PID` tem o PID do próprio script; o `trap` mata as partes, apaga tudo e grava 143.
  - A barra de progresso soma as partes (`install_thread`, `bios_thread`).
  - Testes no PC (servidor local com limite por conexão, redirecionamento, quedas): download 3,3× mais rápido, instalação de port de 20 MB de 7,3 s para 2,5 s, arquivos idênticos; cancelamento sem sobras; servidor sem partes, arquivo pequeno e partes paradas caem no download normal. Shell testado: dash.
- **Licença (`LICENSE` e `port/r36sporthub/licenses/LICENSE.R36S-PORT-HUB.txt`):** deixa claro que só até a 0.5.2 BETA era GPL-3.0 e que o que foi criado ou alterado desde a 0.5.3 não é GPL-3.0. A autorização ao JammesPark (R36S PORTS BR STORE) passa a valer só para o código das versões até a 0.5.6 BETA, como publicadas; não cobre a 0.5.7 nem as seguintes sem nova autorização por escrito. Resumo em inglês atualizado.
- **Barra do acelerador passava do tamanho** (relato no R36S: port de 460 MB chegou a ~560 MB antes de extrair). Ao juntar as partes, a parte que está sendo copiada aparece no arquivo final e na própria parte, e a barra somava as duas. Agora a soma fica limitada ao tamanho do download (`install_thread`, `bios_thread`). O arquivo baixado sempre esteve certo.
- **Aviso do modo do download (ports).** O `fetch.sh` grava em `FETCH_MODEFILE` o modo usado: `accel N` ou `normal MOTIVO` (small, noranges, nosize, resume, nocurl, stalled, failed, badsize); o hub acrescenta `off` (desligado nas Configurações) e `space` (pouco espaço). A instalação manda `{t="dlmode"}` quando o modo muda; o instalador mostra um aviso ("Acelerador ativado: baixando em 4 partes ao mesmo tempo." ou "Acelerador indisponível: MOTIVO Baixando no modo normal."). Não avisa quando o motivo é off, resume ou small (arquivo pequeno, que é o esperado). A Central de Downloads mostra "acelerado (4 partes)" ou "modo normal" na linha do download e no concluído; o log registra o modo e o motivo. Testado: acelerado, servidor sem partes, arquivo pequeno, desligado e acelerado → normal quando as partes travam (50 s). Textos em en/es.
- **Junção das partes parecia travada** (relato: Devil May Cry 3, 3,43 GB, parado em "Baixando arquivo 100%"). Juntar vários GB no cartão do console leva minutos e a tela não mostrava nada. Agora: (1) a 1ª parte vira o arquivo final por troca de nome (`mv`, instantâneo) e só as outras são copiadas, ~25% menos cópia; (2) o `fetch.sh` grava `join N` no `FETCH_MODEFILE`, e a instalação e a Central de Downloads mostram "Juntando as partes do arquivo", com o progresso (começa em ~25%) e o aviso "arquivos grandes podem levar alguns minutos". Testado com port de 300 MB: progresso da junção de 25% a 100% e instalação concluída.

## Próxima versão (depois da 0.5.7)

- **Hub não abria com "Runtime LOVE 11.5 nao encontrado"** (relato depois da 0.5.7; o lançador não mudou desde a 0.5.4: o PortMaster do usuário estava sem `runtimes/love_11.5`). O LÖVE 11.5 não vem no pacote de runtimes do PortMaster (não aparece no Runtime Manager); ele faz parte do próprio PortMaster. Agora o hub leva uma cópia sem alterações da pasta `runtimes/love_11.5` do PortMaster de 13/12/2026, só a parte aarch64 (`r36sporthub/runtime/love_11.5`, 4,7 MB). Licenças em `licenses/LICENSE-love.txt` (LÖVE zlib e bibliotecas) e `licenses/LOVE-runtime-PortMaster.txt` (MIT do PortMaster).
  - `ensure_love` no lançador: se o PortMaster tem o LÖVE, nada muda. Se não tem, copia a pasta do hub para `<PortMaster>/runtimes/love_11.5` (tenta sem e com `$ESUDO`, via pasta temporária e `mv`), o que vale também para os outros ports em LÖVE. Se não der para gravar lá, ou se não houver PortMaster, copia para `/tmp` (ou `/dev/shm`, `~/.cache`), dá permissão de execução e roda o hub dali. Mostra "Instalando o LOVE 11.5..." na tela.
  - Mensagem de erro final (sem cópia do hub) passa a pedir para atualizar ou reinstalar o PortMaster.
  - Testado no PC (função isolada): PortMaster gravável (instala), já instalado (não mexe), PortMaster sem escrita (roda de /tmp), sem PortMaster (roda de /tmp), sem a cópia do hub (erro). Não testado no console.
- **Imagem da tela: automática para cada console** (Configurações > Aparência > "Imagem da tela"; pedido para o R36 Ultra 720x720, que ficava com faixas pretas). Três opções: "Automática" (padrão: o hub vê o formato da tela e estica sozinho quando ela não é 4:3; numa 4:3 como a do R36S não muda nada), "Proporção original" (4:3 com faixas pretas) e "Esticar para preencher" (escala o canvas 640x480 separadamente na largura e na altura). Preferência `screen_stretch` (vazia = automática, "0", "1"); `App.refresh_screen_stretch`, `App.set_screen_stretch`, `App.set_screen_stretch_auto`; o modo automático acompanha troca de resolução no meio do uso. Log na abertura: "Imagem da tela: esticada automaticamente (tela 720x720, R36 Ultra)". Gravação e transmissão continuam em 640x480. Testado no simulador: 720x720 estica sozinho, escolha do usuário vale, voltar ao automático, 640x480 sem esticar. Textos en/es.
