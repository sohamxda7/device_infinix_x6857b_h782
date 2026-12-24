# AndroidProducts.mk - Infinix Note 50X 5G+ (x6857b_h782)
# Registers the product and the lunch choices (OrangeFox fox_14.1 on the twrp-14 base).

PRODUCT_MAKEFILES += \
    $(LOCAL_DIR)/twrp_x6857b_h782.mk

COMMON_LUNCH_CHOICES += \
    twrp_x6857b_h782-ap2a-userdebug \
    twrp_x6857b_h782-ap2a-eng
