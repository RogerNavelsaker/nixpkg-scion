{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "scion";
  version = "0.1.0-20d6f707";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "scion";
    rev = "20d6f7070c19d01e797410ef16cb06686dbd3860";
    hash = "sha256-F9Pk+ZdpyCgC9TTkum8vjjDerqMihx0eKJh6nXdadk0=";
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
