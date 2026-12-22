Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938937;
	b=VngX9a1edm46Ifo5o4w9zGa/TL2MGJCaiHZOLQrGVVwYIB+JOxa8KAOtrbaIF24RZuJG
	 ze3XC/e2LQAfOvtLPDjXX1DGdK4P+K0Zz+lIxUqR9IaEToAcoeMYZbyfH3+4cuo7izgyp
	 Lh1Ee8JZ6Oy2I27vhrJb7ib4dmlDCS6CacE2mbXDC3JsgtZiFSRoxDt/ncRDWKJk4E+ia
	 DWuXU9QRSYaog0dOxMonxpgTZrEVQWvVq4hFUrkB6REZ7F8fJAVDPMDhXN7Bd9ZX1BDht
	 lU9tFfi6kjWdADh8lxcatT/oJcp/9R0EL5BFZk1PnDE4TS5JCFEGv00MrSv7PA/dIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=T1Rqaprts2gCAJuqOV/kwPUbmvGE1c6fl8dRlRHf1ok=;
	b=vd6bI0ar4UET+Vnc6Ocpr2Ib4PIdEunv0GLgUBu+8LyD65hG+q/K0P43jtn95QYi41sP
	 v+1t9l1q6bgIl9rFv7Grn5GFurCvAG0zBHvA4h1FPTjVELgegM2OUV8reZpLk+YOPFp6/
	 UhtM/ZCvt6QRdJJXW+GBrBrkozJxzBD50lWdsr0SUS7CtQuB5eWoSwsfqhwakoXwGoFtP
	 A4dLSu314xv432nttHvwHfo3igqkKcGbUpwHb9wyzoWimjhax66X8EThkTwn/lQuH/ZDz
	 g4s32S0iO1ofxqSKPznjF+4IotmrwNwoOHuq5PD+IgbhHRb0F0b9hyVzOCSSbnq+hsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi9Tdlxm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C610606A68C
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 11:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C610606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi9Tdlxm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so5664765e9.2
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 03:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938935; x=1798543735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1Rqaprts2gCAJuqOV/kwPUbmvGE1c6fl8dRlRHf1ok=;
        b=qi9TdlxmF5QGExD3gEshAh3balIPppahiApwVTOHVIZa3ejWMvs08OBB2BbQVymeet
         afLSJw2Ggh3D91wTHWJQOZKqfLbQzBn+BeKRSsKp6UupMXL/X9lg4/3eiTrJfu/MfKJ+
         O3fBQpooLe8Os6EL7jLRoOakxxUUj7yn0j7zhI9xTVCbULoqq3s3yCLK+lgW2Tlv0w7v
         OxCKCfHD342NcK8ffPOp2m4EO1zMG2vZ48WS/uhppNBlLEj6BkBbjo05B4Bmgv+ipiJj
         8STpRWai/1i/hC2PC0bSVloOuKu/xxljPtp/zXKADUkO+xAQf642pPkY/s/YKpEQRyYk
         9p/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938935; x=1798543735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1Rqaprts2gCAJuqOV/kwPUbmvGE1c6fl8dRlRHf1ok=;
        b=bwfJnGr/wF6taVL5VvKWF7IdV+M+qoEgh0YMihOdTCsW9maaL3fObF6/9WEZ9AXTHY
         EMkdsVrRDX9+lOKfu/37yDoYUSEUNf6pWNfU1aCEfbOkXAYD9jbi7LhLZcM1CnnJ7lll
         h8lbUFEj/8F25HWMOMbyslE895+QtNVQlLlHIL/KJY5Qj0GVFYIccotfb/wkKkjDbjr6
         9PaJhUSi0ta9rLpn0lSQ9i5p2C/7HDmG3oeyvO4vtFtNFWYXVgcdKBFfim8dGByGEoKL
         tQqvO1IhwQamiZ8pJP/OB2qmMNtNdW9X4MwSLAlvGZs25VA4nSreGOBaMftACM9Yd0SD
         XYIg==
X-Forwarded-Encrypted: i=1; AL+hErHBQqMkVG+e5HPeHoTGXNZNTuTkW9hLhec1nCR5cJbr8vWQjb89amFnMyA33fRJ+n72909WRsEd07A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwkBOI1EWcimaFv7846EyNGqHXeyf91RZ3e9MMninBQJDi827B
	6F71SZ97QC5BOO0NOZ9sZ4OPG9ZUqRTFUy4qx7F63QvbBVWU4giHv9BG
X-Gm-Gg: AZFdTZcBOR55UovQVXGYGZCrYz10ANkK2QRAd780678qJt0MREYXOlsxT067B6b3IuP
	+o+eRu5bAp6eMOKdxyIknLWviBCuHAchryRJOF20Ols/nlhNXCpPeZhN0iVlQJwol6teGNSaamK
	r+Lc9Qdd+9Hi9KiX5f28GiU1Jaa71PKoCCKLQQ/Ugv0RXMn6fgO1ie2LVkPiqu1CP+OTot+fb1H
	OVj69/KEjGmakZA1Fa1JrzItTYWqk62ZZyzW03dqiuNyV3WIB6fBWwMMSHkJSecsmsSck8BvpQb
	W9TECoFS4sQze4H04b+pjSwfRAvkGJcp9OeeFpt3vMRdkmK7oincHAQ1I5pJY4+h5ZpWiVQ96/B
	+x9IaoaoEEL51Xr9jS83YBGsPhlyRszza40Dc6mdGbnMUbZsw4lFKSyrnG4eq4Ou3DRx7WiPUAm
	qzrw/t5p7ioTLbVXdZ6xk4ZK449rSKEeJI9nBN25Z0dQKu5dOcbSNlGG8XwVnUrls2byW/g/Fux
	BbCTcroW0oQTNRyxjyEgY1wNGaC59sfcFiYTnWDFMAomAXPLjhBR3lsBLwrKXAO9jpxRRpbtpiq
	2Rd3zvowVK64puu35MyM/tpiRs6lcaGrT9aOjeywkjp+vTqd9UV7es04LyFj/TskGK72Dna++kP
	U0t0RteU0SZ6e
X-Received: by 2002:a05:600d:1a:b0:4bd:c6db:18a5 with SMTP id 5b1f17b1804b1-4bdcf80d1a5mr28232835e9.0.1797938934927;
        Tue, 22 Dec 2026 03:28:54 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:54 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:53 +0000
Subject: [PATCH 3/6] pinctrl: renesas: rzg2l: Add XSPI POC support for
 RZ/G3L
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
Message-Id: <20261222-xspi_rzg3l-v1-3-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=4553;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=od2wsTt1aTFeNatJ+Qg4pnp9gsbzzNUXbao32wVIyYs=;
 b=YdfMl/kOGCVcDO6LC/oHzhDCYgHtrP7Cv+1pmvB4rnN+drgHVI0C1h9mIV6DoRkSCIYUpwkn7
 DkjMYMlvcJIBH9BlT5WdGsJFNoMVfFRtNzOjv+tzxdmKXUGgIQ9CFGA
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/G3L XSPI interface pins (PL and PM) have a dedicated I/O
voltage domain selected through the XSPI_POC register
(offset 0x300c). It supports 1.8V, 2.5V and 3.3V.

PL and PM were previously handled as a software power source switch
(PIN_CFG_SOFT_PS). Switch them to the XSPI_POC register for XSPI
function.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/pinctrl/renesas/pinctrl-rzg2l.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
index e7369527f995..aa78de7b1a09 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
@@ -71,6 +71,7 @@
 #define PIN_CFG_WDTOVF_N_POC		BIT(21) /* known on RZ/G3L only */
 #define PIN_CFG_IO_VMC_SD2		BIT(22) /* known on RZ/G3L only */
 #define PIN_CFG_IO_VMC_I3C		BIT(23)
+#define PIN_CFG_IO_VMC_XSPI		BIT(24) /* known on RZ/G3L only */
 
 #define RZG2L_SINGLE_PIN		BIT_ULL(63)	/* Dedicated pin */
 #define RZG2L_VARIABLE_CFG		BIT_ULL(62)	/* Variable cfg for port pins */
@@ -258,6 +259,7 @@ static const struct pin_config_item renesas_rzv2h_conf_items[] = {
  * @qspi: QSPI register offset
  * @other_poc: OTHER_POC register offset
  * @i3c_set: I3C_SET register offset
+ * @xspi_poc: XSPI_POC register offset
  */
 struct rzg2l_register_offsets {
 	u16 pwpr;
@@ -268,6 +270,7 @@ struct rzg2l_register_offsets {
 	u16 qspi;
 	u16 other_poc;
 	u16 i3c_set;
+	u16 xspi_poc;
 };
 
 /**
@@ -395,6 +398,7 @@ struct rzg2l_pinctrl_pin_settings {
  * @other_poc: OTHER_POC register cache
  * @qspi: QSPI registers cache
  * @i3c_set: I3C_SET register cache
+ * @xspi_poc: XSPI_POC register cache
  */
 struct rzg2l_pinctrl_reg_cache {
 	u8	*p;
@@ -415,6 +419,7 @@ struct rzg2l_pinctrl_reg_cache {
 	u8	other_poc;
 	u8	qspi;
 	u8	i3c_set;
+	u8	xspi_poc;
 };
 
 struct rzg2l_pinctrl {
@@ -487,6 +492,11 @@ static const struct rzg2l_pinctrl_ps_desc available_ps[] = {
 	RZG2L_PINCTRL_PS_DESC(1800, 1, PIN_CFG_IO_VMC_QSPI, RZG2L_IOLH_IDX_1V8),
 	RZG2L_PINCTRL_PS_DESC(3300, 0, PIN_CFG_IO_VMC_QSPI, RZG2L_IOLH_IDX_3V3),
 
+	/* XSPI I/O voltage domains, must precede the POC domains it overrides */
+	RZG2L_PINCTRL_PS_DESC(1800, 1, PIN_CFG_IO_VMC_XSPI, RZG2L_IOLH_IDX_1V8),
+	RZG2L_PINCTRL_PS_DESC(2500, 2, PIN_CFG_IO_VMC_XSPI, RZG2L_IOLH_IDX_2V5),
+	RZG2L_PINCTRL_PS_DESC(3300, 0, PIN_CFG_IO_VMC_XSPI, RZG2L_IOLH_IDX_3V3),
+
 	/* AWO I/O voltage domains */
 	RZG2L_PINCTRL_PS_DESC(1800, 1, PIN_CFG_PVDD1833_OTH_AWO_POC,
 			      RZG2L_IOLH_IDX_1V8),
@@ -1194,6 +1204,10 @@ static int rzg2l_caps_to_pwr_reg(const struct rzg2l_register_offsets *regs,
 		*offset = regs->qspi;
 		return 0;
 	}
+	if (caps & PIN_CFG_IO_VMC_XSPI) {
+		*offset = regs->xspi_poc;
+		return 0;
+	}
 	if (caps & PIN_CFG_OTHER_POC_MASK) {
 		*offset = regs->other_poc;
 		if (caps & PIN_CFG_PVDD1833_OTH_AWO_POC)
@@ -2445,8 +2459,10 @@ static const u64 r9a08g046_gpio_configs[] = {
 	0x0,
 	RZG2L_GPIO_PORT_PACK_VARIABLE(5, 0x33),				/* PJ */
 	RZG2L_GPIO_PORT_PACK(4, 0x34, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO)), /* PK */
-	RZG2L_GPIO_PORT_PACK(5, 0x35, RZG3L_MPXED_PIN_FUNCS(C)),	/* PL */
-	RZG2L_GPIO_PORT_PACK(8, 0x36, RZG3L_MPXED_PIN_FUNCS(C)),	/* PM */
+	RZG2L_GPIO_PORT_PACK(5, 0x35, RZG2L_MPXED_COMMON_PIN_FUNCS(C) |
+				      PIN_CFG_IO_VMC_XSPI),		/* PL */
+	RZG2L_GPIO_PORT_PACK(8, 0x36, RZG2L_MPXED_COMMON_PIN_FUNCS(C) |
+				      PIN_CFG_IO_VMC_XSPI),		/* PM */
 	0x0,
 	0x0,
 	0x0,
@@ -3806,6 +3822,8 @@ static int rzg2l_pinctrl_suspend_noirq(struct device *dev)
 		cache->other_poc = readb(pctrl->base + regs->other_poc);
 	if (regs->i3c_set)
 		cache->i3c_set = readb(pctrl->base + regs->i3c_set);
+	if (regs->xspi_poc)
+		cache->xspi_poc = readb(pctrl->base + regs->xspi_poc);
 
 	if (pctrl->syscon) {
 		int ret;
@@ -3850,6 +3868,8 @@ static int rzg2l_pinctrl_resume_noirq(struct device *dev)
 		writeb(cache->other_poc, pctrl->base + regs->other_poc);
 	if (regs->i3c_set)
 		writeb(cache->i3c_set, pctrl->base + regs->i3c_set);
+	if (regs->xspi_poc)
+		writeb(cache->xspi_poc, pctrl->base + regs->xspi_poc);
 
 	raw_spin_lock_irqsave(&pctrl->lock, flags);
 	rzg2l_oen_write_with_pwpr(pctrl, cache->oen);
@@ -3930,6 +3950,7 @@ static const struct rzg2l_hwcfg rzg3l_hwcfg = {
 		.i3c_set = 0x301c,
 		.oen = 0x3018,
 		.other_poc = 0x3028,
+		.xspi_poc = 0x300c,
 	},
 	.masks = {
 		.i3c_set_poc = BIT(2),

-- 
2.43.0

