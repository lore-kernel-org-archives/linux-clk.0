Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980543;
	b=ZSyVNARPDLmtgP8kU8sc+BMbU2M0HplAw82s3/Th7cahUxsESiY+lJqpaOnC9pe3O7N8
	 EBNjZom6Z7StK9GrJnzWDquLMD7zxCOYE2/+p7Q+o0PTktoUnnIXu8JDpSPb9gLwTwsyW
	 UZRXZHjJVD7gXsFixar6MYMWxM2Zh1RFRLYVKuq2eJjDwBejENLblNwDl4u+VY5gSb90N
	 BMj0V/LXQqs8C7JJMXcmIBjbHb9s6FAAHq+d9yVbazeBNAJJ/2zQ9qnttZiwYQKKneld7
	 Hi84A1iYDbDm473jpSFx+zkhYy/iS/KUR4PXMVebdz11Ue41bwWMFnE1ISqur+4TLAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yuFYLNKTLeUjLdH8i7GFwI3EBuwiBqwaiH0Gd/8yz24=;
	b=5gAKG5lgzVdxPR7QEsoHPa4euA6vfe5AKM2FHqcNgAdzEeKnk/QGFfygXyE10xipwMt0
	 1JdA3GmNW1LkSMM1LziEYQZG5HIJeq9RNqUGdwmq6eNEXLtDhIh/yS5byG/NDCn/L2IgR
	 M0kEi+Z5xU7LrXTh69Uhja8tGst6YuhC1m/o+GRypZHHV3fQ93nkwfQRCT9YJ4IdehLjy
	 0YdNyKcP1hxLN4hl1BAmlNXxnAwXBh98tr4u8TQ9dQE7qI0TU3+xHUiHac4UEJJl0qBQ5
	 luvGE/I7bfJ8aFd4itDNO+2Jiv1IZlVOMa6Mdfls39MVSDuPFdSbpJXdhh4+TXWywDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYeewVVd;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF83606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 19:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF83606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYeewVVd
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c126fa1e3aso7307056e87.2
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 11:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980541; x=1796585341; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuFYLNKTLeUjLdH8i7GFwI3EBuwiBqwaiH0Gd/8yz24=;
        b=lYeewVVd9yWqkYJHrwWPg3l1DPA9VzkBaq34Pl0CfPHxMSbJ3iOY0j8Fxs9WervJdr
         vc8IlGD+rK2YEW/sJNSJZSaZXRxTa7jfdAj5WKDVKMxGflYhlVlies+2ianu5zlj7oXG
         wrTp+z8pzrtRSUwtloKcVhbuxxthMnah55WqdA0sArPm31igpDoShDjXFBKfWVNfXcoh
         8Z0tm01IKjefsMxK+S4yCDkJ5eJhkcF5613vYBEYAtNwkB1RyQTvyJGStQk56701kZu1
         SlCVZAXuW45cA1nGWwG2AsmqukEhljW38CnxC6broVjtcTwyNJ63lX1vNX2/0nq/KMDj
         gF9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980541; x=1796585341;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuFYLNKTLeUjLdH8i7GFwI3EBuwiBqwaiH0Gd/8yz24=;
        b=VRC/vLAozEM4kNVrNT87Z66QFagexuI5lYi5PXaiZO6UodReq/4MEGhdLPE2A2pjcS
         w2gvQwr75AMO2QpOrSsbkSxufxkip8HR5sqBZEfbbdbk351wjNerAXuNt38oBThRasyG
         oGcCyej+axneWDH4SMQ5jl7EpJ1I5GXulGu/xU9VdVLfnh/LFG9nnSpp3IkA+ffP9/Af
         tKvGomlV95PyAirOI/CZKs+LpU0dP5SzKjJfFvNMi91QAesmTEK9YyaPjIZZ9dDVCBhT
         ektBpPCooakQgAnjo2MBRSk4kofMA+R9KOPtb4H1hOKHMThiU+Y2ysvvZvhIMb/27Gz0
         Fsjw==
X-Forwarded-Encrypted: i=1; AL+hErHjZw/whSm30xCgktYaznhHbiGJcfX142XDGGNl3QfWrdJX7INwOfkbDSCRvD+G3KRAt/XAvNOF9iM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9G8bAgllucglyetO3aADvzwisXO68w+Jc/1FVrMx7n/Kxhcpsr
	9M1jjH0NnzYRrXNakSyT4PxofEKURT9cadkpLygT9kkh4ObzABWTCvEv
X-Gm-Gg: AZFdTZdeyS4R7I3eN+BnpKkhOQvi2IWDVIYwExR+86DgqvtTaY7o/7VVtgJlR8UnL6V
	pt7KO3pG7iUYSvk0Ye7lfNuSPO9Cp2JZ5fZw+Fw1GfoPzRFtiEUN0GxjgEfZoLR95Shy99WjLeN
	BOeGNu+AnjtWS0cFtW1pfmgnq2tAxx1HAWICQ87sRhN0U4yrowIld/dWjAsqmWCToAXISuIgeBN
	JHdQq48x6huvyKBKoxuGCZCA9JJ7A3KXRiyFaPWL5s8w5zLeo9wguJc/ADnSggyXlU0DNHgRBkv
	CMqME52dprvdw+i+OP6/1bWjppN5ccP1UwzjkozV3xgh3z9METe4dyK2jVmeleX9bGPY4HVEq0U
	sbUC9ClBxpuhO6x0a0ctG6acQzFHg1ev59DeLGtHH3hFXj6Jp32pGPX/cpVjK+C/YA5bRmOXKmU
	zM0fAHVaAOm2+rEp1c3lPyVTFa+K2biJt90WklVxrCyZeH5r2xmaN+81A5QntVCZBu9tfFVMCbS
	CSnthO4O5D6YJNsm3RIvBfhcS6qOerVme+g627qYcz56hDmURak0smA7VQn5hhvhlaniZtJeXje
	D77iE8uCHtPxxx9zNQcKk6POnlKhUg==
X-Received: by 2002:a05:6512:6682:10b0:5c1:c3b6:49ca with SMTP id 2adb3069b0e04-5c1c3b64b13mr5757806e87.42.1795980540642;
        Sun, 29 Nov 2026 11:29:00 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:00 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
 linux-clk@vger.kernel.org
Subject: 
 [PATCH] clk: imx: Check the i.MX51 IIM clock before reading the revision
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033589.2.9243721461155150068.pattern-ext-063.5@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

During i.MX51 device-tree boot, mx51_clocks_init() enables the IIM
clock to read the silicon revision. If IIM gate registration fails,
clk_prepare() dereferences the error pointer and can fault during boot.
If preparing or enabling a valid clock fails, the code still reads the
IIM register and releases a clock reference it never acquired.

Check the clock handle and cache the revision only after a successful
enable. Release the clock after the read. On clock failure, leave the
revision unknown and continue CCM and UART initialization. Make the late
NEON fixup use the cached revision and disable NEON when the revision
is unknown.

Verification included source and
ARM object inspection, targeted ARM builds with CONFIG_NEON enabled
and disabled, git diff --check, and checkpatch. Runtime and hardware
reproduction were not performed.

Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 arch/arm/mach-imx/cpu-imx5.c | 41 ++++++++++++++++++++++++++----------
 drivers/clk/imx/clk-imx5.c   |  3 +--
 include/soc/imx/revision.h   |  3 +++
 3 files changed, 34 insertions(+), 13 deletions(-)

diff --git a/arch/arm/mach-imx/cpu-imx5.c b/arch/arm/mach-imx/cpu-imx5.c
index a67c89bf155dd..a7c48e3e4e7f2 100644
--- a/arch/arm/mach-imx/cpu-imx5.c
+++ b/arch/arm/mach-imx/cpu-imx5.c
@@ -5,6 +5,8 @@
  * This file contains the CPU initialization code.
  */
 
+#include <linux/clk.h>
+#include <linux/err.h>
 #include <linux/types.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
@@ -16,7 +18,8 @@
 #include "hardware.h"
 #include "common.h"
 
-static int mx5_cpu_rev = -1;
+static int mx51_cpu_rev = IMX_CHIP_REVISION_UNKNOWN;
+static int mx53_cpu_rev = -1;
 
 #define IIM_SREV 0x24
 
@@ -58,13 +61,27 @@ static int get_mx51_srev(void)
  */
 int mx51_revision(void)
 {
-	if (mx5_cpu_rev == -1)
-		mx5_cpu_rev = get_mx51_srev();
-
-	return mx5_cpu_rev;
+	return mx51_cpu_rev;
 }
 EXPORT_SYMBOL(mx51_revision);
 
+void __init mx51_revision_init(struct clk *iim_clk)
+{
+	int ret;
+
+	if (IS_ERR(iim_clk))
+		return;
+
+	ret = clk_prepare_enable(iim_clk);
+	if (ret) {
+		pr_err("i.MX51: failed to enable IIM clock: %d\n", ret);
+		return;
+	}
+
+	mx51_cpu_rev = get_mx51_srev();
+	clk_disable_unprepare(iim_clk);
+}
+
 #ifdef CONFIG_NEON
 
 /*
@@ -74,10 +91,12 @@ EXPORT_SYMBOL(mx51_revision);
  */
 int __init mx51_neon_fixup(void)
 {
-	if (mx51_revision() < IMX_CHIP_REVISION_3_0 &&
-			(elf_hwcap & HWCAP_NEON)) {
+	int rev = mx51_revision();
+
+	if ((rev == IMX_CHIP_REVISION_UNKNOWN || rev < IMX_CHIP_REVISION_3_0) &&
+	    (elf_hwcap & HWCAP_NEON)) {
 		elf_hwcap &= ~HWCAP_NEON;
-		pr_info("Turning off NEON support, detected broken NEON implementation\n");
+		pr_info("Turning off NEON support on i.MX51\n");
 	}
 	return 0;
 }
@@ -106,10 +125,10 @@ static int get_mx53_srev(void)
  */
 int mx53_revision(void)
 {
-	if (mx5_cpu_rev == -1)
-		mx5_cpu_rev = get_mx53_srev();
+	if (mx53_cpu_rev == -1)
+		mx53_cpu_rev = get_mx53_srev();
 
-	return mx5_cpu_rev;
+	return mx53_cpu_rev;
 }
 EXPORT_SYMBOL(mx53_revision);
 
diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
index 9c5f489b3975d..fa7c4d698bd30 100644
--- a/drivers/clk/imx/clk-imx5.c
+++ b/drivers/clk/imx/clk-imx5.c
@@ -445,9 +445,8 @@ static void __init mx51_clocks_init(struct device_node *np)
 	clk_set_rate(clk[IMX5_CLK_ESDHC_A_PODF], 166250000);
 	clk_set_rate(clk[IMX5_CLK_ESDHC_B_PODF], 166250000);
 
-	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
+	mx51_revision_init(clk[IMX5_CLK_IIM_GATE]);
 	imx_print_silicon_rev("i.MX51", mx51_revision());
-	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
 
 	/*
 	 * Reference Manual says: Functionality of CCDR[18] and CLPCR[23] is no
diff --git a/include/soc/imx/revision.h b/include/soc/imx/revision.h
index b122d2fc88812..d92a8f0bbaecf 100644
--- a/include/soc/imx/revision.h
+++ b/include/soc/imx/revision.h
@@ -6,6 +6,8 @@
 #ifndef __SOC_IMX_REVISION_H__
 #define __SOC_IMX_REVISION_H__
 
+struct clk;
+
 #define IMX_CHIP_REVISION_1_0		0x10
 #define IMX_CHIP_REVISION_1_1		0x11
 #define IMX_CHIP_REVISION_1_2		0x12
@@ -27,6 +29,7 @@ int mx27_revision(void);
 int mx31_revision(void);
 int mx35_revision(void);
 int mx51_revision(void);
+void mx51_revision_init(struct clk *iim_clk);
 int mx53_revision(void);
 
 unsigned int imx_get_soc_revision(void);
-- 
2.34.1
