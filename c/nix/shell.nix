{ self
, pkgs
, mkShell
, clang-tools
, meson
, ninja
, pkg-config
}:
mkShell {
  name = "fooname-shell";
  nativeBuildInputs = [
    clang-tools
    meson
    ninja
    pkg-config
  ];
  inputsFrom = [
    self.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
