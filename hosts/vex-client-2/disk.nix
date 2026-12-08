# Disk layout the install partitions and formats (disko). Written by vex.
{
  disko.devices.disk.main = {
    type = "disk";
    device = "/dev/vda";
    content = {
      type = "gpt";
      partitions = {
        bios = {
          size = "1M";
          type = "EF02";
        };
        root = {
          size = "100%";
          content = {
            type = "filesystem";
            format = "ext4";
            # With one CPU, udev can re-read the partition table after disko's
            # udevadm settle: the partition is gone for a moment as mkfs runs.
            preCreateHook = ''
              sleep 2
              udevadm settle --timeout 120
              for i in $(seq 30); do [ -e "$device" ] && break; sleep 1; done
            '';
            mountpoint = "/";
          };
        };
      };
    };
  };
}
