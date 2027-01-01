<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->

[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]

<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://github.com/GZHN/taste-profile">
    <img src="assets/logo/logo-on-github-dark.svg" alt="Taste Profile" width="420">
  </a>

  <p align="center">
    Take control of your Spotify taste profile. Easily manage playlist and track exclusions, individually or in bulk, directly within Spotify.
    <br />
    <a href="https://support.spotify.com/us/article/exclude-playlists-or-tracks-from-your-taste-profile/"><strong>How Spotify uses your taste profile »</strong></a>
    <br />
    <br />
    <a href="https://github.com/GZHN/taste-profile/issues/new?labels=bug">Report Bug</a>
    &middot;
    <a href="https://github.com/GZHN/taste-profile/issues/new?labels=enhancement">Request Feature</a>
  </p>
</div>

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li><a href="#about-the-project">About The Project</a></li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#uninstall">Uninstall</a></li>
      </ul>
    </li>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#changelog">Changelog</a></li>
    <li><a href="#roadmap">Roadmap</a></li>
    <li><a href="#contributing">Contributing</a></li>
    <li><a href="#contact">Contact</a></li>
    <li><a href="#acknowledgments">Acknowledgments</a></li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->

## About The Project

[![Taste Profile showing included and excluded playlists side by side][product-screenshot]](https://support.spotify.com/us/article/exclude-playlists-or-tracks-from-your-taste-profile/)

**Taste Profile** shows which playlists and tracks you’ve excluded from your Spotify taste profile. Use **Exclude** or **Restore** to move an item between lists.

Spotify uses your listening history to personalize Discover Weekly, Wrapped and Blend.

**Key features:**

- **Playlist management:** View and manage taste-profile exclusions across your playlists from one interface.
- **Excluded tracks:** Browse and remove exclusions from individual tracks.
- **Bulk actions:** Exclude or restore multiple playlists at once.
- **Search and filtering:** Quickly find playlists and tracks, filter by exclusion status, and organize results.
- **Flexible layouts:** Switch between **Compact** and **List**. The choice is remembered and applies to the open list.
- **Split view:** Compare exclusions and restore items without switching pages.

Whether you use playlists for discovering new music, background listening, or organizing different genres, Taste Profile helps you keep your Spotify recommendations aligned with your actual musical preferences.

A playlist exclusion only affects plays from that playlist. A track exclusion applies everywhere. Restoring a playlist keeps individual track exclusions in place. Taste Profile only lists playlists in your library.

The same setting in Spotify's playlist or track menu:

![Exclude from your taste profile][menu-screenshot]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- GETTING STARTED -->

## Getting Started

### Develop

Spicetify Creator app (TypeScript / JSX). Source lives in `src/`.

```bash
npm run typecheck
npm run test
```

Build from `apps/taste-profile` in [spicetify-custom-apps](https://github.com/GZHN/spicetify-custom-apps). The build uses the shared styles in `packages/ui`. The [public release repository](https://github.com/GZHN/taste-profile) includes the compiled app in `dist/`.

```bash
npm install
npm run build          # → %appdata%\spicetify\CustomApps\taste-profile
spicetify config custom_apps taste-profile
spicetify apply
```

Watch (after one successful build):

```bash
npm run watch
# other terminal:
spicetify watch -la
```

For Marketplace / install scripts, commit a local build:

```bash
npm run build-local    # → dist/
```

### Publish an update

From this package. Bump `package.json` `"version"`, update [`CHANGELOG.md`](CHANGELOG.md), then publish (`src/version.ts` is regenerated on build). The public remote is [`release.json`](release.json). The same command publishes any app, extension, or theme in this monorepo: it clones the public repo into a temporary directory, mirrors the package, pushes `main`, and deletes that directory.

```bash
npm run sync-release -- -Push -Message "Release vX.Y.Z"
# macOS / Linux
npm run sync-release:sh -- --push -m "Release vX.Y.Z"
```

Omit `-Push` / `--push` to leave the temporary clone in place and print the staged diff. Pass `-ReleaseDir` / `--release-dir` to reuse a checkout you already have; that folder is left in place. A leftover local folder at `GitHub/taste-profile` is from the previous workflow and is safe to delete.

Then open a GitHub release and paste the matching `CHANGELOG.md` section:

```bash
gh release create vX.Y.Z --repo GZHN/taste-profile --title "vX.Y.Z" --notes "paste the changelog section"
```

Marketplace reads `main`, so a push with updated `dist/` is enough for install scripts.

Root `manifest.json` is for [Marketplace](https://github.com/spicetify/marketplace/wiki/Publishing-to-Marketplace) (topic `spicetify-apps`).

### Prerequisites

- [Spicetify](https://spicetify.app/) 2.46 or newer
- Node.js + npm (to build from source)
- A Spotify client that Spicetify has already patched (`spicetify backup apply` on a fresh install)

### Installation

#### Installer

Requires a committed `dist/` from `npm run build-local` on the default branch.

| Platform       | Command |
| -------------- | ------- |
| Windows        | `iwr -useb https://raw.githubusercontent.com/GZHN/taste-profile/main/scripts/install.ps1 \| iex` |
| macOS / Linux  | `curl -fsSL https://raw.githubusercontent.com/GZHN/taste-profile/main/scripts/install.sh \| sh` |

From a clone with a built `dist/`, run `.\scripts\install.ps1` or `sh scripts/install.sh`.

#### Manual

1. Download and extract the [public repository archive](https://github.com/GZHN/taste-profile/archive/refs/heads/main.zip). Open `taste-profile-main/dist/`.
2. Copy `index.js`, `manifest.json` and `style.css` into a folder named `taste-profile` under your Spicetify custom apps directory.

   | Platform      | Path                                           |
   | ------------- | ---------------------------------------------- |
   | Windows       | `%appdata%\spicetify\CustomApps\taste-profile` |
   | macOS / Linux | `~/.config/spicetify/CustomApps/taste-profile` |

3. Enable the app and restart Spotify
   ```bash
   spicetify config custom_apps taste-profile
   spicetify apply
   ```
4. Open **Taste Profile** in Spotify.

### Uninstall

To remove the app, append a `-` after the folder name:

```bash
spicetify config custom_apps taste-profile-
spicetify apply
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- USAGE EXAMPLES -->

## Usage

- Open **Playlists** to see **Not excluded** and **Excluded** side by side. In narrow windows the lists stack and empty columns stay hidden.
- Open **Tracks** to see excluded tracks. Spotify only returns exclusions. Tracks you restore remain under **Restored** until you refresh.
- Choose **Both lists** or filter by status. Each list shows the number of matching items.
- Search playlists by name, folder, or owner — or tracks by name, artists, or album
- Sort playlists by custom/library order, name, track count, or recently excluded; sort tracks by name, artist, album, or recently excluded
- Switch **View as** Compact (no artwork, denser rows) or List (artwork + metadata). The choice applies to whichever list is open and is remembered
- **Refresh** reloads exclusions and shows progress; last-updated time appears under the button
- The last list, filter, search, sort, and view mode are restored the next time you open the app
- **Exclude** or **Restore** updates the same setting as the playlist or track context menu
- **Select all** selects every search result in the current filter across both lists. Confirm changes affecting 11 or more items.
- **Undo** restores the last change
- Click a playlist or track name to open it in Spotify

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CHANGELOG -->

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history. Latest: **v1.8.0**.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- ROADMAP -->

## Roadmap

See the [open issues](https://github.com/GZHN/taste-profile/issues) for proposed features and known issues.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTRIBUTING -->

## Contributing

If you have a suggestion that would make this better, fork the repo and open a pull request. You can also open an issue with the tag "enhancement".

1. Fork the project
2. Create your feature branch (`git checkout -b feature/my-change`)
3. Commit your changes (`git commit -m "Describe the change"`)
4. Push to the branch (`git push origin feature/my-change`)
5. Open a pull request

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Top contributors

<a href="https://github.com/GZHN/taste-profile/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=GZHN/taste-profile" alt="Contributors" />
</a>

<!-- CONTACT -->

## Contact

GZHN — [GitHub](https://github.com/GZHN)

Project link: [https://github.com/GZHN/taste-profile](https://github.com/GZHN/taste-profile)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- ACKNOWLEDGMENTS -->

## Acknowledgments

- [Spicetify](https://spicetify.app/)
- [Exclude playlists or tracks from your taste profile](https://support.spotify.com/us/article/exclude-playlists-or-tracks-from-your-taste-profile/) (Spotify Support)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->

[contributors-shield]: https://img.shields.io/github/contributors/GZHN/taste-profile.svg?style=for-the-badge
[contributors-url]: https://github.com/GZHN/taste-profile/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/GZHN/taste-profile.svg?style=for-the-badge
[forks-url]: https://github.com/GZHN/taste-profile/network/members
[stars-shield]: https://img.shields.io/github/stars/GZHN/taste-profile.svg?style=for-the-badge
[stars-url]: https://github.com/GZHN/taste-profile/stargazers
[issues-shield]: https://img.shields.io/github/issues/GZHN/taste-profile.svg?style=for-the-badge
[issues-url]: https://github.com/GZHN/taste-profile/issues
[product-screenshot]: assets/screenshots/taste-profile.png
[menu-screenshot]: assets/screenshots/spotify-menu.png
