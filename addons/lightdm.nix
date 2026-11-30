{config, ... }: 
{
  # this is indeed small but allows me to have better control over 
  # my config, also DO NOT ADD TO MAIN CONFIG
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.enable = true;
}
