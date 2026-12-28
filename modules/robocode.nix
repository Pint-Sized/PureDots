{ inputs, pkgs, ... }:
{
  home.packages = [ inputs.nur.packages.${pkgs.stdenv.hostPlatform.system}.robocode ];
}
