/* SPDX-License-Identifier: GPL-2.0-only */
#ifndef _LINUX_POWER_QCOM_SMBCHG_H
#define _LINUX_POWER_QCOM_SMBCHG_H

#include <linux/power_supply.h>

/* Gemini's data role and VBUS direction are independently selectable. */
enum smbchg_usb_policy {
	SMBCHG_USB_AUTO,
	SMBCHG_USB_INPUT,
	SMBCHG_USB_UPSTREAM,
	SMBCHG_USB_SOURCE,
	/* Automatic data role, no upstream USB host reported by the CC controller. */
	SMBCHG_USB_AUTO_INPUT,
};

#if IS_REACHABLE(CONFIG_CHARGER_QCOM_SMBCHG)
void qcom_smbchg_trace_role(struct power_supply *psy, const char *event, int mode);
int qcom_smbchg_set_policy(struct power_supply *psy, enum smbchg_usb_policy policy);
int qcom_smbchg_gadget_draw(struct power_supply *psy, unsigned int ma);
#else
static inline void qcom_smbchg_trace_role(struct power_supply *psy, const char *event, int mode) {}
static inline int qcom_smbchg_set_policy(struct power_supply *psy,
					 enum smbchg_usb_policy policy)
{
	return -EOPNOTSUPP;
}

static inline int qcom_smbchg_gadget_draw(struct power_supply *psy, unsigned int ma)
{
	return -EOPNOTSUPP;
}
#endif
#endif
