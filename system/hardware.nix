{ userSettings, ... }:
{
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    xpadneo.enable = true;
    logitech.wireless.enable = true;
    openrazer = {
      enable = true;
      users = [ "${userSettings.username}" ];
    };
  };
}
