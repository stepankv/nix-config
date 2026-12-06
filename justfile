set shell := ["bash", "-uc"]

[doc("List available recipes")]
default:
    @just --list

[arg("inputs", help="Input names to update; omit to update all inputs")]
[doc("Update flake inputs")]
update *inputs:
    nix flake update {{ inputs }}

[doc("Build and activate the NixOS configuration")]
[linux]
switch:
    sudo nixos-rebuild switch --flake .

[doc("Build and activate the nix-darwin configuration")]
[macos]
switch:
    sudo darwin-rebuild switch --flake .#workstation@macos

[arg("mode", pattern="travel|station", help="Charge mode: travel (100%) or station (80%)")]
[doc("Set the Framework battery charge limit")]
[linux]
charge-limit mode:
    sudo framework_tool --charge-limit={{ if mode == "travel" { "100" } else { "80" } }}

[doc("Format sources")]
fmt:
    @just --fmt
    nix fmt
