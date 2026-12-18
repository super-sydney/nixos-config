{
  config,
  pkgs,
  lib,
  ...
}:

{
  options.omnissa-horizon.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Enable Omnissa Horizon Client.";
  };

  config = lib.mkIf config.omnissa-horizon.enable {
    home.packages = with pkgs; [ omnissa-horizon-client ];
  };
}
