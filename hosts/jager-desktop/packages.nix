{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.ollama ];
}
