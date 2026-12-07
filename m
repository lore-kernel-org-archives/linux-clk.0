Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668323;
	b=AANy9n2m6IBz8vBrMSVNWJ9aQCJ278q++spHuI6L8lHkADMIIWmOnhysr8QcHBjDAtt8
	 8K37lwOZ3IMnzBFzrjjLuvqv/33j2UcJ+AtbiuiFJ0Mml5+bEPsZuV9Vr5i6Ym/G8T7Js
	 kmPhAZHjK8WKZgxrD+kNmwvXii1aLj+Jd3gtuQLPUFWmMbkiSBNzze4Z/7/9O4H0+Kx67
	 9oo2G/iNw5PFLD4eJS/PbITee37VctH9Z/yEXqN7sZlH9gytqAOR3eUPbt4VCA6q6xmsR
	 vycbQ25p7mGL3FadJSmrLHRJyWZB1pCqPuKyI4ABQwzdVxWfj2Z1/Nq7fp8GW7LfHmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
	b=GKtjaShyyS+9rnEt57Lz5TV8M0m00dC5Pdr9LKHU3KuPL2kYN68yqgsQkrRKlZ0b50v4
	 btI3lP95BDTNWWntJgwdUj1b/fOIRHe45qTPQ9APBFye58mcplKVFnKqQo/QtlTNGR0za
	 QnTw1DaluMtqaOX5klMelr1hHg8WwJCmADONqwFnV2pXykyxcZPjRz/9z0rpDixruYm5T
	 Ykylgu6WrA22UR/zxl1MeruLyfHsyuN2giSZBWNH1DD+fQ2x1X1qJd8NqA7ZctOHbi7Sf
	 CRvVPbMz+LxV4TRNoBxh+SAOKd5iaL0Nk2ZvKSiA82q8Xe+l5aGBbmP8jtZfWCfv/Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfFTTpRX;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45443606A6BA
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45443606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfFTTpRX
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3784114f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668322; x=1797273122; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
        b=hfFTTpRXlRe4iUCYZEicVoMr04etfVrhfuK1Fa0jo5ykPQY301hVlUlygIX7qeX73H
         tJFlCAGIJEv4ZCOaHdC3GAq6K9uWtpGxNafm6O1OLZD+8zlywqeew0ZWMh0a2Vk3lKAX
         8TMPDBqOaRWWv6XuG6cChOFuEk5TeLIqH96qclPoDlaE22jQWR744Jj0unI43dm8ybyF
         6C3A7uMbZ6JfuBRkAu6SYdYtFB9L9hMmGbt+BOcTyqgaxIYa1gu9oWDl9adSxDsvDOX9
         tcG5cF20OLCpgpi+sNGDkpa5TETZNVneKhMGvc1romytRfnQslTFWT9LQB2J9wPrSMIq
         78kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668322; x=1797273122;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
        b=yJyJjdMKWmGGavuodsFYB1uWTsnXDSI+TXad1bEyqwFwuZAajdn8s0kD/cpU1q02Pf
         LaXHelppqdcoigo8KFE3UgRK4gEo7ArFdtfe67p4MpCGgy3lLgkCkL9gHqYXgv+7CycT
         VgDvisMX2rg+GQ80wHMcyixWL3jzeGP7BiNLPXL1cPBpvZnlFAmnl0LLHZ+Vu+/dl/pM
         VHHxg2My6lcjDTonG+qHGC/DJcthY/EIikIClNHLzo+1yU3YRKAuDuWQv1p5dc50o33U
         gucv6xR5kImQTI3lS6PYQ6TuDmgsLkYGupKTsmyOwCI53z2+bGyavWHwsVTCMTT66D/t
         MKcQ==
X-Forwarded-Encrypted: i=1; AL+hErHJE9VsMMHU+YIh54E2MKesceXRVCgFXGZ9gTJfFOSddtcJv/bjCClx90TOZEFSlv5TmUE1zbCh0V8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIYUmwF+cFbHxZ7d4mm195WaJWilTYtraZ1+H9xm1qGrZBXMe3
	yswUekge129VA/HcCvJKuze14/9NVQ8htuSiYIFNl/dEEYaGN1OSgVZB
X-Gm-Gg: AZFdTZdeuryLq+nsym0LpMCtvnTq5n6ou0HCVEzhtmUGTD1cPa1Ih8lTWrP8MYjfKqU
	a45cv6vhubyghGCqu3qgi6vLL05yZK1LGY5BcrhcyeGhVYYabPZuO7AKmArk0ViJagr1V0+g4wM
	QiTS1U5sKXI3pTIHlTQ90pJzVGE/2XwXfTV+hwmS49xAYZ17vybmTDOrl8BdN9ZSmxxkdkLJ64m
	c0eyS0k4HtLZVyX9oOEOMjBpWcRCoyjArf8APhoFViFwALP5MYPG1aQsLdiXEe2Dv7OTgeEKJw9
	UwmG0PXFOReyC6W//gERF9Q9V5oVquxSyQet+052GEJz+XPmqZuPJeWW4N1Du8/OtBWVJoXHHMh
	ANJD0LqfPTwh2A3uIut3kNzGrfHl+0CIo/0y3REVKiDBPCZuAfynKXp4d3K9cU/kGHguuBTTKGs
	nGayBGpO9jkVFK8vi9T1TtuN3b50EG7PucrDx9LMsfDN30B7mTDsTiFbMKuOlXSyKvw9r5J4YaT
	U527HPLu03mL1WCKEf/M3x7puKHYU79zK9D9sQxNdPUZXgIqADNG7aPBU3eyUBaIKzFh/GQ1Iy/
	mOBCJaQ3GjWlE2njUbiRSOLMRv6PBsFE7ozyv/YY3w/nXJ4cxeO80S8K8stNB1XqjtvuZItupTc
	63mMtr6hzqA==
X-Received: by 2002:a05:6000:619:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4d1ec91ba67mr24185983f8f.50.1796668321635;
        Mon, 07 Dec 2026 10:32:01 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:01 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:59 +0000
Subject: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for
 RZ/T-family MSTP layout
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
Message-Id: <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3690;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=tysud7Lu7WQyogsS/ssCseb6yVpKVbGOH0XkQY0CTB0=;
 b=WaBny7KaAhMUTZfHUzIUJ8IEy7600N2oE2NNy7xLz86TZQWH4mx26t1oT9gVdAE+nZvNuaQiC
 Ubyorj/DEnJD9XcSrXUjBZea85Np5YQ30oDwWCk6rRqr8OjMNqWCYtM
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H register layout is checked in several places to select the
MSTPCR access method (cpg_rzt2h_mstp_read()/write() with the dummy-read
delay). RZ/T2N uses the same MSTPCR access scheme, so these checks need
to cover more than one layout.

Add cpg_is_rzt_layout() and use it instead of open-coding
"reg_layout == CLK_REG_LAYOUT_RZ_T2H". This is a preparatory change for
RZ/T2N support, with no functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 42236917a830..e8b6da7f35b8 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -268,6 +268,11 @@ static void cpg_rzt2h_mstp_delay(u32 idx, bool bit_valid)
 	}
 }
 
+static inline bool cpg_is_rzt_layout(enum clk_reg_layout layout)
+{
+	return layout == CLK_REG_LAYOUT_RZ_T2H;
+}
+
 static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 {
 	struct mstp_clock *clock = to_mstp_clock(hw);
@@ -296,7 +301,7 @@ static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 		readb(priv->pub.base0 + priv->control_regs[reg]);
 		barrier_data(priv->pub.base0 + priv->control_regs[reg]);
 
-	} else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	} else if (cpg_is_rzt_layout(priv->reg_layout)) {
 		value = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 
 		if (enable)
@@ -319,7 +324,7 @@ static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 	if (!enable || priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 		return 0;
 
-	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	if (cpg_is_rzt_layout(priv->reg_layout)) {
 		/*
 		 * For the RZ/T2H case, it is necessary to perform a read-back after
 		 * accessing the MSTPCRm register and to dummy-read any register of
@@ -359,7 +364,7 @@ static int cpg_mstp_clock_is_enabled(struct clk_hw *hw)
 
 	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 		value = readb(priv->pub.base0 + priv->control_regs[reg]);
-	else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H)
+	else if (cpg_is_rzt_layout(priv->reg_layout))
 		value = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 	else
 		value = readl(priv->pub.base0 + priv->status_regs[reg]);
@@ -1144,7 +1149,7 @@ static int cpg_mssr_resume_noirq(struct device *dev)
 
 		if (priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 			oldval = readb(priv->pub.base0 + priv->control_regs[reg]);
-		else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H)
+		else if (cpg_is_rzt_layout(priv->reg_layout))
 			oldval = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 		else
 			oldval = readl(priv->pub.base0 + priv->control_regs[reg]);
@@ -1159,7 +1164,7 @@ static int cpg_mssr_resume_noirq(struct device *dev)
 			readb(priv->pub.base0 + priv->control_regs[reg]);
 			barrier_data(priv->pub.base0 + priv->control_regs[reg]);
 			continue;
-		} else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+		} else if (cpg_is_rzt_layout(priv->reg_layout)) {
 			cpg_rzt2h_mstp_write(priv, priv->control_regs[reg], newval);
 			/* See cpg_mstp_clock_endisable() on why this is necessary. */
 			cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
@@ -1296,7 +1301,7 @@ static int __init cpg_mssr_common_init(struct device *dev,
 		error = -ENOMEM;
 		goto out_err;
 	}
-	if (info->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	if (cpg_is_rzt_layout(info->reg_layout)) {
 		priv->pub.base1 = of_iomap(np, 1);
 		if (!priv->pub.base1) {
 			error = -ENOMEM;

-- 
2.43.0

