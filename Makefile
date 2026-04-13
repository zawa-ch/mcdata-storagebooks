.PHONY: all clean help

all: build/storagebooks-data.zip

clean:
	-rm -rf build/
	-rm .build.pre

help:
	@echo "build storagebooks"
	@echo ""
	@echo "Meta targets:"
	@echo "* all    | build all targets"
	@echo "* clean  | clean build directory"

.build.pre:
	mkdir -p build
	touch .build.pre

build/storagebooks-data.zip: .build.pre storagebooks-data/pack.mcmeta
	cd storagebooks-data/ && zip -r ../build/storagebooks-data.zip pack.mcmeta data/
