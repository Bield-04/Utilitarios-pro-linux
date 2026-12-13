# Utilitários Pró Linux

Script Bash interativo com opções para instalar ferramentas e pacotes em sistemas baseados em Arch Linux.

> **Atenção:** o script ainda contém erros de sintaxe e não deve ser executado até que eles sejam corrigidos. Veja a seção [Problemas conhecidos](#problemas-conhecidos).

## Opções do menu

O script apresenta estas opções:

1. **Pacote para dev** — atualiza o sistema e tenta instalar ferramentas de desenvolvimento e o Obsidian.
2. **Instalar o AUR e Flatpaks** — atualiza o sistema, instala o `yay` a partir do AUR, instala o Flatpak e adiciona o Flathub.
3. **Instalar drivers da Intel** — atualiza o sistema e tenta instalar pacotes de vídeo relacionados a gráficos Intel.
4. **Instalar player de música** — atualiza o sistema e tenta instalar o DeadBeef.
5. **Atualizar e sair** — opção indicada no menu para atualizar o sistema e encerrar.

Os comandos de instalação usam `pacman` e `sudo`. O usuário precisa ter privilégios administrativos e acesso à internet.

## Requisitos

- Arch Linux ou uma distribuição compatível com `pacman`
- Bash
- `sudo`
- Conexão com a internet

## Como executar

Depois de corrigir o script:

```bash
chmod +x nome-do-script.sh
./nome-do-script.sh
