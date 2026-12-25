CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4193-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4193 demo
grafico:
	./bin/ara4193 grafico assets/grafico.svg
serve:
	./bin/ara4193 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4193 demo
	./bin/ara4193 grafico /tmp/ara4193-grafico.svg
	diff assets/grafico.svg /tmp/ara4193-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4193-bin
clean:
	rm -f bin/ara4193-bin
