{ buildGoModule, go_1_27, ... }:
buildGoModule.override { go = go_1_27; } {
  pname = "caddy-custom";
  version = "2.11.9";

  src = ./.;

  vendorHash = "sha256-cFsVu+ujj8HWmfyDvnrxOkCPYKpTcZRzQ3TMppcDHRA=";

  meta.mainProgram = "caddy";
}
