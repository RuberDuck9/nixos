{...}: {

  users.users.luke = {
    isNormalUser = true;
    extraGroups = [ "wheel"  "networkmanager" ];
  };

}
