
    ## Slackware_15.0_kernel_upgrade #

#
# Autor= João Batista Ribeiro
# Bugs, Agradecimentos, Críticas "construtivas"
# me envie um e-mail. Ficarei Grato!
# e-mail: joao42lbatista@gmail.com
#
# Last update: 26/12/2026
#

## Upgrade the kernel
    ## With slackpkg or local files with upgradepkg

## Generate new initial RAM disk - /boot/initrd.gz
    pkgtool
        > Setup
            > 01.mkinitrd

    ## Or
        /usr/share/mkinitrd/mkinitrd_command_generator.sh -k "Kernel_Version" | bash

## Update bootloader
    ## Lilo
        > lilo

    ## Or Grub
        > grub-mkconfig -o /boot/grub/grub.cfg

## Reboot

## VirtualBox
    /sbin/vboxconfig

    # ls -l /etc/rc.d/init.d/vbox*

    chmod -x /etc/rc.d/init.d/vbox*

    ls /lib/modules/

    rm -r /lib/modules/"OLD_Version"

    rm /tmp/vboxdrv-Module.symvers

## Nvidia-kernel package upgrade
    https://github.com/ryuuzaki42/14_Nvidia_Driver_Slackware

    14_Nvidia_Driver_Slackware/final_packages/
        # nvidia-*driver-*_multilib-x86_64-1_JB.txz - Not need

        upgradepkg nvidia-*kernel-*-x86_64-1_JB.txz

## Reboot

## Test Nvidia driver
    xrandr --listproviders
        Should display a provider named NVIDIA-G0 (for “NVIDIA GPU screen 0”)

    __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia glxinfo | grep "OpenGL vendor"
        Should display: "OpenGL vendor string: NVIDIA Corporation"

## Clean system
    ## As root
        cleanup_system_JBs.sh root y all y

    ## As normal user
        cleanup_system_JBs.sh j y all y

    ## As root - Remove old packages logs
        rm_old_logs_JBs.sh

    ## As root - Trim SSD
        /etc/cron.weekly/fstrim_JBs.sh

---------------------------------------------------------------------

## Upgrade Wi-Fi kernel driver
    ## Realtek RTL8852BE Wireless Network driver

        # Turn off your Security Boot in BIOS

        ## Check
            lspci | grep 'Realtek' | grep "b852"

        ## Install
            git clone https://github.com/HRex39/rtl8852be.git
            cd rtl8852be/
            make -j8
            make install
            modprobe 8852be

        #ls /lib/modules/"Kernel_Version"/kernel/drivers/net/wireless/8852be.ko
        ls /lib/modules/*/kernel/drivers/net/wireless/8852be.ko

    ## USB Wi-Fi Adapter AC1300
    ## Realtek RTL88x2BU WiFi USB Driver
        ## Check
            lsusb | grep 'Realtek' | grep "88x2"

        ## Install
            git clone https://github.com/RinCat/RTL88x2BU-Linux-Driver
            cd RTL88x2BU-Linux-Driver/
            make -j8
            make install
            modprobe 88x2bu

        #ls /lib/modules/"Kernel_Version"/kernel/drivers/net/wireless/88x2bu.ko
        ls /lib/modules/*/kernel/drivers/net/wireless/88x2bu.ko

## acpi_call package
    # https://github.com/teleshoes/acpi_call
    # https://github.com/nix-community/acpi_call/tags

    ## Not need
        1txz/TLP/need/
            acpi_call-1.2.2_"kernel"-x86_64-1_JB.txz

    tlp-stat -b

## v4l2loopback
    OBS - Create "virtual video devices", in OBS Virtual Camera for example
    droidcam - need to work

    After install, need restart to start to working

    # https://slackbuilds.org/repository/15.0/system/v4l2loopback/
        v4l2loopback-0.13.2_"kernel"-x86_64-1_JB.txz
