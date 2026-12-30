{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "scion";
  version = "0.1.0-e1afaa0d";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "scion";
    rev = "e1afaa0d0b152ed8316e664006cb956b5db19611";
    hash = "sha256-WROTrti9XkGkFDVYLkCXj0DG1srFg7dBpd0UIUBuBtk=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-iX8CoDtyl94+D9LRquoqvUvVm8HzI/0nXltDaSJVNyo=";
    };
  };

  cargoBuildFlags = [ "--bin" "scion" ];
  doCheck = false;

  nativeBuildInputs = [ installShellFiles pkg-config ];
  buildInputs = [ zstd ];

  postInstall = ''
    "$out/bin/scion" completions bash > scion.bash
    "$out/bin/scion" completions zsh > _scion
    "$out/bin/scion" completions fish > scion.fish
    installShellCompletion --cmd scion \
      --bash scion.bash \
      --zsh _scion \
      --fish scion.fish
  '';

  meta = with lib; {
    description = "Git-native live-state handoff and session continuation CLI";
    homepage = "https://github.com/RogerNavelsaker/scion";
    mainProgram = "scion";
    platforms = platforms.linux ++ platforms.darwin;
  };
}
