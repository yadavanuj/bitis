# Setting Up Your Environment

Before we dive into coding, you need to have Python installed on your machine. This guide covers installation for Windows, macOS, and Linux.

## Check if Python is already installed

Open your terminal or command prompt and run:

```bash
python --version
```
or
```bash
python3 --version
```

If you see a version number like `Python 3.10.x` or higher, you are good to go! If not, follow the instructions below.

## Windows

1.  Go to [python.org/downloads](https://www.python.org/downloads/).
2.  Click the "Download Python" button (the site detects your OS).
3.  **Important**: When running the installer, make sure to check the box **"Add Python to PATH"** at the bottom of the first screen.
4.  Click "Install Now".

## macOS

The best way to install Python on macOS is using Homebrew.

1.  If you don't have Homebrew, install it by running the command found at [brew.sh](https://brew.sh/) in your terminal.
2.  Once Homebrew is installed, run:

```bash
brew install python
```

## Linux

Most Linux distributions come with Python installed. If for some reason it's missing or you need a newer version:

### Ubuntu/Debian

```bash
sudo apt update
sudo apt install python3
```

### Fedora

```bash
sudo dnf install python3
```

### Arch Linux

```bash
sudo pacman -S python
```

## IDE Recommendation

For this book, we recommend using **Visual Studio Code (VS Code)**. It is free, open-source, and has a great ecosystem for Python.

1.  Download and install VS Code from [code.visualstudio.com](https://code.visualstudio.com/).
2.  Open VS Code.
3.  Go to the Extensions view (Ctrl+Shift+X) and search for "Python".
4.  Install the official Python extension by Microsoft.
