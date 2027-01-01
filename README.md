# YTG-MPV

> [!NOTE]
Meine Configs für [mpv](https://github.com/mpv-player/mpv) based on [ModernZ](https://github.com/Samillion/ModernZ).

<img width="1920" height="1080" alt="Screenshot_2026-09-09_00-26-36" src="https://github.com/user-attachments/assets/09a25e6e-ed44-4629-8090-57e2a0a17fb0" />

---

## ▶️ Notable Changes

- Viele sinnvolle User Scripts.
- Viele sinnvolle customized Keybindings.
- MPV [OSCs](https://github.com/mpv-player/mpv/blob/master/DOCS/man/osc.rst) anzeigen über `ALT+SHIFT`:
  - `ALT+SHIFT+A` für Audio
  - `ALT+SHIFT+P` für Playlist
  - `ALT+SHIFT+S` für Subtitles.
  - `CTRL+ALT+SHIFT+S` für Subtitle Lines.
  - Man muss nicht zwischen den Options cyclen, sondern man kann die Options per Tastatureingabe filtern.


<img width="60%" height="60%" alt="Screenshot_2026-07-29_03-37-19" src="https://github.com/user-attachments/assets/131b043f-15cc-4d61-9d95-44c231c8590b" />

<img width="60%" height="60%" alt="Screenshot_2026-07-29_03-38-02" src="https://github.com/user-attachments/assets/88a1ee0b-3b6a-4f77-bb36-a1f42af7ff73" />


- `F1` bis `F4` für Subtitle Customization.
- `H` für [File History](https://github.com/Eisa01/mpv-scripts#simplehistory).
- `TAB` to [Skip Intro](https://github.com/rui-ddc/skip-intro).
- Drücke `I`, um File Metadata zu printen.
- Drücke `CTRL+3`, um Audio Metadata zu printen.
- Drücke `B`, um die aktuelle Directory zu printen.
- Öffne die aktuelle Directory mit `SHIFT+B`. Default File Manager wird dann geöffnet.
- `CTRL+O` for [File Browser](https://github.com/CogentRedTester/mpv-file-browser/tree/master).
- `CTRL+SHIFT+O` to load a file.
- `ALT+O` to open a direcotry.
- `ALT+T` to open Terminal.
- `CTRL+V` to instantly load file from clipboard.
- `Y` to check watched / unwatched status.
- `ALT+SHIFT+F` to see favorites (reads favorites.m3u).
- `ALT+F` to add current file to favorites.
- `CTRL+ALT+F` to remove current file from favorites.
- Pause on `LEFT CLICK` or `RIGHT CLICK`.
- Auto Resume Video by default: mpv wird sich immer die Position der letzten Wiedergabe merken und man kann mpv immer einfach schließen (auto save).

<img width="60%" height="60%" alt="Screenshot_2026-07-28_15-35-28" src="https://github.com/user-attachments/assets/92778d13-246a-4cec-9c1d-bf136689178a" />


- `CTRL+Z` to Resume: Wenn man ausversehen an eine andere Stelle gesprungen ist, kann man das revidieren und mit `CTRL+Z` einfach wieder zurückspringen.
- Playlist by default: Wenn man eine File in einem Ordner öffnet, in dem auch andere Files sind, wird automatisch eine Playlist erstellt. So kann man einfach per `SHIFT+LEFT` und `SHIFT+RIGHT` zwischen den verschiedenen Files wechseln, ohne im File Manager gucken zu müssen.
- Viele andere nützliche Scripts wie [Sharpening Shader](https://gist.github.com/igv/8a77e4eb8276753b54bb94c1c50c317e), [Audio Visualizer](https://github.com/DonCanjas/mpv-visualizer/tree/master) oder [Pause Indicator](https://github.com/Keith94/ModernZ/blob/pause-indicator-animated/extras/pause-indicator-lite/pause_indicator_lite.lua). Danke an die Arbeit von all den Script-Developern; habe nicht alle selber gemacht.

---

## 🚀 Installation
1. ``git clone https://github.com/yannikthegenius/YTG-MPV.git``
2. Files von `YTG-MPV Directory` in `MPV Config Directory` kopieren.
3. Default MPV Config Directory Location: ``/home/$USER/.config/mpv`` <br>
   or <br>
   Default MPV Flatpak Config Directory Location: `/home/$USER/.var/app/io.mpv.Mpv/config/mpv`
