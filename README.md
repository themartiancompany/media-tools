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
GNU `bc`,
the
[`ascii-utils`](
  https://github.com/themartiancompany/ascii-utils),
the 
[`caca-utils`](
  https://github.com/themartiancompany/ascii-utils),
and the
[Crash Bash](
  https://crash-bash.humaninstrumentalityproject.org)
libraries.

All tools are cross-platform and work
on GNU/Linux, Android, Mac OS and Windows.

The collection includes a plethora of tools useful to make
basic video editing from any device and it's
used by many Android basic programs and library,
for example the
[`android-screen-recorder`](
  https://android-screen-recorder.humaninstrumentalityproject.org).


### Installation

The programs can be installed with GNU Make:

```bash
make \
  install
```

The collection has also been published on the
[Ur](
  https://ur.humaninstrumentalityproject.org)
application store as `media-tools`.

From there it can be installed using the
following command:

```bash
ur \
  media-tools
```

A
[Gur](
  https://gur.humaninstrumentalityproject.org)
mirror of Ur package is made available
on
[`media-tools-ur`](
  https://github.com/themartiancompany/media-tools-ur).

A mirror of the Media Tools source code is on
The Martian Company's Github namespace on
[`themartiancompany/media-tools`](
  https://github.com/themartiancompany/media-tools).

A mirror of this website is on that repository's
[Github Pages](
  https://themartiancompany.github.io/media-tools).

### Documentation

All programs include an help which
can be visualized with the `-h`
or `--help` options.

For a full list of the programs
look into the `media-tools`
directory.

Manual entries can be consulted using the `man`
utility and are automatically installed with the programs.

The program manuals can be browsed in HTML format on
[`media-tools.man.humaninstrumentalityproject.org`](
  https://media-tools.man.humaninstrumentalityproject.org).

A mirror is available on the
[Github Pages](
  https://themartiancompany.github.io/media-tools-man). 
of the `man` documentation source code
submodule Github mirror from The Martian Company at
[`media-tools-man`](
  https://github.com/themartiancompany/media-tools-man).


### License

All the programs and the documentation
are released under the terms of the
GNU Affero General Public License
version 3 by Pellegrino Prevete.

[Authors](
  AUTHORS.rst)
