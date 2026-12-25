<p align="center">
  <a href="https://qremote.nenuial.org/"><img src=".github/social-preview/social-preview.png" alt="QRemote: time every slide, present from your wrist. For Quarto reveal.js presentations." width="820"></a>
</p>

<h1 align="center">QRemote</h1>

<p align="center">
  <strong>Slide timing and remote control for Quarto reveal.js presentations.</strong><br>
  A countdown for each slide in your speaker view, and your iPhone or Apple Watch as the remote.
</p>

<p align="center">
  <a href="https://github.com/Nenuial/quarto-qremote/releases/latest"><img src="https://img.shields.io/github/v/release/Nenuial/quarto-qremote?label=release&labelColor=232136&color=907aa9" alt="Latest release"></a>
  <a href="https://quarto.org"><img src="https://img.shields.io/badge/Quarto-%E2%89%A5%201.4-907aa9?labelColor=232136" alt="Quarto 1.4 or later"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/Nenuial/quarto-qremote?labelColor=232136&color=907aa9" alt="MIT license"></a>
</p>

<p align="center">
  <a href="https://qremote.nenuial.org/demo.html"><strong>Try the demo</strong></a> ·
  <a href="https://qremote.nenuial.org/">Website</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#remote-control">Remote control</a> ·
  <a href="#options">Options</a>
</p>

---

## Features

- ⏱️ **Time each slide**, or only some of them: `## My slide {timing="45"}`.
- 🎤 **Speaker view countdown**: time left on the slide, a progress bar that turns red when time is up, and where you should be by the end of the slide.
- ⏯️ **Pause and reset** from the keyboard, handy for rehearsals.
- ⌚ **Remote control from an iPhone or Apple Watch**, with the free QRemote apps: double tap for the next slide, a buzz when time is up, your notes in your hand.
- 🙈 **Nothing is shown to the audience.**

The apps are optional: on its own, the extension is a speaker-view timer.

<p align="center">
  <img src=".github/speaker-view.png" alt="Speaker view of a presentation: the current slide, the next one, and under reveal.js's clock the slide countdown at 0:52, its progress bar and the planned time" width="820"><br>
  <sub>The speaker view, with the countdown of the current slide under reveal.js's clock</sub>
</p>

## Quick start

**1. Install the extension** in the folder of your presentation:

```bash
quarto add Nenuial/quarto-qremote
```

**2. Turn it on** in the YAML header:

```yaml
format:
  revealjs:
    revealjs-plugins: [qremote]
```

**3. Give your slides a time**, then render and press <kbd>S</kbd> to open the speaker view:

```markdown
## Why it matters {timing="45"}

## The plan {timing="1:30"}

## Questions
```

The extension is installed under the `_extensions` subdirectory. If you're using version control, you will want to check in this directory.

> [!TIP]
> To start a new presentation from the [example](example.qmd) instead: `quarto use template Nenuial/quarto-qremote`

## Timing

- `timing` accepts seconds (`45`, `45s`) or minutes (`1:30`, `2m`, `1m30s`). It is reveal.js's own `data-timing` attribute, so `{data-timing="45"}` works too.
- **Slides without a timing count up**: the speaker view and the remotes show the time spent on the slide, without a countdown or alerts. To time every slide by default, set [`default-timing`](#options).
- The **title slide** and any slide with the class `.standby` are not timed. The presentation clock starts when you leave them.

### Keyboard

| Key | Effect |
|:---:|---|
| <kbd>S</kbd> | Speaker view, with the slide countdown under reveal.js's clock |
| <kbd>P</kbd> | Pause / resume the slide countdown (instead of reveal.js's “previous slide”) |
| <kbd>R</kbd> | Reset: total clock and current slide start over |

Clicking reveal.js's clock in the speaker view (“Click to Reset”) also restarts the current slide.

## Remote control

<p align="center">
  <img src="site/images/watch-steps.png" alt="Apple Watch: countdown of the current slide at 0:54, with Back and Next buttons" width="200">
  &nbsp;&nbsp;
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="site/images/iphone-remote-dark.png">
    <img src="site/images/iphone-remote-light.png" alt="iPhone: countdown, slide title, speaker notes, title of the next slide, Back and Next buttons" width="230">
  </picture>
  &nbsp;&nbsp;
  <img src="site/images/watch-timesup.png" alt="Apple Watch: time's up, the ring and the number turn red" width="200">
</p>

<p align="center">
  <a href="https://apps.apple.com/app/id6819984818"><img src="site/images/app-store-badge-black.svg" alt="Download QRemote on the App Store" height="44"></a>
  &nbsp;
  <a href="https://apps.apple.com/app/id6819985274"><img src="site/images/mac-app-store-badge-black.svg" alt="Download QRemote Relay on the Mac App Store" height="44"></a>
</p>

1. **QRemote Relay** runs in the Mac's menu bar, on the Mac that shows the presentation.
2. Open the rendered presentation in a browser on that Mac. It connects to the relay on its own.
3. Open **QRemote** on your iPhone: it finds the Mac on the local network. The Apple Watch app uses the Mac chosen on the iPhone.

| On the remote | Effect |
|---|---|
| Next (double tap on Apple Watch) | Next fragment or slide |
| Back | Previous |
| Light buzz | A few seconds before the end of a timed slide |
| Two strong buzzes | Time's up |

The iPhone also shows the speaker notes, the next slide's title, and whether you are ahead of or behind schedule.

**Private by design**: no account, no cloud, no data collected. Everything stays on your local network.

The apps are free and need iOS 18, watchOS 11 and macOS 15 or later. Double tap needs an Apple Watch Series 9, Ultra 2 or later. More on [the apps' page](https://qremote.nenuial.org/apps.html).

> [!NOTE]
> Chrome may ask to allow the page to access devices on your local network: allow it, since the presentation talks to the relay on `localhost`.

## Options

All options are optional. Set them at the top level of the YAML header:

```yaml
qremote:
  default-timing: 30              # seconds (or "m:ss") for slides without `timing`; default: none (count up)
  relay: "http://localhost:8765"  # address of QRemote Relay; false to turn remote control off
  title-slide-standby: true       # false: the title slide is timed like the others
  speaker-view: true              # false: no countdown in the speaker view
```

| Option | Default | Description |
|---|---|---|
| `default-timing` | none | Time for slides without a `timing` attribute. Unset: those slides count up. |
| `relay` | `http://localhost:8765` | Where the presentation finds QRemote Relay. `false` turns remote control off. |
| `title-slide-standby` | `true` | The title slide is not timed; the clock starts when you leave it. |
| `speaker-view` | `true` | Shows the countdown in the speaker view. |

The speaker view labels are in English or French, following the document's `lang`.

### Colors

The countdown uses your theme's link color, and red when time is up. To change them, set these CSS variables in your theme:

```scss
/*-- scss:rules --*/
:root {
  --qremote-accent: #c4a7e7;
  --qremote-warn: #eb6f92;
}
```

## Troubleshooting

| Problem | Solution |
|---|---|
| `Cannot convert undefined or null to object` when rendering | The YAML header has a `qremote:` key with nothing under it (all options commented out). Remove the key or keep one option. |
| `YAML file qremote/plugin.yml not found` | The folder you run `quarto` from contains a folder named `qremote` (in any case). Quarto takes it for the plugin. Run `quarto` from another folder. Also check that `_extensions/qremote` is next to the presentation, or in the root of its Quarto project. |
| No countdown in the speaker view | The speaker view must be opened from the presentation (<kbd>S</kbd>). If the presentation was reloaded, close the speaker view and press <kbd>S</kbd> again. |

Still stuck? See [the support page](https://qremote.nenuial.org/support.html) or [open an issue](https://github.com/Nenuial/quarto-qremote/issues).

## Write your own remote

<details>
<summary>The protocol between the presentation and the relay</summary>

<br>

The relay is a small HTTP server; you can write your own remote. The presentation:

- posts its state to `POST {relay}/state` (JSON sent as `text/plain`) on every change and every 3 seconds;
- receives commands as Server-Sent Events from `GET {relay}/events?client=<id>`: `{"cmd": "next" | "prev" | "pause" | "reset"}`.

State fields: `index`, `total`, `duration` (seconds, `0` = untimed), `slideStart`, `paused`, `pausedAt`, `standby`, `presentationStart` (epoch ms), `plannedEnd`, `plannedTotal` (seconds), `fragment`, `fragments`, `title`, `slideTitle`, `nextTitle`, `notes`.

</details>

## Example

[example.qmd](example.qmd) shows timed and untimed slides, fragments and notes. Render it with `quarto render example.qmd`, or [try the online demo](https://qremote.nenuial.org/demo.html).

## License

[MIT](LICENSE) © Pascal Burkhard
