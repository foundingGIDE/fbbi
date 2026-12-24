## Customize Makefile settings for fbbi
## 
## If you need to customize your Makefile, make
## changes here rather than in the main Makefile

clean:
	@if [ "x$(MIRRORDIR)" = xmirror -a -d $(MIRRORDIR) ]; then \
	        find $(MIRRORDIR) -mindepth 1 -delete ; \
	fi
	@if [ "x$(TMPDIR)" = xtmp -a -d $(TMPDIR) ]; then \
	        find $(TMPDIR) -mindepth 1 \! -name .gitkeep  -delete ; \
	fi
	rm -f $(CLEANFILES)
