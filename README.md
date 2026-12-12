[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (------------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026  Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (------------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the GNU Affero)
[comment]: <> (General Public License as published by the Free)
[comment]: <> (Software Foundation, either version 3 of the License.)

[comment]: <> (This program is distributed in the hope that it will be)
[comment]: <> (useful, but WITHOUT ANY WARRANTY; without even the)
[comment]: <> (implied warranty of MERCHANTABILITY or FITNESS FOR)
[comment]: <> (A PARTICULAR PURPOSE. See the)
[comment]: <> (See the GNU Affero General Public License for)
[comment]: <> (more details.)

[comment]: <> (You should have received a copy of the GNU Affero)
[comment]: <> (General Public License along with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

# Media Tools

Simple, easy to read and use collection of media tools,
written using
[FFMpeg](
  https://ffmpeg.org),
[ImageMagick](
  https://imagemagick.org),
[Python Pillow](
  https://pillow.readthedocs.io),
the
[`ascii-utils`](
  https://github.com/themartiancompany/ascii-utils),
the 
[`caca-utils`](
  https://github.com/themartiancompany/ascii-utils),
and the
[Crash Bash](
  https://github.com/themartiancompany/crash-bash)
libraries.

All tools are cross-platform and work
on GNU/Linux, Android, Mac OS and Windows.

The collection includes a plethora of tools useful to make
basic video editing from any device and it's
used by many Android basic programs and library,
for example the
[`android-screen-recorder`](
  https://github.com/themartiancompany/android-screen-recorder).

### Installation

The programs can be installed with GNU Make:

```bash
make \
  install
```

The collection has also been published on the
[Ur](
  https://github.com/themartiancompany/ur)
application store as `media-tools`.

From there it can be installed using the
following command:

```bash
ur \
  media-tools
```

A
[Gur](
  https://github.com/themartiancompany)
mirror of Ur package is made available
at
[`media-tools-ur`](
  https://github.com/themartiancompany/media-tools-ur).

### Documentation

All programs include an help which
can be visualized with the `-h` option.

For a full list of the programs
look into the `media-tools`
directory.

Manuals are placed in the
[`man`](
  https://github.com/themartiancompany/media-tools-man)
submodule repository and can be consulted
in HTML format on the submodule repository's
[Github pages](
  https://themartiancompany.github.io/media-tools-man).

### License

All the programs and the documentation
are released under the terms of the
GNU Affero General Public License
version 3 by Pellegrino Prevete.

