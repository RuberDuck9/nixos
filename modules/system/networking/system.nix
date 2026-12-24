{...}: {

  networking.hostName = "ihavenoname";

  networking.networkmanager = {
    enable = true;
    dns = "systemd-resolved";
  };

}
