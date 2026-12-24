{pkgs, inputs, ...}: {

  home.packages = (with pkgs; [

    # terminal
    alacritty starship

    # recording
    obs-studio grim slurp satty

    # CAD
    kicad freecad 

    # security
    keepassxc kdePackages.kleopatra ghidra

    # communication
    vesktop signal-desktop element-desktop thunderbird

    # games
    prismlauncher kdePackages.kigo 

    # learning

    # office 
    libreoffice

    # Theming
    gowall

    # misc
    cava pipes asciiquarium onefetch qdirstat qbittorrent 

    # media archival
    spotiflac discordchatexporter-desktop

    # bar
    wayle pasystray

  # custom flakes
  ]) ++ [

    inputs.subminer-flake.packages.${pkgs.stdenv.hostPlatform.system}.subminer
    inputs.anki-fork-flake.packages.${pkgs.stdenv.hostPlatform.system}.anki-fork

  ];

  programs.librewolf = {
    enable = true;
    package = pkgs.librewolf-bin;
    languagePacks = [ "ja" ];
    policies.RequestedLocales = [ "ja" "en-US" ];
    settings = {
      "intl.accept_languages" = "ja,en-US,en";
      "privacy.spoof_english" = 1;
      "javascript.use_us_english_locale" = false;
    };
  };

}
