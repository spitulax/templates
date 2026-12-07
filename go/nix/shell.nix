{ self
, pkgs
, mkShell
, go
, gopls
, golangci-lint
}:
mkShell {
  name = "fooname-shell";
  nativeBuildInputs = [
    go
    gopls
    golangci-lint
  ];
  inputsFrom = [
    self.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
