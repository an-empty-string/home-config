{ pkgs, ... }:

{
  imports = [
    ./generated.nix
    ../modules/common.nix
    ../modules/server.nix
  ];

  networking.hostName = "trisfyi";
  time.timeZone = "Etc/UTC";

  # GRUB is bootloader - FIXME -> modules/server.nix
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";

  # Networking - static addressing
  networking.nameservers = [
    "2001:4860:4860::8888"
    "2001:4860:4860::8844"
    "199.195.255.68"
    "199.195.255.69"
  ];

  networking.interfaces.ens3 = {
    useDHCP = false;

    ipv4 = {
      addresses = [{
        address = "198.98.62.59";
        prefixLength = 24;
      }];
      routes = [{
        address = "0.0.0.0";
        prefixLength = 0;
        via = "198.98.62.1";
      }];
    };

    ipv6 = {
      addresses = [{
        address = "2605:6400:10:0ed9::1";
        prefixLength = 48;
      }];
      routes = [{
        address = "::";
        prefixLength = 0;
        via = "2605:6400:10::1";
      }];
    };
  };

  # Web server configuration
  security.acme.acceptTerms = true;
  security.acme.defaults.email = "acme-admin@tris.fyi";

  services.nginx = {
    enable = true;
    clientMaxBodySize = "64m";
    proxyTimeout = "300s";
    recommendedTlsSettings = true;
    recommendedProxySettings = true;

    virtualHosts."tris.fyi" = {
      forceSSL = true;
      enableACME = true;
      serverAliases = [ "www.tris.fyi" ];
      extraConfig = ''
        add_header X-Clacks-Overhead "GNU Kathryn Jeannette Wilson";
      '';
      locations."/" = {
        root = "/var/www";
      };
    };

    virtualHosts."f.tris.fyi" = {
      forceSSL = true;
      enableACME = true;
      locations."/" = {
        root = "/var/www/f";
      };
    };

    virtualHosts."districts.socialism.gay" = {
      forceSSL = true;
      enableACME = true;
      locations."/" = {
        proxyPass = "http://127.0.0.1:8089";
        extraConfig = ''
          if ($request_method = 'OPTIONS') {
            add_header 'Access-Control-Allow-Origin' '*';
            add_header 'Access-Control-Allow-Methods' 'GET, POST, OPTIONS';
            add_header 'Access-Control-Max-Age' 1728000;
            return 204;
         }

        add_header X-Clacks-Overhead "GNU Kathryn Jeannette Wilson";
        add_header 'Access-Control-Allow-Origin' '*';
        add_header 'Access-Control-Allow-Methods' 'GET, POST, OPTIONS';
        '';
      };
    };

    virtualHosts."walk.tris.fyi" = {
      forceSSL = true;
      enableACME = true;
      locations."/" = {
        proxyPass = "https://127.0.0.1:3030";
      };
    };

    virtualHosts."wiki.tris.fyi" = {
      forceSSL = true;
      enableACME = true;
      locations."/".extraConfig = "return 302 https://tris.fyi";
      locations."/FieldNotes/LegalName".extraConfig = "return 302 https://tris.fyi/blog/legal-name.html";
    };
  };

  # Firewall configuration
  networking.firewall.allowedTCPPorts = [
    22    # SSH
    80    # HTTP
    443   # HTTPS
    1965  # Gemini
  ];

  system.stateVersion = "21.11";
}
