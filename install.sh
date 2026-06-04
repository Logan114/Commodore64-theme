sudo cp c64.pf2 /boot/grub/fonts/c64.pf2
sudo cp c64-big.pf2 /boot/grub/fonts/c64-big.pf2
sudo cp /etc/default/grub /etc/default/grub.bak
# Uncomment one of them for the gfx desired, a image background or a gfxtheme
sudo echo 'GRUB_THEME="/boot/grub/themes/c64/theme.txt"' >> /etc/default/grub
sudo echo  'GRUB_FONT="/boot/grub/fonts/c64-big.pf2"'  >> /etc/default/grub
sudo cp -r c64 /boot/grub/themes/
sudo bash commodore69-v5-plymouth/install.sh
