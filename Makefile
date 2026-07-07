NAME    := postman
VERSION := $(shell tar xf downloads/postman-linux-x64.tar.gz -O Postman/app/resources/app/package.json | python3 -c "import sys,json;print(json.load(sys.stdin)['version'])")
SRC     := downloads/postman-linux-x64.tar.gz
SPEC_IN := contrib/postman.spec.in

# Directories
BUILD_DIR := $(CURDIR)/build
OUT_DIR   := $(CURDIR)/out

# RPM paths
RPMBUILD_DIR := $(BUILD_DIR)/rpmbuild
RPM_OUT      := $(RPMBUILD_DIR)/RPMS/x86_64
SPEC         := $(BUILD_DIR)/$(NAME).spec

.PHONY: deps package install clean distclean

# ── Shared ──────────────────────────────────────────────────────────────
deps:
	@for pkg in rpm-build; do \
		rpm -q $$pkg >/dev/null 2>&1 || { echo "==> Installing $$pkg"; sudo dnf install -y $$pkg; }; \
	done

# ── RPM workflow ────────────────────────────────────────────────────────
$(SPEC): $(SPEC_IN)
	mkdir -p $(BUILD_DIR)
	sed -e 's/@@VERSION@@/$(VERSION)/g' -e 's/@@DATE@@/$(shell date "+%a %b %d %Y")/g' $< > $@

package: $(SRC) $(SPEC)
	@echo "==> Building RPM $(NAME)-$(VERSION)"
	mkdir -p $(RPMBUILD_DIR)/{BUILD,RPMS,SOURCES,SPECS,SRPMS}
	cp $(SRC) $(RPMBUILD_DIR)/SOURCES/$(NAME)-$(VERSION).tar.gz
	cp contrib/postman.desktop $(RPMBUILD_DIR)/SOURCES/
	rpmbuild -bb $(SPEC) \
		--define "_topdir $(RPMBUILD_DIR)" \
		--define "_version $(VERSION)"
	mkdir -p $(OUT_DIR)
	cp $(RPM_OUT)/$(NAME)-$(VERSION)-*.rpm $(OUT_DIR)/
	@echo "==> RPM built: $(OUT_DIR)/$(NAME)-$(VERSION)-*.rpm"

install:
	sudo dnf install -y $(OUT_DIR)/$(NAME)-$(VERSION)-*.rpm

# ── Cleanup ─────────────────────────────────────────────────────────────
clean:
	rm -rf $(BUILD_DIR)

distclean: clean
	rm -rf $(OUT_DIR)

