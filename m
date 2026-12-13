Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156271;
	b=RhPvQhT0By4RhIYYhAGKEadzD2Rav4J/AxLXofy4+dSBtvpNQyjgkawLMD60ciQWmhYY
	 zSv+ORYTnQGBcOMnSGUvBs3VogbgRQQhX9yUYVbGJdz02cE0iaKVQpeJqa1fdLSP3hWMm
	 KAlzL5HrZmop+rYZcb0zBTQVR8b89o79oaKm7lEQgX5W/+XFCMLflnSuhjZZJcpNlk/ex
	 lJpA3q4V8BpJEgEynOY5puUnbd32til6QkbTd1wOWTsbCrsNkT4HuTTQ5DDlYz14GDbxI
	 Gi2C3T04IsGk+5m9kQ+yLPaiG3knBTprXbcvse3KUh4D1CcyI+t6Kxy8yq1acuHT/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156271;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cCUwxkC02Ed4kN0cm/sNMB6B6wdTpWLWk8/XjorOvDQ=;
	b=S6Eq67ifUFUE2Kkofuc8XaSKGm9Z5Sb2gOBlHTKRAgrVqAehPvW4+YLsR0ryldF9z20L
	 RwRbbPXhpK1W3V+nPTarmp2V5NueOxERWZUbf/qogpcMtT11vZZg5vYZDXKMcPnrD1xaC
	 niT/hCl+bMZJeCsYMvyyYdjCQ0Yp9OuOo8uXrA/BdAJaxlpv/E0v2bXWeGopO2U65Tj+O
	 ELMFi/MQus9YSMAEHAsYeoH1TdTgul9877b26mk86WspLTx/NhBzKlHZ9FKBKsnUOXxsg
	 NCMiglIsj42OdfLyuzTdtzf4IxsRDo9dA4TuvEy3v2PqsPbyYC8OzcdOhKLd21HzLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1DB60A2604
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1DB60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16444415e9.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156270; x=1797761070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cCUwxkC02Ed4kN0cm/sNMB6B6wdTpWLWk8/XjorOvDQ=;
        b=rq7CaIradRxVJFv6899UFBeH8/oRDrDAc6f7uXSnLwcxC1i3EQ9aRWXzlhL/b8yIfo
         AtMIiw2/JBZ33a4TGbT46G+SgrLnIankzdBAeo2S/k2ed7DjRPxkezl1DypbQDt4Sn5k
         idkG5sxGQ72R+jsAl08bZvrTl6kU98GXINltvdCn4ExETl52vARGk9USv4Ua47Zxtk+d
         CPfqEPQkriTp8tNR+phErP7dTFURESy3/eygSPShT5lSEDtz+UCmzdPRCUppaspiWCn3
         p9kL2umc1dI51NIP7+isOp5yN6e4UqnkD0zM/epIqL3dTR6qMAssGz7UiNmUot6o02nI
         fB4g==
X-Forwarded-Encrypted: i=1; AL+hErER1bxQCov9eu7jaTq2hQzdfO9tuXffxWyu+uPf1SzEWqsENVet2qpSZotwXwhcsHoOVISFI0FnYGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KfLAHJx/HU61+9Yp+eaSFzoXlpcjIFGbaxe0lzUaWyh5h7E7N
	O5xN+jUIETVAOVgnlEgyzHDlN0t33kJIRkJDZoTJ5WManrACeHZ9d4he
X-Gm-Gg: AZFdTZcfqASCBxHf7VA5eZc6YtAH6PMR8P+JeBs/ycU1SnzV6Q/d0N7tY9xvNN1hF4K
	8B+yQpyDEw/p5WQ9mCM/W4AYB43LsjsLQD6TsWhj8M9RcIZYcvUpbb1ZNTJqo3zzhltR7Tu2QXX
	cdV6FaUfkScHtiJwPSJZb4DNlQVH0x8jEzp3SZDf81P18iHLoRckPfG9O0s8Cswx4r3Gd9WfIHC
	pK/ubjMSME/zjxtxISscSDo9yjSf3vyNsPT+TfBcQrJOfiNxqgVGPwgVVWJEQgEHEl7/poER8+5
	446wKtbpLHQU60rqYVVdUjHMUSdRlvdjs+6MHH27hqaMCLYoA+1wO7M2kB4MVWKxz9Z8fcd0zJv
	/paOgTBjuUux18FucylUCUjeTGHpQdsInn+lDHzfgEWizHJ/AVaIZXWhBWKiwlX2NYvNnvy1S62
	2RoYtYZT1rO/licnDQregMNRxf4cYier31aD7iRFgOuvDK6cbFXWXz4B3GZD5yWNRQ/aVT/zipW
	ubJKlL5PX+Ce67k84cAKiSgNmyv1O9gV8qm27PwIA6E5UyclUwPHmwC3kL3n5gb45BBoh+1VrQu
	tyuvSoxuPe9h64gqInOgdCMGfe4rB5hNSqlyZodA5KqIaB7qJHJLLoYae3oLr4o2hhkM0HeSaw3
	6YrAZWXaawTmEpuungGXVKHcw
X-Received: by 2002:a05:600c:3508:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc34d23d5cmr68279695e9.15.1797156269768;
        Sun, 13 Dec 2026 02:04:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:29 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 04/22] pmdomain: amlogic: t7: power the HDMI transmitter memories with their domain
Date: Sun, 13 Dec 2026 10:04:03 +0000
Message-ID: <20261213100421.907799-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The secure firmware switches the T7 VPU and HDMI power domain, but it
leaves the memory power-down bits of the HDMI transmitter set. With the
bits set, the transmitter memories stay off, and the HDMI output cannot
work even with the domain on.

Clear the bits after the domain is on, and set them again before it goes
off, when the device tree gives the power controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/Kconfig             |  1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 72 ++++++++++++++++++--
 2 files changed, 68 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/amlogic/Kconfig b/drivers/pmdomain/amlogic/Kconfig
index e72b664174af..a5a13d2721cf 100644
--- a/drivers/pmdomain/amlogic/Kconfig
+++ b/drivers/pmdomain/amlogic/Kconfig
@@ -19,6 +19,7 @@ config MESON_SECURE_PM_DOMAINS
 	depends on HAVE_ARM_SMCCC
 	default ARCH_MESON
 	select PM_GENERIC_DOMAINS
+	select MFD_SYSCON
 	select PM_GENERIC_DOMAINS_OF
 	help
 	  Support for the power controller on Amlogic A1/C1 series.
diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..e26c6e64235b 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -6,10 +6,13 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/bits.h>
 #include <linux/io.h>
+#include <linux/mfd/syscon.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/regmap.h>
 #include <dt-bindings/power/meson-a1-power.h>
 #include <dt-bindings/power/amlogic,c3-pwrc.h>
 #include <dt-bindings/power/meson-s4-power.h>
@@ -28,10 +31,16 @@
 #define PWRC_OFF	0
 #define PWRC_NO_PARENT	UINT_MAX
 
+struct meson_secure_pwrc_mem_pd {
+	unsigned int reg;
+	unsigned int mask;
+};
+
 struct meson_secure_pwrc_domain {
 	struct generic_pm_domain base;
 	unsigned int index;
 	unsigned int parent;
+	const struct meson_secure_pwrc_mem_pd *mem_pd;
 	struct meson_secure_pwrc *pwrc;
 };
 
@@ -39,6 +48,7 @@ struct meson_secure_pwrc {
 	struct meson_secure_pwrc_domain *domains;
 	struct genpd_onecell_data xlate;
 	struct meson_sm_firmware *fw;
+	struct regmap *pwrctrl;
 };
 
 struct meson_secure_pwrc_domain_desc {
@@ -47,6 +57,7 @@ struct meson_secure_pwrc_domain_desc {
 	unsigned int flags;
 	char *name;
 	bool (*is_off)(struct meson_secure_pwrc_domain *pwrc_domain);
+	const struct meson_secure_pwrc_mem_pd *mem_pd;
 };
 
 struct meson_secure_pwrc_domain_data {
@@ -65,15 +76,32 @@ static bool pwrc_secure_is_off(struct meson_secure_pwrc_domain *pwrc_domain)
 	return is_off;
 }
 
+/* Power the memories of a domain up or down, if it has any. */
+static int meson_secure_pwrc_mem_power(struct meson_secure_pwrc_domain *pwrc_domain,
+				       bool on)
+{
+	const struct meson_secure_pwrc_mem_pd *mem_pd = pwrc_domain->mem_pd;
+	struct regmap *pwrctrl = pwrc_domain->pwrc->pwrctrl;
+
+	if (!mem_pd || !pwrctrl)
+		return 0;
+
+	return regmap_update_bits(pwrctrl, mem_pd->reg, mem_pd->mask, on ? 0 : mem_pd->mask);
+}
+
 static int meson_secure_pwrc_off(struct generic_pm_domain *domain)
 {
 	int ret = 0;
 	struct meson_secure_pwrc_domain *pwrc_domain =
 		container_of(domain, struct meson_secure_pwrc_domain, base);
 
+	meson_secure_pwrc_mem_power(pwrc_domain, false);
+
 	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
 			  pwrc_domain->index, PWRC_OFF, 0, 0, 0) < 0) {
 		pr_err("failed to set power domain off\n");
+		/* The domain stays on, so must its memories. */
+		meson_secure_pwrc_mem_power(pwrc_domain, true);
 		ret = -EINVAL;
 	}
 
@@ -82,17 +110,16 @@ static int meson_secure_pwrc_off(struct generic_pm_domain *domain)
 
 static int meson_secure_pwrc_on(struct generic_pm_domain *domain)
 {
-	int ret = 0;
 	struct meson_secure_pwrc_domain *pwrc_domain =
 		container_of(domain, struct meson_secure_pwrc_domain, base);
 
 	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
 			  pwrc_domain->index, PWRC_ON, 0, 0, 0) < 0) {
 		pr_err("failed to set power domain on\n");
-		ret = -EINVAL;
+		return -EINVAL;
 	}
 
-	return ret;
+	return meson_secure_pwrc_mem_power(pwrc_domain, true);
 }
 
 #define SEC_PD(__name, __flag)			\
@@ -329,6 +356,24 @@ static const struct meson_secure_pwrc_domain_desc s7d_pwrc_domains[] = {
 	SEC_PD(S7D_DDR,		GENPD_FLAG_ALWAYS_ON),
 };
 
+#define SEC_PD_MEM(__name, __flag, __mem_pd)	\
+[PWRC_##__name##_ID] =				\
+{						\
+	.name = #__name,			\
+	.index = PWRC_##__name##_ID,		\
+	.is_off = pwrc_secure_is_off,		\
+	.flags = __flag,			\
+	.parent = PWRC_NO_PARENT,		\
+	.mem_pd = __mem_pd,			\
+}
+
+#define T7_PWRCTRL_MEM_PD11		0x6c
+
+static const struct meson_secure_pwrc_mem_pd t7_vpu_hdmi_mem_pd = {
+	.reg = T7_PWRCTRL_MEM_PD11,
+	.mask = GENMASK(15, 8),
+};
+
 static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_DSPA,		0),
 	SEC_PD(T7_DSPB,		0),
@@ -336,7 +381,7 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	TOP_PD(T7_DOS_HEVC,	0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DOS_VDEC,	0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DOS_WAVE,	0, PWRC_T7_NIC3_ID),
-	SEC_PD(T7_VPU_HDMI,	0),
+	SEC_PD_MEM(T7_VPU_HDMI,	0, &t7_vpu_hdmi_mem_pd),
 	SEC_PD(T7_USB_COMB,	0),
 	SEC_PD(T7_PCIE,		0),
 	TOP_PD(T7_GE2D,		0, PWRC_T7_NIC3_ID),
@@ -450,11 +495,18 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 	if (!pwrc->domains)
 		return -ENOMEM;
 
+	pwrc->pwrctrl = syscon_regmap_lookup_by_phandle_optional(pdev->dev.of_node,
+								 "amlogic,pwrctrl");
+	if (IS_ERR(pwrc->pwrctrl))
+		return dev_err_probe(&pdev->dev, PTR_ERR(pwrc->pwrctrl),
+				     "failed to get the power controller\n");
+
 	pwrc->xlate.num_domains = match->count;
 	platform_set_drvdata(pdev, pwrc);
 
 	for (i = 0 ; i < match->count ; ++i) {
 		struct meson_secure_pwrc_domain *dom = &pwrc->domains[i];
+		bool is_off;
 
 		if (!match->domains[i].name)
 			continue;
@@ -462,6 +514,7 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 		dom->pwrc = pwrc;
 		dom->index = match->domains[i].index;
 		dom->parent = match->domains[i].parent;
+		dom->mem_pd = match->domains[i].mem_pd;
 		dom->base.name = match->domains[i].name;
 		dom->base.flags = match->domains[i].flags;
 		dom->base.power_on = meson_secure_pwrc_on;
@@ -470,7 +523,16 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 		if (match->domains[i].is_off(dom) && (dom->base.flags & GENPD_FLAG_ALWAYS_ON))
 			meson_secure_pwrc_on(&dom->base);
 
-		ret = pm_genpd_init(&dom->base, NULL, match->domains[i].is_off(dom));
+		is_off = match->domains[i].is_off(dom);
+		/*
+		 * The bootloader can leave a domain on with its memories
+		 * powered down, and genpd does not power on a domain that is
+		 * already on.
+		 */
+		if (!is_off)
+			meson_secure_pwrc_mem_power(dom, true);
+
+		ret = pm_genpd_init(&dom->base, NULL, is_off);
 		if (ret)
 			return ret;
 		ret = devm_add_action_or_reset(&pdev->dev, meson_secure_pwrc_remove_domain,
-- 
2.56.1

