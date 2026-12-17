{ appimageTools, fetchurl }:

appimageTools.wrapType2 rec {
  pname = "workflowy";
  version = "4.3.2612110552";

  src = fetchurl {
    url = "https://github.com/workflowy/desktop/releases/download/v${version}/WorkFlowy-x86_64.AppImage";
    sha256 = "0pcwxmns2h84h1vdg0l9lzqxr2k457zi2aqr1dcdb30wwqfvjpq2";
  };
}
