Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790008;
	b=v3dxif0cZzWURz4M00UdE9F8Xavkz7P6mcKu5Vw7yR5doRS2O9U0rXq7EST3SLP+LWbP
	 /1t2VWRh1eczgjyN66B6tukiRzAwTAWGViX0Uixm8AARk1MUR97jHcSVWnfshBh0BkuEo
	 1WBOES+d+LaprydwAlIKsarfEJjCjWQn34BP9t/ITLXWESzOpYg+mvy9Cn/2g4TaCZjpJ
	 glwjP9NWL5fjjeQXWL8JWPTevI6lguAaYtBpEliKGzBDg9Zv0Qvw363PDGRPueBj0d2Vw
	 f2oBRsYb4rfMYe0M8AJ48u6YiyCzSoHg5aXyTLUFiL0/uknc6yhPuyIc8jReTufAOQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RoiZbmkNYJpdia1IaHtqjJ+vBgH9JUXf1s4GZtlFK48=;
	b=oQcKuX1zjZsEsrpKxaQ4yFlgCN5WDMGme9PtQS2j0SeHJVV1b9/f1Hq5bkfyyy5OqPWt
	 mXLGjMg8bdCcXFzY3P24gYfblsKmUo+CnoC6i/ieQjPhXGuoKCTAkHtxSOm5OOkR6SCYb
	 n7ak5hV7VI4Fc01n52Az8qWNnScWzMeQX3OOS5JmGtepAxokv6hVf3CAYvy34LNWRbQi5
	 WctTDq2V70+BpVKekqTW0O7O66dqv0SvAM5pStqL1Cfqpnu1Dz/LdhJn8eaxKGEJYZMBk
	 MqWwoTiVaNMdERylWfQ+vLU9vGUghcJ7UWykMF33MOI+gXuLMb80czuINYH+Mz119mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CI+oiC3U;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B7D606A69F
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 18:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B7D606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CI+oiC3U
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso239850f8f.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 10:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790006; x=1798394806; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RoiZbmkNYJpdia1IaHtqjJ+vBgH9JUXf1s4GZtlFK48=;
        b=CI+oiC3UEzB1ZsJ+X+AlyyDPmxUHwTb4+9nqosBnvJOzXUWB1s6Ar5xGPMgR37C7mW
         KrlIX/vEHmGpDyw/wYJXNC2Fz872ibcaAi8SjeWrjGDgBbNyJmQQGzka2V2vLG2ZpElC
         MT+01B3CHTAW3VLUwanRJ9MyzgTkexk3FNAhTmoKMdp9c0xewEZA1lkcDJp6RM8mQ1yD
         KFLGukd9DtmiCFf67j0a/R4qSK+Hw5Bafd4UGGsWK//dKJS1euxtmRbP1YDBbHvYNhcG
         ea1TA9g3oS6dYMpAHWmANPdjCiHHy2KwwNhg/VOvprnBnxFE+iKTU1vQu/G2MqyLNkRO
         lR8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790006; x=1798394806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RoiZbmkNYJpdia1IaHtqjJ+vBgH9JUXf1s4GZtlFK48=;
        b=lJnZJgOwIAJKnhsB/DZeF56EHstHa/O6O38MHhVzvrpSGviQK9Tgi8BLb420cDYNss
         IzWsBv8TOQzTrkOSAmgJKzdk9LQI7pY26TYuPV//zyGMhfovUkccsElmbq+PQVdfP54t
         nZfEcG2iPXMYzW+h23/+7PGdmSd+b7IT0nsR/C8hpk24UyoUiTqoMYIBUksHtPGVRm7X
         nWVJVjDHJJAVvHqiT34cz+1F3I+OgycAlIMDkRgA6RJFFpyHRYncT4LpNsAGrmTRGfDd
         +uKnqtFx0ssv4lXxbF6+2GfwJQrMwIhjABsiuKUOZ4GSVkqwbsSb4/aGZLoE0fIkg9XL
         pkcg==
X-Forwarded-Encrypted: i=1; AL+hErHhG5lF9KUCzeiarUr6c80gsTJUYBZcofrnDzyGpS2Pgg0ckMFuz9qX6DVJzvVTf/4LtLI1UjZYaUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/B1NOgyWzR/wTnRveQL5wBFvoa+4rkvWwMP8E8Lg6Z+vs9u03
	9dDQmT6dbHcBI3G4Mh9g+nt8DItJ7DKcacNIWWUD/pDAor90rpQi60LN
X-Gm-Gg: AZFdTZc5nGIsxTcsRyAyWLU40FTeofFiFz76IZ7k+DgIxTsQUt6xnWEQneAwgZvPRSd
	NgeJOepCHbIZJTv2cL0D9BiWHRNzyKAmbHqEZGKHO1qQLDhY3jwI88l0Hf0f9tAtkdM2oayT37q
	KI4II8zI4fXwQ5lHtQMBA0KGG/ZExSBTpHqhM0rHtjv65N6LBjcPZN/FBBd/hNYHMXWPCo27Ct6
	lm8BS4CR+FJp3HTHnqR52Q5XITXV9tezM+O1xpeTRs+z9c7R3HPTmixNw0N+23/ikyN4DWgFXJN
	HFD/up2JxzCvtDntTkiw2NKPdM48RoLso9cwUy+bmkpIOMn0s/fPWKFAB70FSwHAO6h8EblB+72
	KRX5apBwTDCh78xF1QR7lFqHBV0adJebo16C6oibOxp5FFOY6J7yTRgyVdT4QsEMfi7aLAjf3Hp
	fSdfBUkrqbaag1exfzYzwgXg+rJpZNE7XayxxK2PoUA646Ww/7p1bb4d9y1Q9zYKwDjM2k/xawl
	7Ulv3mKa4GMN3I9LW+tUtxEUbfBrqyTRMHzLSBSuWPthOsCtbUTS7qIM4rLLOFbAKUjPh3l8qbU
	OrExO6nHrySHZuvUh13pZPQDOOn8iHo3bKrP6XR9V1b8xlzT4oxqjntYwkTuJqMAO+bYD96kZYq
	Hct2BtKX+BVs=
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr85471395e9.0.1797790006259;
        Sun, 20 Dec 2026 10:06:46 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:45 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:39 +0000
Subject: [PATCH v3 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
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
Message-Id: <20261220-t2n_bringup-v3-5-0c49efc7d5f2@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=4634;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=zTy8Kak/BBtNAX2wMPoBw4CbjnF4kLhI3oKzd5wz88g=;
 b=D0QZqdKqg9+z0nOtK741JdvhU1xhD0jwyEi8nGNoB0VOOyJ/Fo1GRJVw6OEGVY2u8gG+IWO2J
 jDvdtInumozBdQa4OZPKh2ZCHWF8quw4jMALG3RGqYoWIeqmiMOtL2B
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

On RZ/T2H, MRCTLI is located in the second register bank, like some of
the MSTPCR registers. The reset code always accesses the reset
registers through the first bank, so asserting, deasserting or reading
the status of resets controlled by MRCTLI touches the wrong address.

Add a helper that selects the register bank from the block encoding
used by RZT2H_MSTPCR(), and use it for both the module stop and the
reset registers. Encode the register block in the mrcr_for_rzt2h[]
entries, and add a dedicated status callback for the MRCR reset ops.

Fixes: 3b37979dcbef ("clk: renesas: cpg-mssr: Add module reset support for RZ/T2H")
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- Reject reset indices that map to a zero register offset in
  cpg_mssr_reset_xlate() as the mrcr_for_rzt2h[] array has
  zero entries for reserved reset groups.
v2
- New patch
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 61 ++++++++++++++++++++++------------
 1 file changed, 40 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 847e2b586f57..359d215b3bfd 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] = {
 };
 
 static const u16 mrcr_for_rzt2h[] = {
-	0x240,	/* MRCTLA */
-	0x244,	/* Reserved */
-	0x248,	/* Reserved */
-	0x24C,	/* Reserved */
-	0x250,	/* MRCTLE */
-	0x254,	/* Reserved */
-	0x258,	/* Reserved */
-	0x25C,	/* Reserved */
-	0x260,	/* MRCTLI */
-	0x264,	/* Reserved */
-	0x268,	/* Reserved */
-	0x26C,	/* Reserved */
-	0x270,	/* MRCTLM */
+	RZT2H_MSTPCR(0, 0x240),	/* MRCTLA */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(0, 0x250),	/* MRCTLE */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(1, 0x260),	/* MRCTLI */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(0, 0x270),	/* MRCTLM */
 };
 
 /*
@@ -236,20 +236,22 @@ struct mstp_clock {
 
 #define to_mstp_clock(_hw) container_of(_hw, struct mstp_clock, hw)
 
-static u32 cpg_rzt2h_mstp_read(struct cpg_mssr_priv *priv, u16 offset)
+static void __iomem *cpg_rzt2h_reg_addr(struct cpg_mssr_priv *priv, u16 offset)
 {
 	void __iomem *base =
 		RZT2H_MSTPCR_BLOCK(offset) ? priv->pub.base1 : priv->pub.base0;
 
-	return readl(base + RZT2H_MSTPCR_OFFSET(offset));
+	return base + RZT2H_MSTPCR_OFFSET(offset);
 }
 
-static void cpg_rzt2h_mstp_write(struct cpg_mssr_priv *priv, u16 offset, u32 value)
+static u32 cpg_rzt2h_mstp_read(struct cpg_mssr_priv *priv, u16 offset)
 {
-	void __iomem *base =
-		RZT2H_MSTPCR_BLOCK(offset) ? priv->pub.base1 : priv->pub.base0;
+	return readl(cpg_rzt2h_reg_addr(priv, offset));
+}
 
-	writel(value, base + RZT2H_MSTPCR_OFFSET(offset));
+static void cpg_rzt2h_mstp_write(struct cpg_mssr_priv *priv, u16 offset, u32 value)
+{
+	writel(value, cpg_rzt2h_reg_addr(priv, offset));
 }
 
 static void cpg_rzt2h_mstp_delay(u32 idx, bool bit_valid)
@@ -779,6 +781,17 @@ static int cpg_mssr_status(struct reset_controller_dev *rcdev,
 	return !!(readl(priv->pub.base0 + priv->reset_regs[reg]) & bitmask);
 }
 
+static int cpg_mrcr_status(struct reset_controller_dev *rcdev,
+			   unsigned long id)
+{
+	struct cpg_mssr_priv *priv = rcdev_to_priv(rcdev);
+	unsigned int reg = id / 32;
+	unsigned int bit = id % 32;
+	u32 bitmask = BIT(bit);
+
+	return !!(readl(cpg_rzt2h_reg_addr(priv, priv->reset_regs[reg])) & bitmask);
+}
+
 static int cpg_mrcr_set_reset_state(struct reset_controller_dev *rcdev,
 				    unsigned long id, bool set)
 {
@@ -795,7 +808,7 @@ static int cpg_mrcr_set_reset_state(struct reset_controller_dev *rcdev,
 
 	spin_lock_irqsave(&priv->pub.rmw_lock, flags);
 
-	reg_addr = priv->pub.base0 + priv->reset_regs[reg];
+	reg_addr = cpg_rzt2h_reg_addr(priv, priv->reset_regs[reg]);
 	/* Read current value and modify */
 	val = readl(reg_addr);
 	if (set)
@@ -856,7 +869,7 @@ static const struct reset_control_ops cpg_mrcr_reset_ops = {
 	.reset = cpg_mrcr_reset,
 	.assert = cpg_mrcr_assert,
 	.deassert = cpg_mrcr_deassert,
-	.status = cpg_mssr_status,
+	.status = cpg_mrcr_status,
 };
 
 static int cpg_mssr_reset_xlate(struct reset_controller_dev *rcdev,
@@ -871,6 +884,12 @@ static int cpg_mssr_reset_xlate(struct reset_controller_dev *rcdev,
 		return -EINVAL;
 	}
 
+	/* Zero entries are reserved groups, which would alias SCKCR at offset 0 */
+	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H && !priv->reset_regs[idx / 32]) {
+		dev_err(priv->dev, "Reserved reset index %u\n", unpacked);
+		return -EINVAL;
+	}
+
 	return idx;
 }
 

-- 
2.43.0

