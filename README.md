<p align="center">
  <img src="assets/Logo.png" width="128" alt="C# Compiler logo">
</p>

<h1 align="center">C# Compiler | discord: @horrorzor</h1>

<p align="center">
  A fast, friendly C# editor and compiler for Windows, with real Visual Studio coloring, IntelliSense,
  a built-in interactive console, tutorials, practice tasks and one-click PDF export.
</p>

<p align="center">
  <a href="https://github.com/kekthin/CSharp-Compiler/releases/latest/download/CSharpCompiler-Setup.exe"><b>⬇ Download the installer</b></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/kekthin/CSharp-Compiler/releases"><b>All releases</b></a>
  &nbsp;·&nbsp;
  <a href="Book/CSharp-Book.pdf"><b>📘 The C# Book (PDF)</b></a>
  &nbsp;·&nbsp;
  <a href="Book/CSharp-Reference-Table.pdf"><b>🗂 Reference table (PDF)</b></a>
  &nbsp;·&nbsp;
  <a href="#update">Update</a>
</p>

---

This repository holds the releases of C# Compiler: the installer (on the [Releases](https://github.com/kekthin/CSharp-Compiler/releases) page), the update script and the PDFs. The source code is not public.

## Features

- **The real C# compiler.** Your code is compiled by Roslyn, the same compiler Visual Studio uses (latest C# language version, .NET 9).
- **Visual Studio colors.** Semantic syntax highlighting that matches Visual Studio 2022, or Visual Studio Code if you prefer, in both light and dark mode.
- **IntelliSense.** Autocomplete while you type (Tab or Enter accepts, and Enter never jumps to a new line while the list is open), smart picks like `Int` → `int` and `wri` → `WriteLine`, hover a method or type to see what it does (with the official .NET documentation), parameter hints while you call methods, and snippets like `cw` + Tab for `Console.WriteLine();`.
- **Help at the side.** Hover info, parameter hints and error messages appear in a panel next to the editor, only while there is something to show, so they never cover your code (pop-ups are still available in Settings).
- **Live error checking.** Lines with problems get a mark next to the line number, plus a Problems list. Double-click an error to jump to it. Wavy underlines can be turned on in Settings.
- **A real console.** Press **F5** and your program runs inside the app. `Console.ReadLine()`, `Console.ReadKey()`, colors, `Console.Clear()` and Unicode all work, and you can type, copy and paste. You can also run in a separate console window with **Ctrl+F5**.
- **Your own file type.** Programs are saved as portable `.cshorrorzor` files with the app's icon. Copy them to another PC and open them there.
- **Start screen.** Always the first tab (it can't be closed). Open a file, create a new one, or browse tutorials, with your recent files one click away. Like the app? The **Donations** button opens a Bit QR code you can scan with your phone (optional, it unlocks nothing).
- **Practice mode (F2).** Pick a level (Easy, Medium, Hard, Really Hard or Expert) and solve tasks in the built-in editor. Press **Check** (Ctrl+Enter) and the app runs your program on automatic tests and shows what passed. It checks the result, not the layout: your own prompts, punctuation, spaces and upper/lower case don't matter, but every word and number must be right. Stuck? Open **Explain the task**, reveal hints one at a time, read **How to solve it**, or look at a solution. Your code and your solved tasks are remembered.
- **Reference table.** Every common command (`ReadLine`, `Write`, `WriteLine`, converting, strings, arrays, lists, classes, ...) and algorithm (sum, max, searching, sorting, recursion, linked lists, trees) on one big table: what it does, an example, and what happens if... Open it in Tutorials or print the PDF ([Book/CSharp-Reference-Table.pdf](Book/CSharp-Reference-Table.pdf)).
- **Tutorials and the C# Book.** A 30-chapter C# Book (first in the Tutorials list) that starts from zero (Write, WriteLine and ReadLine, variables, decisions, loops and nested loops, algorithms, methods, one- and two-dimensional arrays, strings and characters, recursion, sorting and searching, efficiency, classes, public and private, value and reference types, inheritance, errors, and the Bagrut data structures: linked lists with `Node<T>`, stacks and queues, and binary trees), plus focused lessons such as commas in big numbers, ToUpper/ToLower, converting types and checking whether input is a number, a letter or text. Every example runs with one click, and the whole book (or any lesson) downloads as a PDF. The book is also in [Book/CSharp-Book.pdf](Book/CSharp-Book.pdf).
- **Export to PDF.** Turn your code into a PDF with the same colors, line numbers, header and page numbers (Hebrew in your strings and comments reads the right way). It is saved straight to your Downloads folder.
- **Themes.** Dark, Light, Ocean, Forest, Sunset, Neon, Sepia and High contrast, each with its own editor and console colors (Settings → Appearance or View → Theme). The whole app switches together, and "Use system setting" follows Windows.
- **Safe by default.** Unsaved work is autosaved for crash recovery. Everything is stored in `%APPDATA%\HorrorzorCSharpCompiler`.

## Install

1. Download **[CSharpCompiler-Setup.exe](https://github.com/kekthin/CSharp-Compiler/releases/latest/download/CSharpCompiler-Setup.exe)** (the newest release; older ones are on the [Releases](https://github.com/kekthin/CSharp-Compiler/releases) page).
2. Run it. No administrator rights are needed and nothing else needs to be installed, because .NET is included.
3. If Windows SmartScreen says *"Windows protected your PC"*, click **More info → Run anyway**. The installer isn't code-signed yet.

The app installs to `%LOCALAPPDATA%\Programs\HorrorzorCSharpCompiler` and adds Start Menu and Desktop shortcuts plus the `.cshorrorzor` file association. Uninstall it from **Settings → Apps** like any other app.

### Using it on another PC

- Works on **Windows 10 and 11** (64-bit; ARM PCs need Windows 11). Everything it needs is inside the installer, so the other PC needs no .NET, no Visual Studio and no administrator rights.
- Copy your `.cshorrorzor` files (they are in `%APPDATA%\HorrorzorCSharpCompiler\Files` unless you saved them somewhere else) to the other PC with a USB stick, OneDrive or email. Double-click one there and it opens in C# Compiler.
- Each PC updates itself: the app checks GitHub when it starts and shows **Update now** when a new version is out.

## Update

The app checks for updates by itself and offers **Update now**. You can also use **Help → Check for Updates**, or paste this into **PowerShell**:

```powershell
irm https://raw.githubusercontent.com/kekthin/CSharp-Compiler/main/update.ps1 | iex
```

## Where your stuff is saved

| What | Where |
|---|---|
| Your `.cshorrorzor` files (default folder) | `%APPDATA%\HorrorzorCSharpCompiler\Files` |
| Settings | `%APPDATA%\HorrorzorCSharpCompiler\settings.json` |
| Unsaved-work recovery | `%APPDATA%\HorrorzorCSharpCompiler\Autosave` |
| Your code for each practice task | `%APPDATA%\HorrorzorCSharpCompiler\Practice` |
| Exported PDFs | Your Downloads folder |
| Compiled programs (temporary) | `%APPDATA%\HorrorzorCSharpCompiler\Builds` |

## Keyboard shortcuts

| Action | Shortcut |
|---|---|
| Run / Run in external console / Stop | `F5` / `Ctrl+F5` / `Shift+F5` |
| New / Open / Save / Save As | `Ctrl+N` / `Ctrl+O` / `Ctrl+S` / `Ctrl+Shift+S` |
| Export to PDF | `Ctrl+P` |
| Autocomplete / Parameter info | `Ctrl+Space` / `Ctrl+Shift+Space` |
| Find / Replace / Go to line | `Ctrl+F` / `Ctrl+H` / `Ctrl+G` |
| Toggle comment / Format document | `Ctrl+/` / `Shift+Alt+F` |
| Zoom in / out / reset | `Ctrl+=` / `Ctrl+-` / `Ctrl+0` |
| Show console / Problems | ``Ctrl+` `` / `Ctrl+Shift+M` |
| Tutorials / Practice / Settings | `F1` / `F2` / `Ctrl+,` |
| Practice: check my code | `Ctrl+Enter` |

## Credits

Made by **horrorzor** (Solo Developer).

- Discord: `@horrorzor`
- Email: [horrorzorr@gmail.com](mailto:horrorzorr@gmail.com)

Found a bug, a mistake in the C# Book, or have an idea? Send a message on Discord or by email.

## License

© 2026 horrorzor. All rights reserved. C# Compiler is free to download and use, but it is not open source: copying, changing or redistributing it is not allowed. See [LICENSE](LICENSE).

Built with Roslyn, AvalonEdit, PDFsharp and .NET (all MIT licensed). See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
