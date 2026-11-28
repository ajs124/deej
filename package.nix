{ buildGoApplication
, pkg-config
, pcre2
, buildType ? "release" }:

buildGoApplication rec {
  pname = "deej";
  version = "0.10.0";
  src = ./.;
  pwd = ./.;

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    pcre2
  ];

  subPackages = [ "pkg/deej/cmd" ];

  ldflags = [
    "-X main.buildType=${buildType}"
  ];

  postInstall = ''
    mv $out/bin/cmd $out/bin/${pname}
  '';
}
