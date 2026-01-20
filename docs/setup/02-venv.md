# Virtual Environments

A virtual environment is a self-contained directory tree that contains a Python installation for a particular version of Python, plus a number of additional packages.

## Why use Virtual Environments?

It is good practice to create a virtual environment for each Python project you work on. This prevents conflicts between dependencies. For example, Project A might need `package version 1.0` while Project B needs `package version 2.0`. Installing everything globally would cause issues.

## Creating a Virtual Environment

To create a virtual environment, open your terminal, navigate to your project directory (e.g., `bitis`), and run:

```bash
python -m venv .venv
```

This will create a folder named `.venv` in your project directory.

## Activating the Virtual Environment

Before you can use the virtual environment, you need to **activate** it.

### Windows

```powershell
.venv\Scripts\activate
```

### macOS and Linux

```bash
source .venv/bin/activate
```

Once activated, your terminal prompt should change to show `(.venv)` at the beginning.

## Deactivating

To leave the virtual environment, simply run:

```bash
deactivate
```

ALWAYS remember to activate your virtual environment before installing packages or running your code!
