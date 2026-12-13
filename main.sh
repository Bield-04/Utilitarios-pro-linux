# !/bin/bash

echo "---Script--De-Utilitarios--Pro-Linux---"
echo "\n"
echo "---Escolha--As--opções---"

echo "1- Pacote para dev"
echo "2- Instalar o AUR e Flatpaks"
echo "3- Instalar drivers da Intel"
echo "4- Instalar Player de musica"
echo "5- Atualizar e Sair"
echo"\n"
read -p Escolha:

if [$Escolha = 1]; then

    echo "Atualizando o Sistema"
    sudo pacman -Syu

    sudo pacman -S git gram python python-pip obsidian
fi

elif [ $Escolha == 2]; then

    echo "Atualizando o Sistema"
    sudo pacman -Syu

    echo "Instalando o yay"
    git clone https://aur.archlinux.org/yay.git
    cd yay
    makepkg -si
    cd $HOME

    echo "Instalando o flatpak"
    sudo pacman -S flatpak
    sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

    echo "Download finalizado"
    clear


fi

elif [ $Escolha = 3]; then

    echo "Atualizando Sistema"
    sudo pacman -Syu

    echo " Instalando drivers da Intel UHD graphics"
    sudo pacman -S xf86-video-intel
    sudo pacman -S xf86-video-vesa
    sudo pacman -Ss xf86-video

    echo "Instalação completa"
fi

elif [ $Escolha = 4]; then

    echo "Atualizando o Sistema"
    sudo pacman -Syu

    echo "Instalando o Deadbeef"
    sudo pacman -S deadbeef

    echo "Instalação Concluida"
fi

elif

    echo [ $Escolha = 5]; then
    echo "Saindo o script"
else
    echo "Opção invalida tente novamente"
fi
