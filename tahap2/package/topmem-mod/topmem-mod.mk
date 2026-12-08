TOPMEM_MOD_VERSION = 1.0
TOPMEM_MOD_SITE = $(BR2_EXTERNAL_RESCUEOS_TAHAP2_PATH)/package/topmem-mod/src
TOPMEM_MOD_SITE_METHOD = local
TOPMEM_MOD_LICENSE = GPL-2.0

$(eval $(kernel-module))
$(eval $(generic-package))
