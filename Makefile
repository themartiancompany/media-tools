# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2023, 2024, 2025, 2026
#                Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL = bash
_PROJECT=media-tools
_GHPAGES_CUSTOM_DOMAIN ?= true
_DOMAIN_ROOT ?= humaninstrumentalityproject.org
_DOMAIN ?= $(_PROJECT).$(_DOMAIN_ROOT)
_DATA_DOMAIN ?= $(_PROJECT).data.$(_DOMAIN_ROOT)
_GITHUB_NS ?= themartiancompany
_GHPAGES_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)
_GHPAGES_DATA_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)-data
_HTTP_URL ?= https://$(_DOMAIN)
_DATA_HTTP_URL ?= https://$(_DATA_DOMAIN)
HTML_GENERATOR ?= pandoc
PREFIX ?= /usr/local
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/$(_PROJECT)
BIN_DIR=$(DESTDIR)$(PREFIX)/bin
DATA_DIR=$(DESTDIR)$(PREFIX)/share/$(_PROJECT)
BUILD_DIR=build
BUILD_HTML_DIR=build-html

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_DIR=\
  install \
    -vdm755
_INSTALL_EXE=\
  install \
    -vDm755
_MAKE_EXE=\
  chmod \
    755
_MAKE_LINK=\
  ln \
    -sv

MD_FILES=\
  $(wildcard \
      *.md)
RST_FILES=\
  $(wildcard \
      *.rst)
DOC_FILES=\
  $(wildcard \
      *.rst)
SCRIPT_FILES=\
  $(wildcard \
      $(_PROJECT)/*)

_BUILD_TARGETS:=\
  html
_BUILD_TARGETS_ALL:=\
  all \
  $(_BUILD_TARGETS)
_CHECK_TARGETS:=\
  shellcheck
_CHECK_TARGETS_ALL:=\
  check \
  $(_CHECK_TARGETS)
_CLEAN_TARGETS_ALL:=\
  clean
_INSTALL_DOC_TARGETS:=\
  install-man
_INSTALL_SCRIPTS_TARGETS:=\
  install-configs \
  install-media
_INSTALL_SCRIPTS_TARGETS_ALL:=\
  $(_INSTALL_SCRIPTS_TARGETS)
_INSTALL_TARGETS:=\
  $(_INSTALL_DOC_TARGETS) \
  $(_INSTALL_SCRIPTS_TARGETS_ALL)
_PREPARE_TARGETS:=\
  prepare-man
_PREPARE_TARGETS_ALL:=\
  prepare \
  $(_PREPARE_TARGETS)
_PUBLISH_TARGETS:=\
  gh-pages \
  publish-gh-pages
_PUBLISH_TARGETS_ALL:=\
  $(_PUBLISH_TARGETS_ALL) \
  publish
_UNINSTALL_SCRIPTS_TARGETS:=\
  uninstall-media
_UNINSTALL_SCRIPTS_TARGETS_ALL:=\
  $(_UNINSTALL_SCRIPTS_TARGETS)
_UNINSTALL_TARGETS:=\
  uninstall-man \
  $(_UNINSTALL_SCRIPTS_TARGETS)
_UNINSTALL_TARGETS_ALL:=\
  $(_UNINSTALL_TARGETS) \
  uninstall
_PHONY_TARGETS:=\
  $(_BUILD_TARGETS_ALL) \
  $(_CHECK_TARGETS_ALL) \
  $(_CLEAN_TARGETS_ALL) \
  $(_INSTALL_TARGETS_ALL) \
  $(_PREPARE_TARGET_ALL) \
  $(_PUBLISH_TARGET_ALL) \
  $(_UNINSTALL_TARGETS_ALL)

all: $(BUILD_TARGETS)

check: shellcheck

clean:

	rm \
	  -rf \
	  "$(BUILD_DIR)" \
	  "$(BUILD_HTML_DIR)"

shellcheck:

	shellcheck \
	  -s \
	    "bash" \
	  $(SCRIPT_FILES)

prepare-man:

	git \
	  submodule \
	    update \
	    --init \
	      "man" || \
	true

html:

	mkdir \
	  -p \
	  "$(BUILD_HTML_DIR)"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	_HTTP_URL="$(_HTTP_URL)"; \
	_DATA_HTTP_URL="$(_DATA_HTTP_URL)"; \
	if [[ "$(_GHPAGES_CUSTOM_DOMAIN)" == "false" ]]; then \
	  _HTTP_URL="$(_GHPAGES_HTTP_URL)"; \
	  _DATA_HTTP_URL="$(_GHPAGES_DATA_HTTP_URL)"; \
	fi; \
	sed \
	  "s|insert.domain.here|$${_HTTP_URL}|g" \
	  -i \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	sed \
	  "s|insert.data.domain.here|$${_DATA_HTTP_URL}|g" \
	  -i \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	cp \
	  -r \
	  "COPYING" \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  *".html" \
	  *".tags" \
	  "data/favicon.ico" \
	  "data/dark-mode.html" \
	  "$(BUILD_HTML_DIR)"; \
	for _file \
	  in "favicon.html" \
	     *"tags.html" \
	     *".rst" \
	     *".md"; do \
	  sed \
	    "s|insert.domain.here|$${_HTTP_URL}|g" \
	    -i \
	    "$(BUILD_HTML_DIR)/$${_file}"; \
	  sed \
	    "s|insert.data.domain.here|$${_DATA_HTTP_URL}|g" \
	    -i \
	    "$(BUILD_HTML_DIR)/$${_file}"; \
	done; \
	make \
	  build-html-md-$(HTML_GENERATOR); \
	make \
	  build-html-rst-$(HTML_GENERATOR); \
	cp \
	  "$(BUILD_HTML_DIR)/README.html" \
	  "$(BUILD_HTML_DIR)/index.html"; \
	rm \
	  -vf \
	  "$(BUILD_HTML_DIR)/favicon.html" \
	  "$(BUILD_HTML_DIR)/"*".tags.html" \
	  "$(BUILD_HTML_DIR)/"*".tags" \
	  "$(BUILD_HTML_DIR)/dark-mode.html" \
	  "$(BUILD_HTML_DIR)/"*.md \
	  "$(BUILD_HTML_DIR)/"*.rst;

build-html-md-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(MD_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  sed \
	    "s/.md)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  sed \
	    "s/.rst)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  cat \
	    "$${PWD}/$${_file%.md}.tags" \
	    "$${PWD}/$${_file}" > \
	    "$${PWD}/$${_file%.md}.web.md"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file%.md}.web.md" \
	    -H \
	      "$${PWD}/$${_file%.md}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -H \
	      "favicon.html" \
	    -V \
	      title:"" \
	    -o \
	      "$${PWD}/$${_file%.md}.html"; \
	done

build-html-rst-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(DOCS_RST_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  rst2html \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}.html"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file}" \
	    -H \
	      "$${PWD}/$${_file%.rst}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -H \
	      "favicon.html" \
	    -o \
	      "$${PWD}/$${_file%.rst}.html"; \
	done

gh-pages:

	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)" \
	    --branch \
	      "gh-pages" \
	    "$(BUILD_HTML_DIR)" || \
	true; \
	git \
	  init \
	    "$(BUILD_HTML_DIR)" \
	    --initial-branch \
	      "gh-pages" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  remote \
	    add \
	      "origin-$(_GITHUB_NS)" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  pull \
	    "origin-$(_GITHUB_NS)" \
	      "gh-pages" || \
	true; \
	make \
	  html; \
	cd \
	  $(BUILD_HTML_DIR); \
	git \
	  add \
	    "COPYING" \
            "favicon.ico" \
	    *".html"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build HTML pages."

install: install-media install-configs install-doc install-man

install-doc:

	$(_INSTALL_FILE) \
	  $(DOC_FILES) \
	  -t \
	  $(DOC_DIR)

install-media:

	$(_INSTALL_DIR) \
	  "$(BIN_DIR)"
	for _file \
	  in $(SCRIPT_FILES); do \
	  _file_name="$$( \
            basename \
	      "$${_file}")"; \
	  $(_INSTALL_EXE) \
	    "$${_file}" \
	    "$(BIN_DIR)/$${_file_name}"; \
	done
	$(_MAKE_LINK) \
	  "$(PREFIX)/bin/audiopic2vid" \
	  "$(BIN_DIR)/mkslideshow" || \
	true
	$(_MAKE_LINK) \
	  "$(PREFIX)/bin/mediasize" \
	  "$(BIN_DIR)/vidsize" || \
	true

install-configs:

	$(_INSTALL_DIR) \
	  "$(DATA_DIR)/configs"
	$(_INSTALL_FILE) \
	  "configs/ffmpeg_options" \
	  "$(DATA_DIR)/configs"

install-man:

	cd \
	  "man"; \
	make \
	  install

publish: publish-gh-pages

publish-gh-pages:

	make \
	  "gh-pages"; \
	cd \
	  "$(BUILD_HTML_DIR)"; \
	git \
	  push \
	    "origin-$(_GITHUB_NS)" \
	    "gh-pages"

uninstall: uninstall-man uninstall-media

uninstall-man:

	make \
	  prepare-man
	cd \
	  "man"; \
	make \
	  uninstall

uninstall-media:

	for _file \
	  in $(SCRIPT_FILES); do \
	  rm \
	    -vrf \
	    "$(BIN_DIR)/$${_file}"; \
	done

.PHONY: $(_PHONY_TARGETS)
