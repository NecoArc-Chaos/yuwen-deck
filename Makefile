PY ?= python3
DECK ?= content/quanxue.json
TAG ?= preview
TPL_OUT := out/template

.PHONY: help doctor test build preview sheet pack all release clean

help:
	@echo "make build    生成 $(DECK) 并自检"
	@echo "make preview  生成 + 渲染逐页 PNG 到 out/preview/"
	@echo "make sheet    逐页图 → 一张缩略总览 out/preview-sheet.png"
	@echo "make pack     缩略图 + 逐页图压缩包 + Release 说明"
	@echo "make release  打包后推到 GitHub Release（滚动 tag: $(TAG)）"
	@echo "make test     回归测试"
	@echo "make doctor   环境体检"
	@echo "make all      测试 + 构建 + 出图"
	@echo ""
	@echo "换课文：make preview DECK=content/chibi.json"

doctor:
	@./bin/ppt-doctor

test:
	@$(PY) -m unittest discover -s tests -v

build:
	@$(PY) build.py $(DECK)

preview:
	@$(PY) build.py $(DECK) --render

sheet: preview
	@$(PY) bin/preview-sheet out/preview out/preview-sheet.png --zip out/preview-pages.zip

pack: sheet
	@$(PY) bin/release-notes out/*.report.json > out/release-notes.md
	@echo "→ out/release-notes.md"

# 模板仓库一次发两份：九页骨架 + 一份填好的示例
release:
	@$(PY) build.py content/quanxue.json --render
	@$(PY) build.py content/_template.json --out $(TPL_OUT) --render
	@cp $(TPL_OUT)/_template.pptx $(TPL_OUT)/_template.pdf $(TPL_OUT)/_template.report.json out/
	@$(PY) bin/preview-sheet out/preview out/preview-sheet.png --zip out/preview-pages.zip
	@$(PY) bin/release-notes out/*.report.json > out/release-notes.md
	@./bin/publish-preview --tag $(TAG) --notes out/release-notes.md

all: test preview

clean:
	@rm -rf out __pycache__ tests/__pycache__
