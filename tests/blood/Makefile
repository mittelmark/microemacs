##-*- makefile -*-############################################################
#
#  Author        : $Author$
#  Created By    : Detlef Groth
#  Created       : Wed Dec 30 20:13:55 2026
#  Last Modified : <261230.2047>
#
#  Description	 :
#
#  Notes         :
#
##############################################################################
#
#  Copyright (c) 2026 University of Potsdam, Germany.
# 
#  All Rights Reserved.
# 
#  This  document  may  not, in  whole  or in  part, be  copied,  photocopied,
#  reproduced,  translated,  or  reduced to any  electronic  medium or machine
#  readable form without prior written consent from University of Potsdam, Germany.
#
##############################################################################

CURRENT_MAKEFILE := $(lastword $(MAKEFILE_LIST))
APP=hello
## argument delegation
ARGS=

## default: list existing tasks 
.PHONY: tasks
tasks:  ## list all tasks
	@grep -Eo '^[a-z0-9]+:.+' $(CURRENT_MAKEFILE) | sed -E 's/:\s+##/\t- /g'

run:    ## run an example
	-rm -rf $(APP)
	blood new $(APP)
	cp $(APP).blood $(APP)/main.blood
	cd $(APP) && blood run main.blood

build:  ## build an example
	-rm -rf $(APP)
	blood new $(APP)
	cp $(APP).blood $(APP)/main.blood
	cd $(APP) && blood build . -o $(APP)
	cd $(APP) ./$(APP)
