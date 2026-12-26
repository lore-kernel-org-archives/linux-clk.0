Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274806;
	b=exNF2UIqhtJwAcvIo6F0p9zIQxzuyeyIYzPLcxNM2gcqmBf4d7S4AcPuw5HczJQXhbht
	 uOFRyipk7QMkmghN3jFoJo5qoPA3i1ZKUrOcqDknYzuU8J5/TwrLRzoOaHn67i0fQFloI
	 4zDPXF/StzTPJwsWxwI8/WCkezgRLqlrLqCdKiAAxmdGNLD9MPAVCtKD9T1Pp2vlEpfWp
	 W7iuYVpiC93oT1o5+shdlUhrjHVDum2+PM/6RlmjAHdHByqauHrZYZWtXCbPb6G3ud/tc
	 IYwOUyIbaHLNqB/Sd0vzbplEUqbwuiluuSTSxQm2/EosBGWd9OVSugoRCCAz/tRVVjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
	b=1jTCb+3pgLqxAvIY5DRRZWGimrwIuF/PUisIbjQuKYlreEf4frVGQVwWpugX7Sn7rlt2
	 Bx/kpBmPnsvI8Eirsi68I/u3DwbZWWb+/hV2cSUxw8JfvWtNeIge3oPxudOqDY+sWlDSC
	 1bPugT1sDxCGJtAEa/ZNLtXIa8S4xRTc2L02TdLonLsV+WRwgXYOCsFaDu9qBBVclEI0m
	 c0efl06rqjHtucvtSEi33xw0oC0dd4XHkiDmy2oGUs8T+kj16clO+/0h0C0e3I9+JHZip
	 45+MpgHzUb0F0+VzE6dvZmT54xJvz5xMgJye4qfZv1euhH8yXXEoV6cxKJ/PBvRiFbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wt9tEL30;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508B4606A329
	for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 08:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508B4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wt9tEL30
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2431580f8f.0
        for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 00:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274805; x=1798879605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=wt9tEL30Gdyk1M6qb/USUSmwSZPopjeYwjVR9bCeY4ouv5WqF7o06MRYNSjA4Cg8Au
         ZoA1Xf4tWkTY5df6kD+TxCt+ZSZMx2mbYKp1+mEKyeHarNyIZtj8EzXrkI8gCRO7RNPA
         ShDTS2v1KytrFcsvoE8+dzTN23mv0KY4w7uPB63O/uY9R34E5ai+1HwA3PK0Vj6/gOTF
         MTqYMhZ1aU0OE49hnylfWy8sNlerWjN06Dv0zCdohkBq3weXZ41S3Zo2d/EL7GBK+sae
         /s3xHUIYVdHWPft1AcB1xNC3QmSNHSQ9dvw8GtwqXqDMfcpmPsFRMv0/sjNMsJzUzzho
         +8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274805; x=1798879605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=wVraM4vtZm+MqKMWNJViGPCFukQmjIOApr44qAVxmHvfcxS2ohkVuxbSJgyOue4ZFx
         h5TLDVabmPxqyTOa6qX7qtup/LHIPGDWABhaUvV2FdfZBEcxbLM85ZcgGVOm7JHGqa2v
         Gs79oVXJJ36RNCZutZQQQKBUjDMFI76uZ3j7saMYDxFYaeNNCK0iaoOFZhzHSmeXhw9l
         nJV4LG0z+vgnuITvWa6ad2jngonJaXg3cmE6NsorZ4rZnmrYK084NONUyc/6TmJyE4fJ
         7fEI7ffiyxre/QvedZcPtpeGpFAYCyW9AxhEMIgeFwRA95RwWeuub8WVWrYpaVQNpI49
         I6vg==
X-Forwarded-Encrypted: i=1; AL+hErGIJabyE7X71DGgxW6MLCn1wlTJpO4YzZjrbuuQ5jvHriwSjNW9O/3KJYNMSgnzrxTAJlwqcLDykL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGF14s0hwEEXU/z0JBvsft3g111qoZU9MOw7Jh6ONk9z41lsoi
	67epA6+9lfFe2WKyo7NbahzZsfpcsrvBzbFDhO+9rQWY+eZ4mhFXderz
X-Gm-Gg: AZFdTZc2/2TYwn8UKrsdp7Dh7Sz5B0mslPCNTGL8WAFc5Ll1Bqy9QI4oLfLtjEVKIil
	xUUt2cetWRf9JZd1sTv9wU+KyF6BuVKndSlucGY2xNVG0P87f3ceck+qUIxp1n0YtZyfHCsuLiB
	42LXDGa7gjHFJ4MuzYAc7a5N1a4WX2+y1cFzuSz9qybn9mOeqXbjJbLRbEC5ZTvfsc7FFXn3GnM
	Q+l4FQBHYJm4XQMZsmAEcTSE3yHh15jUl1GUzcxUpIx5ZvMTKK4SwBxdzVFi32zLrXHyNsxWwHA
	EwAxGAlt9uM6L/wxtj3F3RPvCypO99vqEz/NfBEElG6VIB3zi1EJSZPv+6CxCtef7luKeBsoxIv
	0IR8F8rSZPXTY18m5El0c0v6nsIbQZ6wSVVjV3IrKPJRqdWUj6OaiPmf0luCxxXutw9zBopfIw8
	Y7E71V6Qx47cANAvTT7NSt4WCkdVA3G7QIXy2T9gOFO7la979U+i1vD0y/00oFPRUMJ8WhGzUlM
	cG2YB5U4eUalQS0vAPPsO/HPeWljprdMKDKS9fy0ML5+G/oAMFquT4A0A1WW6vw1O+AH58L+0oU
	OCc139n3Jw8xdtHlSizh63XrMLZRHgR8xKwDa6ya+SxkKyKE8xMkQJZMUkKJo4CMzXNN0myxm9p
	+zzWN40xLk283In+9Hw==
X-Received: by 2002:a05:6000:288f:b0:4f1:3e1b:1d67 with SMTP id ffacd0b85a97d-4f13e1b1ed5mr19333189f8f.21.1798274804679;
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 26 Dec 2026 09:46:38 +0100
Message-ID: <20261226084639.784618-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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

The cpux clock of the T113 Cortex-A7 cores runs from PLL_CPUX, but
nothing moves it off the PLL while the PLL changes rate. Only the
RISC-V clock of the D1 has a mux notifier.

The T113 user manual (3.3.4.1, "Configuring the Frequency of
PLL_CPUX") gives these steps to change PLL_CPUX:
1. Switch the CPU clock to PLL_PERI(1X).
2. Change N and P.
3. Write the Lock Enable bit (29) to 0, then to 1.
4. Wait for the Lock bit (28).
5. Switch the CPU clock back to PLL_CPUX.

Add the same notifiers as most other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

The D1 and D1s already change PLL_CPUX today: their CPU OPP table
drives the RISC-V clock, a child of this PLL. The driver waits for the
Lock bit there, but skips step 3. The PLL notifier adds it.

The T113 has no CPU OPP table yet. It needs both notifiers before one
is added.

Fixes: 35b97bb94111 ("clk: sunxi-ng: Add support for the D1 SoC clocks")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
index e83d4fd40240f..a69eaaba6c3b2 100644
--- a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
+++ b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
@@ -1342,6 +1342,19 @@ static struct ccu_mux_nb sun20i_d1_riscv_nb = {
 	.bypass_index   = 4, /* index of pll-periph0 */
 };
 
+static struct ccu_mux_nb sun20i_d1_cpux_nb = {
+	.common		= &cpux_clk.common,
+	.cm		= &cpux_clk.mux,
+	.delay_us	= 1, /* manual doesn't really say */
+	.bypass_index	= 4, /* PLL_PERI(1X), as recommended by manual */
+};
+
+static struct ccu_pll_nb sun20i_d1_pll_cpux_nb = {
+	.common		= &pll_cpux_clk.common,
+	.enable		= BIT(29), /* LOCK_ENABLE */
+	.lock		= BIT(28),
+};
+
 static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 {
 	void __iomem *reg;
@@ -1389,7 +1402,15 @@ static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/* Reparent CPU during PLL CPUX rate changes */
+	/*
+	 * Re-lock PLL CPUX after any rate changes. Must be registered before
+	 * the mux notifiers, so the CPUs go back to a locked PLL.
+	 */
+	ccu_pll_notifier_register(&sun20i_d1_pll_cpux_nb);
+
+	/* Reparent the CPUs during PLL CPUX rate changes */
+	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
+				  &sun20i_d1_cpux_nb);
 	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
 				  &sun20i_d1_riscv_nb);
 
-- 
2.53.0

