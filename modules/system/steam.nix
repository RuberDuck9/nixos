{ ... }: {

  programs.steam  = {
    enable = true;
    dedicatedServer.openFirewall = true;
  };

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

}
