{ inputs, nixModules, homeModules, pkgs, ... }: {

  imports = [
    ./hardware-configuration.nix
    ./graphics.nix
  ];

  services.pipewire = {
    enable = true;
    pulse.enable = true;

    extraConfig.pipewire-pulse."10-reverse-stereo" = {
      "pulse.cmd" = [
        {
          cmd = "load-module";
          args = "module-remap-sink sink_name=reverse-stereo sink_properties=device.description=Reversed-Stereo master=alsa_output.pci-0000_10_00.4.analog-stereo channels=2 master_channel_map=front-right,front-left channel_map=front-left,front-right remix=no";
        }
      ];
    };
  };

  system.stateVersion = "25.11";
  
} 
