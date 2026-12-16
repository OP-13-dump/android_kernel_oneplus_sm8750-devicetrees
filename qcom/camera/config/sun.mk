# The 6.12 external dtbs build only substitutes CONFIG_* in the Kbuild itself, not in
# included files, so dtbo-$(CONFIG_ARCH_SUN) here collected into "dtbo-" and nothing was
# built. Use dtbo-y, as synx does.
#
# merge_dtbs.py matches overlays by msm-id/board-id only; the oplus camera overlays carry
# neither, so every one built is merged into each dodge dtbo entry. Build only dodge's,
# and only the T1 overlay (T1, EVT, DVT and PVT boards, which includes retail units).
dtbo-y := sun-camera.dtbo
dtbo-y += oplus/dodge-camera-overlay-T1.dtbo

# Not built (see above):
# dtbo-$(CONFIG_ARCH_SUN)   := sun-camera.dtbo
# # dtbo-$(CONFIG_ARCH_SUN)   += sun-camera-sensor-mtp.dtbo \
# # 				sun-camera-sensor-rumi.dtbo \
# # 				sun-camera-sensor-cdp.dtbo  \
# # 				sun-camera-sensor-hdk.dtbo  \
# # 				sun-camera-sensor-qrd.dtbo

# dtbo-$(CONFIG_ARCH_SUN)   += oplus/dodge-camera-overlay-evb.dtbo \
# 			     oplus/dodge-camera-overlay-T0.dtbo \
# 			     oplus/dodge-camera-overlay-T1.dtbo \




# dtbo-$(CONFIG_ARCH_SUN)   += oplus/erhai-camera-overlay-evb.dtbo \

# dtbo-$(CONFIG_ARCH_SUN)   += oplus/hummer-camera-overlay-evb.dtbo \
# 			     oplus/hummer-camera-overlay-T0.dtbo \


# dtbo-$(CONFIG_ARCH_SUN)   += oplus/pagani-camera-overlay-T0.dtbo \

# dtbo-$(CONFIG_ARCH_SUN)   += oplus/paganiIn-camera-overlay-T0.dtbo \

# dtbo-$(CONFIG_ARCH_SUN)   += oplus/piloti-camera-overlay-T0.dtbo \
# 			     oplus/piloti-camera-overlay-evb.dtbo \

# dtbo-$(CONFIG_ARCH_SUN)   += oplus/pista-camera-overlay-evb.dtbo \
# 			     oplus/pista-camera-overlay-T0.dtbo \

# dtbo-$(CONFIG_ARCH_SUN)   += oplus/ktm-camera-overlay-T0.dtbo \
