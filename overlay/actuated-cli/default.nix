{ buildGoModule
, fetchFromGitHub
, ...
}:

buildGoModule rec {
  pname = "actuated-cli";
  version = "0.2.18";

  src = fetchFromGitHub {
    owner = "self-actuated";
    repo = "actuated-cli";
    rev = "v${version}";
    sha256 = "sha256-xsAGLuM3O/9Dh9BUe+d6z2n1amonibywaz1f7u3/eu4=";
  };

  vendorHash = null;

  ldflags = [
    "-s"
    "-w"
  ];

  subPackages = [ "." ];
}
