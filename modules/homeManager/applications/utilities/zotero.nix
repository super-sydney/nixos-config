{
  config,
  pkgs,
  lib,
  ...
}:

{
  options.zotero.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Enable Zotero.";
  };

  config = lib.mkIf config.calibre.enable {
    home.packages = with pkgs; [ zotero ];
  };
}
