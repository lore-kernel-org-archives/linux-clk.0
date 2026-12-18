Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624501;
	b=DlA9ys3iqoXOyoWANRYN2iYSBiXpsqcA77k0sCjockz742jq16Z1vdYxtspZV00BmVUW
	 Us12GJuEDn1EN0d8zJtmo8x6aCHV4FJfwesKkeiKmYOAYVoWeicO+paPnwGgqn3Irc/NU
	 1Jmqqc7J4qx+smEh5X9qwF2O0RzIUDMVGe6QNqqaYOnZPo6FLpMndAzEISz3pRnamXIPy
	 cbN0XVznuUdrK8oWTFY2JIsjIlshYUKFECaqgjfcQaAUadktxCcBy8iVoTMq2g2aShPJy
	 nZIX0VJMbpbHQrcIKFHct6Z3nwoLjg4v/F/b+BaPsNcf7NkutvwRyHsfqQQQMyNvGBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WMmetIdnYE7sboUgWyMDZFHfmVEIW+S82B3gze3YvC4=;
	b=5Y/DT3oy/DqJMBSA87Vi0pCtwswxCF3Wa0hMUFhh6BNYPLFt17rB3vOyAnL+1Z2Ra5Hq
	 qvrnr+ed9uEoncOhYTMgNSiiBKEKDLpaACOhFfeKTJ8e7b9EoAONKx3KPHcrB8Dtd8hAY
	 97/0KHSp1lKWrEoZBRdWLkm55IowGQWVstMTxNPLbPOjLVQI88yg7RUIqdn0sHbHK3z+/
	 Sq3xBR0ilyPO4SYOCDC6YRU3pPH0XcdN2MvWGYQOreQS5TdvFCRvF4fGkzNuRGVfU3aJu
	 GhfQgrz+6aT7LghHMMIPgSN9s2YUGSV34/kdtxd0KyBCQAIiE1Sb51MQRK4PrOFT8VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXuLKoJB;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D45660A2609
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 20:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D45660A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXuLKoJB
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1682904f8f.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 12:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624500; x=1798229300; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMmetIdnYE7sboUgWyMDZFHfmVEIW+S82B3gze3YvC4=;
        b=bXuLKoJB5lliHn98twmbyef7YGHtLHcybznxl0vajS24DS6HGF6PmrXIECh5d8H9g0
         gxL1zH4hyqcYtS/lnvuw6qTIgNsboO17VFZKPvsnByqXNEc73xGrzwjdTRcO1ISba1Vo
         IQyMcQsyLmdd/F2RkS7IhJuvYkxAYgzE2KyY4UWosr/PKHCaCBFz1d11sLFDuSZfeYf4
         GlTDAUxFoRm6jLOll84PRtIKiUOMI3HjIF4zCz3MrocU4ejUBXbX85fqCW+k4PEbZoUT
         0x2Wxi5oj4rBHVFXA24GFB2gIlV6MIq1A4qwq/at01JVk9RS9mt31dkvQNUA5V5QFaap
         Uuvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624500; x=1798229300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMmetIdnYE7sboUgWyMDZFHfmVEIW+S82B3gze3YvC4=;
        b=pGB9zcfg15+y4pcOAGVQFflQKENv+Ogua3O3TVlVu56cN4jDUm2nSSWMoLVW8OtVKa
         9omxIY+9ASsKb24SHLM4dxBXeO9PCF/ve4uIKcbCw1Rclb9iJym9yzuJ1JGJdMu4p41c
         Vdsm+cncy6WJ39qSfH3qjj5r8eCwoNJlF8qXaeWg5OvFWfAgZQ0xE8NSPVEZkffn/dSw
         UFrEtEW32Uu11vL3olE/QhKmUEqJy8tBIfJf+JCTCgmUXfR4rLEa5EjvIYNjL3Phli1p
         3a/a0dIQwm9rMSnlFjUSfQqn6Lxn9FPCKQao5wy+QAKY1MpTGw3gftgV2ROOxwU2NP96
         3ROQ==
X-Forwarded-Encrypted: i=1; AL+hErG0YyoB2yqZ0cL4/jbKNij7Od5Hu2Fo0IYKocwUQrQAlo2QtyQvQOCVArwaWa0l4npWam8OgNrW6rA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPdwYhXfwnLuhmyAaCrfnKYOt+AVOIJs27D4ACWmqJ+rFGb4g7
	O4Lao3aXRvq1Y9IC4pXmT2uYd10JhI91AoY5Hm27nKo4UT9jelzL4J8R
X-Gm-Gg: AZFdTZf3B7Ht6ey2C6QCa3UVJRiYhNlIIJM7tvtm17sHtmFHffghhDxNWgo7meXJazC
	Er0512YyLOf2wR/QwBrDeLInTz9tw4aDm31w6Ljzl7+3qTX0cVx2p9Pvjmru45VfZZRxG8jXzL3
	JwOADyJoudp7NAkx++ZIRSxdiIFFlmSJ6z/qzOJiC/ypp4rbYaGLeNyEtrCfc3OD3sH/HfyuYf4
	cVBUZ0cblR2nElcg43RVQBuMfL827lDcZ1XohJCEH77cK2jw2GmHan12Moc6g5gkoILbo7gZnBa
	4Pt82LuLWN4prb3XHHyUGiu2mQqzCTI3I90yN7FayNYFot8geJz18CROxVW0bMI4QJpPJGTfxrS
	97fGANVcDC6DzsYkmIrc0RVSkbbUuQKd28dmZHb2HzSDf4L3NGU0RsM/ygrObuyykxLIS4NmFdW
	JUX/mDNjv8Ty3i/SZ1M2/6j3UxRl9RaPrNAyDs9tHoJ+qlaDxFw8B3HEckQ6Ju/ubFr+Cz9r8eA
	AO7wG6lN76Jzwi8qgSPMOslqq94oc1I/ts0NwSYZQNifFQPRVpLLcaUGx1Qd2hXsMC7+EHnzmsx
	j/Il31+b7/sBvASE/dg4GtIhQvvpju/z35LY6Dz2iP+3Xt+0oJMFpK4lzc4fy6a92KhsxOyn1Bp
	TsurNKlgJs9+4
X-Received: by 2002:a05:6000:2304:b0:48f:db47:6ebf with SMTP id ffacd0b85a97d-4ec2001b561mr11950439f8f.38.1797624499831;
        Fri, 18 Dec 2026 12:08:19 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:19 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:16 +0000
Subject: [PATCH v2 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA
 support
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-t2n_bringup-v2-7-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=9974;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=QN5ic+S4/1FABMNmUDRHWQyxwXxfq/r3RxYyaMuDB+k=;
 b=8TfyuVYAZQOTRASSpq9K/OVP/w85YJM0Y3wmEZzuXow20+8FJ+jg3J2id+pq0sg6G/i2/ao89
 0nvAJBImqp6CKJ/sgxJQv9RJF2iRiBMJEVcATEd7jU1BzJ/2Wh6j9pJ
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock and module reset support for the Renesas RZ/T2N (R9A07G076)
SoC. Its CPG uses the RZ/T2H register layout but has a different clock
tree and three external clock inputs (extal, sciextclk and tck).

Add the r9a07g076 clock driver with:
 - PLL0/1/3/4 and LOCO sources, with the PLL select muxes
 - the CA55 core dividers
 - the PCLK fixed-factor clocks
 - the SCI1 asynchronous clock mux, which takes SCIEXTCLK as one of
   its parents

RZ/T2N has more module stop and reset registers than RZ/T2H, so add
MSTPCRH, MSTPCRO, MSTPCRP and MRCTLH to the register tables in
renesas-cpg-mssr.c.

Only the SCI1 module clock is described for now. More can be added
as the corresponding drivers are enabled.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
- Updated commit description
- Added CLK_TCK
- Sorted .pll4d* entries and CLK_PLL*D* entries
- Dropped mstpcr_for_rzt2n[] instead reusing mstpcr_for_rzt2h[]
- Dropped CLK_REG_LAYOUT_RZ_T2N layout
---
 drivers/clk/renesas/Kconfig              |   6 ++
 drivers/clk/renesas/Makefile             |   1 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c | 153 +++++++++++++++++++++++++++++++
 drivers/clk/renesas/renesas-cpg-mssr.c   |  12 ++-
 drivers/clk/renesas/renesas-cpg-mssr.h   |   1 +
 5 files changed, 171 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
index 5004bfb07e6c..b89515eba652 100644
--- a/drivers/clk/renesas/Kconfig
+++ b/drivers/clk/renesas/Kconfig
@@ -40,6 +40,7 @@ config CLK_RENESAS
 	select CLK_R9A07G043 if ARCH_R9A07G043
 	select CLK_R9A07G044 if ARCH_R9A07G044
 	select CLK_R9A07G054 if ARCH_R9A07G054
+	select CLK_R9A07G076 if ARCH_R9A07G076
 	select CLK_R9A08G045 if ARCH_R9A08G045
 	select CLK_R9A08G046 if ARCH_R9A08G046
 	select CLK_R9A09G011 if ARCH_R9A09G011
@@ -200,6 +201,11 @@ config CLK_R9A07G054
 	bool "RZ/V2L clock support" if COMPILE_TEST
 	select CLK_RZG2L
 
+config CLK_R9A07G076
+	bool "RZ/T2N clock support" if COMPILE_TEST
+	select CLK_RENESAS_CPG_MSSR
+	select CLK_RZT2H
+
 config CLK_R9A08G045
 	bool "RZ/G3S clock support" if COMPILE_TEST
 	select CLK_RZG2L
diff --git a/drivers/clk/renesas/Makefile b/drivers/clk/renesas/Makefile
index f76ae538d712..177ab509a6d2 100644
--- a/drivers/clk/renesas/Makefile
+++ b/drivers/clk/renesas/Makefile
@@ -37,6 +37,7 @@ obj-$(CONFIG_CLK_R9A06G032)		+= r9a06g032-clocks.o
 obj-$(CONFIG_CLK_R9A07G043)		+= r9a07g043-cpg.o
 obj-$(CONFIG_CLK_R9A07G044)		+= r9a07g044-cpg.o
 obj-$(CONFIG_CLK_R9A07G054)		+= r9a07g044-cpg.o
+obj-$(CONFIG_CLK_R9A07G076)		+= r9a07g076-cgc-clma.o
 obj-$(CONFIG_CLK_R9A08G045)		+= r9a08g045-cpg.o
 obj-$(CONFIG_CLK_R9A08G046)		+= r9a08g046-cpg.o
 obj-$(CONFIG_CLK_R9A09G011)		+= r9a09g011-cpg.o
diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renesas/r9a07g076-cgc-clma.c
new file mode 100644
index 000000000000..ec2d8a11404b
--- /dev/null
+++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * r9a07g076 Clock Generation Circuit / Monitor Circuit
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ *
+ */
+
+#include <linux/array_size.h>
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/types.h>
+
+#include <dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h>
+#include "renesas-cpg-mssr.h"
+#include "rzt2h-cgc-clma.h"
+
+#define SEL_PLL		CONF_PACK(SCKCR, 22, 1)
+
+#define DIVCA55C0	CONF_PACK(SCKCR2, 8, 1)
+#define DIVCA55C1	CONF_PACK(SCKCR2, 9, 1)
+#define DIVCA55S	CONF_PACK(SCKCR2, 12, 1)
+
+#define SELSCI1ASYNC	CONF_PACK(SCKCR3, 8, 2)
+
+enum clk_ids {
+	/* Core Clock Outputs exported to DT */
+	LAST_DT_CORE_CLK = R9A07G076_CLK_PCLKM,
+
+	/* External Input Clocks */
+	CLK_EXTAL,
+	CLK_SCIEXTCLK,
+	CLK_TCK,
+
+	/* Internal Core Clocks */
+	CLK_LOCO,
+	CLK_PLL0,
+	CLK_PLL1,
+	CLK_PLL3,
+	CLK_PLL4,
+	CLK_SEL_CLK_PLL0,
+	CLK_SEL_CLK_PLL1,
+	CLK_SEL_CLK_PLL3,
+	CLK_SEL_CLK_PLL4,
+	CLK_PLL1D20,
+	CLK_PLL4D25,
+	CLK_PLL4D32,
+	CLK_SCI1ASYNC,
+
+	/* Module Clocks */
+	MOD_CLK_BASE,
+};
+
+static const struct clk_div_table dtable_1_2[] = {
+	{0, 2},
+	{1, 1},
+	{0, 0},
+};
+
+/* Mux clock tables */
+static const char * const sel_clk_pll0[] = { ".loco", ".pll0" };
+static const char * const sel_clk_pll1[] = { ".loco", ".pll1" };
+static const char * const sel_clk_pll3[] = { ".loco", ".pll3" };
+static const char * const sel_clk_pll4[] = { ".loco", ".pll4" };
+/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
+static const char * const sel_sciasync[] = {
+	".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
+};
+
+static const struct cpg_core_clk r9a07g076_core_clks[] __initconst = {
+	/* External Clock Inputs */
+	DEF_INPUT("extal", CLK_EXTAL),
+	DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
+	DEF_INPUT("tck", CLK_TCK),
+
+	/* Internal Core Clocks */
+	DEF_RATE(".loco", CLK_LOCO, 240 * 1000),
+	DEF_FIXED(".pll0", CLK_PLL0, CLK_EXTAL, 1, 48),
+	DEF_FIXED(".pll1", CLK_PLL1, CLK_EXTAL, 1, 64),
+	DEF_FIXED(".pll3", CLK_PLL3, CLK_EXTAL, 1, 40),
+	DEF_FIXED(".pll4", CLK_PLL4, CLK_EXTAL, 1, 96),
+
+	DEF_MUX(".sel_clk_pll0", CLK_SEL_CLK_PLL0, SEL_PLL,
+		sel_clk_pll0, ARRAY_SIZE(sel_clk_pll0), CLK_MUX_READ_ONLY),
+	DEF_MUX(".sel_clk_pll1", CLK_SEL_CLK_PLL1, SEL_PLL,
+		sel_clk_pll1, ARRAY_SIZE(sel_clk_pll1), CLK_MUX_READ_ONLY),
+	DEF_MUX(".sel_clk_pll3", CLK_SEL_CLK_PLL3, SEL_PLL,
+		sel_clk_pll3, ARRAY_SIZE(sel_clk_pll3), CLK_MUX_READ_ONLY),
+	DEF_MUX(".sel_clk_pll4", CLK_SEL_CLK_PLL4, SEL_PLL,
+		sel_clk_pll4, ARRAY_SIZE(sel_clk_pll4), CLK_MUX_READ_ONLY),
+
+	DEF_FIXED(".pll1d20", CLK_PLL1D20, CLK_SEL_CLK_PLL1, 20, 1),
+	DEF_FIXED(".pll4d25", CLK_PLL4D25, CLK_SEL_CLK_PLL4, 25, 1),
+	DEF_FIXED(".pll4d32", CLK_PLL4D32, CLK_SEL_CLK_PLL4, 32, 1),
+
+	DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
+		sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
+
+	/* Core output clk */
+	DEF_DIV("CA55C0", R9A07G076_CLK_CA55C0, CLK_SEL_CLK_PLL0, DIVCA55C0,
+		dtable_1_2),
+	DEF_DIV("CA55C1", R9A07G076_CLK_CA55C1, CLK_SEL_CLK_PLL0, DIVCA55C1,
+		dtable_1_2),
+	DEF_DIV("CA55S", R9A07G076_CLK_CA55S, CLK_SEL_CLK_PLL3, DIVCA55S,
+		dtable_1_2),
+	DEF_FIXED("PCLKAH", R9A07G076_CLK_PCLKAH, CLK_SEL_CLK_PLL1, 4, 1),
+	DEF_FIXED("PCLKAM", R9A07G076_CLK_PCLKAM, CLK_SEL_CLK_PLL1, 8, 1),
+	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
+	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
+	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1),
+};
+
+static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst = {
+	DEF_MOD("pclksci1", 9, CLK_SCI1ASYNC),
+};
+
+static struct clk * __init
+r9a07g076_cpg_clk_register(struct device *dev, const struct cpg_core_clk *core,
+			   const struct cpg_mssr_info *info,
+			   struct cpg_mssr_pub *pub)
+{
+	u32 offset = GET_REG_OFFSET(core->conf);
+	void __iomem *base = RZT2H_REG_BLOCK(offset) ? pub->base1 : pub->base0;
+	void __iomem *addr = base + RZT2H_REG_OFFSET(offset);
+
+	switch (core->type) {
+	case CLK_TYPE_RZT2H_DIV:
+		return rzt2h_div_clk_register(dev, core, addr, pub);
+	case CLK_TYPE_RZT2H_MUX:
+		return rzt2h_mux_clk_register(dev, core, addr, pub);
+	default:
+		return ERR_PTR(-EINVAL);
+	}
+}
+
+const struct cpg_mssr_info r9a07g076_cpg_mssr_info __initconst = {
+	/* Core Clocks */
+	.core_clks = r9a07g076_core_clks,
+	.num_core_clks = ARRAY_SIZE(r9a07g076_core_clks),
+	.last_dt_core_clk = LAST_DT_CORE_CLK,
+	.num_total_core_clks = MOD_CLK_BASE,
+
+	/* Module Clocks */
+	.mod_clks = r9a07g076_mod_clks,
+	.num_mod_clks = ARRAY_SIZE(r9a07g076_mod_clks),
+	.num_hw_mod_clks = 16 * 32,
+
+	.reg_layout = CLK_REG_LAYOUT_RZ_T2H,
+	.cpg_clk_register = r9a07g076_cpg_clk_register,
+};
diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 0946bdac6299..3adc7fd709e4 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -103,13 +103,15 @@ static const u16 mstpcr_for_rzt2h[] = {
 	RZT2H_MSTPCR(0, 0x310), /* MSTPCRE */
 	0,
 	RZT2H_MSTPCR(1, 0x318), /* MSTPCRG */
-	0,
+	RZT2H_MSTPCR(0, 0x31c), /* MSTPCRH */
 	RZT2H_MSTPCR(1, 0x320), /* MSTPCRI */
 	RZT2H_MSTPCR(0, 0x324), /* MSTPCRJ */
 	RZT2H_MSTPCR(0, 0x328), /* MSTPCRK */
 	RZT2H_MSTPCR(0, 0x32c), /* MSTPCRL */
 	RZT2H_MSTPCR(0, 0x330), /* MSTPCRM */
 	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */
+	RZT2H_MSTPCR(0, 0x338), /* MSTPCRO */
+	RZT2H_MSTPCR(0, 0x33c), /* MSTPCRP */
 };
 
 /*
@@ -146,7 +148,7 @@ static const u16 mrcr_for_rzt2h[] = {
 	RZT2H_MSTPCR(0, 0x250),	/* MRCTLE */
 	0,
 	0,
-	0,
+	RZT2H_MSTPCR(0, 0x25C),	/* MRCTLH: RZ/T2N only */
 	RZT2H_MSTPCR(1, 0x260),	/* MRCTLI */
 	0,
 	0,
@@ -1083,6 +1085,12 @@ static const struct of_device_id cpg_mssr_match[] = {
 		.data = &r8a779h0_cpg_mssr_info,
 	},
 #endif
+#ifdef CONFIG_CLK_R9A07G076
+	{
+		.compatible = "renesas,r9a07g076-cpg-mssr",
+		.data = &r9a07g076_cpg_mssr_info,
+	},
+#endif
 #ifdef CONFIG_CLK_R9A09G077
 	{
 		.compatible = "renesas,r9a09g077-cpg-mssr",
diff --git a/drivers/clk/renesas/renesas-cpg-mssr.h b/drivers/clk/renesas/renesas-cpg-mssr.h
index dc3015b3032d..480ed2f46bc2 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.h
+++ b/drivers/clk/renesas/renesas-cpg-mssr.h
@@ -210,6 +210,7 @@ extern const struct cpg_mssr_info r8a779a0_cpg_mssr_info;
 extern const struct cpg_mssr_info r8a779f0_cpg_mssr_info;
 extern const struct cpg_mssr_info r8a779g0_cpg_mssr_info;
 extern const struct cpg_mssr_info r8a779h0_cpg_mssr_info;
+extern const struct cpg_mssr_info r9a07g076_cpg_mssr_info;
 extern const struct cpg_mssr_info r9a09g077_cpg_mssr_info;
 
 void __init cpg_mssr_early_init(struct device_node *np,

-- 
2.43.0

