.PHONY: build
build:
	podman build -t oldcode:1.73.0 .

EXTENSION ?= ms-python.python

.PHONY: run
run: build
	rm -rf extensions
	mkdir -p extensions
	podman run -it --rm \
	    -v $(shell pwd)/extensions:/extensions:z \
	    oldcode:1.73.0 \
	    code --no-sandbox --user-data-dir /user --extensions-dir /extensions --install-extension  $(EXTENSION)

	@for dir in extensions/*/; do \
	    dirname=$$(basename "$$dir"); \
	    echo "Zipping $$dirname..."; \
	    mv "extensions/$$dirname" extension; \
	    zip -qr "$$dirname.vsix" extension; \
	    mv extension "extensions/$$dirname"; \
	done
