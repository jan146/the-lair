{ config, lib, ... }:
let
  withBlocklist = import ./nginx-blocklist.nix;
  interfaceLan = config.networking.defaultGateway.interface;
  interfaceWg = "wg0";
  interfaces = lib.strings.join "," [ interfaceLan interfaceWg ];
  overlayPiholeFtl = final: prev: {
    pihole-ftl = prev.pihole-ftl.overrideAttrs (old: {
      env = (old.env or {}) // {
        NIX_CFLAGS_COMPILE = "${old.env.NIX_CFLAGS_COMPILE or ""} -Wno-error=unused-but-set-variable";
      };
    });
  };
in
{
  nixpkgs.overlays = [ overlayPiholeFtl ];
  services = {
    pihole-ftl = {
      enable = true;
      # queryLogDeleter.enable = true;
      openFirewallDNS = true;
      lists = [
        {
          url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
          type = "block";
          enabled = true;
          description = "Steven Black's HOSTS";
        }
        {
          url = "https://media.githubusercontent.com/media/zachlagden/Pi-hole-Optimized-Blocklists/main/lists/all_domains.txt";
          type = "block";
          enabled = true;
          description = "zachlagden's optimized blocklist";
        }
        {
          url = "https://raw.githubusercontent.com/furkan-bayrak/lg-tv-blocklist/main/lists/safe-domains.txt";
          type = "block";
          enabled = true;
          description = "LG tv blocklist, safe version (shouldn't break apps)";
        }
      ];
      settings = {
        # misc.readOnly = false;
        dns = {
          domainNeeded = true;
          upstreams = ["9.9.9.9" "1.1.1.1" "8.8.8.8"];
          hosts = [ "192.168.0.239 proxmox.internal" ];
          queryLogging = false;
          listeningMode = "BIND";
          interface = interfaces;
        };
        misc.privacylevel = 3;
        webserver = {
          api = {
            # To manage the web login:
            # 1) Temporarily set misc.readOnly to false in
            #    configuration.nix and switch to it.
            # 2) Manually set a password:
            #    Pi-hole web console > Settings > All settings >
            #    Webserver and API > webserver.api.password > Value: ******
            # 3) Read the generated hash:
            #    sudo pihole-FTL --config webserver.api.pwhash
            pwhash = "$BALLOON-SHA256$v=1$s=1024,t=32$siKXmd1lzdoO5rw0biqjSQ==$/kvNPNVckVSh112Xr2WRqNNCZdrvIEBq4dMfaRp4crY=";
          };
        };
      };
    };

    pihole-web = {
      enable = true;
      ports = [3002];
    };
  };

  # The following silences a benign FTL.log warning:
  # WARNING API: Failed to read /etc/pihole/versions (key: internal_error)
  systemd.tmpfiles.rules = [
    # Type Path Mode User Group Age Argument
    "f /etc/pihole/versions 0644 pihole pihole - -"
  ];

  services.nginx = {
    virtualHosts."pihole.${config.domainName}" = withBlocklist {
      enableACME = true;
      forceSSL = true;
      locations."/" = {
        proxyPass = "http://127.0.0.1:3002";
      };
    };
  };
}

