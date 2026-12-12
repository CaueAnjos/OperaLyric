{pkgs, ...}: {
  packages = with pkgs; [
    flutterPackages.v3_50
  ];
  env.FLUTTER_ROOT = "${pkgs.flutter}";
}
