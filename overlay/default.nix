self: super: {
  glauth = super.callPackage ./pkgs/glauth {};
  workflowy = super.callPackage ./pkgs/workflowy {};

  keyd = super.keyd.overrideAttrs (old: {
    src = super.fetchFromGitHub {
      owner = "rvaiya";
      repo = "keyd";
      rev = "bcfb8bb3390cb293c0b2bc72f04fd0a339d7b1ca";
      hash = "sha256-QvQkG/g8by7eGNx9rvj1fh35DzUxmNyutqD/aG3ol94=";
    };

    postPatch = ''
      sed -i '2i DESTDIR=' Makefile

      ${old.postPatch}
    '';
  });

  weechat = super.weechat.override {
    configure = { availablePlugins, ...}: {
      plugins = with availablePlugins; [
        (python.withPackages (ps: with ps; [ websocket-client ]))
      ];
    };
  };
}
