# La Diosa de Cozumel (Aventuras AD / Dinamic, MSX, cinta de dos caras) - desensamblado
#
# Once listados de programa, que salen del trazado y de lo escrito a mano (src/*.mano), y cinco de datos, que escribe tools/listado_bd.py leyendo la
# base de datos de DAAD. tools/modulos.py dice que trozo de la cinta es cada uno.
# Las cintas no se distribuyen: hacen falta en la raiz, cozumel_a.tsx y cozumel_b.tsx.

SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

CODIGO = ranuras portada_a portada_b interprete sube_datos_a0 sube_datos_a1 sube_dibujos_a sube_resto_a sube_datos_b0 sube_datos_b1 sube_resto_b
DATOS  = aventura_a aventura_b dibujos_a dibujos_b repetido_a
MODS   = $(CODIGO) $(DATOS)
SYM = tools/msx.sym

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif

all: listado verify sanity

cozumel_a.tsx cozumel_b.tsx:
	@echo " Falta $@, y este repositorio NO la distribuye. Es La Diosa de Cozumel (Aventuras AD / Dinamic) para MSX, en cinta."
	@false

cinta: $(W)/.cinta
$(W)/.cinta: cozumel_a.tsx cozumel_b.tsx tools/tsx_parse.py tools/modulos.py tools/monta_cintas.py
	@shasum -a 256 -c src/cintas.sha256
	@$(PY) tools/tsx_parse.py cozumel_a.tsx $(W)/cinta_a --manifest >/dev/null
	@$(PY) tools/tsx_parse.py cozumel_b.tsx $(W)/cinta_b --manifest >/dev/null
	@$(PY) tools/modulos.py prepara
	@$(PY) tools/monta_cintas.py prepara
	@touch $@

$(W)/.traza: $(W)/.cinta $(CODIGO:%=$(SRC)/%.entries) $(CODIGO:%=$(SRC)/%.nocode) tools/z80trace.py
	@for m in $(CODIGO); do $(PY) tools/z80trace.py $(W)/$$m.raw $$($(PY) tools/modulos.py org $$m) $(SRC)/$$m.entries $(W)/$$m $(SRC)/$$m.nocode || exit 1; done
	@touch $@
trace: $(W)/.traza

$(W)/.listado: $(W)/.traza $(wildcard $(SRC)/*.mano) $(SRC)/variables.txt tools/anota.py tools/mkasm.py tools/listado_bd.py tools/aventura.py
	$(PY) tools/anota.py
	@for m in $(CODIGO); do $(PY) tools/mkasm.py $(W)/$$m.raw $$($(PY) tools/modulos.py org $$m) $(W)/$$m.trace.json $(SRC)/$$m.notes $(SYM) $(SRC)/$$m.asm "$$($(PY) tools/modulos.py titulo $$m)" || exit 1; done
	@for m in $(DATOS); do $(PY) tools/listado_bd.py $${m%_*} $(W)/$$m.raw $$($(PY) tools/modulos.py org $$m) "$$($(PY) tools/modulos.py titulo $$m)" $(SRC)/$$m.asm || exit 1; done
	@touch $@
listado: $(W)/.listado

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y las cintas enteras.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las cintas, montadas con lo reensamblado =="
	@$(PY) tools/monta_cintas.py $(W)/monta

sanity: listado
	@for m in $(CODIGO); do echo "================ $$m"; sh tools/sanidad.sh $$m || exit 1; done

densidad:
	@for m in $(CODIGO); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
