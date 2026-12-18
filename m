Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583340;
	b=vdzt6ZtZ7gLdcvDGSOsRrHVsE2XzJah8lz8G4krOEk9dgNuyBnK1tSXve/f+Yfu1PynR
	 UfdnoMFeX4GouPeLdSNrhtIKkRuJI2emEUS5fP7OG3234oIYfF8iDlKs9ddY8pGPbRZ2Q
	 hQ7lPLBi1oupF8qGO8firSEhSYR8HNztpOdfcySUYLIto1nOfS+40qRjjSlOTDHIVQi0M
	 b5wRIiAEOUUxarg56iTqYpqQqXfrQxLUPishJKeSmOW5yj7OQZ8/ykkmY0y8nTZ5p72X0
	 mcYmuDhrt5DyWQG1RKHOEw4sYZ4vnik2H2MsSdQ1Iu9BiveCb+zJZCAk/Wts+9GQ8NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
	b=PMXIZFqhFXAgGdpMGxNIWTM9clff70kHlp7Z5GoNWbjmOvWHAq9YetyR68+mEvBOg9ZH
	 vGlw+BUnXhu7r/2ek9/VCqDs2IaUnViLyiCc/M4cyvqplkFu6whkkapJ3wvr1N52zMQK8
	 nf6LrvxN+JShhfkqHS8c17NgcZG7Uvr8OxcVH9DtIRZVyWKwbK9R2JbxQ1YZv5yYLvA4B
	 2eN7zpPZeq/0zOSmKdel4h30imLAWQIgcAdznhxuqPCRDAhzJxsQ3XxczfMAokMhgy5in
	 tSM+IcyYwiq+ABeT8wLehYCncGFTRoQ20CQMM/iZjqfTj/FVbL0MH9yjNHxp2aXoLYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=IaMVtbzQ;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6212606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6212606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=IaMVtbzQ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so507579a12.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 00:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797583339; x=1798188139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
        b=IaMVtbzQrwP4Q3tvWld3eXfimuoe6PDeIjCXDLmIX2+Tk/LVIK6jdfcZPfxhzzeCE9
         1VhDnLa+xQl14IJ/XVxd+MlBNK7zG1m24uJk6SIShQSywvVubDFpg7L7j4PQj/bfgkrz
         6KujO0PUn4kfDzO37hulDzifaC9Cwp+zrbG5e6/hueRXx1fZR78SRCdgSU8noKwSPEeq
         NtrceYUfg1XvZvOFyM7AGkySd3vzw6eObswlsv0KEeSsN8yuGyZLFISgG4G/RRk93eNU
         vLs9kfuDIamzZKDtHv+tEGA8sehj8HbNDa2jmgiEEs1ousih3//WBoOyUpWIGzMeXwJU
         9/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583339; x=1798188139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
        b=A3aXzSNyh6NkKjgADBrEeNIGRTQH6qvtWA0Gx0zQRiGYBaLCoM6zBr5NuQVAyZAEWc
         ssSF7DyYrO9vkA8laR32cADo5iO7HkgQnlC6HU9O+c3dQzE6eWE99p/iVSnrYxqgFLK3
         aCzmA5v95nURrffNuo+zlwtKDfsS1GTsR5pcMXs59zN/Q4Y26/1dMWtAnjVkBCuwQM5r
         qfoOTEAXuVkTO94hRxqNweEhOVZdwFUMKbZvxFlYz6jSrQIzcCvLEgvnTd2Bz2Y+1F3+
         xy+UbNv44QhHKgsbzOSRnzVfDlSR9f4NoVdFgmuz5byEtyKnFwkZg/pvsLy4HNOpGXXw
         CmBQ==
X-Forwarded-Encrypted: i=1; AL+hErH+yPk9LaL8xotxg7Ux5lUjxdtVnVt/Bmp1ryElyonXIABMxuuUGcgZMUA3lywYNDKf7GG9IVy+zKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHerHmOk4zhN0XRuz9+4/2CDaY28+/L7rAAg4CEjGnKShabjqKb
	FDWTPHrx7luCjMNwvXt1A+PuG3quX6YI3hFhAiuqeAPAzOqTor0RENjcJJdZI5sLbxQ=
X-Gm-Gg: AZFdTZeSq4rt3VG6aQfG6cKu/AxO63fm/L8YNBeLuvq59PwUo8I3KdRJ1XHb0rNMYCo
	uRz8r5e4r7nsi2wtGY9OkTlzzFTWUmQFJpcxTQzqlpAPbVRZth33kQm933dP5mEDzDGqZXEhAlm
	SDaPgBzx9y0pFHQLKWX60tSlpAtT2pJLs9l3sNuZO1hR7Aom7KNqEvQikM/q3wMwbep4kYmzPMO
	ByPIQP7ynG/nQx0jMxOgnzsluy+PQ48zl+ygpPCoMsU51RsInBYQX+9r//d6Ui1mJbiztQExhx9
	FwS5h4z9r4kMqn28Ut8yTzpZtXM2EkSlWjSrarq5+er+Mg4eo80XydhEFj6rPdwBYQECtkUTPQQ
	kPBsRL64yzVA26U9kewOxZx6A7nbRNyUoWJF20FTfHlIo4qcSxZtu5zRJyeI8DFEyxglTclmvZq
	Hef+tUgLy5iK9b1XYUmgn3syITqoDQKXrxAPk+547Ld0k5udyGtRr9OGETFccc103BhITAb8xIp
	p16+goplnGef/ve224xOT6nrbu7EEEgAqaioVbM126BvoR9XzuVYw1Zb/4rb/Zpt3cR9mUQ3cT6
	9mEEoqT/KYYGmqDWMWaqbDWV+sQD2ZitNKyYAv4RcasAKxZtVgNIlrbyWPazoVZ2796DUu29SPr
	HnJ17jaTRVuLYbWya3PLv9XZp89ylgeTdLpCS
X-Received: by 2002:a17:90a:616:b0:3b9:7106:285c with SMTP id 98e67ed59e1d1-3b971062986mr2751635a91.39.1797583338955;
        Fri, 18 Dec 2026 00:42:18 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm20416895a91.13.2026.12.18.00.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:42:18 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: aspeed: Add dummy read after reset deassert
Date: Fri, 18 Dec 2026 08:42:15 +0000
Message-ID: <20261218084215.3874832-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

aspeed_clk_enable(), aspeed_reset_deassert(), aspeed_g6_clk_enable(),
and aspeed_g6_reset_deassert() clear SCU reset bits via a posted APB
regmap write without reading back the SCU register. Immediate
peripheral AHB MMIO writes issued right after clk_prepare_enable() or
reset_control_deassert() can race with the in-flight posted SCU write
and be dropped while the IP block is still exiting reset.

Add a dummy regmap_read() of the readable reset control register after
each reset-clear write in clk-aspeed.c and clk-ast2600.c to ensure the
SCU reset deassertion completes before returning.

Fixes: 15ed8ce5f84e ("clk: aspeed: Register gated clocks")
Fixes: f79898398238 ("clk: aspeed: Add reset controller")
Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/clk/aspeed/clk-aspeed.c  | 11 ++++++++++-
 drivers/clk/aspeed/clk-ast2600.c | 11 ++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8c..b3c658e74b578 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -234,11 +234,15 @@ static int aspeed_clk_enable(struct clk_hw *hw)
 	regmap_update_bits(gate->map, ASPEED_CLK_STOP_CTRL, clk, enval);
 
 	if (gate->reset_idx >= 0) {
+		u32 val;
+
 		/* A delay of 10ms is specified by the ASPEED docs */
 		mdelay(10);
 
 		/* Take IP out of reset */
 		regmap_update_bits(gate->map, ASPEED_RESET_CTRL, rst, 0);
+		/* Dummy read to ensure the reset clear transfer completes */
+		regmap_read(gate->map, ASPEED_RESET_CTRL, &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -294,13 +298,18 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	u32 reg = ASPEED_RESET_CTRL;
 	u32 bit = aspeed_resets[id];
+	u32 val;
+	int ret;
 
 	if (bit >= ASPEED_RESET2_OFFSET) {
 		bit -= ASPEED_RESET2_OFFSET;
 		reg = ASPEED_RESET_CTRL2;
 	}
 
-	return regmap_update_bits(ar->map, reg, BIT(bit), 0);
+	ret = regmap_update_bits(ar->map, reg, BIT(bit), 0);
+	/* Dummy read to ensure the reset clear transfer completes */
+	regmap_read(ar->map, reg, &val);
+	return ret;
 }
 
 static int aspeed_reset_assert(struct reset_controller_dev *rcdev,
diff --git a/drivers/clk/aspeed/clk-ast2600.c b/drivers/clk/aspeed/clk-ast2600.c
index 5ae7b775812f5..4b7abb4237a3c 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -342,10 +342,14 @@ static int aspeed_g6_clk_enable(struct clk_hw *hw)
 	}
 
 	if (gate->reset_idx >= 0) {
+		u32 val;
+
 		/* A delay of 10ms is specified by the ASPEED docs */
 		mdelay(10);
 		/* Take IP out of reset */
 		regmap_write(gate->map, get_reset_reg(gate) + 0x4, rst);
+		/* Dummy read to ensure the reset clear transfer completes */
+		regmap_read(gate->map, get_reset_reg(gate), &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -383,9 +387,14 @@ static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	u32 rst = get_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
+	u32 val;
+	int ret;
 
 	/* Use set to clear register */
-	return regmap_write(ar->map, reg + 0x04, rst);
+	ret = regmap_write(ar->map, reg + 0x04, rst);
+	/* Dummy read to ensure the reset clear transfer completes */
+	regmap_read(ar->map, reg, &val);
+	return ret;
 }
 
 static int aspeed_g6_reset_assert(struct reset_controller_dev *rcdev,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

