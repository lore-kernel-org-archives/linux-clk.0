Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663724;
	b=EfFMVFQqWccHTk13scMjMbuSzH5p1+Zjd4rgfuVy0blBLXzBNMZxlh2jusldkcYGM+VJ
	 QsD9Ic7zskpZIy80ZuZemr5YJ//UFM6IVxlz6uazHX1pdqfnH2xtBbJhoFdA2gYZ6BU5I
	 EmskpMkhG7ZuJ/T8EY3HrD4iMjFXlbr7oys/dQoO1HJXoVRDfzDRdFZeGLkVPoK/vh/ys
	 9oVaumpKYvlN26gRVwi+hf5sR4Op9W7VujdSvL3euKoSOdKLGdubhITmW95ZQpG64kPxz
	 bvtQgZ4CCtmqwJqn6PDRCFp/Ew5He0eSJttb2PAFEn5+HDB/9Ytuc7eAIx5rECvihDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
	b=4tJXNbAPajTwwUg7+fpxbRSGsc4wQuMElF9akBrSd0oZZqvIe3R64UC5Fjxozku11TEv
	 G2mUKuo2vSizsEx7ZklsbQny1WIQVca+XCgncdJpTl4h98zmn20Ul1vMQHNmUhtq7tBuh
	 WUrBzYEZZpld/PVLXEcBHVfC2U1V7jZeaqceBlzQR7g9/ZfxeVAEWZJIqeRJ68nQvxj6b
	 OF/UCC8mahEOsgzRwjvdL5XbK51BTInFgBbFERUUfxnX2S4v4TB6P3dzLTCIxKfKUaxj2
	 AiaGFOJKE/unVqEwFJervWjGyiMZM6uPIEuMCeYd3iF7mWNNa84VQ8t1fBAPzO/TEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rgqfShmu;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4049660A6F4F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 07:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4049660A6F4F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rgqfShmu
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1559157a12.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663723; x=1798268523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
        b=rgqfShmuneY4fPkzI3By1CpJ7/GtNegObBpJsACX+niNXoJg9rdSgYPV2cw9SK3TIf
         l1kUBPoJ/iH/LOcuu3lfFB2XBhJ7FryhMxoDr25+uCHx2gn+70OG4aCpiOmRPxEMpy/B
         MwZ1rsTojQvIcR20oU9ZnSJhjSfeMVWQPMAKOg+wZ/T05VpnATLFPFXKNTahUmTLIs+L
         0wszcvt8UkR1pq2w7CQCxOH6dC0OVReKJ60wwCPUJGSsUad8JrnxMWsvgEOoG5jHlRjU
         syw01Cdnw0EslfrufPHatoUvBhyvs/5eC5wNrUj4gMfyUNg1jVlynMiCT99834B2GGkT
         GAJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663723; x=1798268523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
        b=nIYGUd1JCxr9Gj9HtInD37uY40BkPSnI3EhPyhvQm3mAKCQBp4f+tmxv5auxteuSOD
         y8s+wOV2Jwfu/FeU1BOzn6cxwiPZjFVTKH+WArHi7POXRN+AXNfU7ARJNbBRpYvS9fO+
         RzwRywJDEw1ynerMgYhBo4B/4vxPm7TdUoXayrYVIn0ru7PJYuv7rlgdz3uSahwx2rR0
         DePZE3ySCOcpLt1AGYNUyKfaFtLwKE3XaRRSD9BwojjAXxA6tnKOqZ8nCDvXGzmJcyVj
         M9kyfRfE0y8UaPynSzJ4T4P5VwRxNXVQ+Q7fHBfF6uiXQRoFaa9tlbfem1CI1UFkT144
         VhHQ==
X-Forwarded-Encrypted: i=1; AL+hErFHbhxUfEIYehPj1+G+iRcGSBHWQ2+oE9Dmc4zRT30sqUZ4qwBlmURCuwbiRaf1lGps25RsK8IuyPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY/B/iRVJ0ELc+cd+8qh6ULb8Iv08WSv9acRv940P7QLgYDJLI
	hde9fo+8fG+qwuLM8BY36SgrVOzckASZ7T0Ag3j/SSLGZrK2O4D4s5um82YnGlPTsYw=
X-Gm-Gg: AZFdTZdahZOJRS0b5PrZStPXKOg8WL0pPw7nzHjrH+hdEfKabGrAXCicBsqIXi4FU+W
	N1Bbos7eFUOtfuaHR73t7sji9LjLzd6tB6oVo5jgs4e+ISid2Ox6KIAQfH0KVtj8wCJRXf4kgeU
	DsSbdkNtdAvVjwHoDfRM3H8gjN8CA+65gpoEtQ2z+jP/ujhHyAsFcShw1wIWIaP032nqeHfrbCm
	cr2zzkaPQGjJMK/ACXIfrKw4WiUPmbCYIWoafx2PJ6D4s/ge0aisUHZzsSU62FQ9KyvhosaZzMf
	m19DpceSzEgcvUGqvE4MV9oYKlr28qY7rBGMbelIBVfH0QDHsKt/XWY9ZEWEuDeQKPVz7KYIwVM
	m7Wp4kZAi6IilAExQmkHasE6wrZaTB9tqP+Bz30E2KjpPEOf2L8HnckiKVji0Y5pjc/SU0URozO
	ZKfUE3/rGf4sDZ3My3xHzZUmqFO0OB9GLEnSOM2hq4cRG/PCqX93BxsaL/ZEiPStW6Kf4kRB5I/
	RImEgY0WSP1HjNkGh0SQLw77FevXyWCpw0RkrA4j9N2D2i9Or/5cGZcxKMJ2NWwQ0QkUd3lmiIp
	dG0KpY2ZvnaQLPp/3KgdxCG/7/TgAbVNOrmsWQSIQex+A9bIcPuqK1Nc19je8oNEUWOWX6mIWRv
	ofUmRRMZhxE1q8oO6rqxuBKvSivAmYcX3DF8=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr685463a91.3.1797663723572;
        Fri, 18 Dec 2026 23:02:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm1549924a91.6.2026.12.18.23.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Michael Turquette <mturquette@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: aspeed: Add dummy read after reset deassert and clock ungate
Date: Sat, 19 Dec 2026 07:02:02 +0000
Message-ID: <20261219070202.2229098-1-william@wkennington.com>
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
aspeed_g6_reset_deassert(), and ast2700_clk_enable() clear SCU reset or
clock-stop bits via a posted write without reading back the SCU
register. Immediate peripheral MMIO writes issued right after
clk_prepare_enable() or reset_control_deassert() can race with the
in-flight posted SCU write across peripheral slaves and be dropped while
the IP block is still gated or exiting reset.

Add a dummy read of the readable SCU control register after each
reset-clear or clock-ungate write in clk-aspeed.c, clk-ast2600.c, and
clk-ast2700.c to ensure the SCU transfer completes before returning.

Fixes: 15ed8ce5f84e ("clk: aspeed: Register gated clocks")
Fixes: f79898398238 ("clk: aspeed: Add reset controller")
Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Added clock-ungate readbacks for gates without an associated reset
  line (reset_idx < 0) in aspeed_clk_enable() and
  aspeed_g6_clk_enable().
- Added dummy readl(gate->reg) in ast2700_clk_enable() for AST2700.
- Paired with companion patch "reset: aspeed: Add dummy read after
  reset deassert" for drivers/reset/reset-aspeed.c.

v1: https://lore.kernel.org/linux-clk/20261218084215.3874832-1-william@wkennington.com/

 drivers/clk/aspeed/clk-aspeed.c  | 16 +++++++++++++++-
 drivers/clk/aspeed/clk-ast2600.c | 16 +++++++++++++++-
 drivers/clk/aspeed/clk-ast2700.c |  5 ++++-
 3 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8c..ecdd8b4eb967f 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -234,11 +234,20 @@ static int aspeed_clk_enable(struct clk_hw *hw)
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
+	} else {
+		u32 val;
+
+		/* Dummy read to ensure the clock ungate transfer completes */
+		regmap_read(gate->map, ASPEED_CLK_STOP_CTRL, &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -294,13 +303,18 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev,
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
index 5ae7b775812f5..05d01d3498c1e 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -342,10 +342,19 @@ static int aspeed_g6_clk_enable(struct clk_hw *hw)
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
+	} else {
+		u32 val;
+
+		/* Dummy read to ensure the clock ungate transfer completes */
+		regmap_read(gate->map, get_clock_reg(gate), &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -383,9 +392,14 @@ static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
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
diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e188f..3fc5237ab52fb 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -798,8 +798,11 @@ static int ast2700_clk_enable(struct clk_hw *hw)
 	struct clk_gate *gate = to_clk_gate(hw);
 	u32 clk = BIT(gate->bit_idx);
 
-	if (readl(gate->reg) & clk)
+	if (readl(gate->reg) & clk) {
 		writel(clk, gate->reg + 0x04);
+		/* Dummy read to ensure the clock ungate transfer completes */
+		readl(gate->reg);
+	}
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

