TOPMEM_TEST_VERSION = 1.0
TOPMEM_TEST_SITE = $(BR2_EXTERNAL_RESCUEOS_TAHAP2_PATH)/package/topmem-test/src
TOPMEM_TEST_SITE_METHOD = local
TOPMEM_TEST_LICENSE = GPL-2.0

define TOPMEM_TEST_BUILD_CMDS
	$(TARGET_CC) $(TARGET_CFLAGS) $(TARGET_LDFLAGS) \
		$(@D)/topmem_test.c -o $(@D)/topmem-test
endef

define TOPMEM_TEST_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/topmem-test $(TARGET_DIR)/usr/bin/topmem-test
endef

$(eval $(generic-package))
