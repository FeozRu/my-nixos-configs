{ pkgs, pkgs-stable, ... }:

{
  environment.sessionVariables = {
    # rust-analyzer и rustdoc
    RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
    # openssl-sys: использовать системный openssl из nixpkgs, а не vendor
    OPENSSL_NO_VENDOR = "1";
  };

  environment.systemPackages = with pkgs; [
    wget curl jq git neovim htop
    lazygit ripgrep fd fzf tree-sitter
    unzip p7zip less
    gum
    file pciutils usbutils

    kitty alacritty

    kdePackages.dolphin

    firefox chromium

    telegram-desktop
    vesktop
    teamspeak6-client

    ventoy-full-gtk

    vlc
    pavucontrol
    pkgs-stable.krita
    kdePackages.gwenview shotwell

    zed-editor-fhs
    zcode # Z.ai GLM ADE (flake-input zcode-nix, официальный .deb)
    dbeaver-bin
    bruno
    pkgs.nodejs
    gradle
    kotlin
    binaryen

    dotnet-sdk_8 jdk21
    python3

    clang cmake ninja pkg-config gnumake gcc

    rustc cargo rustfmt clippy rust-analyzer nixd trunk tailwindcss
    llvm lldb openssl llvmPackages.lld llvmPackages.bintools

    # GPUI / Zed UI framework — native Linux dependencies (link + runtime)
    libxcb
    libxkbcommon
    vulkan-loader
    libx11
    libxcursor
    libxi

    kdePackages.ark kdePackages.kate kdePackages.konsole kdePackages.kdeconnect-kde
    kdePackages.kalk kdePackages.kpat

    wireguard-tools

    # Диагностика DNS и сети
    dnsutils # dig, nslookup, host (bind.dnsutils)
    ldns # drill
    doggo # современный DNS-клиент с цветным выводом
    mtr # трассировка с разрешением имён хостов
    whois # регистратор, NS и статус домена

    gparted btrfs-progs efibootmgr xhost

    waybar swaynotificationcenter fuzzel awww xwayland-satellite
    wl-clipboard grim slurp satty
    networkmanagerapplet blueman udiskie
    nwg-look hyprlock
    kdePackages.polkit-kde-agent-1

    (pkgs.writeShellScriptBin "niri-screenshot-edit" ''
      FILE="/tmp/screenshot-$(date +%s).png"
      niri msg action screenshot --path "$FILE"
      for i in {1..600}; do
        if [ -s "$FILE" ]; then
           sleep 0.2
           ${pkgs.satty}/bin/satty --filename "$FILE" --copy-command "${pkgs.wl-clipboard}/bin/wl-copy" --output-filename "$HOME/Pictures/Screenshots/Screenshot_$(date +%Y%m%d_%H%M%S).png"
           rm -f "$FILE"
           exit 0
        fi
        sleep 0.1
      done
      rm -f "$FILE"
    '')



    # Кастомный клиент Moonlight (форк Nonary, ветка VRR) — нужен для связки с
    # хостом Vibepollo: VRR-пейсинг, кодек PyroWave, передача микрофона.
    # Ставится под отдельным именем `moonlight-vrr`, чтобы не конфликтовать со
    # стоковым moonlight-qt выше. Упаковано как AppImage (см. pkgs/moonlight-vrr.nix).
    (pkgs.callPackage ../../pkgs/moonlight-vrr.nix { })

    pkgs-stable.lutris
    qbittorrent

  ];
}
