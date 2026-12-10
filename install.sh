#!/bin/bash
# This script will setup a new home directory to point to ~/settings for overridden settings files

# The location of this repository.  Should be placed in ~/settings
SETTINGS=settings

# These files will be linked to ~ with a period prepended
CONFIG_FILES='
  bashrc
  inputrc
  profile
  tmux.conf
  vimrc
'

# These directories will be linked to ~/.config
CONFIG_DIRS='
  alacritty
  fuzzel
  hypr
  mako
  sway
  terminator
  waybar
'

BIN_FILES='
  ddo
  ggo
  vv
'

# These files will be linked to ~/.claude
CLAUDE_FILES='
  CLAUDE.md
'

cd ~
mkdir -p ~/.config ~/bin ~/.claude

# Remove links left behind by files that have since been removed from this repository
for f in .[!.]* .config/* bin/* .claude/*; do
  if [ -L "$f" ] && [ ! -e "$f" ]; then
    case "$(readlink "$f")" in
      $SETTINGS/*|../$SETTINGS/*|$HOME/$SETTINGS/*)
        echo "Removing stale link $f"
        rm "$f"
        ;;
    esac
  fi
done

for f in $CONFIG_FILES; do
  if [ ! -e .$f ]; then
    echo "Linking $f"
    ln -s $SETTINGS/$f .$f
  else
    echo "File $f already exists"
  fi
done

cd ~/.config

for d in $CONFIG_DIRS; do
  if [ ! -e $d ]; then
    echo "Linking $d"
    ln -s ../$SETTINGS/$d .
  else
    echo "Directory $d already exists"
  fi
done

cd ~

for f in $BIN_FILES; do
  if [ ! -e bin/$f ]; then
    echo "Linking bin/$f"
    ln -s ~/$SETTINGS/bin/$f bin/$f
  else
    echo "File bin/$f already exists"
  fi
done

for f in $CLAUDE_FILES; do
  if [ ! -e .claude/$f ]; then
    echo "Linking .claude/$f"
    ln -s ~/$SETTINGS/claude/$f .claude/$f
  else
    echo "File .claude/$f already exists"
  fi
done
