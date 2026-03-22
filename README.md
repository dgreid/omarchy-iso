# Omarchy ISO

The Omarchy ISO streamlines [the installation of Omarchy](https://learn.omacom.io/2/the-omarchy-manual/50/getting-started). It includes the Omarchy Configurator as a front-end to archinstall and automatically launches the [Omarchy Installer](https://github.com/basecamp/omarchy) after base arch has been setup.

## Downloading the latest ISO

See the ISO link on [omarchy.org](https://omarchy.org).

## Creating the ISO

Run `./bin/omarchy-iso-make` and the output goes into `./release`. You can build from your local $OMARCHY_PATH for testing by using `--local-source` or from a checkout of the dev branch (instead of master) by using `--dev`.

### Building with user-specific packages

To include user-specific pacman and AUR packages in the ISO for offline installation:

```bash
OMARCHY_USER=<user> OMARCHY_PATH=/path/to/omarchy ./bin/omarchy-iso-make --local-source --no-host-cache
```

This reads package lists from the omarchy repo (`omarchy-<user>.packages` and `omarchy-<user>-aur.packages`), downloads the regular packages via pacman, and builds AUR packages from source inside the Docker container. All packages end up in the offline mirror so they're available without internet during install.

Use `--no-host-cache` to avoid mounting the host's `/var/cache/pacman/pkg` into Docker, which prevents corrupted cached packages from breaking the build.

### Environment Variables

You can customize the build by passing in variables:

- `OMARCHY_INSTALLER_REPO` - GitHub repository for the installer (default: `basecamp/omarchy`)
- `OMARCHY_INSTALLER_REF` - Git ref (branch/tag) for the installer (default: `master`)
- `OMARCHY_USER` - Include user-specific packages in the offline mirror (e.g. `dgreid`)

Example usage:
```bash
OMARCHY_INSTALLER_REPO="myuser/omarchy-fork" OMARCHY_INSTALLER_REF="some-feature" ./bin/omarchy-iso-make
```

## Testing the ISO

Run `./bin/omarchy-iso-boot [release/omarchy.iso]`.

## Signing the ISO

Run `./bin/omarchy-iso-sign [gpg-user] [release/omarchy.iso]`.

## Uploading the ISO

Run `./bin/omarchy-iso-upload [release/omarchy.iso]`. This requires you've configured rclone (use `rclone config`).

## Full release of the ISO

Run `./bin/omarchy-iso-release` to create, test, sign, and upload the ISO in one flow.
