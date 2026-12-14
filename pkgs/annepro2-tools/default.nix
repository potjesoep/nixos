{
  lib,
  fetchFromGitHub,
  cacert,
  cargo,
  libusb1,
  pkg-config,
  rustPlatform,
  rustc,
}: 

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "annepro2_tools";
  version = "0.1.1";

  src = fetchFromGitHub {
    repo = "AnnePro2-Tools";
    owner = "OpenAnnePro";
    rev = "a13b82c362e928f4f867cb47d3644e07768b40a8";
    hash = "sha256-7zYXsh4p/Ys6e970Tquwvxs8/mL3ZN0xvGtJyAItl9Y=";
  };

  cargoHash = "sha256-K+4YOJuhDQlLuZvnriKBkwGnOO913YGiDt8UXw5ShtQ=";

  nativeBuildInputs = [
    cacert
    cargo
    libusb1
    pkg-config
    rustc
  ];
  env = {
    PKG_CONFIG_PATH = "${libusb1.dev}/lib/pkgconfig";
  };
})
