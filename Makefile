NVIM ?= nvim
EXTRA = $(NVIM) --headless -u NONE --cmd 'set rtp^=.'

.PHONY: extras extras-check

extras:
	$(EXTRA) -c "lua require('kasumi.extra').build()" -c qa

extras-check:
	$(EXTRA) -c "lua require('kasumi.extra').check()" -c qa
