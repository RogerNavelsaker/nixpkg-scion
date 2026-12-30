{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "scion";
  version = "0.1.0-b1eb2db7";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "scion";
    rev = "b1eb2db78dcf2db5ff850c410dee738cca60f339";
    hash = "sha256-o2P3BnMldyBDyZ8Z8xDPvtzVb1KEX9xLwwRiB0fJlBE=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-5icFljgKZWZoI+xQ5/7NZrf1oAkX2uunb98f0GsXTDU=";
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
