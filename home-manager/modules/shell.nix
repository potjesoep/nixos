{ pkgs, ... }:

{
  # enable fish with starship and colored command output
  programs.fish = {
    enable = true;
    plugins = [
      { name = "grc"; src = pkgs.fishPlugins.grc.src; }
      { name = "colored-man-pages"; src = pkgs.fishPlugins.colored-man-pages.src; }
    ];
    functions = {
      ap = "adb push $argv /sdcard/Download";
    };
    shellAliases = {
      cgt = "sensors | rg 'Tctl|junction'";
      dcrs = "time rsync -hvrltD --modify-window=1 --stats --info=progress2 '/run/media/cuddles/disk/' '/mnt/media/Photos/Sony/'";
      dcum = "umount /run/media/cuddles/disk/";
      fb = "fastboot boot";
      fprs = "time rsync -hvrltD --modify-window=1 --stats --info=progress2 '/run/media/cuddles/MOOSIC/Photos/' '/mnt/media/Photos/Flipphone/'";
      fpum = "umount /run/media/cuddles/MOOSIC";
      hbrs = "time rsync -hvrltD --modify-window=1 --stats --info=progress2 '/mnt/media/magnum_opus/' '/run/media/cuddles/android/Music/'";
      hbum = "umount /run/media/cuddles/android";
      hr = "home-manager switch --flake .#cuddles";
      lg = "sudo nix-env -p /nix/var/nix/profiles/system --list-generations";
      nfu = "git pull && nix flake update && git add . && git commit -m 'chore: update nix flake' && git push";
      rbbu = "time rsync -hvrltD --del --exclude=Music_curated --exclude=Speakertapes --modify-window=1 --stats --info=progress2 '/run/media/cuddles/rockbox/' '/home/cuddles/Backups/rbbackup/'";
      rbrs = "time rsync -hvrltD --modify-window=1 --stats --info=progress2 '/mnt/media/Music_curated/' '/run/media/cuddles/rockbox/Music_curated/'";
      rbsb = "rb-scrobbler -f '/run/media/cuddles/rockbox/.scrobbler.log' -n delete-on-success -o +2";
      rbum = "umount /run/media/cuddles/rockbox";
      sr = "sudo nixos-rebuild switch";
    };
  };
}
