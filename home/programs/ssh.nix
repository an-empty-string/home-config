{ ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings."*" = {
      AddKeysToAgent = "no";
      Compression = "no";
      ControlMaster = "auto";
      ControlPath = "~/.ssh/master-%r@%n:%p";
      ControlPersist = "no";
      ForwardAgent = "no";
      HashKnownHosts = "no";
      ServerAliveCountMax = "3";
      ServerAliveInterval = "0";
      UserKnownHostsFile = "~/.ssh/known_hosts";
    };

    extraConfig = ''
      SetEnv TERM=xterm-256color
    '';
    includes = [ "config.d/*" ];
  };
}
