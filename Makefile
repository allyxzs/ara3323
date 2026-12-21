CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3323-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3323 demo
grafico:
	./bin/ara3323 grafico assets/grafico.svg
serve:
	./bin/ara3323 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3323 demo
	./bin/ara3323 grafico /tmp/ara3323-grafico.svg
	diff assets/grafico.svg /tmp/ara3323-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3323-bin
clean:
	rm -f bin/ara3323-bin
