{ ... }:

# For clonning repos, you must edit your ssh URL to
# especify which key will be used.
#
# Ray Account:
# git@github.com:<account>/
#
# darayor:
# git@github.com-personal:<account>/
#                  ^^^
#               ADD THIS SNIP

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        # Autoadd keys when starting ssh-agent
        # AddKeysToAgent = "yes";
      };

      # College account. Default (ray22933)
      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/college";
      };

      # Personal account (darayor)
      "github.com-personal" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/personal";
      };
    };
  };
}
