## Add an adaptive launcher icon with a monochrome layer

> ### ⚠️ Trademark & licensing notice — please read before merging
>
> - **Trademark.** "Leica" / "徕卡" and the red-dot script wordmark are registered trademarks of
>   **Leica Camera AG**. This contribution is an unofficial, non-commercial community customization.
>   It implies **no affiliation, sponsorship, or endorsement** by Leica Camera AG or Xiaomi.
> - **Nominative use only.** The mark is used solely to refer to the application this repository
>   already adapts — the same application whose release APK already carries the Leica name, the
>   Leica filters, and the Xiaomi × Leica boot animation. It is not offered as, or presented as,
>   an official brand asset.
> - **Provenance — nothing is lifted from the app.** The icon is **not** extracted from any
>   Leica / Xiaomi APK, resource table, or asset. Its outline comes from Simple Icons'
>   `leica` glyph, released under **CC0-1.0** (public-domain dedication); the composition
>   (full-bleed red field, wordmark placement, monochrome layer) was authored for this pull request.
> - **License of the files added here.** The vector XML, PNGs and script are offered under this
>   repository's **MIT** terms, consistent with `LICENSING.md`. MIT covers the files added; it cannot
>   and does not grant any trademark right.
> - **Safe to decline.** If the maintainers prefer not to add a third-party brand mark, this PR can
>   be closed without affecting anything else in the repository. A neutral alternative (monogram
>   `L`, camera glyph, or keeping the current icon) needs no other change.
> - **If accepted**, please keep this notice in the merge commit message or in
>   `contrib/launcher-icon/README.md`.

### Current state

`R1-e` ships the launcher icon as three legacy bitmaps (`res/mipmap-{x,xx,xxx}hdpi-v4/fb6.webp`):

- no `mipmap-anydpi-v26` variant, so it is not an Adaptive Icon;
- no `<monochrome>` layer, so Android 13+ launchers cannot include it in themed icons — it never follows the wallpaper palette;
- legacy icons are drawn on a white plate by some launchers, which looks inconsistent next to system icons.

### Change

Adds new resources only; nothing existing is modified.

| File | Content |
| --- | --- |
| `res/drawable/leica_bg.xml` | full-bleed `#E20612` background, 108×108dp |
| `res/drawable/leica_fg.xml` | white Leica script wordmark as a positive shape (`evenOdd`) |
| `res/drawable/leica_mono.xml` | same wordmark as the monochrome layer |
| `res/mipmap-anydpi-v26/fb6.xml` | adaptive icon entry with `background` / `foreground` / `monochrome` |

The file name reuses the existing mipmap resource name `fb6` (`0x7f110000`), so `AndroidManifest.xml` needs no change: API 26+ automatically picks the `anydpi-v26` variant. Verified with `aapt2`: the webp and the new XML merge into a single `mipmap/fb6` resource with two configurations, and `application-icon` resolves to the anydpi variant.

### Design

- The background layer fills the whole 108×108dp canvas, so no mask (circle, squircle, rounded square, square) leaves a gap;
- the wordmark is 56dp wide and ~25dp tall, inside the 66dp safe zone, so no mask crops it;
- the monochrome layer keeps only the wordmark, so themed icons render as a tinted wordmark, matching how first-party apps behave under Monet.

Preview: `contrib/launcher-icon/preview.png`.

### Verification

The same resources were packaged into a throwaway shell APK and installed on a Xiaomi 15 Pro (Android 17 / PixelOS, Pixel Launcher): the icon renders as a red field with the white wordmark, reads as the classic Leica red dot under the circular mask, and the monochrome layer picks up the wallpaper palette once themed icons are enabled. Not tested in the camera build itself.

### Integration

See `contrib/launcher-icon/README.md`, or:

```sh
apktool d Leica-R1-e.apk -o work
sh contrib/launcher-icon/apply.sh work fb6
apktool b work -o Leica-R1-e-icon.apk
```

### Licensing (summary)

See the notice at the top. In short: the new vectors, PNGs and script can be contributed under the repository's MIT terms. The wordmark outline is taken from Simple Icons (CC0). "Leica" is a trademark of Leica Camera AG; this change is a cosmetic customization and implies no affiliation or endorsement.
