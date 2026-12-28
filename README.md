# dotfiles

A personal reference library of configuration files for Linux, WSL, and Windows.
Browse the files, copy the ones you want, or use individual settings as needed.

There are no installation scripts, automatic symlinks, package managers, or
extension installation routines. Applications and extensions are managed manually.

## Configuration library

| File | Application | Typical destination |
| --- | --- | --- |
| [bash/.bashrc](bash/.bashrc) | Bash | `~/.bashrc` |
| [readline/.inputrc](readline/.inputrc) | GNU Readline | `~/.inputrc` |
| [git/.gitconfig](git/.gitconfig) | Git | `~/.gitconfig` (Linux/WSL/Windows) |
| [vim/.vimrc](vim/.vimrc) | Vim | `~/.vimrc` |
| [powershell/profile.ps1](powershell/profile.ps1) | PowerShell 7 | `$PROFILE.CurrentUserAllHosts` |
| [vscode/settings.json](vscode/settings.json) | VS Code | User settings |
| [vscode/keybindings.json](vscode/keybindings.json) | VS Code | User keyboard shortcuts |
| [windows-terminal/settings.json](windows-terminal/settings.json) | Windows Terminal | User settings |

## Usage

Open the relevant file and review its contents. Back up your existing settings
before manually copying or merging anything. Cloning or pulling this repository
does not install or update your local configuration.

- **VS Code:** Open **Preferences: Open User Settings (JSON)** or
  **Preferences: Open Keyboard Shortcuts (JSON)** from the Command Palette.
  Copy the relevant configuration. Install any desired extensions yourself.
- **PowerShell:** Use PowerShell 7 and run `$PROFILE.CurrentUserAllHosts` to
  display the destination for the profile.
- **Windows Terminal:** Open Settings and choose **Open JSON file**.
- **Linux/WSL:** Review the dotfiles before copying them to your home directory.
  Use native Windows user settings for Windows-side VS Code.

### VS Code tooling

The settings include preferences for C/C++, Python, Markdown, shell scripts,
and Dev Containers. Install the corresponding extensions manually as needed:

| Extension | ID |
| --- | --- |
| C/C++ | `ms-vscode.cpptools` |
| Python | `ms-python.python` |
| Python Debugger | `ms-python.debugpy` |
| Pylance | `ms-python.vscode-pylance` |
| Python Environments | `ms-python.vscode-python-envs` |
| Black Formatter | `ms-python.black-formatter` |
| Bash IDE | `mads-hartmann.bash-ide-vscode` |
| ShellCheck | `timonwong.shellcheck` |
| Dev Containers | `ms-vscode-remote.remote-containers` |

Bash IDE formatting requires `shfmt` in the environment where it runs.
Black Formatter uses its bundled formatter. Project-specific configuration
belongs in the project itself.

## Existing installations

If you previously used the setup scripts, your existing files remain in place.
Before moving or deleting an old checkout, inspect any symbolic links and
PowerShell profile shims that reference it. Back up and replace them with
independent copies if you no longer want that dependency. Old
`.dotfiles-managed` sidecar files are no longer used; remove them manually
only after confirming their purpose. Do not delete your actual settings.

## Security

Keep credentials, tokens, private keys, personal Git identity, and machine-specific
overrides outside this public repository. Git supports `~/.gitconfig.local`,
Bash supports `~/.bashrc.local`, Vim supports `~/.vimrc.local`, and PowerShell
supports `profile.local.ps1` beside the Current User/All Hosts profile.

## License

[Zero-Clause BSD (0BSD)](LICENSE).
