
    ## Ubuntu ##

#
# Autor= João Batista Ribeiro
# Bugs, Agradecimentos, Críticas "construtivas"
# me envie um e-mail. Ficarei Grato!
# e-mail: joao42lbatista@gmail.com
#
# Last update: 09/12/2026
#

## Install
    sudo apt install git
    sudo apt install vlc
    sudo apt install gparted

    ## Deb package
        Anydesk - https://anydesk.com/downloads/linux

## Anydesk not currently works with Wayland - need X11
    Before login, in the gear icon, change Session, from Ubuntu to Ubuntu on Xorg

## Ubuntu set the desktop to $HOME/Desktop
    ## Edit and added XDG_DESKTOP_DIR="$HOME/Desktop"
        nano ~/.config/user-dirs.dirs

## Gnome - sort applications menu into alphabetical order
    gsettings set org.gnome.shell app-picker-layout "[]"

    ## Restart

## Gnome - Rebuilds the system configuration cache from the KService .desktop files
    sudo gtk-update-icon-cache

    sudo update-icon-caches /usr/share/icons/*

    sudo update-icon-caches ~/.local/share/icons/*

## Ubuntu set a short password
    # Change <user> to the username
    sudo passwd <user>

## Install printer
    ## Like Ubuntu 22
        apt install system-config-printer

    ## With CUPS
        http://localhost:631/

## Install dolphin
    apt install dolphin
    apt install konsole
    apt install kde-cli-tools

## Edit grub
    nano /etc/default/grub

    ## Change timeout
        GRUB_TIMEOUT=10
        GRUB_TIMEOUT=3

    ## Boot console/text mode
        ## Comment the line
            GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"

        ## Added the line
            GRUB_CMDLINE_LINUX_DEFAULT="text"

        ## Test - If not work
            ## Uncomment the line
                #GRUB_TERMINAL=console

    ## After, need to update configuration
        update-grub

## Ubuntu black screen after boot - no video signal
    ## Added nomodeset no grub to not load drivers during the boot
        nano /etc/default/grub

        GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"
        GRUB_CMDLINE_LINUX_DEFAULT="quiet splash nomodeset"

        update-grub

## Ubuntu with NVIDIA card freezes during shutdown
    ## Remove "old" drivers
        sudo apt purge nvidia*

        sudo apt autoremove

    ## Reinstall "new" recommended drivers
       sudo ubuntu-drivers autoinstall

## Install dash to panel
    1. Install Extension Manager
        Ubuntu Software or App Center
        Install "Extension Manager", filter by Debian packages

    2. Disable Ubuntu Dock
        Open Extension Manager
            On "Installed" tab, and disable the default "Ubuntu Dock"

    3. Install
        On "Browse" tab, search for "Dash to Panel," and install

    4. Enable
        After install, check it is enabled in the "Installed" tab
        To change the configuration click on gear icon

## Install program in deb package
    ## Recommended wit apt - Needs ./ or /full/path/
    sudo apt install ./prog.deb

    ## Or with dpkg - Not resolve dependencies
        sudo dpkg -i prog.deb

        ## If dependencies are missing
            sudo apt install -f

## Apt remove packages not need anymore
    sudo apt autoremove

## Apt clean cache
    sudo apt clean

## Apt search
    apt search <package_name>

    apt search kmines

## Apt remove package
    apt remove <package_name>

    apt remove kmines

    ## After remove, also run to remove not needed
        apt autoremove

## Run script after boot
    1. Create script with the commands
    2. Added permission to run, also use #!/bin/bash
    3. Added in crontab with tag @reboot

        sudo crontab -e

        ## Add script path
        @reboot /path/to/script.sh

        ## crontab accept commands
            @reboot date >> /date.txt

    ## Example: /etc/init.d/rc.local not exist by default in some Ubuntu versions
        nano /etc/init.d/rc.local

        sudo crontab -e

        @reboot /etc/init.d/rc.local >> /date.txt

## Disable services
    # https://linuxhint.com/disable_unnecessary_services_debian_linux/

    ## List services enable
        service --status-all

        service --status-all | grep +

        ## See all
            ls /etc/init.d

        ## Disable a service
            systemctl disable <service>

        ## Also has status, stop, reload, restart
            systemctl status cups cups-browsed

    ## Stop and disable cups and cups-browsed
        systemctl stop cups cups-browsed
        systemctl disable cups cups-browsed

    ## Stop and disable apport (generate crash report) and whoopsie (send crash report)
        systemctl stop apport whoopsie
        systemctl disable apport whoopsie

    ## Stop and disable unattended-upgrades (auto install security updates) and anacron (similar to cron)
        systemctl stop unattended-upgrades anacron
        systemctl disable unattended-upgrades anacron

------------------------------------------ Old Ubuntu ------------------------------------------

## Add user with home in another partition
    adduser j --home /media/sda2/home/j/

## Kwrite
    apt install kwrite

## Nvidia driver
    apt install nvidia-driver-470

    ## change card
        prime-select intel
        prime-select nvidia

        ## Then you will have Nvidia X Server Settings in Dash.
        ## And there you can find PRIME profiles.

    ## Test
        apt install mesa-utils

        glxinfo | grep "OpenGL render"

    ## KDE show FPS
        KDE > Settings > Desktop Effects > Show FPS

## Steam
    ## Download deb package
        wget https://cdn.cloudflare.steamstatic.com/client/installer/steam.deb

    ## Install
        sudo dpkg -i steam.deb

    ## Run
        $ steam

        ## Will open a terminal - root password to install curl, xterm, zenity
        ## Get some errors
            apt --fix-broken install

## Edit grub
    ## Change Ubuntu to Kubuntu
        sed -i 's/Ubuntu/Kubuntu/g' /boot/grub/grub.cfg

## Remove games
    ## Search
        apt search kmines

    ## Remove
        apt remove kmines
        apt remove ksudoku
        apt remove kmahjongg

    ## Remove not needed
        apt autoremove

## Veracrypt install deb
    https://www.veracrypt.fr/en/Downloads.html

    dpkg -i veracrypt-1.24-Update7-Ubuntu-21.04-amd64.deb

    apt --fix-broken install

## Dolphin root
    pkexec env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY KDE_SESSION_VERSION=5 KDE_FULL_SESSION=true dolphin

## Mkvtoolnix
    apt install mkvtoolnix mkvtoolnix-gui

## Smplayer
    https://www.smplayer.info/en/downloads

    dpkg -i smplayer_21.1.0-1+2.4_amd64.deb

## Opera
    https://get.opera.com/pub/opera/desktop/
        > version /linux/ > .deb

    dpkg -i opera-stable_77.0.4054.90_amd64.deb

## Obs-studio
    apt install obs-studio

    ## NVENC error
        Settings > Output > Recording > Encoder
        Hardware (NVENC) > Software (x264)

## Qbittorrent
    apt install qbittorrent

## Qpdfview
    apt install qpdfview

## Kolourpaint
    apt install kolourpaint

## Java JDK
    apt install openjdk-8-jre

## Smartsynchronize
    # Version 4.2.1
    https://www.syntevo.com/smartsynchronize/download/

## MasterPDFEditor
    # Version 5.6.80
    MasterPDFEditor-5.6.80-x86_64-1_SBo.txz

## Gimp
    apt install gimp

## Geeqie
    apt install geeqie

## Audacity
    apt install audacity

## Kdiff3
    apt install kdiff3

## Unrar
    apt install unrar

## Diffpdf
    apt install diffpdf

## Git-lfs
    apt install git-lfs

------------------------------------------ Old Linux Mint KDE ------------------------------------------

# ## Driver Intel
    # echo "deb https://download.01.org/gfx/ubuntu/13.10/main saucy main #Intel Graphics drivers" | tee /etc/apt/sources.list.d/intellinuxgraphics.list
    # apt install intel-linux-graphics-installer

## SUMO + OMNeT + Veins
    apt install build-essential gcc g++ bison flex perl tcl-dev tk-dev blt libxml2-dev zlib1g-dev default-jre doxygen graphviz libwebkitgtk-1.0-0
    apt install openmpi-bin libopenmpi-dev libpcap-dev autoconf automake libtool libproj0 libgdal1-dev libfox-1.6-dev libgdal-dev libxerces-c-dev

    ## Install SUMO from zip file
        ./configure
        make
        make install

    ## Look in : "apt install sumo sumo-doc sumo-tools" for the extra packet
        In my case is:
        apt install binfmt-support fastjar jarwrapper libgl2ps0

    ## Install OMNet++
        apt install build-essential gcc g++ bison flex perl tcl-dev tk-dev libxml2-dev zlib1g-dev default-jre doxygen graphviz
        apt install libwebkitgtk-1.0-0 openmpi-bin libopenmpi-dev libpcap-dev

    ## Install OMNet by the zip file
        TCL_LIBRARY=/usr/lib/tcl8.6
        apt install swig
        . setenv
        ./configure
        make
        make install-menu-item

    ## Add in .bashrc
        #
        export TCL_LIBRARY=/usr/lib64/tcl8.6
        export PATH=$PATH:/media/sda4/prog/omnetpp-4.6/bin
        export PATH=$PATH:/media/sda4/prog/veins-3.0/
        export SUMO_HOME=/media/sda4/prog/sumo-0.21.0
        #

## Auto-mount folder with /etc/fstab
    /dev/sda4 /media/sda4 ext4 defaults 0 2

    ## Or use "gnome-disks"

## Install Dropbox (zip file)
## Install Jdownload (.sh file)

## Install others programs
    apt install p7zip comix rar convmv r-base pv pdftk git kwrite kolourpaint4 kamerka

## Install master-pdf-editor, mendeleydesktop, RedshiftGUI, smartgit, telegram, texstudio, tomighty (deb file)

## Remove flash and java plugin
    apt remove icedtea-7-plugin adobe-flashplugin

## Install Virtualbox (.sh file)

## Added klipper to Start with the system
    # start klipper
    klipper
    ## Right click Klipper -> Quit and select start

## Install artha
    apt install artha

## Install qpdfview
    add-apt-repository ppa:b-eltzner/qpdfview
    apt update
    apt install qpdfview

## Install pt-BR language
    apt install myspell-pt-br
    ## Install the extension cogroo
    ## Change the configuration of memory and language

## Install Windows fonts
    apt install msttcorefonts
    ## or
    apt install ttf-mscorefonts-installer

## Install kdm (*and select kdm*)
    apt install kdm
    ## If not work
        dpkg-reconfigure kdm

## Remove Mono and Orca (*Windows applications a limited opportunity to run in Linux*)
    apt remove mono-runtime-common gnome-orca

## Disable hibernation (suspend-to-disk)
    mv -v /etc/polkit-1/localauthority/50-local.d/com.ubuntu.enable-hibernate.pkla /

## To create a .deb packet (look in the telegram packet)
    $folder_program-version-arch$ -$ bin $
    Add *prog*/DEBIAN/control
    dpkg-deb --build program-version-arch
    dpkg -i program-version-arch

## Remove Amarok and dragon
    apt remove amarok dragonplayer

## Remove older vlc and vlc-nox and install new version
    apt remove vlc vlc-nox
    ## After
        add-apt-repository ppa:mc3man/trusty-media
        apt update
        apt install vlc
            ## vlc configuration and plugin
     ## Install vlc plugins
     apt-add-repository ppa:strukturag/libde265
     apt update
     apt install vlc-plugin-libde265
     apt install vlc-plugin*

## Remove older smplayer and install new version
    apt remove smplayer
    ## after
        add-apt-repository ppa:rvm/smplayer
        apt update
        apt install smplayer smplayer-themes smplayer-skins
        ## remove enqueue
            rm /usr/share/applications/smplayer_enqueue.desktop
            ## smplayer configuration

## Disable service
    # For Linux Mint 17 based on Ubuntu you have to use this because it uses upstart:
    echo manual | tee /etc/init/<service_name>.override
    # For Linux Mint Debian Edition, it uses System V init, so you can issue, it will remove completely the init scripts for the service:
    update-rc.d -f <service_name> remove
    # So if you are disabling it for a while and you want it in the future, better use:
    update-rc.d <service_name> disable

## Install texlive (latex)
    ## Remove same older
        ## 2 times
            apt autoremove --purge tex-common texlive-base texlive-binaries texlive-common texlive-doc-base texlive-latex-base texlive-latex-base-doc
            apt autoremove --purge texlive-full texlive-publishers texlive-lang-portuguese texlive-latex-extra texlive-fonts-recommended
        apt autoclean
        apt autoremove

    ## Install texlive from Slackware latex folder

## Install texstudio (deb file)
    Use "xUbuntu 14.04 amd64 2.10.8, QT 4" on texstudio.sourceforge.net

## Remove ark and install a version with works password
    apt remove ark
    ## Add new source to install libarchive12
        echo "deb http://archive.ubuntu.com/ubuntu precise-updates main restricted universe multiverse" >> /etc/apt/sources.list
        apt update
        apt install libarchive12
    ## Install ark from deb file (older ark from Debian Wheezy)
    dpkg -i ark_4.8.4-2_amd64.deb
    ## Remove ark from update manager
