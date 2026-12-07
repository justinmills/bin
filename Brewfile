#
# My Brewfile
#
# Install via:
#   cd <this directory>
#   brew bundle
# Check current brew setup
#   brew bundle check --verbose
#
# Make sure to keep this up to date!
#
# You can use brew bundle dump to generate an updated Brewfile anywhere and
# diff it against this one.

# My usual list
brew "bash"
brew "bash-completion2"
brew "coreutils"
brew "direnv"
brew "dos2unix"
brew "git"
brew "jq"
brew "yq" # like jq, but for yaml
brew "the_silver_searcher"
brew "ripgrep"
brew "watch"
brew "pstree"
brew "gnupg"
brew "wget"
brew "telnet"
# For cli MFA support
brew "oath-toolkit"
brew "wget"
# To manage bluetooth "things"
brew "blueutil"
# To scan qr codes to get otp secrets
brew "zbar"

# These prefer install via pkg but this gets around the admin requirements for that?
brew "awscli"
brew "amazon-ecs-cli"
brew "openjdk"

# Virtual envs
brew "nvm"
brew "pyenv"
# pipenv installed separately

# (Spac)Emacs
# Get this from here: https://github.com/d12frosted/homebrew-emacs-plus
tap "d12frosted/emacs-plus"
cask "emacs-plus-app"

# Support for emacs things
# sql-mode (go to compile the sql formatter)
brew "ruby"
brew "go"
brew "goreleaser"
brew "ispell"
brew "cmake"
brew "libvterm"

# Font required by spacemacs
# At one point it required svn, but I don't think that's true anymore, so removing this
# brew "svn"
cask "font-source-code-pro"

# Databases
brew "sqlite"
#brew "freetds"
#brew "mongocli"
#brew "mongosh"
#brew "mysql"
#brew "mysql-client"
brew "postgresql@17"  # Mostly for psql command line
#brew "unixodbc"
#tap "microsoft/mssql-release"
#brew "microsoft/mssql-release/msodbcsql17"
#brew "microsoft/mssql-release/mssql-tools"

# For Terraform
tap "hashicorp/tap"
brew "tfenv"

# Authing into AWS via jumpcloud (SSO)
# brew "saml2aws"

# For manipulating images (mostly used on my home machine)
brew "imagemagick"
brew "exiftool"

# GitHub cli:
brew "gh"

# 1Password CLI
tap "1password/tap"
cask "1password-cli"

# For viewing markdown files
cask "qlmarkdown"

# Diff util?
brew "difftastic"

# ??
brew "pandoc"

# AI stuff
tap "anomalyco/tap"
brew "anomalyco/tap/opencode-v2"
cask "claude-code"
