{ config, pkgs, stable, unstable, ... }:

{
	#boot

	boot.loader = {
		systemd-boot.enable = true;
		efi.canTouchEfiVariables = true;
	};

	#security

	security = {
		sudo.enable = false;
		run0.enable = true;
	};

	#networking

	networking = {
		hostName = "dision";
		networkmanager.enable = true;
		firewall.enable = true;
	};

	#time zone

	time.timeZone = "America/Argentina/Buenos_Aires";

	#sound

	services.pulseaudio.enable = false;

	services.pipewire = {
		enable = true;
		alsa.enable = true;
		alsa.support32Bit = true;
		pulse.enable = true;
	};

	#keyboard and drivers

	console.keyMap = "la-latin1";

	services.xserver = {
		xkb = {
			layout = "latam";
			variant = "";
		};

		videoDrivers = ["nvidia"];
	};

	hardware.nvidia.open = true;

	hardware.graphics = {
		enable = true;
		enable32Bit = true;
	};

	#desktop

	services = {
		displayManager.gdm.enable = true;
		desktopManager.gnome.enable = true;
	};

	#GNOME debloat

	environment.gnome.excludePackages = with pkgs; [
		gnome-connections
		gnome-contacts
		gnome-music
		simple-scan
		snapshot
		epiphany
	];

	#users

	users.users."dision" = {
		isNormalUser = true;
		description = "dision";
		extraGroups = [ "networkmanager" "wheel" ];
	};

	#packages

	users.users."dision".packages = [
		stable.git
		stable.htop
		stable.fastfetch
		stable.aseprite
		stable.blender
		stable.librewolf
		unstable.gram
	];

	#misc

	nix.settings.experimental-features = ["nix-command" "flakes"];

	nixpkgs.config.allowUnfree = true;
	
	system.stateVersion = "26.11";
}
