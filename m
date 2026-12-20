Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790011;
	b=bj4aBAMTI1gk/gOAMOwoIlFaJcSkT6mfPFmPOAY+zKiD2w556fkVaNyIgQKnyUybOD2D
	 NW1BaQNwn7Em53EKYIZu1Zt7I8KXPOgqaLHw9PIdw3RW56qT6CODtceh8yxG8R+d8KBXy
	 wSCVK6pOq2ltEWLCr8KHBK94Tcp1QxcYHdHl49xhbGk3d/x3rvcAJwXjj1rIPf9UhvO5v
	 zhDuaWwX15bP4Vbgyfxx1uPy71Z53YWkZNnuBJ/hFDoejWs/TkS1sEjIuKe0uuq9AqaUg
	 GBYycDXNw2drVpJ0/L0ulAVw4EvROqKfreaibLdB81VSyzAXrvTLiF+zQhONpamu5og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lOOjky4h8riZc2Xe4p2+CUwFUO0A5ArKWNYQ5v/FqnY=;
	b=WpjC2PKcjrzWSZjtLZp4gWQufobqjSqhX4EBfHm/fY0Xfgjn8FuYfxAPi5fq6YX52JJt
	 uwU6gAZYPoyeGdg0+79zLTfBThuRSDIu6HjhFuod9GfEnytHgwY/qzF/7uXEYIXH/XE8i
	 hIV8wBCffbNmffOgvdRYFuoVVd+Q+eOnn3qLtIipN7pAjPy4tGQGnLYJ6nwA4VnfamCvd
	 +woCE0w7HzIqC6SWOKFuRVP4hnD41F+q/hgpsmJfa2CAuxBO8j/cYYgN9DxlGJUhIZhMr
	 6Vz5VV9RT5xS4EzUS75Q6ZPJzzS8nmeUaNSGc42ElvuLoh0waNIEF0t4n43NFaMjpow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnz+FlFv;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2289606A6BC
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 18:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2289606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnz+FlFv
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so32352955e9.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 10:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790009; x=1798394809; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lOOjky4h8riZc2Xe4p2+CUwFUO0A5ArKWNYQ5v/FqnY=;
        b=rnz+FlFvl2wPZPHC6xUrTGSnotMDPMKj4GA7DqAejSxtZ6goh5rcZxYbdL+TQpBqTU
         FpVddBCom73AAhJGaw6OWm6DakjM/DpdmkLMlGVkaXV/beVNBAglHe675nEsUMxOgfBQ
         Rs5HJNooCgrGHUSuMmNf27u4tPQ1rM88QDpCmcOusVGcfY+okTGTFWoWUOUZPAh75hqV
         O5uRI6lAmuFs6OasYYpPF6SRpyUgefA7rY73zOVZELJlUx6mZMDqSAWuzLbn9Sn1yuN8
         q+SusA0vFw6HzPxVnMfnbi6GHphfUR+bNQP4Jf/lBXaY6utlytv4ASGSvdChtra56Aj/
         QSwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790009; x=1798394809;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOOjky4h8riZc2Xe4p2+CUwFUO0A5ArKWNYQ5v/FqnY=;
        b=0z5iPET70tey2FsLKE2t5QvWXnbmMR37bbqdrcMSMZ8FRb/7xawwpUvK/udCWb43UR
         ObCJnKbsHv7MZnAGzc80pegLWOVlLGavye4InWWZ1hfiLwuQqgeeVdg7Jgw86/hEmq+j
         rAkH37pho+3qu6m0WN9EgkWHGzgNwThRcgv8JVWbms/J6e4+B7s7uO6d4mLK9eRNdnbG
         dhtNC6c+A8L5ASQNYXIR3/1HcPk+BmWMaUt89515F6Usm8iCr/4LFBGvgj2bZt+CvpB7
         PTSeJwbWGq8gn7JYLM82WdO/NrIHRs2BAqIce2EWmwInibJycBis30nNEogvBDMkXae7
         2+6g==
X-Forwarded-Encrypted: i=1; AL+hErEYAUvQ5BsmzpK/71LNeyVUnSLMo9l7ur8UXyb3CqZi4398ntlcgKs2Vr3ByqNsRHJIIbe44pdSPUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd5YbC2vqSDFi0LYHTPTDuyA/bW65JPH0OEYRpRWL5H8qfQVXC
	K7x8Oh1odyq1E0rYbaWv9yshySPUWG5hNR1PgFpSlLNoOfEfn+Mx+RdK
X-Gm-Gg: AZFdTZd4y2DSl6WP+e6YVkrwb3X7DJPJJOwOKe2dnllpyBnrzncyNYZHfa+jiMufyyM
	q9SQrwjrSGsM/11S+1b+cwsRP38cmTVFn1Zz+pt4I0Asi4cAtotSpQZ+F6UbKcUu/kjNFX5KiIv
	zJosrEClkvRSsmplV9JEZy3Nyhmv4f7UeZpFj8SsRJl9GX1lqGRU/cjckzJdQqmaE4Jx3WbSq71
	mhbsr799w/nKIvFfQBoFJ5jJoXW0W/GLighcYkZo39dvom8jGTDvO9lBkFNphvFmfRN3mx7ENUz
	KREZE1hV2E+ANLZEKYA1hpWnL5LwCkoaG5u53sOUXJkcPq4SDQ8HfoNpZMxIo7U7KEmnGZG9eL2
	FxqAzVCL/gVPQUblz9gqYltBweFQhEb1zvC8n46jEU28MnwK2mwGqQCuXe1YpR6cAfra/WzK1oQ
	k3N/tCz8oVCtmIAC/Wh6VMdhYKZ/hV5hpmR2BsDYdmphQhAQ3icIUstItqscm2Mp412UxoCzOuK
	bE+r0Y6BFBMmj+fNjX2UUHPzp9UQqS5sQJ46lf2ePIN9/puE/nlsxnQnWt2IFmYOxJYE0ND37YH
	dJ+jA1hPz0VdjNsA/ziq8voMVJ3+B4I49AI8veYDL7WoVXBaTOqF+XaTZec5LvcUFSan2s+kf2/
	Y8hc1IZrDjbI=
X-Received: by 2002:a05:600c:4e43:b0:4bd:c354:387f with SMTP id 5b1f17b1804b1-4bdc3543abbmr4788795e9.27.1797790009069;
        Sun, 20 Dec 2026 10:06:49 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:48 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:41 +0000
Subject: [PATCH v3 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA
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
Message-Id: <20261220-t2n_bringup-v3-7-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=10072;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=npu5KTXlqIUdLRkf6S7sKMPFsN2WRiMNzZkkWZr9gR8=;
 b=jwqgdlRO0iVVDl4dKkO1CWR+Lsr3pq1A23UFsamDZDHHKEji93+H4cochDTfJGNLBMuFIdVW6
 iLdzNxPFAdEBsakTccOryWfd+FeSCsOFWk9esJ12wo3+2JGhrKIUVaX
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
v3
- Dropped the "RZ/T2N only" comment from mrcr_for_rzt2h[] for
  consistency with mstpcr_for_rzt2h[].
v2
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
index 359d215b3bfd..d1f95ceb6b51 100644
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
+	RZT2H_MSTPCR(0, 0x25C),	/* MRCTLH */
 	RZT2H_MSTPCR(1, 0x260),	/* MRCTLI */
 	0,
 	0,
@@ -1089,6 +1091,12 @@ static const struct of_device_id cpg_mssr_match[] = {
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

