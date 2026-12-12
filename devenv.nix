{pkgs, ...}: {
  languages.dart.enable = true;
  packages = with pkgs; [
    flutterPackages.v3_50
  ];
}
