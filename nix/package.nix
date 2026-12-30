{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "scion";
  version = "0.1.0-020a92bb";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "scion";
    rev = "020a92bbe1de072485413ba6dc1192ae5bfa8864";
    hash = "sha256-dycAfL+gNLeONpd6gDACj2BDWWR0buaD7IKcBFv7zxU=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-Cv6e01hy2xXwmja+JpKKeTEuHseG6DnguTrIMGAKiyI=";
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
