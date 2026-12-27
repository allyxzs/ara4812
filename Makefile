CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4812-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4812 demo
grafico:
	./bin/ara4812 grafico assets/grafico.svg
serve:
	./bin/ara4812 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4812 demo
	./bin/ara4812 grafico /tmp/ara4812-grafico.svg
	diff assets/grafico.svg /tmp/ara4812-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4812-bin
clean:
	rm -f bin/ara4812-bin
