{ pkgs, ... }: {

  environment.systemPackages = with pkgs; [

    # system utils
    vim nano git wget curl zip unzip e2fsprogs

    # terminals and terminal utils
    kitty
    htop btop glances 

    # media playback
    mpv vlc feishin yt-dlp deno

    # audio tools
    pavucontrol ffmpeg

    # image viewers
    gthumb

    # browers
    brave-origin

    # file tools
    thunar nemo yazi

    # terminal utils
    fastfetch tree

  ];

}
