#!/bin/bash
wget https://s3.eu-west-1.amazonaws.com/downloads.ultraleap.com/software/tracking-software/2.3.1/tracking-software-linux-2.3.1.tar.gz
tar -xvf tracking-software-linux-2.3.1.tar.gz
cp LeapDeveloperKit_2.3.1+31549_linux/Leap-2.3.1+31549-x64.deb .
flatpak-builder --force-clean --install-deps-from=flathub --repo=repo builddir com.ultraleap.LeapMotion.yaml --delete-build-dirs
flatpak install --user --reinstall local-leapmotion com.ultraleap.LeapMotion
sudo cp 25-com-leapmotion-leap.rules /etc/rules.d/
sudo udevadm control --reload-rules && sudo udevadm trigger
flatpak run com.ultraleap.LeapMotion
