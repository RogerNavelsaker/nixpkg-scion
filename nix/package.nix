{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "scion";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "scion";
    rev = "d337f71a56f03ff9e928741ccf5a6b030760ee16";
    hash = "sha256-mzYX3QylulE6azLWb7CPrbKyMy+oMrkUYKiQfHfFncY=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-TAZOYiKIJmPa4S8nO8x4j07mfdKf6iFv9LU38xl6mwo=";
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
