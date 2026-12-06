# make        : 1回コンパイルして out/sample.pdf を更新
# make watch  : 保存するたびに自動コンパイル (Ctrl+C で終了)
# make clean  : out/ を削除
MAIN ?= sample.tex

.PHONY: all watch clean
all:
	@./docker-tex/compile.sh $(MAIN)

watch:
	@./docker-tex/watch.sh $(MAIN)

clean:
	rm -rf out
