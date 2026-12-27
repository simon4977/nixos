{
  flake.modules.nixos.battery-charge-thresholds =
    { pkgs, ... }:
    let
      startThreshold = 50;
      stopThreshold = 80;
      setThresholds = pkgs.writeShellScript "set-battery-charge-thresholds" ''
        for battery in /sys/class/power_supply/BAT*; do
          [ -e "$battery/charge_control_end_threshold" ] || continue
          if [ -e "$battery/charge_control_start_threshold" ]; then
            echo ${toString startThreshold} > "$battery/charge_control_start_threshold"
          fi
          echo ${toString stopThreshold} > "$battery/charge_control_end_threshold"
        done
      '';
    in
    {
      systemd.services.battery-charge-thresholds = {
        wantedBy = [
          "multi-user.target"
          "suspend.target"
          "hibernate.target"
          "suspend-then-hibernate.target"
          "hybrid-sleep.target"
        ];
        after = [
          "multi-user.target"
          "suspend.target"
          "hibernate.target"
          "suspend-then-hibernate.target"
          "hybrid-sleep.target"
        ];
        serviceConfig = {
          Type = "oneshot";
          ExecStart = setThresholds;
        };
      };
    };
}
