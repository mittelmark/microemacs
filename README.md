
## <img src="jasspa/pixmaps/me_s.png" />  Jasspa MicroEmacs 09 / [Jasspa MicroEmacs 2026](https://github.com/bjasspa/jasspa)

[![License](https://img.shields.io/badge/license-GPL2-lightgray.svg)](https://www.gnu.org/licenses/gpl.htm)
[![Release](https://img.shields.io/github/v/release/mittelmark/microemacs.svg?label=current+release)](https://github.com/mittelmark/microemacs/releases)
![Downloads Latest](https://img.shields.io/github/downloads/mittelmark/microemacs/latest/total)
![Downloads All](https://img.shields.io/github/downloads/mittelmark/microemacs/total)
![Commits](https://img.shields.io/github/commits-since/mittelmark/microemacs/latest)

![Ubuntu](https://github.com/mittelmark/microemacs/workflows/Binaries%20Ubuntu%20(linux-gcc)/badge.svg)
![AlpineLinux](https://github.com/mittelmark/microemacs/workflows/Binaries%20Alpine%20Linux%20(alpinelinux-gcc)/badge.svg)
![AlmaLinux](https://github.com/mittelmark/microemacs/workflows/Binaries%20AlmaLinux%20(almalinux-gcc)/badge.svg)
![ArchLinux](https://github.com/mittelmark/microemacs/workflows/Binaries%20Arch%20Linux%20(arch-gcc)/badge.svg)
![Linux i686](https://github.com/mittelmark/microemacs/workflows/Binaries%20Linux%20i686%20(debian-gcc)/badge.svg)
![FreeBSD](https://github.com/mittelmark/microemacs/workflows/Binaries%20FreeBSD%20(freebsd-gcc)/badge.svg)
![MacOS](https://github.com/mittelmark/microemacs/workflows/Binaries%20MacOS%20(macos-gcc)/badge.svg)
![Windows Winlibs](https://github.com/mittelmark/microemacs/workflows/Binaries%20Windows%20(windows-winlibs)/badge.svg)
![Windows Msys](https://github.com/mittelmark/microemacs/workflows/Binaries%20Windows%20(windows-msys2)/badge.svg)
![Windows Cygwin](https://github.com/mittelmark/microemacs/workflows/Binaries%20Windows%20(windows-cygwin)/badge.svg)

__MicroEmacs 09: Lightweight but powerful extensible terminal and GUI text editor with Emacs like keybindings providing menu support and having an extensible macro language.__

![MicroEmacs editing C++ with compiler diagnostics](images/me-cpp-exec.png)

> [!NOTE]
> New users should consider using [MicroEmacs 2026](https://github.com/bjasspa/jasspa) 
> which is adds as well
> SSL (https) and better  support . New development will take place mainly in the MicroEmacs 26  project.  
> Here we will add  mainly smaller improvements and bugfixes.  
> Currently FreeBSD, Vygwin 32 bit, Linux 32 bit, Linux kernel 4 builds are only  available  for
> MicroEmacs 09, so the binaries for this project here which you find below.

> [!CAUTION]
> New features since 2026 are coded partially using AI tools like Opencode and models like Pick Pickle and MiMo 2.5.
> The changes are carefully reviewed and a lot of manual editing of problematic model outputs is still done.

<a name="installation"> </a>
## Installation

### Unix systems<a name="unix"> </a>

Here in short the single file install command using a shell script for Unix systems like Linux, MacOS or FreeBSD and for Windows Cygwin or Windows Msys2:

```bash
bash -c "$(curl -fsSL https://github.com/mittelmark/microemacs/releases/latest/download/install.sh)"
source ~/.bashrc ## for the current session update the PATH settings
mecb -V
mewb -V
```

If you install the `mecb` and `mewb`  executables you at the same time install
an update script `mecb-update` which can be called to check for updates. Here a typical output:

```bash
$ mecb-update 
Found local mecb at: /home/dgroth/.local/bin/mecb
Existing version: 091226b6, Latest version: 091226b6
Installed version 091226b6 is up to date (>= 091226b6). Nothing to do.
```

You can  then  start  either  the  terminal  version  with the  command  
`mecb arguments`  or the  X11/Windows  version  with `mewb  arguments`.  
For  better display  and UTF-8 font  support you have to install the tool  `fc-list` on X11
systems  which should be installed  per default on many systems, if not try to
install the `fontconfig` package on your system.

On Cygwin Windows you might as well need to install `libxt6` for instance on MobaXterm you should execute 
`apt install libxt6` to run the `mewb` executable.

If you have already installed the native Windows builds of MicroEmacs on the
same machine, they can interfere with the Cygwin/MSYS2 installation because
their `mecb`/`mewb` executables are on the `PATH`. In that case run the
installer with a minimal `PATH` so only the Cygwin/MSYS2 tools are found:

```bash
export PATH=/bin:/usr/bin
apt install libxft2 fontconfig unzip
bash -c "$(curl -fsSL https://github.com/mittelmark/microemacs/releases/latest/download/install.sh)"
```

This unblocks the installation of `mecb`/`mewb` on MobaXterm, a Cygwin-based
terminal on Windows, when a native Windows build is also installed.

For versions before MicroEmacs 091226b6 a few workarounds (luit, xfontsel and
XLFD fonts) were required for UTF-8 terminals and better X11 font support.
These legacy notes are collected in [doc/RELEASES-old.md](doc/RELEASES-old.md).

<a name="spelling"> </a>
### Install Spelling Dictionaries

The spelling dictionaries for several languages can be downloaded manually and placed into the MicroEmacs `$user-path` folder from the release page of [v0.9.0](https://github.com/mittelmark/microemacs/releases/v0.9.0)
or by for Unix systems or Microsoft Cygwin using a bash install script like this:

```
bash -c "$(curl -fsSL https://github.com/mittelmark/microemacs/releases/latest/download/install-dict.sh)"
```

<a name="windows"> </a>
### Windows 10/11

> [!CAUTION]
> You can't run MicroEmacs 09 or MicroEmacs 25 currently easily on the same machine. If you installed ME 26 and it works fine,
> stick with it. MicroEmacs 09 is just thought as a fallback option when ME 25 does not work as expected.  In this case please fill
> an issue item on the [ME 25 project page](https://github.com/bjasspa/jasspa). 
> The Windows Cygwin  binaries can however be used in parallel to ME 25 Windows builds. 
> Cygwin binaries are installed as described above using the Bash install.sh script.


For a Windows installation you can do the following after opening a Powershell
Terminal and executing the following four lines of code:

```
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://github.com/mittelmark/microemacs/releases/latest/download/install-windows.ps1 | Invoke-Expression
mewb -V
mecb -V
```

The  executable  mewb is then in the PATH ($env:LOCALAPPDATA) and you can run it from any terminal
window or after pressing the Win-r combination and then typing mewb in the run
command line. There should be as well a start menu entry for the "MicroEmacs 09" executable.

Further since version 26-beta4 you can run the batch script `mecb-update.bat`
from a Windows terminal to check for updates of the installed executables.

<a name="troubleshooting"> </a>
### Troubleshooting

- **`mecb-update` not found** — `~/.local/bin` is not in your `PATH`. Add it to
  your shell config:

  ```bash
  export PATH="$HOME/.local/bin:$PATH"
  ```

- **Missing `unzip` or `curl`** — both are required by the installer:

  ```bash
  sudo apt install unzip curl      # Debian/Ubuntu
  sudo dnf install unzip curl      # Fedora
  brew install unzip curl          # macOS
  ```

- **Wrong version reported / force a reinstall** — the update check compares the
  output of `mecb -V`; remove the binaries and re-run the installer:

  ```bash
  rm ~/.local/bin/mecb ~/.local/bin/mewb
  bash -c "$(curl -fsSL https://github.com/mittelmark/microemacs/releases/latest/download/install.sh)"
  ```

- **AppImage: `dlopen(): error loading libfuse.so.2`** — AppImages built before
  2026-10-03 need the FUSE2 runtime; install it or unpack manually:

  ```bash
  sudo apt install libfuse2                              # Debian/Ubuntu
  ./Jasspa_MicroEmacs_<version>_<platform>_<arch>.AppImage --appimage-extract
  ```

  Current AppImages use a statically linked runtime and only need a setuid
  `fusermount`/`fusermount3` (the `fuse`/`fuse3` package).

## Table of Contents

- [Installation](#installation)
    - [Unix systems](#unix)
    - [Spelling Dictionaries](#spelling)
    - [Windows](#windows)
    - [Troubleshooting](#troubleshooting)
- [New Schemes](#Schemes)
- [Executable Types](#Types)
- [New Features](#Features)
- [Compilation](#compilation)
    - [Linux Debian/Ubuntu](#debian)
    - [Linux Fedora/Alma Linux/Red Hat](#redhat)
    - [Linux Manjaro/Arch](#manjaro)
    - [MacOS](#macos)
    - [Windows Cross Compilation](#crosswin)
    - [Windows Cygwin Compilation](#cygwin)
    - [MSYS2 Compilation](#msys2)
    - [FreeBSD Compilation](#freebsd)
- [Binaries Downloads](#Downloads)
    - [Experimental Preview](#experimental-preview)
- [Terminal issues](#terminal-issues)
- [Links](#links)

Extensible  Terminal and GUI text editor with Emacs feeling coming as a small, single
file  executable  for Windows,  Windows Cygwin, Windows-WSL, Linux, MacOS and FreeBSD.  

__Main features - Pros:__

- small!! and fast!!
- character based user interface working the same way in the terminal and in GUI mode 
- mouse support in Terminal and GUI versions
- menu entries for all main functions (Esc = in Terminal mode for menu, if mouse is disabled)
- Windows, Windows Cygwin, Linux, macOS and FreeBSD versions all working the same file
- inbuild help system
- single file install (2.5MB-4MB file size)
- Emacs-like (default), CUA, and Nano key emulation available
- extensible programming language
- themes, customizations, templates, snippets menu or GUI accessible
- for its size the text editor with most features without being bloated

__DEMO (Markdown browsing and editing):__

[![asciicast](https://asciinema.org/a/m9Pjw4BD2JsZrGht.svg)](https://asciinema.org/a/m9Pjw4BD2JsZrGht)

__FEATURE TOUR (Markdown, R Markdown, encodings, and built-in help):__

The [MicroEmacs feature-tour asciicast](images/microemacs-rmd-demo.cast) can
be played with `asciinema play`; see the
[step-by-step walkthrough](docs/microemacs-demo.md).

__Main Cons:__

- No softwrap (but automatic wrap is available)
- No line numbers left of buffer (but display of the current line number in the statusbar)

This  is a fork  of  [Jasspa  MicroEmacs](http://www.jasspa.com)  forked  from
[https://github.com/vitalyster/microemacs](https://github.com/vitalyster/microemacs).
It is an extended  version of the  MicroEmacs  2009 release which was the last
official release available at the website [http://www.jasspa.com](http://www.jasspa.com).

## Schemes
<a name="Schemes"> </a>

<img src="images/ayu-light.png" width="390px"/>&nbsp;&nbsp;<img src="images/dracula.png" width="390px"/>

Left the Ayu Light theme which is defined in the file [schemeal.emf](src/macros/schemeal.emf) and
right the popular "Dracula" theme which is defined in the file [schemedr.emf](src/macros/schemedr.emf).
See the folding feature for Markdown, in the image below (Dracula theme) the section
build is folded by the indicated three dots:

<img src="images/terminal-greek-text.png" width="390px"/>&nbsp;&nbsp;<img src="images/solarized-light-rcode.png" width="400px"/>

Left  Greek  Lipsum text in a ME  terminal  session as well displaying the menu.  On the
right the Solarized  Light theme showing R documentation  for the function pam
in the cluster package.

<a name="Types"> Executables  can be of three types:</a>

- _mec(b)_ - console  only (around 600kb without macro files)
- _mew(b)_ - X11/Windows  only (around  630kb without macro files)
- _mecw(b)_  Terminal and X11 enabled - for Mac with XQuartz and for Linux with X11
 (650kb w/o macro files)

The bfs  executables (mecb, mewb and mecwb) have as well all macro files, the internal help file and
the American  dictionary  embedded  (file size around  2.5-4.0Mb  depending on
the platform). For  simplicity reasons all downloads on the release page are bfs-builds, so single file installs.

<a name="Features">New Features</a>

In  comparison to the version at the Jasspa  website it contains the following
changes / extensions:

* improvements in the terminal mode:
    - UTF8 support
    - libXft with modern font rendering (thanks to Steven Phillips)
    - mouse support in the terminal
    - 16 instead of colors in terminal mode
    - clipboard support using terminal command line tools like xclip, wl-copy, pbpaste, clip.exe 
    - suspend emacs using alternative  terminal
* new command `mdview` which can switch between viewing, browsing and editing a set of Markdown files  
* basic git support with commands to add, commit and get status of files etc  
* easier addition of own user  templates with interactive  template  selection
  using the command "insert-template"
* support for Go, Tcl and Python and many other languages for linters and formatters, other programming
  languages on request using the command file-format, file-lint and file-exec
* more schemes  (themes): [Ayu  Light and Dark](https://github.com/ayu-theme/ayu-colors),
  [Dracula](https://github.com/dracula/dracula-theme), [Solarized Light and Dark](https://ethanschoonover.com/solarized/),
  Adwaita Dark and Light, Tango Light and Dark, Nord
* editor themes can be directly loaded from xrdb theme files like these from the [iTerm2-Color-Schemes repo](https://github.com/mbadolato/iTerm2-Color-Schemes/tree/master/xrdb)   
  using the _xrdb-scheme_ macro
* better support for TTF-fonts on X11 and their ISO-8859-1 .. 15 and Windows-Cp1252 encodings
* easier font-selection on X11 using _xfontsel_ from the _user-setup_ or using the _change-font-xfontsel_ macro 
* easier font resize on X11 (Mac and Linux) and Windows using Ctrl-Plus and Ctrl-Minus keys
* documenting ME macro functions as well with basic Markdown syntax - see _define-help_ help page
* much improved Markdown mode (folding, template file, syntax hilghlighting, outline
  in item list, embedding Tcl, Python, R and Dot code in fences with syntax highlight)
* improved Python, Shell, Tcl and R support with folding, item-list and abbreviations
* improved CUA bindings and jeany-bindings where CUA bindings (C-s, C-x, C-v etc are prefixed with C-j
  so that still all Emacs bindings  are available
* Linux, Windows, Windows Cygwin, Windows Msys2 and MacOS builds using Github actions
* updates on documentation  
* various code fixes to allow compilation on modern compilers
* fix for window resize on X11 and the Windows terminal

New important macro commands (see the internal help pages - version v09.12.24):

- `mdview` - Markdown browser, viewer and editor 
- `r-doc` - loading R documentation as hypertext help within ME
- `py-doc` - loading Python documentation within ME
- `change-font-size` can be done as well with key bindings `C-Plus` and `C-Minus`
- X11 only (Linux, MacOS)
    - `change-font-xfontsel` - direct font selection using _xfontsel_
    - `change-font-bold`
- `git-add`, `git-commit`, `git-status`, `git-diff`  etc    
- `execute-region` - for macro development
- `insert-template` - easier definition of user templates
- `xrdb-scheme` - load directly [xrdb color schemes]((https://github.com/mbadolato/iTerm2-Color-Schemes/tree/master/xrdb)   )
- `r-exec`,  `r-format`  and `r-lint` to execute, reformat or check R code for
  possible problems
- `py-exec`,  `py-format`  and `py-lint` to execute,  reformat or check Python code for
  possible problems
- `tcl-exec`,  `tcl-format`  and `tcl-lint` to execute,  reformat or check Tcl code for
- `go-exec`,  `go-format`  and `go-lint` to execute,  reformat or check Go code for
- `file-exec`, `file-lint`  and `file-format` generic forms of the previous mentioned language specific commands

## Compilation

<a name="debian"> </a>
### Debian Systems

Below you find links to prebuild  binaries.  If you prefer to compile the code
yourself here are the required  commands for a Debian or Debian derived system
like MX Linux, Linux Mint or Ubuntu system:

Let's first build a console version:

```bash
### install packages
sudo apt install git build-essential libz-dev libncurses-dev
### fetch repo
git clone https://github.com/mittelmark/microemacs.git
cd microemacs
### builds the bfs executable for making stand-alone mecb and mewb etc
make -f makefiles/unixgcc.gmk bfs/bin
### builds standalone mecb  executable (Terminal)
make -f makefiles/unixgcc.gmk mecb
```

You  should  now  have  files  like  `mec-VERSION-PLATFORM.bin`  (VERSION  and
PLATFORM are just  placeholders)  which are standalone  executable  which have
included all macro files, the help file and the American  dictionary and which
can be run in the terminal by simply executing it.

Try the version flag:

```bash
./mecb-VERSION-PLATFORM -V
```

Now lets  build  afterwards  a GUI only  (mewb)  and a  combined  GUI/terminal
version (mecwb) which can be run both as a terminal and as a X11 application.

```bash
### install packages for X11 build
sudo apt install libxt-dev libxft-dev pkgconf
### builds standalone mew executable (GUI)
make -f makefiles/unixgcc.gmk mewb
### builds combined standalone mecw executable (Terminal and GUI)
make -f makefiles/unixgcc.gmk mecwb
sudo apt install fontconfig  # fc-list - better font selection
sudo apt install x11-utils xfonts-utils ## xfontsel mkfontscale for using ttf fonts (not required anymore)
sudo apt install xclip ## for better clipboard support
sudo apt install wl-clipboard  ## if running Wayland desktop or window manager for copy and paste
```

<a name="redhat"> </a>
### Red Hat Systems

Here the steps  required to compile the editor on Red Hat compatible systems  like CentOS
or AlmaLinux, For Fedora builds replace `yum` with `dnf`:

```bash
### install make, unzip, gcc
sudo dnf install make zip unzip gcc zlib-devel ncurses-devel git
### fetch repo
git clone https://github.com/mittelmark/microemacs.git
cd microemacs
### builds the bfs executable for making stand-alone mecb and mewb etc
make -f makefiles/unixgcc.gmk bfs/bin
### builds standalone mecb  executable (Terminal)
make -f makefiles/unixgcc.gmk mecb
### install X11 developer files
sudo dnf install libXt-devel libXft-devel pkgconf
### builds standalone mew executable (GUI)
make -f makefiles/unixgcc.gmk mewb
### builds combined standalone mecw executable (Terminal and GUI)
make -f makefiles/unixgcc.gmk mecwb
### for more fonts and better font selection
sudo dnf install xorg-x11-apps ## xfontsel
sudo dnf install xorg-x11-fonts* ## Lucidatypewriter, Adobe courier
sudo dnf install wl-clipboard # if running Wayland for copy and paste support
```


<a name="manjaro"></a>

### Arch Systems like Manjaro Linux

Here the steps  required to compile the editor on Arch based systems like Manjaro.

```bash
### install make, unzip, gcc, etc
sudo pacman -S make gcc ncurses git zlib pkgconf libxft fontconfig xorg-xfontsel ttf-fira-mono
### fetch repo
git clone https://github.com/mittelmark/microemacs.git
cd microemacs
### builds the bfs executable for making stand-alone mecb and mewb etc
make -f makefiles/unixgcc.gmk bfs/bin
### builds standalone mecb  executable (Terminal)
make -f makefiles/unixgcc.gmk mecb
### install X11 developer files seems not required on Manjaro
### builds standalone mew executable (GUI)
make -f makefiles/unixgcc.gmk mewb
### builds combined standalone mecw executable (Terminal and GUI)
make -f makefiles/unixgcc.gmk mecwb
### for more fonts and better font selection (not really neccessary anymore)
xset fp rehash ## update the fontpath settings to the current session
```

<a name="macos"> </a>
### MacOS systems using MacPorts

Compilation on MacOS

One way to compile the code yourself on a MacOS system is to use the
[MacPorts](https://www.macports.org/) package manager and to install the
[XQuartz](https://www.xquartz.org) system for MacOS to run X11 applications on MacOS. That approach
should work any MacOS system from Catalina (MacOS 10.15) onwards and newer.

Here are the required install and make commands after intalling MacPorts and XQuartz:

```bash
sudo port install git curl fontconfig pkgconfig gcc15 ncurses Xft2 openssl xorg-libX11
git clone https://github.com/mittelmark/microemacs.git
### compile the barebone executables
make mec mew mecw
### compile the single file executables
make mecb mewb mecwb
```

You should then have the mec/mewb/mecwb executables in the project root folder.

<a name="crosswin"> </a>
### Cross-compilation on Linux for Windows:

You need the  Mingw32 GCC  compiler  and the Zip  library.  Here an install on
Fedora:

```
sudo dnf install mingw32-gcc mingw32-zlib
```

On Debian systems like Ubuntu:

```
sudo apt install build-essential mingw-w64 gcc-mingw-w64-i686 
sudo apt install libz-mingw-w64 libz-mingw-w64-dev
sudo apt install desktop-file-utils
```

Thereafter  you might  execute `make -f  linuxmingwgcc.gmk mecb mewb` to get all
binaries for Windows on your Linux machine.

If you place the file zlib1.dll and eventuall the file dssp-0.dll in the same folder as the executable that file should be run using wine directly
on a Linux system. To check the executable on Linux using wine you do
something like this:

```
MEPATH=Z:/home/username/workspace/microemacs/jasspa/macros wine ~/path/to/mew.exe
```

You can as well create an alias to shorten the command line.

<a name="cygwin"> </a>
### Compilation on Cygwin Windows

Here are the steps to compile on Cygwin Windows if using the apt-cyg / cyg package manager.

For Windows I used [MobaXterm](https://mobaxterm.mobatek.net/) version 25.2 for the compilation.

```
apt install git gcc-core make unzip git libncurses-devel libXt-devel zlib-devel \
    libxft-devel fontconfig
git clone https://github.com/mittelmark/microemacs.git
cd microemacs
## Or if git is not working or not installed (what was true for MobaXterm 25.2): 
## wget https://github.com/mittelmark/microemacs/archive/refs/heads/master.zip
## unzip master.zip && cd microemacs-master
make -f makefiles/unixgcc.gmk bfs/bin ## bfs tool for standalone MicroEmacs files
make -f makefiles/unixgcc.gmk mecb    ## console version
make -f makefiles/unixgcc.gmk mewb    ## X11 version
make -f makefiles/unixgcc.gmk mecwb   ## X11 and console version
## for better font support
apt install xfontsel mkfontscale xset
```

The  same  _unixgcc.gmk_  makefile  is  used  on  Cygwin  and  Linux,  the
platform  is detected  automatically,  the Cygwin output folders are named
_.cygwin-release-*_ and the Linux ones _.linuxgcc-release-*_.

<a name="msys2"> </a>
### Compilation on MSYS2 Windows

In an  [MSYS2](https://www.msys2.org)  shell (UCRT64, MINGW64, CLANG64 or
MSYS)  install  the  required  packages  and  build  with  the  same  _unixgcc.gmk_
makefile, the terminal console version only (no X11 libraries exist for MSYS2):

```bash
pacman -S make gcc ncurses-devel zlib-devel git
git clone https://github.com/mittelmark/microemacs.git
cd microemacs
make -f makefiles/unixgcc.gmk bfs/bin ## bfs tool for standalone MicroEmacs files
make -f makefiles/unixgcc.gmk mecb    ## console version
```

The executables are placed in a _.msysunix-release-*_ folder. For the Windows
GUI  version  (_mewb_)  use  the  native  Windows  build  from  the  download
section  above  or  cross-compile  it  on  Linux  with  _linuxmingwgcc.gmk_
(see the cross-compilation section above).


<a name="freebsd"> </a>
### FreeBSD and GhostBSD

If you  install  gcc on  FreeBSD it comes with the  ncurses  libraries
already included so for the compilation you install the following tools:

```bash
sudo pkg install curl gcc gmake zip
sudo pkg install libXt libX11 libXft pkgconf fontconfig
### GhostBSD as well: sudo pkg install -g 'GhostBSD*-dev'
```

Therafter  you  should be able to compile  the  application  using the
Makefile in the microemacs root project folder.

```bash
### compile the barebone executables
make -f makefiles/freebsd.mak mec mew mecw
### compile the standalone executables
make -f makefiles/freebsd.mak bfs/bin mecb mewb mecwb
```

The Makefile has the extension  `mak` as it can use the default `make`
utility from FreeBSD and does not need the gnu-make version `gmake`.

Plain  `make` in the  project  root  works  as  well,  the  root  `Makefile`
detects  the  platform  and  forwards  the  goals  to  `freebsd.mak`.

<a name="Downloads"> </a>

<a name="experimental-preview"> </a>
### Experimental weekly preview (devel)

[Open the Weekly Build Preview workflow](https://github.com/mittelmark/microemacs/actions/workflows/weekly-preview.yml)
and download artifacts from the latest successful run. This is an experimental
build from `devel`, not a GitHub Release; the installer and update scripts do
not install it. Workflow artifacts are retained for 14 days.

The preview targets macOS 26 (Intel and Apple silicon), Ubuntu 22.04
(x86_64 and AArch64), and Windows 10/11 (native MinGW UCRT64). It includes
`mecb` and `mewb` builds, plus Ubuntu 22.04 AppImages for x86_64 and AArch64.

Recent changes in the preview include:

- CUA emulation: `C-a` selects all in terminal and GUI mode; help and bookmark
  shortcuts use the shared `C-t` prefix, with toolbar and whitespace toggles
  on `C-t t` and `C-t s`, and occurrences on `F6`.
- `C-/` is available as an additional undo shortcut.
- Python file checking falls back to the standard-library `py_compile` when
  Ruff and Pylint are unavailable, with diagnostics converted to navigable
  file locations.

## Release: MicroEmacs 09 - v20261201

[Open the complete v20261201](https://github.com/mittelmark/microemacs/releases/tag/v20261201)

This Release adds:

- Improved CUA editing and undo bindings; `C-j` is the CUA prefix and `C-t`
  restores text transposition.
- JSON file support with bracket highlighting, linting and formatting through
  Python tooling.
- Safe external formatting through a temporary copy, so `file-format` leaves
  the original buffer unchanged on failure.
- Console menu and screen redraw fixes after file linting and formatting.
- UTF-8 spell replacement fixes for umlauts and other multibyte characters,
  plus automatic installation of missing dictionaries through user setup.
- German 1996 orthography support and Jupyter Notebook recognition as JSON.
- Improved build compatibility for older MacOS systems and the full Linux,
  macOS, FreeBSD and Windows build matrix.

| OS / platform | mecb (terminal) | mewb (GUI) | mecwb (terminal+GUI) |
|:--|:--:|:--:|:--:|
| Cygwin 3.3-i686 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/cygwin-3.3-i686-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/cygwin-3.3-i686-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/cygwin-3.3-i686-microemacs09-261201-mecwb.zip) |
| Cygwin 3.6-x86_64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/cygwin-3.6-x86_64-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/cygwin-3.6-x86_64-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/cygwin-3.6-x86_64-microemacs09-261201-mecwb.zip) |
| FreeBSD 14-amd64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/freebsd-14-amd64-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/freebsd-14-amd64-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/freebsd-14-amd64-microemacs09-261201-mecwb.zip) |
| FreeBSD 15-amd64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/freebsd-15-amd64-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/freebsd-15-amd64-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/freebsd-15-amd64-microemacs09-261201-mecwb.zip) |
| Fedora 28 i686 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-i686-fedora-28-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-i686-fedora-28-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-i686-fedora-28-microemacs09-261201-mecwb.zip) |
| AlmaLinux 9.9 x86_64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-x86_64-almalinux-9.9-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-x86_64-almalinux-9.9-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-x86_64-almalinux-9.9-microemacs09-261201-mecwb.zip) |
| AlmaLinux 9.9 aach64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-aarch64-almalinux-9.9-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-aarch64-almalinux-9.9-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-5-aarch64-almalinux-9.9-microemacs09-261201-mecwb.zip) |
| AlmaLinux 10.3 x86_64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-almalinux-10.3-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-almalinux-10.3-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-almalinux-10.3-microemacs09-261201-mecwb.zip) |
| AlmaLinux 10.3 aarch64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-aarch64-almalinux-10.3-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-aarch64-almalinux-10.3-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-aarch64-almalinux-10.3-microemacs09-261201-mecwb.zip) |
| Alpine 3.24 x86_64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-alpine-3.24-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-alpine-3.24-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-alpine-3.24-microemacs09-261201-mecwb.zip) |
| Debian 10 x86_64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-4-x86_64-debian-10-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-4-x86_64-debian-10-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-4-x86_64-debian-10-microemacs09-261201-mecwb.zip) |
| Debian 12 i686 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-i686-debian-12-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-i686-debian-12-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-i686-debian-12-microemacs09-261201-mecwb.zip) |
| Ubuntu 24.04 x86_64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-ubuntu-24.04-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-ubuntu-24.04-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-x86_64-ubuntu-26.04-microemacs09-261201-mecwb.zip) |
| Ubuntu 24.04 aarch64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-aarch64-ubuntu-24.04-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-aarch64-ubuntu-26.04-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-6-aarch64-ubuntu-24.04-microemacs09-261201-mecwb.zip) |
| Ubuntu 26.04 x86_64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-7-x86_64-ubuntu-26.04-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-7-x86_64-ubuntu-26.04-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-7-x86_64-ubuntu-26.04-microemacs09-261201-mecwb.zip) |
| Ubuntu 26.04 aarch64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-7-aarch64-ubuntu-26.04-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-7-aarch64-ubuntu-26.04-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/linux-7-aarch64-ubuntu-26.04-microemacs09-261201-mecwb.zip) |
| macOS 26 Apple silicon | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/macos-26-arm64-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/macos-26-arm64-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/macos-26-arm64-microemacs09-261201-mecwb.zip) |
| macOS 26 Intel | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/macos-26-x86_64-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/macos-26-x86_64-microemacs09-261201-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v20261201/macos-26-x86_64-microemacs09-261201-mecwb.zip) |
| Windows MSYS2 Unix terminal (ucrt64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/windows-msysunix-ucrt64-microemacs09-20261201-mecb.zip) | — | — | [sha256](https://github.com/mittelmark/microemacs/releases/download/v20261201/windows-msysunix-ucrt64-microemacs09-20261201.sha256) |
| Native Windows UCRT64/MinGW | [mecb](https://github.com/mittelmark/microemacs/releases/download/v20261201/windows-mingw-ucrt64-microemacs09-261201-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v20261201/windows-mingw-ucrt64-microemacs09-261201-mewb.zip) | combined archive not published |

**Linux AppImages for x86_64 and AArch64:**

- [Intel, Kernel 6: Ubuntu 22 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v20261201/Jasspa_MicroEmacs09_20261201_ubuntu-22.04_x86_64.AppImage)
- [Intel, Kernel 6: Ubuntu 24 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v20261201/Jasspa_MicroEmacs09_20261201_ubuntu-24.04_x86_64.AppImage)
- [Intel, Kernel 7: Ubuntu 26 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v20261201/Jasspa_MicroEmacs09_20261201_ubuntu-26.04_x86_64.AppImage)
- [AArch64, kernel 6: Ubuntu 22](https://github.com/mittelmark/microemacs/releases/download/v20261201/Jasspa_MicroEmacs09_20261201_ubuntu-22.04-arm_aarch64.AppImage)
- [AArch64, kernel 6: Ubuntu 24](https://github.com/mittelmark/microemacs/releases/download/v20261201/Jasspa_MicroEmacs09_20261201_ubuntu-24.04-arm_aarch64.AppImage)
- [AArch64, kernel 7: Ubuntu 26](https://github.com/mittelmark/microemacs/releases/download/v20261201/Jasspa_MicroEmacs09_20261201_ubuntu-26.04-arm_aarch64.AppImage)

## Download Prebuilt MicroEmacs Executables (v09.12.26)

This release provides the following new features in comparison to v09.12.26b6:

- Project View: new `pview` project browser with a directory tree,
  pagination, file-type highlighting, git status indicators and a
  Project View toolbar tool (ticket 11).
- Terminal mouse: wheel scrolling fixed on Unix and Windows consoles,
  Shift/Ctrl/Alt modified clicks, middle-click pastes the PRIMARY
  selection, and dragging window borders resizes windows (tickets 21-25).
- Terminal keys: xterm modified cursor keys (Alt/Ctrl/Shift arrows) are
  decoded, and PageUp/PageDown move to the buffer ends (tickets 20, 26).
- Encodings: auto-detection now scans up to 1MB, so files whose first
  non-ASCII byte appears late (for example the shipped `hklatex.emf`)
  open as Windows-1252 instead of being mislabelled UTF-8; a UTF-8
  sequence cut at the old 4KB boundary is no longer misdetected
  (ticket 14).
- Clipboard: encoding-aware copy and paste and the `yank-as` command
  (ticket 17), plus 16KB evaluation buffers for large `&cat`/`&rep`
  results.
- Docs: the manual is split into front/history/faq/reference sources;
  new encoding, project-browser and mouse regression tests run in CI
  on Linux, macOS and Windows.

| OS / platform | mecb (terminal) | mewb (GUI) | mecwb (terminal+GUI) | SHA256 |
|:--|:--:|:--:|:--:|:--:|
| Cygwin 3.3-i686 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/cygwin-3.3-i686-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/cygwin-3.3-i686-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/cygwin-3.3-i686-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/cygwin-3.3-i686-microemacs-091226.sha256) |
| Cygwin 3.6-x86_64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/cygwin-3.6-x86_64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/cygwin-3.6-x86_64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/cygwin-3.6-x86_64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/cygwin-3.6-x86_64-microemacs-091226.sha256) |
| FreeBSD 14-amd64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/freebsd-14-amd64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/freebsd-14-amd64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/freebsd-14-amd64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/freebsd-14-amd64-microemacs-091226.sha256) |
| FreeBSD 15-amd64 | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/freebsd-15-amd64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/freebsd-15-amd64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/freebsd-15-amd64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/freebsd-15-amd64-microemacs-091226.sha256) |
| Linux aarch64 — AlmaLinux 8.10 (kernel 4) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-4-aarch64-almalinux-8.10-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-4-aarch64-almalinux-8.10-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-4-aarch64-almalinux-8.10-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-4-aarch64-almalinux-8.10-microemacs-091226.sha256) |
| Linux x86_64 — AlmaLinux 8.10 (kernel 4) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-4-x86_64-almalinux-8.10-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-4-x86_64-almalinux-8.10-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-4-x86_64-almalinux-8.10-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-4-x86_64-almalinux-8.10-microemacs-091226.sha256) |
| Linux aarch64 — AlmaLinux 9.8 (kernel 5) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-aarch64-almalinux-9.8-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-aarch64-almalinux-9.8-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-aarch64-almalinux-9.8-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-aarch64-almalinux-9.8-microemacs-091226.sha256) |
| Linux i686 — Fedora 28 (kernel 5) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-i686-fedora-28-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-i686-fedora-28-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-i686-fedora-28-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-i686-fedora-28-microemacs-091226.sha256) |
| Linux x86_64 — AlmaLinux 9.8 (kernel 5) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-x86_64-almalinux-9.8-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-x86_64-almalinux-9.8-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-x86_64-almalinux-9.8-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-5-x86_64-almalinux-9.8-microemacs-091226.sha256) |
| Linux aarch64 — AlmaLinux 10.2 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-almalinux-10.2-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-almalinux-10.2-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-almalinux-10.2-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-almalinux-10.2-microemacs-091226.sha256) |
| Linux aarch64 — Alpine 3.23 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-alpine-3.23-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-alpine-3.23-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-alpine-3.23-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-alpine-3.23-microemacs-091226.sha256) |
| Linux aarch64 — Alpine 3.24 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-alpine-3.24-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-alpine-3.24-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-alpine-3.24-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-alpine-3.24-microemacs-091226.sha256) |
| Linux aarch64 — Ubuntu 22.04 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-ubuntu-22.04-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-ubuntu-22.04-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-ubuntu-22.04-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-ubuntu-22.04-microemacs-091226.sha256) |
| Linux aarch64 — Ubuntu 24.04 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-ubuntu-24.04-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-ubuntu-24.04-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-ubuntu-24.04-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-aarch64-ubuntu-24.04-microemacs-091226.sha256) |
| Linux i686 — Debian 12 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-i686-debian-12-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-i686-debian-12-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-i686-debian-12-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-i686-debian-12-microemacs-091226.sha256) |
| Linux x86_64 — AlmaLinux 10.2 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-almalinux-10.2-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-almalinux-10.2-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-almalinux-10.2-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-almalinux-10.2-microemacs-091226.sha256) |
| Linux x86_64 — Alpine 3.23 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-alpine-3.23-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-alpine-3.23-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-alpine-3.23-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-alpine-3.23-microemacs-091226.sha256) |
| Linux x86_64 — Alpine 3.24 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-alpine-3.24-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-alpine-3.24-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-alpine-3.24-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-alpine-3.24-microemacs-091226.sha256) |
| Linux x86_64 — Ubuntu 22.04 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-ubuntu-22.04-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-ubuntu-22.04-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-ubuntu-22.04-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-ubuntu-22.04-microemacs-091226.sha256) |
| Linux x86_64 — Ubuntu 24.04 (kernel 6) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-ubuntu-24.04-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-ubuntu-24.04-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-ubuntu-24.04-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-6-x86_64-ubuntu-24.04-microemacs-091226.sha256) |
| Linux aarch64 — Arch Linux ARM (20261025) (kernel 7) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-aarch64-archarm-20261025-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-aarch64-archarm-20261025-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-aarch64-archarm-20261025-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-aarch64-archarm-20261025-microemacs-091226.sha256) |
| Linux aarch64 — Ubuntu 26.04 (kernel 7) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-aarch64-ubuntu-26.04-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-aarch64-ubuntu-26.04-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-aarch64-ubuntu-26.04-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-aarch64-ubuntu-26.04-microemacs-091226.sha256) |
| Linux x86_64 — Arch Linux (20261025) (kernel 7) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-x86_64-arch-20261025-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-x86_64-arch-20261025-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-x86_64-arch-20261025-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-x86_64-arch-20261025-microemacs-091226.sha256) |
| Linux x86_64 — Ubuntu 26.04 (kernel 7) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-x86_64-ubuntu-26.04-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-x86_64-ubuntu-26.04-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-x86_64-ubuntu-26.04-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/linux-7-x86_64-ubuntu-26.04-microemacs-091226.sha256) |
| macOS 14 (arm64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-14-arm64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-14-arm64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-14-arm64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-14-arm64-microemacs-091226.sha256) |
| macOS 15 (arm64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-15-arm64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-15-arm64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-15-arm64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-15-arm64-microemacs-091226.sha256) |
| macOS 15 (x86_64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-15-x86_64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-15-x86_64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-15-x86_64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-15-x86_64-microemacs-091226.sha256) |
| macOS 26 (arm64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-26-arm64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-26-arm64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-26-arm64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-26-arm64-microemacs-091226.sha256) |
| macOS 26 (x86_64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-26-x86_64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-26-x86_64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-26-x86_64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-26-x86_64-microemacs-091226.sha256) |
| macOS 27 (arm64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-27-arm64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-27-arm64-microemacs-091226-mewb.zip) | [mecwb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-27-arm64-microemacs-091226-mecwb.zip) | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/macos-27-arm64-microemacs-091226.sha256) |
| Windows MinGW (ucrt64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/windows-mingw-ucrt64-microemacs-091226-mecb.zip) | [mewb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/windows-mingw-ucrt64-microemacs-091226-mewb.zip) | — | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/windows-mingw-ucrt64-microemacs-091226.sha256) |
| Windows MSYS2 Unix terminal (ucrt64) | [mecb](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/windows-msysunix-ucrt64-microemacs-091226-mecb.zip) | — | — | [sha256](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/windows-msysunix-ucrt64-microemacs-091226.sha256) |

*Most Windows users should probably download the Windows 10/11 ucrt64 release.

**Linux AppImages for x86_64 and AArch64:**

- [Kernel 6: Ubuntu 22 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/Jasspa_MicroEmacs_091226_ubuntu-22.04_x86_64.AppImage)
- [Kernel 6: Ubuntu 24 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/Jasspa_MicroEmacs_091226_ubuntu-24.04_x86_64.AppImage)
- [Kernel 7: Ubuntu 26 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/Jasspa_MicroEmacs_091226_ubuntu-26.04_x86_64.AppImage)
- [AArch64, kernel 6: Ubuntu 22](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/Jasspa_MicroEmacs_091226_ubuntu-22.04-arm_aarch64.AppImage)
- [AArch64, kernel 6: Ubuntu 24](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/Jasspa_MicroEmacs_091226_ubuntu-24.04-arm_aarch64.AppImage)
- [AArch64, kernel 7: Ubuntu 26](https://github.com/mittelmark/microemacs/releases/download/v09.12.26/Jasspa_MicroEmacs_091226_ubuntu-26.04-arm_aarch64.AppImage)

## Download Prebuild MicroEmacs Executables (v09.12.26b6)

This release provides the following new features in comparison to v09.12.26b5:

- Encodings: UTF-8 support on all platforms and for both versions (terminal and GUI).
- Encodings: Per buffer encoding, parallel use of UTF-8, ISO and Windows encodings is possible
- GUI-Fonts: better font rendering on Unix using libxft for TrueType fonts (requires fontconfig install).
- Interface: Font-Dialog on Unix systems for the GUI version selecting TrueType fonts
- AppImage: Ubuntu 22 based app images available again
- Macro language: triple nested while and repeat loops.
- Building: More Unified Makefile to target Linux, FreeBSD, macOS, Msys2 and Cygwin builds
- Clipboard: encoding aware copy and paste between buffers with different
  encodings, unmappable characters are written as \uXXXX escapes, new
  command `yank-as` to re-tag and paste the kill buffer (ticket 17)
- Macro language: evaluation buffers raised from 1KB to 16KB, no more
  truncated `&cat`/`&rep` results; empty-list guards for `&lget` `&lset`
  `&lfind` `&llen` `&ldel`
- Macro language: new character string functions `&uleft` `&ulen` `&umid`
  `&uright` `&usin`
- Bugfixes: crash during insert-file on window resize (ticket 16), Xft
  underline offset, UTF-8 highlight desync, `count-words` counts UTF-8
  characters (ticket 15)
- macOS: installer works again on macOS 10.15 to 14
- Windows: `mdview` recognizes drive letter and UNC paths

| OS          | Platform          | mecb (terminal) | mewb (GUI)    | mecwb (terminal+GUI)       |
|:-----------:|:-----------------:|:---------------:|:-------------:|:--------------------------:|
| Linux i686  | Ubuntu 18 / Antix 23 (32bit) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-i686-ubuntu-18-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-i686-ubuntu-18-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-i686-ubuntu-18-microemacs-091226b6-mecwb.zip) |
|             | Fedora 28 (32bit) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-i686-fedora-28-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-i686-fedora-28-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-i686-fedora-28-microemacs-091226b6-mecwb.zip) |
| Linux x86_64 | RHEL 8 / AlmaLinux 8 / Fedora 22-27 | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-4-x86_64-almalinux-8-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-x86_64-almalinux-8-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-4-x86_64-almalinux-8-microemacs-091226b6-mecwb.zip) |
|             | RHEL 9 / AlmaLinux 9 / Fedora 28-34  | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-almalinux-9-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-almalinux-9-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-almalinux-9-microemacs-091226b6-mecwb.zip) |
|             | RHEL 10 / AlmaLinux 10 / Fedora 35-42 | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-almalinux-10-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-almalinux-10-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-almalinux-10-microemacs-091226b6-mecwb.zip) |
|             | Fedora 43-46    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-x86_64-fedora-43-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-x86_64-fedora-43-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-x86_64-fedora-43-microemacs-091226b6-mecwb.zip) |
|             | Arch / Manjaro Linux     | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-manjaro-0-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-manjaro-0-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-manjaro-0-microemacs-091226b6-mecwb.zip) |
|             | Ubuntu 18         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-ubuntu-18-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-ubuntu-18-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-ubuntu-18-microemacs-091226b6-mecwb.zip) |
|             | Ubuntu 20         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-ubuntu-20-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-ubuntu-20-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-5-x86_64-ubuntu-20-microemacs-091226b6-mecwb.zip) |
|             | Ubuntu 22         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-ubuntu-22-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-ubuntu-22-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-ubuntu-22-microemacs-091226b6-mecwb.zip) |
|             | Ubuntu 24         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-ubuntu-24-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-ubuntu-24-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-x86_64-ubuntu-24-microemacs-091226b6-mecwb.zip) |
|             | Ubuntu 26         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-x86_64-ubuntu-26-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-x86_64-ubuntu-26-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-x86_64-ubuntu-26-microemacs-091226b6-mecwb.zip) |
| Linux aarch64 | Ubuntu 22       | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-aarch64-ubuntu-22-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-aarch64-ubuntu-22-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-aarch64-ubuntu-22-microemacs-091226b6-mecwb.zip) |
| (Raspberry Pi)| Ubuntu 24       | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-aarch64-ubuntu-24-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-aarch64-ubuntu-24-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-6-aarch64-ubuntu-24-microemacs-091226b6-mecwb.zip) |
|             | Ubuntu 26       | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-aarch64-ubuntu-26-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-aarch64-ubuntu-26-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/linux-7-aarch64-ubuntu-26-microemacs-091226b6-mecwb.zip) |
| MacOS       | MacOS 14/15 (intel64)  | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-15-x86_64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-15-x86_64-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-15-x86_64-microemacs-091226b6-mecwb.zip) |
|             | MacOS 26 (intel64)  | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-15-x86_64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-15-x86_64-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-16-x86_64-microemacs-091226b6-mecwb.zip) |
|             | MacOS 14 (arm64, M1..M5)    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-14-arm64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-14-arm64-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-14-arm64-microemacs-091226b6-mecwb.zip) |
|             | MacOS 15 (arm64, M1..M5)    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-15-arm64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-15-arm64-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-15-arm64-microemacs-091226b6-mecwb.zip) |
|             | MacOS 26 (arm64, M1..M5)    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-26-arm64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-26-arm64-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-26-arm64-microemacs-091226b6-mecwb.zip) |
|             | MacOS 27 (arm64, M1..M5)    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-27-arm64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-27-arm64-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/macos-27-arm64-microemacs-091226b6-mecwb.zip) |
| FreeBSD     | FreeBSD 14 (x86_x64) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/freebsd-14-amd64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/freebsd-14-amd64-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/freebsd-14-amd64-microemacs-091226b6-mecwb.zip) |
|             | FreeBSD 15 (x86_x64) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/freebsd-14-amd64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/freebsd-14-amd64-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/freebsd-14-amd64-microemacs-091226b6-mecwb.zip) |
| Windows*    | Windows 98-10/11 mingw32   | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/windows-mingw-mingw32-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/windows-mingw-mingw32-microemacs-091226b6-mewb.zip) | - |
| (intel, arm) | Windows 98-10/11 mingw64   | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/windows-mingw-mingw64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/windows-mingw-mingw64-microemacs-091226b6-mewb.zip) | - |
|             | Windows 10/11 ucrt64   | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/windows-mingw-ucrt64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/windows-mingw-ucrt64-microemacs-091226b6-mewb.zip) | - |
|             | Windows 10/11 msys2    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/windows-msysunix-ucrt64-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/windows-mingw-ucrt64-microemacs-091226b6-mewb.zip) | - |
|             | Windows Cygwin 3.3-i686 | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/cygwin-3.3-i686-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/cygwin-3.3-i686-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/cygwin-3.3-i686-microemacs-091226b6-mecwb.zip) |
|             | Windows Cygwin 3.6-x86_64 | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/cygwin-3.6-microemacs-091226b6-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/cygwin-3.6-microemacs-091226b6-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta6/cygwin-3.6-x86_64-microemacs-091226b6-mecwb.zip) |

*Most Windows users should probably download the Windows 10/11 ucrt64 release.

**Linux app-images for Debian and Fedora based intel platforms:**

- [Kernel 6: Ubuntu 22 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v09.12.beta6/Jasspa_MicroEmacs_091226b6_ubuntu-22.04_x86_64.AppImage)
- [Kernel 6: Ubuntu 24 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v09.12.beta6/Jasspa_MicroEmacs_091226b6_ubuntu-24.04_x86_64.AppImage)
- [Kernel 7: Ubuntu 26 / Debian 11-13](https://github.com/mittelmark/microemacs/releases/download/v09.12.beta6/Jasspa_MicroEmacs_091226b6_ubuntu-26.04_x86_64.AppImage)

## Download Prebuild MicroEmacs Executables (v09.12.26b5)


This release provides the following new features in comparison to v09.12.26b4:

- fix for clipboard tool calling in macros leading to crashes in Wayland
- fix for window resize in Windows terminal regarding height
- adding new command `mdview` a Markdown browser, switching between view and edit (using 'q')
- add new bindings `C-c c` (copy region to system clipboard), `C-c y` (yank from system clipboard)
  and `C-c x` (kill region to clipboard)

It further contains the following new features in comparison the v09.12.25 (2025) release.

- support for mouse in terminal on Windows  and Unix (except for oder VTE based terminals lile ROXterm)
- terminal version: support for Clipboard on Unix
- terminal version: support for 16 colors in the terminal
- terminal version: automatic detection and use of colors, no need for TERM=xterm anymore
- support for clipboard on Wayland and X11 (activate in user-setup, system), on Wayland wl-clipboard package is required, on X11 xclip gives full support for primary and clipboard
- new theme Nord
- new platform: Windows Msys2 terminal platform supported with filepaths like /c/ or /home etc
- new platform: Linux Distros with Kernel 7 (intel and aarch64)
- new platforms: FreeBSD 15, MacOS 26 (intel and apple chips), MacOS 27 (only apple chip)
- new programming/diagram languages: PlantUML, Haxe transpiler, Fusion transpiler, Groovy, Scala, Typescript
- bugfix: for crash on terminal resize on Windows
- bugfix: on Unix for cut and paste (beta2 and beta3 fix, requiring xclip (X11), wl-clipboard (Wayland), pbpaste (macOS)

| OS          | Platform          | mecb (terminal) | mewb (GUI)    | mecwb (terminal+GUI)       |
|:-----------:|:-----------------:|:---------------:|:-------------:|:--------------------------:|
| Linux i686  | Ubuntu 18 / Antix 23 (32bit) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-i686-ubuntu-18-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-i686-ubuntu-18-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-i686-ubuntu-18-microemacs-091226b5-mecwb.zip) |
|             | Fedora 28 (32bit) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-i686-fedora-28-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-i686-fedora-28-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-i686-fedora-28-microemacs-091226b5-mecwb.zip) |
| Linux x86_64 | RHEL 8 / AlmaLinux 8 / Fedora 22-27 | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-4-x86_64-almalinux-8-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-x86_64-almalinux-8-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-4-x86_64-almalinux-8-microemacs-091226b5-mecwb.zip) |
|             | RHEL 9 / AlmaLinux 9 / Fedora 28-34  | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-almalinux-9-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-almalinux-9-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-almalinux-9-microemacs-091226b5-mecwb.zip) |
|             | RHEL 10 / AlmaLinux 10 / Fedora 35-42 | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-almalinux-10-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-almalinux-10-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-almalinux-10-microemacs-091226b5-mecwb.zip) |
|             | Fedora 43-46    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-x86_64-fedora-43-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-x86_64-fedora-43-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-x86_64-fedora-43-microemacs-091226b5-mecwb.zip) |
|             | Arch / Manjaro Linux     | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-manjaro-0-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-manjaro-0-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-manjaro-0-microemacs-091226b5-mecwb.zip) |
|             | Ubuntu 18         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-ubuntu-18-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-ubuntu-18-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-ubuntu-18-microemacs-091226b5-mecwb.zip) |
|             | Ubuntu 20         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-ubuntu-20-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-ubuntu-20-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-5-x86_64-ubuntu-20-microemacs-091226b5-mecwb.zip) |
|             | Ubuntu 22         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-ubuntu-22-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-ubuntu-22-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-ubuntu-22-microemacs-091226b5-mecwb.zip) |
|             | Ubuntu 24         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-ubuntu-24-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-ubuntu-24-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-x86_64-ubuntu-24-microemacs-091226b5-mecwb.zip) |
|             | Ubuntu 26         | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-x86_64-ubuntu-26-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-x86_64-ubuntu-26-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-x86_64-ubuntu-26-microemacs-091226b5-mecwb.zip) |
| Linux aarch64 | Ubuntu 22       | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-aarch64-ubuntu-22-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-aarch64-ubuntu-22-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-aarch64-ubuntu-22-microemacs-091226b5-mecwb.zip) |
| (Raspberry Pi)| Ubuntu 24       | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-aarch64-ubuntu-24-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-aarch64-ubuntu-24-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-6-aarch64-ubuntu-24-microemacs-091226b5-mecwb.zip) |
|             | Ubuntu 26       | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-aarch64-ubuntu-26-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-aarch64-ubuntu-26-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/linux-7-aarch64-ubuntu-26-microemacs-091226b5-mecwb.zip) |
| MacOS       | MacOS 14/15 (intel64)  | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-15-x86_64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-15-x86_64-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-15-x86_64-microemacs-091226b5-mecwb.zip) |
|             | MacOS 26 (intel64)  | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-15-x86_64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-15-x86_64-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-16-x86_64-microemacs-091226b5-mecwb.zip) |
|             | MacOS 14 (arm64, M1..M5)    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-14-arm64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-14-arm64-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-14-arm64-microemacs-091226b5-mecwb.zip) |
|             | MacOS 15 (arm64, M1..M5)    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-15-arm64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-15-arm64-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-15-arm64-microemacs-091226b5-mecwb.zip) |
|             | MacOS 26 (arm64, M1..M5)    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-26-arm64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-26-arm64-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-26-arm64-microemacs-091226b5-mecwb.zip) |
|             | MacOS 27 (arm64, M1..M5)    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-27-arm64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-27-arm64-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/macos-27-arm64-microemacs-091226b5-mecwb.zip) |
| FreeBSD     | FreeBSD 14 (x86_x64) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/freebsd-14-amd64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/freebsd-14-amd64-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/freebsd-14-amd64-microemacs-091226b5-mecwb.zip) |
|             | FreeBSD 15 (x86_x64) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/freebsd-14-amd64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/freebsd-14-amd64-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/freebsd-14-amd64-microemacs-091226b5-mecwb.zip) |
| Windows*    | Windows 98-10/11 mingw32   | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/windows-mingw-mingw32-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/windows-mingw-mingw32-microemacs-091226b5-mewb.zip) | - |
| (intel, arm) | Windows 98-10/11 mingw64   | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/windows-mingw-mingw64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/windows-mingw-mingw64-microemacs-091226b5-mewb.zip) | - |
|             | Windows 10/11 ucrt64   | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/windows-mingw-ucrt64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/windows-mingw-ucrt64-microemacs-091226b5-mewb.zip) | - |
|             | Windows 10/11 msys2    | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/windows-msysunix-ucrt64-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/windows-mingw-ucrtr64-microemacs-091226b5-mewb.zip) | - |
|             | Windows Cygwin 3.3-i686 | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/cygwin-3.3-i686-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/cygwin-3.3-i686-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/cygwin-3.3-i686-microemacs-091226b5-mecwb.zip) |
|             | Windows Cygwin 3.6-x86_64 | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/cygwin-3.6-microemacs-091226b5-mecb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/cygwin-3.6-microemacs-091226b5-mewb.zip) | [x](https://github.com/mittelmark/microemacs/releases/download/v09.12.26.beta5/cygwin-3.6-x86_64-microemacs-091226b5-mecwb.zip) |

*Most Windows users should probably download the Windows 10/11 ucrt64 release.

Older releases: [doc/RELEASES-old.md](doc/RELEASES-old.md)

__Installation:__

Installation  of these  executables  is easy.  Make  them  executable  on Unix
platforms and move them to a folder  belonging to your PATH variable.  Windows
users should just copy them as well to such a folder.

Just  download an  executable  for your  platform  which matches as closely as
possible your operatig system. For instance for Fedora 44, you download the binaries for Fedora 43.
On Unix systems you make the file  executable  (chmod 755 filename) and rename
it for  instance  to me, then  copy it to a  folder  belonging  to your  PATH.
Therafter you can run the me executable.  The first thing you have to do is to
select the right  keyboard  configuration  after  starting your first session.
Choose the menu entry "Tools -> User Setup" and then  "Keyboard"  the Start-Up
tab.

[Ubuntu](https://ubuntu.com/)      builds      should     be     usable     on
[Debian](https://www.debian.org/)   and  derived   distros,   such  as  [Linux
Mint](https://www.linuxmint.com)     or    [MX     Linux](https://mxlinux.org)
compatible.     [AlmaLinux](https://almalinux.org)     builds     should    be
[CentOS](https://www.centos.org)                                           and
[RHEL](https://www.redhat.com/en/technologies/linux-platforms/enterprise-linux)
compatible.  [Fedora](https://www.fedora.org) builds can be probably only used
on Fedora without problems.

Build  for  other   platforms   might  be  provided  if  requested  using  the
[issues](https://github.com/mittelmark/microemacs/issues)    link    on   this
repository. 


__Fonts:__

Download more programmers fonts: [TTF-Files](https://github.com/mittelmark/microemacs/releases/download/v09.12.24.beta1/ttf-fonts.zip) -  [see here on how to install them](docs/README-standalone.md#Fonts):

__Dictionaries:__

The executables linked  above  come with an embedded American  dictionary.  To use other
dictionaries  download the dictionary  files for your language from the relase
page: 
[https://github.com/mittelmark/microemacs/releases](https://github.com/mittelmark/microemacs/releases/tag/v0.9.0):
and place these files  in your  personal  user folder  `~/.jasspa` on Linux for
instance.  Then use "Tools -> User Setup -> Language  settings"  to switch the
dictionary.

You  should  download  the  files  for you  language  and place  them into the
ME config folder, usually _~/.jasspa_, in your home directory. On Windows check user-setup where the
ME user folder is.

## BFS executables 

The BFS executables can be used to extract the binary and the macro files from the
MicroEmacs  executables and to build you own executables with other dictionary
files, other user templates, or additional macro files. So you can customize your MicroEmacs version.

Here an example on how to do so:

```bash
### get the German dictionary files
wget http://www.jasspa.com/spelling/ls_dede.zip
### extract the arcive from the file me-linux.bin
bfs -x jasspa me-linux.bin
### add new spellings
cd jasspa/spelling
unzip ../../ls_dede.zip
### create the new file
bfs -a me-linux.bin ./jasspa -o me-linux2.bin
### test the terminal
MEPATH="" TERM=rxvt ./me-linux2.bin -n
### in case of problems with the backslash key try
MEPATH="" TERM=xterm ./me-linux2.bin -n
```

## Star History ME09 and ME25

[![Star History Chart](https://api.star-history.com/svg?repos=mittelmark/microemacs,bjasspa/jasspa&type=Date)](https://www.star-history.com/#mittelmark/microemacs&bjasspa/jasspa&Date)

## Links

* [Original Jasspa homepage (outdated currently)](http://www.jasspa.com)
* [new mailing list](https://groups.google.com/g/jasspa-microemacs)
* [old downloads](http://www.jasspa.com/downlatest.html)
* standalone executables from [2009](http://www.jasspa.com/zeroinst.html) and [2023](https://github.com/mittelmark/microemacs/releases/tag/v09.12.21)
* [quick start](http://www.jasspa.com/release_20090909/jasspame.pdf)
* [spelling dictionaries](http://www.jasspa.com/spelling.html)
* [MicroEmacs online help (2009)](https://www.dgroth.de/me2009/me/index.htm)
* [MicroEmacs online help (2006)](http://www.jasspa.com/me.html)
* [MicroEmacs help chm-file (2009)](https://www.dgroth.de/downloads/me2009.chm)
* [MicroEmacs chm file (2002)](http://www.dgroth.de/downloads/me2002.chm)
* [MicroEmacs Refcard](https://web.archive.org/web/20160328000629/http://www.jamesie.de/microemacs/me-refcard.pdf)
* [Keyboard shortcut comparison](doc/shortcuts.md)
* [MicroEmacs.de](http://www.dgroth.de/pmwiki/index.php?n=MicroEmacs.MicroEmacs)
* [WIP tutorial on the Macro Language](https://htmlpreview.github.io/?https://raw.githubusercontent.com/mittelmark/microemacs/master/docs/emf-tutorial.html)
* Github forks: [vitalyster](https://github.com/vitalyster/microemacs) (Mingw64), [ipstone](https://github.com/ipstone/microemacs) (Mac and BSD), [cstrotm](https://github.com/cstrotm/jasspa-microemacs) (2009), [robdaemon](https://github.com/robdaemon/microemacs) (MSDOS)

## Terminal issues

### Menu access

The menu access is usually available using the F1 key, but sometimes this does
not work as it is already bound by the terminal to some other  function. As an
alternative  you can use the key  binding  "Esc =" to access  the main menu on
top.

### Backspace key

The  backspace  key for  some  terminals  is not  mapped  to  delete  the last
caracter, you might use instead `C-h` to delete the last character.


### Color issues

As the  capabilities of Terminals differ widely  MicroEmacs  starts usually in
black/white  mode in the terminal. You can set this to color mode by selecting the
"Tools -> User Setup -> Platform" Termcap option. If this does  not work you might
in  addition   declare  the  terminal   type  before   starting  me  like  so:
`TERM=xterm me -n` or `TERM=rxvt  me -n` given the `me`
is you executable  that could be as well defined as an alias in your `.bashrc`
file for instance like this:

```
### .bashrc
alias mec="TERM=xterm me -n"
### or alias mec="TERM=rxvt me -n"
```

You  should  check  which of the two  aliases  works  best with your  terminal
emulator  (lxterminal,  gnome-terminal,  etc) and  screen  mulitplexer  (tmux,
gnu-screen, etc). 

## Original README

Here the link to the original Jasspa MicroEmacs [README](README).

## License

MicroEmacs  is released with the GPL, see the file  [license.txt](license.txt)
and [COPYING](COPYING).

The bundled `bfs/miniz.h` and `bfs/miniz.c` implementations use
[miniz 3.1.2](https://github.com/richgel999/miniz), by Rich Geldreich.
miniz is public-domain software under the Unlicense statement included in
`bfs/miniz.h`.
