# My cool config!
Welcome! if you're reading this it means that you are either me(if so, why?), or you saw my git repo inside of my bio and wanted to check out my nixos config, which if thats the case, cool!

## A summary of my config:
- I use doas in place of sudo
- I use [npins](https://github.com/andir/npins) as my pinning soultion instead of flakes or channels.
- I have sops setup, if you do want to use my config, ensure that you change the password infomation inside of modules/users.nix
- This is the config I use for all my devices
- and there are much more README's so feel free to look around!

## what each folder does:
- ./: contains everything
- ./:addons: Any modules that are needed somewhere in the config, but cannot be directly added
- ./:npins: The pinning soultion that I use
- ./:bootloader: the 3 bootloader options I have
- ./:home-manager: home-manager(some home-manager configs are contain inside of ./evirments/.config/)
- ./:packages: Packages
- ./:modules: Services that can be enabled inside of ./configuration.nix
- ./:evirments: DE's and WM's with the configs for them inside of ./evirments/.config/
- ./:nixos-iso tools for building an ISO that can streamline the process of installing. 
## Feel free to check out my other git repos or websites!
