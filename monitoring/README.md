# Linux host monitoring

[Alloy](config.alloy) sends metrics to GreptimeDB every 15 seconds.
Use a unique hostname per machine and select it under **Instance** in the
[Perses dashboard](http://192.168.2.1:4000/dashboard/#/dashboard/perses?dashboard=nixos)
([JSON template](nixos.json)).

## NixOS

Run from the repository root.

```sh
sudo nixos-rebuild switch --flake .#desktop
```

## Arch Linux

Run from `monitoring/`. The install command backs up and replaces the existing config.

```sh
sudo pacman -S --needed grafana-alloy
grafana-alloy validate config.alloy
sudo install -D -b -m 0644 config.alloy /etc/grafana-alloy/config.alloy
sudo systemctl enable grafana-alloy
sudo systemctl restart grafana-alloy
```
