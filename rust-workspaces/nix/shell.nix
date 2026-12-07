{ pkgs
, myLib
, craneLib
, rust-analyzer
, cargo-hakari
, cargo-nextest
}:
craneLib.devShell {
  name = "fooname-shell";
  nativeBuildInputs = [
    (myLib.rustToolchain pkgs)
    rust-analyzer
    cargo-hakari
    cargo-nextest
  ];
  inputsFrom = [
    (myLib.cargoArtifacts.overrideAttrs {
      cargoVendorDir = null;
    })
  ];
}
