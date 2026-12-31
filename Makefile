# Operation recipes for managing the projects and execution environment.
#
# This file is part of Enasis Network software eco-system. Distribution
# is permitted, for more information consult the project license file.
#
# This file is present within multiple projects, simplifying dependency.



PYTHON ?= python

MAKEFLAGS += --no-print-directory



-include workspace.env



MAKE_COLOR ?= 6

MAKE_PRINT = \
	@$(PYTHON) -Bc 'if 1: \
		from enbasics import makeout; \
		makeout( \
			color=$(MAKE_COLOR), \
			string="$(1)", \
			prefix="$(2)");'

MAKE_PR1NT = $(call MAKE_PRINT,$(1),text)
MAKE_PR2NT = $(call MAKE_PRINT,$(1),base)
MAKE_PR3NT = $(call MAKE_PRINT,$(1),more)



.PHONY: help
help:
	@## Construct this helpful menu of recipes
	$(call MAKE_PRINT)
	@$(PYTHON) -Bc 'if 1: \
		from enbasics import makefile; \
		from makefile import children; \
		from makefile import workspace; \
		makefile( \
			color=$(MAKE_COLOR), \
			path="Makefile", \
			name="workspace", \
			version="1.2.12"); \
		children($(MAKE_COLOR)); \
		workspace($(MAKE_COLOR));'
	$(call MAKE_PRINT)



-include Recipes/*/*.mk
-include Recipes/*.mk
-include workspace.mk



.PHONY: setup
setup:
	@## Setup relevant directories for projects
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>setup<c0>)
	@#
	@$(MAKE) setup-directories
	@$(MAKE) setup-execution



.PHONY: setup-directories
setup-directories:
	@## Setup relevant directories for projects
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>setup-directories<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Creating directories..<c0>)
	@mkdir -p Configure
	@mkdir -p Execution
	@mkdir -p Override
	@mkdir -p Persistent
	@mkdir -p Projects
	@mkdir -p Temporary
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: setup-execution
setup-execution:
	@## Setup relevant directories for projects
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>setup-execution<c0>)
	@#
	@if [ ! -d 'Execution/PyEnv/versions/3.11.10' ]; then \
		$(MAKE) pyenv-install pyenv_version=3.11.10; \
	fi
	@ln -srfT Execution/PyEnv/versions/3.11.10 \
		Execution/python311
	@#
	@if [ ! -d 'Execution/PyEnv/versions/3.12.6' ]; then \
		$(MAKE) pyenv-install pyenv_version=3.12.6; \
	fi
	@ln -srfT Execution/PyEnv/versions/3.12.6 \
		Execution/python312
	@#
	@if [ ! -d 'Execution/nvm/versions/node/v24.16.0' ]; then \
		$(MAKE) nvm-install nvm_version=24.16.0; \
	fi
	@ln -srfT Execution/nvm/versions/node/v24.16.0 \
		Execution/nodejs24



.PHONY: pyenv-clone
pyenv-clone:
	@## Clone the PyEnv project into execution
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>pyenv-clone<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Cloning <c90>PyEnv<c37>\
		project repository..<c0>)
	@if [ ! -d 'Execution/PyEnv' ]; then \
		git clone https://github.com/pyenv/pyenv.git \
		Execution/PyEnv 2>/dev/null; \
	fi
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: pyenv-update
pyenv-update:
	@## Update local copy of PyEnv repository
	@#
	@$(MAKE) pyenv-clone
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>pyenv-update<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Updating <c90>PyEnv<c37>\
		project repository..<c0>)
	@cd Execution/PyEnv \
		&& git remote update 1>/dev/null \
		&& git pull --rebase 1>/dev/null
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: pyenv-remove
pyenv-remove:
	@## Remove local copy of PyEnv repository
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>pyenv-remove<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Removing <c90>PyEnv<c37>\
		project repository..<c0>)
	@rm -rf Execution/PyEnv
	$(call MAKE_PR1NT,<cD>DONE<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Removing <c90>PyEnv<c37>\
		symbolic Python links..<c0>)
	@rm -f Execution/python311
	@rm -f Execution/python312
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: pyenv-install
pyenv-install:
	@## Download and compile the Python version
	@#
	@$(MAKE) pyenv-update
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>pyenv-install<c0>)
	@#
ifndef pyenv_version
	$(error pyenv_version variable is not defined)
endif
	@PYENV_ROOT=Execution/PyEnv \
		Execution/PyEnv/bin/pyenv \
		install --skip-existing $(pyenv_version)
	@Execution/PyEnv/versions/$(pyenv_version)/bin/python \
		-m pip install --upgrade pip
	@Execution/PyEnv/versions/$(pyenv_version)/bin/python \
		-m pip install pyyaml selinux enbasics
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: nvm-clone
nvm-clone:
	@## Clone the NVM project into execution
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>nvm-clone<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Cloning <c90>nvm<c37>\
		project repository..<c0>)
	@if [ ! -d 'Execution/nvm' ]; then \
		git clone https://github.com/nvm-sh/nvm.git \
		Execution/nvm 2>/dev/null; \
	fi
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: nvm-update
nvm-update:
	@## Update local copy of NVM repository
	@#
	@$(MAKE) nvm-clone
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>nvm-update<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Updating <c90>nvm<c37>\
		project repository..<c0>)
	@cd Execution/nvm \
		&& git remote update 1>/dev/null \
		&& git pull --rebase 1>/dev/null
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: nvm-remove
nvm-remove:
	@## Remove local copy of NVM repository
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>nvm-remove<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Removing <c90>nvm<c37>\
		project repository..<c0>)
	@rm -rf Execution/nvm
	$(call MAKE_PR1NT,<cD>DONE<c0>)
	@#
	$(call MAKE_PR3NT,\
		<c37>Removing <c90>nvm<c37>\
		symbolic NodeJS links..<c0>)
	@rm -f Execution/nodejs24
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: nvm-install
nvm-install:
	@## Download and setup the NodeJS version
	@#
	@$(MAKE) nvm-update
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>nvm-install<c0>)
	@#
ifndef nvm_version
	$(error nvm_version variable is not defined)
endif
	@NVM_DIR=$(CURDIR)/Execution/nvm \
		bash -c '. Execution/nvm/nvm.sh \
		&& nvm install $(nvm_version) \
		&& corepack enable --install-directory \
		$(CURDIR)/Execution/nvm/versions/node/v$(nvm_version)/bin'
	$(call MAKE_PR1NT,<cD>DONE<c0>)



.PHONY: all-git
all-git:
	@## Interact with project Git repository
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>all-git<c0>)
	@#
	$(foreach p,$(WKSP_PROJKEY), \
		$(eval base_dir=$(call WKSP_BASE,$(p))) \
		$(call WKSP_GIT_CMDR,$(base_dir),$(p)))



.PHONY: all-make
all-make:
	@## Interact with project Makefile recipes
	@#
	$(call MAKE_PR2NT,\
		<cD>make <cL>all-make<c0>)
	@#
	$(foreach p,$(WKSP_PROJKEY), \
		$(eval base_dir=$(call WKSP_BASE,$(p))) \
		$(call WKSP_MAKE_CMDR,$(base_dir),$(p)))



WKSP_BASE = $(WKSP_$(subst -,_,$(1))_BASE)
WKSP_PATH = $(WKSP_$(subst -,_,$(1))_PATH)
WKSP_FULL = $(call WKSP_BASE,$(1))/$(call WKSP_PATH,$(1))
WKSP_GITR = $(WKSP_$(subst -,_,$(1))_GITR)
WKSP_GITB = $(WKSP_$(subst -,_,$(1))_GITB)



define WKSP_GIT_CMDR

$(eval base=$(call WKSP_PATH,$(2)))

@if [ -d "$(1)/$(base)/.git" ]; then \
	echo -e "\n\033[0;3$(MAKE_COLOR)m┍$$(printf '%.0s━' {1..63})\033[0m"; \
	echo -e "\033[0;3$(MAKE_COLOR)m│ $(1)/\033[0;9$(MAKE_COLOR)m$(base)\033[0m"; \
	echo -e "\033[0;3$(MAKE_COLOR)m├$$(printf '%.0s─' {1..63})\033[0m\n"; \
	(cd $(1)/$(base) && git $(git_args)); \
	echo -e "\n\033[0;3$(MAKE_COLOR)m┕$$(printf '%.0s━' {1..63})\033[0m\n"; \
fi

endef



define WKSP_MAKE_CMDR

$(eval base=$(call WKSP_PATH,$(2)))

@if [ -f "$(1)/$(base)/Makefile" ]; then \
	echo -e "\n\033[0;3$(MAKE_COLOR)m┍$$(printf '%.0s━' {1..63})\033[0m"; \
	echo -e "\033[0;3$(MAKE_COLOR)m│ $(1)/\033[0;9$(MAKE_COLOR)m$(base)\033[0m"; \
	echo -e "\033[0;3$(MAKE_COLOR)m├$$(printf '%.0s─' {1..63})\033[0m\n"; \
	(cd $(1)/$(base) && make $(make_args)); \
	echo -e "\n\033[0;3$(MAKE_COLOR)m┕$$(printf '%.0s━' {1..63})\033[0m\n"; \
fi

endef



define WKSP_MAKE

.PHONY: $(call WKSP_PATH,$(1))-make
$(call WKSP_PATH,$(1))-make: \
	.check-$(call WKSP_PATH,$(1))-make
	$(call MAKE_PR2NT,<cD>make\
		<cL>$(call WKSP_PATH,$(1))-make<c0>)
ifndef make_args
	@echo 'ERROR: make_args variable is not defined' >&2; exit 1
endif
	@cd $(call WKSP_FULL,$(1)) \
		&& MAKE_COLOR=$(MAKE_COLOR) \
			$(MAKE) $(make_args)

.check-$(call WKSP_PATH,$(1))-make: \
	$(call WKSP_FULL,$(1))/Makefile

endef



define WKSP_GIT_BASE

.PHONY: $(call WKSP_PATH,$(1))-git
$(call WKSP_PATH,$(1))-git: \
	.check-$(call WKSP_PATH,$(1))-git
	$(call MAKE_PR2NT,<cD>make\
		<cL>$(call WKSP_PATH,$(1))-git<c0>)
ifndef git_args
	@echo 'ERROR: git_args variable is not defined' >&2; exit 1
endif
	@cd $(call WKSP_FULL,$(1)) \
		&& git $(git_args)

.check-$(call WKSP_PATH,$(1))-git: \
	$(call WKSP_FULL,$(1))/.git

endef



define WKSP_GIT_REPO

.PHONY: $(call WKSP_PATH,$(1))-clone
$(call WKSP_PATH,$(1))-clone:
	$(call MAKE_PR2NT,<cD>make\
		<cL>$(call WKSP_PATH,$(1))-clone<c0>)
	@git clone\
		$(if $(call WKSP_GITB,$(1)),\
			-b $(call WKSP_GITB,$(1)))\
		$(call WKSP_GITR,$(1))\
		$(call WKSP_FULL,$(1))

.PHONY: $(call WKSP_PATH,$(1))-remove
$(call WKSP_PATH,$(1))-remove: \
	.check-$(call WKSP_PATH,$(1))-git
	$(call MAKE_PR2NT,\
		<cD>make\
		<cL>$(call WKSP_PATH,$(1))-remove<c0>)
	@$(PYTHON) -Bc 'if 1:\
		confirm = input("Are you sure? [y/N] ");\
		assert confirm == "y";'
	@rm -rf "$(call WKSP_FULL,$(1))"

endef



$(eval $(foreach x, \
		$(filter $(WKSP_PROJKEY),\
				$(WKSP_MEXTEND)), \
			$(call WKSP_MAKE,$(x))))

$(eval \
	$(foreach x,$(WKSP_PROJKEY), \
		$(if $(or $(call WKSP_GITB,$(x)),\
				$(call WKSP_GITR,$(x))),\
			$(call WKSP_GIT_BASE,$(x)))))

$(eval \
	$(foreach x,$(WKSP_PROJKEY), \
		$(if $(call WKSP_GITR,$(x)),\
			$(call WKSP_GIT_REPO,$(x)))))
