PKG_NAME = debian-iso-remaster
VERSION = 1.0.0
ARCH = all
DEB_FILE = $(PKG_NAME)_$(VERSION)_$(ARCH).deb
BUILD_DIR = $(PKG_NAME)-$(VERSION)

.PHONY: all build install uninstall clean
all: build
build:
	dpkg-deb --build $(BUILD_DIR) $(DEB_FILE)
install: build
	sudo dpkg -i $(DEB_FILE)
	sudo apt-get install -f
uninstall:
	sudo dpkg -r $(PKG_NAME)
clean:
	rm -f $(DEB_FILE)
	rm -rf $(BUILD_DIR)
