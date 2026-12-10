{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    OVMF
    gnome-boxes
    qemu
    quickemu
    spice-gtk
    swtpm
    usbredir
  ];

  # add virtio-win iso to default pool
  systemd.tmpfiles.settings.virtio-win."/var/lib/libvirt/images/virtio-win.iso"."L+".argument = "${pkgs.virtio-win.src}";

  security.wrappers.spice-client-glib-usb-acl-helper = {
    owner = "root";
    group = "root";
    source = "${pkgs.spice-gtk}/bin/spice-client-glib-usb-acl-helper";
  };

  # Enable libvirtd, ovmf and virt-manager
  virtualisation = {
    spiceUSBRedirection.enable = true;
    libvirtd = {
      enable = true;
      qemu = {
        package = pkgs.qemu_kvm;
        runAsRoot = true;
        swtpm.enable = true;
        vhostUserPackages = with pkgs; [
          virtiofsd
        ];
      };
    };
  };
  programs.virt-manager.enable = true;
}
