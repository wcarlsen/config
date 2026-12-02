{pkgs, ...}: {
  home.packages = with pkgs; [
    (darktable.override {withAi = true;})
  ];
}
