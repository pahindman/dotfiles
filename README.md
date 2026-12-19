dotfiles
========

Configuration files

Installation
============

These files are intended to be installed in $HOME using GNU stow, for example:
```
$ stow -t ~ bash
```

A simple Makefile enables managing multiple packages at once.  By default the Makefile
operates on every package, but a `local_stow.mk` file can be used to override the default
lists of packages.
