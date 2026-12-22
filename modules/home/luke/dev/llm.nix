{ config, pkgs, ... }: {

  home.packages = with pkgs; [
    open-webui
    llama-cpp
    python3Packages.huggingface-hub
  ];

  services.ollama = {
    enable = true;
    acceleration = "rocm";
    host = "127.0.0.1";
    port = 11434;
  };

  systemd.user.services.open-webui = {
    Unit = {
      Description = "Open WebUI";
      After = [ "network.target" ];
    };
    Service = {
      Type = "simple";
      Environment = [
        "OLLAMA_BASE_URL=http://127.0.0.1:11434"
        "DATA_DIR=${config.home.homeDirectory}/.local/share/open-webui"
        "WEBUI_URL=http://localhost:8080"
      ];

      ExecStart = "${pkgs.open-webui}/bin/open-webui serve --host 127.0.0.1 --port 8080";

      Restart = "on-failure";
      RestartSec = 5;
    };
  };

}
