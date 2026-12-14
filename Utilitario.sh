#!/bin/bash

# Aqui é a TUI
echo "---Script-De-Utilitarios-Pro-Linux---"
echo
echo "---Escolha-as-opcoes---"
echo
echo "1 - Pacote para dev"
echo "2 - Instalar o AUR e Flatpaks"
echo "3 - Instalar driver da Intel"
echo "4 - Instalar player de musica"
echo "5 - Atualizar e sair"
echo

# Aqui criamos a variavel pra nos usarmos de referencia
read -r -p "Escolha: " Escolha

#Aqui a logica toda acontece
if [ "$Escolha" = "1" ]; then

    echo "Atualizando o sistema..."
    sudo pacman -Syu

    echo "Instalando pacotes para desenvolvimento..."
    sudo pacman -S --needed base-devel git gram python python-pip obsidian

elif [ "$Escolha" = "2" ]; then

    echo "Atualizando o sistema..."
    sudo pacman -Syu

    echo "Instalando as ferramentas para compilar pacotes do AUR..."
    sudo pacman -S --needed base-devel git

    if ! command -v yay >/dev/null 2>&1; then
        echo "Baixando e instalando o yay..."
        git clone https://aur.archlinux.org/yay.git "$HOME/yay"

        if [ -d "$HOME/yay" ]; then
            cd "$HOME/yay" || exit 1
            makepkg -si
            cd "$HOME" || exit 1
        fi
    else
        echo "O yay ja esta instalado."
    fi

    echo "Instalando o Flatpak..."
    sudo pacman -S --needed flatpak

    echo "Adicionando o Flathub..."
    sudo flatpak remote-add --if-not-exists flathub \
        https://flathub.org/repo/flathub.flatpakrepo

    echo "Instalacao concluida."

elif [ "$Escolha" = "3" ]; then

    echo "Atualizando o sistema..."
    sudo pacman -Syu

    echo "Instalando o driver Intel para Xorg..."
    sudo pacman -S --needed xf86-video-intel

    echo "Instalacao concluida."

elif [ "$Escolha" = "4" ]; then

    echo "Atualizando o sistema..."
    sudo pacman -Syu

    echo "Instalando o DeadBeef..."
    sudo pacman -S --needed deadbeef

    echo "Instalacao concluida."

elif [ "$Escolha" = "5" ]; then

    echo "Atualizando o sistema..."
    sudo pacman -Syu

    echo "Saindo do script."

else

    echo "Opcao invalida. Tente novamente."

fi
