{ inputs, pkgs, ... }:
{
  home.packages = [ inputs.nur.packages.${pkgs.system}.robocode ];
}
