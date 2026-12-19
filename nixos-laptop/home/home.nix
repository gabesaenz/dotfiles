{
  inputs,
  config,
  pkgs,
  ...
}:

{
  imports = [
    inputs.plover-flake.homeManagerModules.plover
    ./emacs
    ./ocr.nix
    # ./sway.nix
    ./niri.nix
    # ./dms.nix
    ./noctalia.nix
  ];

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "gabe";
  home.homeDirectory = "/home/gabe";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.11"; # Please read the comment before changing.

  # Allow unfree packages
  nixpkgs.config = {
    allowUnfree = true;

    # fixes
    problems.handlers = {
      "gtk+".broken = "warn"; # or "ignore"
    };
  };

  # manix dependency
  manual.json.enable = true;

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    # Security
    # password manager # requires gpg key
    (pass.withExtensions (exts: [ exts.pass-otp ]))
    gnupg # gpg key cli

    # Rust
    # rustup
    # cargo-binstall # binary installer for rust tools
    # cargo-update
    # helpful commands:
    # rustup update --no-self-update stable
    # cargo install-update -a # requires cargo-update
    # the above wasn't working so here's a more direct route:
    cargo
    rustc
    # gcc # not necessary to fix linking issues anymore
    # LSP support:
    rust-analyzer
    rustfmt
    # semgrep # currently causing a build break
    # cargo-check # I think this is built into the cargo pkg and also not in nixpkgs anyways
    clippy

    # Slint
    slint-lsp # required for doom emacs slint-mode
    slint-viewer

    # ZSA Keyboard
    # zsa-udev-rules # not sure if this is necessary
    # wally-cli # firmware tool
    keymapp # configuration GUI
    # kontroll # configuration CLI

    # archive tools
    unrar
    p7zip

    # flashcards
    anki

    # networking
    geteduroam
    geteduroam-cli
    nordvpn

    # misc
    translate-shell # translator
    tlrc # cli for tldr - simplified man pages
    sdcv # stardict cli
    pyglossary # dictionary format converter
    # open-scq30 # configure bluetooth headset (soundcore V20i) # build error
    manix # nix packages and option search
    cliamp # terminal music player
    exercism # programming exercises
    bats # exercism dependency for awk, bash, jq tracks
    miro # pdf viewer (the executable is called miro-pdf)
    tdf # pdf viewer

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    #----=[ Fonts ]=----#
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    nerd-fonts.fira-code
    nerd-fonts.iosevka
    nerd-fonts.noto
    nerd-fonts.victor-mono
    nerd-fonts.symbols-only
    # CJK Radicals
    source-han-sans
    # Greek
    gentium # gentium plus for greek
    gentium-plus
    gentium-book
    galatia-sil # I like it but can the circumflex be changed with a font option to the ~ style?
    inconsolata-lgc
    lato
    alegreya
    alegreya-sans
    # Devanāgarī
    annapurna-sil
    # IPA Symbols
    doulos-sil

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];

  # required for nushell while XDG_HOME is set
  xdg.enable = true;

  # enable this so that fcitx works with flatpak
  xdg.portal.enable = true;
  xdg.portal.extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
  xdg.portal.config.common.default = "*";

  # configured home directories like Music
  # mpd requires that this is either set here or explicitly in its config
  xdg.userDirs.enable = true;

  # set default terminal for xdg terminal apps
  # without this desktop entries for terminal based apps
  # were not working (e.g. yazi)
  ### this doesn't seem to actually fix the issue although it does appear to be set correctly
  ### seems to be fixed instead by setting an environment variable TERMINAL
  xdg.terminal-exec = {
    enable = true;
    settings = {
      # can be set per desktop environment
      # you can also set a default like this
      default = [ "com.mitchellh.ghostty.desktop" ];
      # desktop entries for terminals are listed in priority order
    };
  };

  # icons for use with xdg.desktopEntries
  home.file."human-japanese-icon" = {
    source = icons/human-japanese.png;
    target = "icons/human-japanese.png";
  };
  home.file."satori-reader-icon" = {
    source = icons/satori-reader.png;
    target = "icons/satori-reader.png";
  };
  home.file."discord-icon" = {
    source = icons/discord.svg;
    target = "icons/discord.svg";
  };
  home.file."duchinese-icon" = {
    source = icons/duchinese.svg;
    target = "icons/duchinese.svg";
  };
  home.file."dumplingo-icon" = {
    source = icons/dumplingo.png;
    target = "icons/dumplingo.png";
  };
  home.file."exercism-icon" = {
    source = icons/exercism.webp;
    target = "icons/exercism.webp";
  };
  home.file."typey-type-icon" = {
    source = icons/typey-type.png;
    target = "icons/typey-type.png";
  };
  home.file."entertrained-icon" = {
    source = icons/entertrained.png;
    target = "icons/entertrained.png";
  };

  # desktop shortcuts
  xdg.desktopEntries = {
    "human-japanese" = {
      name = "Human Japanese";
      exec = "firefox -P DesktopApps --new-window https://www.humanjapanese.com/content/human-japanese-intermediate";
      icon = "${config.home.homeDirectory}/icons/human-japanese.png";
      type = "Application";
      terminal = false;
      categories = [ "Education" ];
    };
    "satori-reader" = {
      name = "Satori Reader";
      exec = "firefox -P DesktopApps --new-window https://www.satorireader.com/dashboard";
      icon = "${config.home.homeDirectory}/icons/satori-reader.png";
      type = "Application";
      terminal = false;
      categories = [ "Education" ];
    };
    "discord" = {
      name = "Discord";
      exec = "firefox -P DesktopApps --new-window https://discord.com/app";
      icon = "${config.home.homeDirectory}/icons/discord.svg";
      type = "Application";
      terminal = false;
      categories = [ "Education" ];
    };
    "duchinese" = {
      name = "Du Chinese";
      exec = "firefox -P DesktopApps --new-window https://duchinese.net/lessons/studied";
      icon = "${config.home.homeDirectory}/icons/duchinese.svg";
      type = "Application";
      terminal = false;
      categories = [ "Education" ];
    };
    "dumplingo" = {
      name = "Dumplingo";
      exec = "firefox -P DesktopApps --new-window https://dumplingo.net/stories";
      icon = "${config.home.homeDirectory}/icons/dumplingo.png";
      type = "Application";
      terminal = false;
      categories = [ "Education" ];
    };
    "exercism" = {
      name = "Exercism";
      exec = "firefox -P DesktopApps --new-window https://exercism.org/tracks";
      icon = "${config.home.homeDirectory}/icons/exercism.webp";
      type = "Application";
      terminal = false;
      categories = [ "Education" ];
    };
    "typey-type" = {
      name = "Typey Type";
      exec = "firefox -P DesktopApps --new-window https://didoesdigital.com/typey-type/progress";
      icon = "${config.home.homeDirectory}/icons/typey-type.png";
      type = "Application";
      terminal = false;
      categories = [ "Education" ];
    };
    "entertrained" = {
      name = "Entertrained";
      exec = "firefox -P DesktopApps --new-window https://entertrained.app";
      icon = "${config.home.homeDirectory}/icons/entertrained.png";
      type = "Application";
      terminal = false;
      categories = [ "Education" ];
    };
  };

  # input methods
  i18n.inputMethod = {
    type = "fcitx5";
    enable = true;
    fcitx5.waylandFrontend = true; # prevent error messages in Wayland
    fcitx5.addons = with pkgs; [
      qt6Packages.fcitx5-configtool
      fcitx5-gtk

      # Chinese
      qt6Packages.fcitx5-chinese-addons
      fcitx5-table-extra

      # Japanese
      fcitx5-mozc

      # Korean
      fcitx5-hangul

      # multiple languages
      fcitx5-m17n
      fcitx5-table-other
    ];
  };

  fonts.fontconfig = {
    enable = true; # required for fonts to work properly
    defaultFonts = {
      serif = [
        "Gentium"
        "Annapurna SIL"
        "Noto Serif"
        "NotoSerif Nerd Font"
        "Symbols Nerd Font"
      ];
      sansSerif = [
        "Noto Sans"
        "NotoSans Nerd Font"
        "Symbols Nerd Font"
        "Source Han Sans"
      ];
      monospace = [
        "VictorMono Nerd Font"
        "Iosevka Nerd Font"
        "NotoSansM Nerd Font Mono"
        # "Iosevka NFM Greek"
        "Symbols Nerd Font Mono"
      ];
      emoji = [
        # "Iosevka Nerd Font"
        "Noto Color Emoji"
        "Symbols Nerd Font Mono"
      ];
    };
    # configFile = {
    #   Galatia-SIL = {
    #     enable = true;
    #     label = "Galatia-SIL";
    #     priority = 90;
    #     text = ''
    #       <?xml version="1.0"?>
    #       <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:font.dtd">
    #       <fontconfig>
    #         <description>Enable swung dash style circumflex of Galatia SIL, for all applications.</description>
    #         <match target="font">
    #         <test name="family" compare="eq" ignore-blanks="true">
    #           <string>Galatia SIL</string>
    #         </test>
    #         <edit name="fontfeatures" mode="append">
    #           <string>dlig on</string>
    #           <string>tnum on</string>
    #           <string>ccmp on</string>
    #           <string>ss01 on</string>
    #           <string>ss02 on</string>
    #         </edit>
    #         </match>
    #       </fontconfig>
    #     '';
    #   };
    # };
    # configFile = {
    #   greek = {
    #     enable = true;
    #     label = "greek";
    #     priority = 90;
    #     text = ''
    #         <?xml version="1.0"?>
    #         <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
    #         <fontconfig>
    #           <!-- Default font for greek (no fc-match pattern) -->
    #           <match>
    #             <test compare="contains" name="lang">
    #               <string>el</string>
    #             </test>
    #             <edit mode="prepend" name="family">
    #               <string>Gentium</string>
    #             </edit>
    #           </match>
    #           <match>
    #             <test compare="contains" name="lang">
    #               <string>grc</string>
    #             </test>
    #             <edit mode="prepend" name="family">
    #               <string>Gentium</string>
    #             </edit>
    #           </match>
    #           <!-- Default monospace fonts -->
    #           <match>
    #             <test compare="contains" name="lang">
    #               <string>el</string>
    #             </test>
    #             <test qual="any" name="family">
    #               <string>monospace</string>
    #             </test>
    #             <edit name="family" mode="prepend" binding="same">
    #               <string>Iosevka Nerd Font</string>
    #             </edit>
    #           </match>
    #           <match>
    #             <test compare="contains" name="lang">
    #               <string>grc</string>
    #             </test>
    #             <test qual="any" name="family">
    #               <string>monospace</string>
    #             </test>
    #             <edit name="family" mode="prepend" binding="same">
    #               <string>Iosevka Nerd Font</string>
    #             </edit>
    #           </match>
    #           <!-- Remove all other monospace fonts from Greek Unicode ranges -->
    #           <match>
    #             <test target="font" name="family" compare="not_eq">
    #             <string>Iosevka Nerd Font</string>
    #             </test>
    #             <test qual="any" name="family">
    #               <string>monospace</string>
    #             </test>
    #             <edit name="charset" mode="assign">
    #             <!-- Greek and Coptic -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0x0370</int>
    #                 <int>0x03FF</int>
    #               </range>
    #             </minus>
    #             <!-- Phonetic Extensions -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0x1D00</int>
    #                 <int>0x1D7F</int>
    #               </range>
    #             </minus>
    #             <!-- Phonetic Extensions Supplement -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0x1D80</int>
    #                 <int>0x1DBF</int>
    #               </range>
    #             </minus>
    #             <!-- Greek Extended -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0x1F00</int>
    #                 <int>0x1FFF</int>
    #               </range>
    #             </minus>
    #             <!-- Letterlike Symbols -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0x2100</int>
    #                 <int>0x214F</int>
    #               </range>
    #             </minus>
    #             <!-- Latin Extended-E -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0xAB30</int>
    #                 <int>0xAB6F</int>
    #               </range>
    #             </minus>
    #             <!-- Ancient Greek Numbers -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0x10140</int>
    #                 <int>0x1018F</int>
    #               </range>
    #             </minus>
    #             <!-- Ancient Symbols -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0x10190</int>
    #                 <int>0x101CF</int>
    #               </range>
    #             </minus>
    #             <!-- Ancient Greek Musical Notation -->
    #             <minus>
    #               <name>charset</name>
    #               <range>
    #                 <int>0x1D200</int>
    #                 <int>0x1D24F</int>
    #               </range>
    #             </minus>
    #           </edit>
    #         </match>
    #         <!-- Add monospace font to Greek Unicode ranges -->
    #         <match>
    #           <test qual="any" name="family">
    #             <string>monospace</string>
    #           </test>
    #           <edit name="family" mode="prepend" binding="same">
    #             <string>Iosevka Nerd Font</string>
    #           </edit>
    #             <edit name="charset" mode="assign">
    #             <!-- Greek and Coptic -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0x0370</int>
    #                 <int>0x03FF</int>
    #               </range>
    #             <!-- Phonetic Extensions -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0x1D00</int>
    #                 <int>0x1D7F</int>
    #               </range>
    #             <!-- Phonetic Extensions Supplement -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0x1D80</int>
    #                 <int>0x1DBF</int>
    #               </range>
    #             <!-- Greek Extended -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0x1F00</int>
    #                 <int>0x1FFF</int>
    #               </range>
    #             <!-- Letterlike Symbols -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0x2100</int>
    #                 <int>0x214F</int>
    #               </range>
    #             <!-- Latin Extended-E -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0xAB30</int>
    #                 <int>0xAB6F</int>
    #               </range>
    #             <!-- Ancient Greek Numbers -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0x10140</int>
    #                 <int>0x1018F</int>
    #               </range>
    #             <!-- Ancient Symbols -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0x10190</int>
    #                 <int>0x101CF</int>
    #               </range>
    #             <!-- Ancient Greek Musical Notation -->
    #               <name>charset</name>
    #               <range>
    #                 <int>0x1D200</int>
    #                 <int>0x1D24F</int>
    #               </range>
    #           </edit>
    #         </match>
    #       </fontconfig>
    #     '';
    #   };
    # };
  };

  # Touchpad gestures
  services.fusuma = {
    enable = true;
    settings = { };
  };

  # cloud file storage
  services.dropbox = {
    enable = true;
  };

  # tldr - simplified man pages
  services.tldr-update.enable = true;

  # pomodoro timer service
  services.tomat = {
    enable = true;
    settings = {
      notification = {
        enabled = true;
      };
      sound = {
        enabled = true;
      };
      timer = {
        auto_advance = false;
        break = 5;
        work = 25;
      };
    };
  };

  # image viewer
  programs.swayimg = {
    enable = true;
    # hide the text overlay on start
    initLua = ''
      swayimg.text.visible = false
    '';
  };

  # Web browsers
  programs.firefox.enable = true;
  programs.chromium.enable = true;

  # Shells
  # shells must be enabled for shell tool integrations to work
  programs.bash.enable = true;
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    plugins = [
      {
        name = "fzf-tab";
        src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
      }
    ];
    # enable jumping between prompts with foot term
    initContent = ''
      precmd() {
      print -Pn "\e]133;A\e\\"
      }
    '';
  };
  programs.nushell = {
    enable = true;
    # plugins = with pkgs.nushellPlugins; [ polars ]; # causes a build break
    extraConfig = ''
      # remove startup message
      $env.config.show_banner = false
    '';
  };
  home.shellAliases = {
    cat = "bat";
    top = "btop";
  };

  ### Shell Tools
  # "top" alternative
  programs.btop = {
    enable = true;
    settings = {
      #* Name of a btop++/bpytop/bashtop formatted ".theme" file, "Default" and "TTY" for builtin themes.
      #* Themes should be placed in "../share/btop/themes" relative to binary or "$HOME/.config/btop/themes"
      # color_theme = "gruvbox_material_dark";

      #* If the theme set background should be shown, set to False if you want terminal background transparency.
      theme_background = true;

      #* Sets if 24-bit truecolor should be used, will convert 24-bit colors to 256 color (6x6x6 color cube) if false.
      truecolor = true;
    };
  };

  # "ls" alternative
  programs.eza = {
    enable = true;
    git = true;
    icons = "auto";
    extraOptions = [
      "--oneline"
      "--no-symlinks"
      "--group-directories-first"
      "--header"
      "--ignore-glob=.git|.DS_Store"
    ];
  };

  programs.dircolors = {
    enable = true;
  };

  # "cat" alternative
  programs.bat = {
    enable = true;
  };

  # doom emacs dependency
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    silent = true;
  };
  programs.devenv = {
    enable = true;
  };

  # CLI git UI
  programs.lazygit = {
    enable = true;
  };

  # Shell prompt
  # programs.starship = {
  #   enable = true;
  #   # settings = {
  #   #   scan_timeout = 500;
  #   # };
  # };
  programs.oh-my-posh = {
    enable = true;
    useTheme = "spaceship";
  };

  # "find" alternative
  programs.fd = {
    enable = true;
  };

  # File explorer
  programs.yazi = {
    enable = true;
    settings = {
      opener = {
        edit = [
          # using $EDITOR wasn't creating a new frame
          # even though that works with other programs
          # set it here manually to fix the issue
          {
            run = "emacsclient --create-frame %s";
            # lock the file browser until finished editing
            block = true;
          }
        ];
      };
    };
  };
  programs.superfile = {
    enable = true;
  };

  # terminal multiplexer
  programs.herdr = {
    enable = true;
  };

  # CLI fuzzy finder
  programs.fzf = {
    enable = true;
  };

  # CD alternative
  programs.zoxide = {
    enable = true;
    options = [ "--cmd cd" ];
  };

  programs.readline = {
    enable = true;
    # enable jumping between prompts with foot term
    # should work for bash and maybe others
    extraConfig = ''
      $if term=foot
      set show-mode-in-prompt on
      set emacs-mode-string "\1\e]133;A\e\\\2"
      # Uncomment and/or adjust if you're using the vi editing-mode.
      # set vi-cmd-mode-string "\1\e]133;A\e\\\2"
      # set vi-ins-mode-string "\1\e]133;A\e\\\2"
      $endif
    '';
  };

  # jq JSON processor
  programs.jq.enable = true;
  # jq playground
  programs.jqp.enable = true;

  # terminal emulator
  programs.alacritty = {
    enable = true;
    settings = {
      general.import = [ "${config.xdg.configHome}/alacritty/dank-theme.toml" ]; # DankMaterialShell Theme
      # background transparency
      window.opacity = 0.95;
      font.normal = {
        family = "monospace";
        style = "Regular";
      };
      font.size = 14.0;
    };
  };
  programs.foot = {
    # URL mode is activated with ctrl+shift+o by the way
    # man foot has more info
    enable = true;
    server.enable = true;
    settings = {
      main = {
        font = "monospace:size=14";
      };
      colors-dark = {
        alpha = 0.95;
      };
      key-bindings = {
        scrollback-up-page = "Control+Shift+k";
        scrollback-up-half-page = "Control+u";
        scrollback-up-line = "Control+k";
        scrollback-down-page = "Control+Shift+j";
        scrollback-down-half-page = "Control+d";
        scrollback-down-line = "Control+j";
        scrollback-home = "Control+Shift+a";
        scrollback-end = "Control+Shift+e";
      };
    };
  };
  programs.ghostty = {
    enable = true;
    systemd.enable = true;
    clearDefaultKeybinds = true;
    settings = {
      background-opacity = 0.95;
      font-family = "monospace";
      font-size = 14;
      link-previews = true;
      keybind = [
        "ctrl+shift+,=reload_config"
        "ctrl+,=open_config"
        "copy=copy_to_clipboard:mixed"
        "paste=paste_from_clipboard"
        "ctrl+shift+c=copy_to_clipboard:mixed"
        "ctrl+shift+v=paste_from_clipboard"
        "ctrl+==increase_font_size:1"
        "ctrl++=increase_font_size:1"
        "ctrl+-=decrease_font_size:1"
        "ctrl+0=reset_font_size"
        "shift+arrow_left=adjust_selection:left"
        "shift+arrow_right=adjust_selection:right"
        "shift+arrow_up=adjust_selection:up"
        "shift+arrow_down=adjust_selection:down"
        "alt+a=adjust_selection:beginning_of_line"
        "alt+e=adjust_selection:end_of_line"
        "alt+u=scroll_page_up"
        "alt+d=scroll_page_down"
        "ctrl+shift+a=scroll_to_top"
        "ctrl+shift+e=scroll_to_bottom"
        "ctrl+shift+k=jump_to_prompt:-1"
        "ctrl+shift+j=jump_to_prompt:1"
        "ctrl+shift+f=start_search"
        "escape=end_search"
        "ctrl+shift+i=inspector:toggle"
        "ctrl+shift+p=toggle_command_palette"
        "ctrl+shift+y=copy_url_to_clipboard"
        "ctrl+shift+8=search_selection"
        "ctrl+shift+n=navigate_search:previous"
        "ctrl+n=navigate_search:next"
        "ctrl+slash=scroll_to_selection"
      ];
    };
  };
  programs.kitty = {
    enable = true;
    font = {
      name = "monospace";
      size = 14;
    };
    settings = {
      background_opacity = 0.95;
    };
    extraConfig = ''
      include dank-tabs.conf
      include dank-theme.conf
    '';
  };

  # version control
  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "29664619+gabesaenz@users.noreply.github.com";
      };
      # credential.helper = "osxkeychain";
      init.defaultBranch = "main";
    };
    # ignores = [ ".DS_Store" ];
  };

  # Email
  programs.mu.enable = true;
  services.mbsync.enable = true;
  programs.mbsync.enable = true;
  programs.offlineimap.enable = true; # doom emacs mu4e dependency
  programs.msmtp.enable = true;
  accounts.email = {
    maildirBasePath = ".mail";
    accounts.gmx = {
      primary = true;
      address = "gabriel.saenz@gmx.de";
      userName = "gabriel.saenz@gmx.de";
      passwordCommand = "pass gmx";
      realName = "Gabriel Saenz";
      imap.host = "imap.gmx.net";
      smtp.host = "mail.gmx.net";
      offlineimap.enable = true;
      msmtp.enable = true;
      mbsync = {
        enable = true;
        create = "both";
        expunge = "both";
        patterns = [ "*" ];
      };
    };
  };

  # text editor
  programs.helix = {
    enable = true;
  };

  # Plover stenography
  programs.plover = {
    enable = true;
    # Select individual plugins to include
    package = inputs.plover-flake.packages.${pkgs.stdenv.hostPlatform.system}.plover.withPlugins (
      ps: with ps; [
        # plover-lapwing-aio
      ]
    );

    # Or, use `plover-full` if you want Plover with all the plugins installed:
    # package = inputs.plover-flake.packages.${pkgs.stdenv.hostPlatform.system}.plover-full;

    # Example settings given in installation instructions
    settings = {
      "Startup" = {
        "start minimized" = true;
      };
      "Machine Configuration" = {
        machine_type = "Gemini PR";
        auto_start = true;
      };
      # "Output Configuration".undo_levels = 100;
      # Configure the input device or it won't actually work
      "Gemini PR".port = "/dev/serial/by-id/usb-ZSA_Technology_Labs_Moonlander_Mark_I_vqdxO_Eexnev-if02";
      "System: English Stenotype".dictionaries =
        ''[{"enabled": true, "path": "~/dotfiles/steno/typey-type-full.json"}, {"enabled": true, "path": "user.json"}, {"enabled": true, "path": "commands.json"}, {"enabled": false, "path": "main.json"}]'';
    };
  };

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';

    # set the order of stardict cli results
    ".config/sdcv_ordering".source = sdcv/sdcv_ordering;
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/gabe/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # required for fcitx in QT and GTK apps
    # unset these
    QT_IM_MODULE = "";
    GTK_IM_MODULE = "";

    # stardict CLI dictionaries folder
    STARDICT_DATA_DIR = "${config.home.homeDirectory}/Dictionaries/stardict";

    # default terminal
    # without this desktop entries for terminal based apps
    # were not working (e.g. yazi)
    TERMINAL = "footclient";

    # default email database location
    # used by mu
    MAILDIR = "${config.home.homeDirectory}/.maildir";
  };

  # Extra directories to prepend to {env}`PATH`.
  # These directories are added to the {env}`PATH` variable in a
  # double-quoted context, so expressions like `$HOME` are
  # expanded by the shell. However, since expressions like `~` or
  # `*` are escaped, they will end up in the {env}`PATH`
  # verbatim.
  home.sessionPath = [
    # cargo install path
    # this is where obscura is installed
    "$HOME/.cargo/bin"
  ];

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
