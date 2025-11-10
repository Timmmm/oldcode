# Oldcode

This is a stupid stupid thing to get extensions for old versions of VSCode.

## Why?

I have to work in a "secure chamber" which is a machine with no internet access that only has an old version of VSCode. I would like to use some extensions.

Unfortunately Microsoft removed the ability to easily download `.vsix` files from the extension store page (because they're bastards). There are some solutions for example [this pretty great Chrome extension](https://chromewebstore.google.com/detail/visual-studio-marketplace/pfnjpnflbdpmbpnifkdheagiilnhccgh). However all the existing solutions I found only let you download the latest or a very recent version.

There's no way to say "I need the to download the latest version that works with VSCode 1.73" (if you think that's old, these machines still run RHEL 7).

## The dumb solution

This creates a container, installs an old version of VSCode in it (thankfully that still works), and then tells VSCode to download an extension.

Finally since VSCode unzips the extension we zip it back up again into a `.vsix` file (which is really just a `.zip`).

## To use:

1. Install `podman`. Docker was giving me grief.

    sudo apt install podman

2. Build and run the container.

    make run

By default it will get the Python extension. You can get others via e.g.

    make run EXTENSION=ms-python.python

Eventually you should get some `.vsix` files out.
