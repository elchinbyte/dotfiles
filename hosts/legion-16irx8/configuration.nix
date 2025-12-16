{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "legion";
  
  networking.networkmanager.enable = true;

  time.timeZone = "America/New_York";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  services.xserver.enable = true;

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  hardware.graphics = {
	enable = true;
	enable32Bit = true;
  };

  hardware.nvidia = {
	open = false;
	modesetting.enable = true;
  };

  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;
  services.xserver.videoDrivers = [
	"modesetting"
	"nvidia"
  ];

  hardware.nvidia.prime = {
	offload = {
	enable = true;
	enableOffloadCmd = true;
  	};
	
	intelBusId = "PCI:0:2:0";
	nvidiaBusId = "PCI:1:0:0";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

  services.power-profiles-daemon.enable = false;

  services.tlp = {
	enable = true;
      	settings = {
	CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
        CPU_ENERGY_PERF_POLICY_ON_AC = "performance";

        CPU_MIN_PERF_ON_AC = 0;
        CPU_MAX_PERF_ON_AC = 100;
        CPU_MIN_PERF_ON_BAT = 0;
        CPU_MAX_PERF_ON_BAT = 20;

       START_CHARGE_THRESH_BAT0 = 40;
       STOP_CHARGE_THRESH_BAT0 = 80; 

      TLP_DEFAULT_MODE = "BAT";
      TLP_PERSISTENT_DEFAULT = 1;
	};
  };

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users.elchin = {
    isNormalUser = true;
    description = "Elchin";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      thunderbird
    ];
  };

  users.defaultUserShell = pkgs.zsh;

  programs.firefox.enable = true;

  programs.zsh = {
	enable = true;
	enableCompletion = true;
	autosuggestions.enable = true;
	syntaxHighlighting.enable = true;
	ohMyZsh = {
		enable = true;
		plugins = [
			"git"
			"z"
		];
	theme = "agnoster";
	};
  };

  services.postgresql = {
	enable = true;
	package = pkgs.postgresql_17;
	ensureDatabases = [ "postgres" ];
	authentication = pkgs.lib.mkOverride 10 ''
        #type database  DBuser  auth-method
        local all       all     trust 
        '';
   }; 

   nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
 
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
  vim
  git
	vscode
	neofetch
	fastfetch
	starship
	zoxide
	fzf
	alacritty
	telegram-desktop
	google-chrome
	python313
	pciutils
	wakatime-cli
  ];

  system.stateVersion = "25.11";
}