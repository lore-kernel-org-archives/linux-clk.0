Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156277;
	b=snu95IqgkYZqYbVz9aSGnnThzs4YYk4sEw5C3G1pEwPb6+GW7QHPf1Q279fMkFX0283o
	 tkZDshaiwn1zrNjHIFQ6LH3RjKKUBwG/O2qg6Ji9ebvtiHgOsCeuO9mUWL13YGRSdb7NB
	 HVLjBmEC2q56Jhe07jPUoh5gTjNzEx5cjgWxRQMI8lyWnoueZYoGb20oskCQix0u5fxwT
	 P+UkEZJ4bCHhF7lRrHAj4RIXKIIj+B4+FmB7tIktyg+o9GdoUpX0qcl9MOZ2cXMMATlPm
	 i2ec2PKzL7vrZcTLeB2nIlg/hZh3tc6XEzLkEEYw/lLlY+/n9dKbkBqhyyLdHvl8ZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156277;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4IvKpcfKmtvk6CEz3iECrAnTBq8g+e7/CCfE4s018CQ=;
	b=1S6pV34J9ujPm0X/l+R/GM/1irszH+pNG6inevz/4FJQ2ec7PhRlX7wH9YvRhAmyczVA
	 SZj7w1+ZK73Woon09uilmgwvAKrLoNeyemIhgZTIuB2CDWzIhMRwZTCkYuRyMRnDj1D2W
	 1RlznkbIFPS9PkPFr4CFpB+7Xb7k9RsTO5ET9CPd5bsLeFdk8JnRbr6hyZwLxdvNrREM6
	 fceGzg/2e8ZwHDAxQUWMfTWzDdx4mjKSNFmpLmXNUS7l4xGGK1zdU8OqecDy2OdSDZUp6
	 57UTGzfpYx6YClkKESbFcOe5oCEj8q5n5pwz9rA8Jhuv1ZIU+cPm0ZpVEeU7OVe+fVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C0860A383E
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C0860A383E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23297845e9.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156275; x=1797761075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4IvKpcfKmtvk6CEz3iECrAnTBq8g+e7/CCfE4s018CQ=;
        b=wrXr8hWLtexxd/tBdraTyrLhFAAcXbZbXxfQoiFlzZyq0DQndS9JJqP0P+/IMEfRfJ
         Af1El3JwF5pLdZtReWIulmmR4BmL7XfRcysv1quvYcelaHL4aBlPF53VOo0dHUlPt33v
         iULw3GOCCDady+REkuyA3kVwEkVkaIcK0dVGqwSt77XnJt7aZnBrEcQnjOlJqowMg8xs
         PdmpP7WrsD27IQB63ZgqEFD5tZ9SWq2IuCR997oiqfbSTJroEFzUqxcaxcwCrhYdDxH2
         kJO48a/bHYY1AOW+eAaIyNpnniJpUMAzSwZJdylV9af+qwsGGO5QOtJZuPfu57jtbrHk
         cK8Q==
X-Forwarded-Encrypted: i=1; AL+hErHVO3x6UIOzTNmMUmYaMxDk82CaFY48rHbDkN/MxWadfbiHaaAMv5UVKuVJstgG79rLnlmu/ZCuUjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9x7yqO4z/I8iLf8+sbEeo//jK8TXl2y+dcz3wQBxJalyuYCqvn
	LvvvV+MJM19819N+2ZcufTlSd4H27dcQ/ml5BwFPQGEaZjLm6cxwxvby
X-Gm-Gg: AZFdTZfGgIwbX0kkmzlUzwryeJaVb2oEi6ZskyfIN+6vUtruuLCa3W0ixxXEjqnzV1j
	U720fZdmQ6lvNBjDzPBAjWDaT1iB0jdMDICzFDo6+MqfaET4aJTrBeh0gRafPJYfChVP6NeS12F
	EsiJpbPQ4qg84x3Kj3gmBHCdeds9ZIC1O5qO+mWjXIyEptQuZkV6IylXW+ZPCrLDhqJBCxySBE6
	9OMKQ+fWvkrrdSOk1YeeNSGSTg959vrKfUX3590idV1vczQTCFBS8i2IB2EwBm635mZzOPmwGkV
	eJpZ2LalZW9DT9UmznUHSYzdMkqCirIF2Xd85Hdt93Bsrna6Rt3sB21h8+zfvWA4K6ArXu0+w+v
	V7zB1gv3SRvoZ+ql4lAdQiFu3XANEeTRA7uvZARkCOWLL2uHuVSvRMvFzTp6TWOgu1CqIbUg1KU
	lidLo6cMAerQTWiL7wiw4UiJM89LoBCY/MlYmxF6rGkx3RJlBJOg3M0J06eaerOWPqKch2iwkh7
	nunQ1XPNNzE448ZMcvHrh84QGEf8QnvnLy6EdlcP4DJ8M9ZOxhOQyPDATpSqWkxTp4bxbtx4Suz
	JkdVmGSpxl7eTVpQW1dL36gNIZwc1h5CZAHO45yNK/5MIj164Pn/AHpi6phrH0FWXkREHRO6a5e
	BGfJgf3nYT5xspb6jIYjfQDhfPV5n/c0TgcSDMpksiF09DA==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr56027425e9.34.1797156275197;
        Sun, 13 Dec 2026 02:04:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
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
Subject: [RFC PATCH 09/22] clk: meson: t7: fix the HDMI PLL
Date: Sun, 13 Dec 2026 10:04:08 +0000
Message-ID: <20261213100421.907799-10-tanure@linux.com>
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

The T7 HDMI PLL description is wrong, so the PLL does not lock, or runs
at a wrong rate:

- the multiplier field has 8 bits, not 9, so the rate search picks a
  pre-divider that does not lock;
- the fractional part of the multiplier is missing;
- the output divider is two 2-bit dividers. The third one divides only
  by 2 or 4, and the HDMI PHY clock comes before it;
- the PLL locks only with its reset held for 50 us after the enable.

The new init values (CTRL3/5 from the vendor U-Boot, CTRL4/6 from
meson-drm) lock on a VIM4 up to 165 MHz. A PLL left running by the
bootloader keeps its settings, so the boot picture stays.

Fixes: 140f074c3127 ("clk: meson: t7: add support for the T7 SoC PLL clock")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 52 +++++++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..5d668282cc13 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -625,12 +625,13 @@ static struct clk_regmap t7_mpll3 = {
 };
 
 static const struct reg_sequence t7_hdmi_init_regs[] = {
+	{ .reg = HDMIPLL_CTRL0, .def = 0x0b100400 },
 	{ .reg = HDMIPLL_CTRL1, .def = 0x00000000 },
 	{ .reg = HDMIPLL_CTRL2, .def = 0x00000000 },
-	{ .reg = HDMIPLL_CTRL3, .def = 0x6a28dc00 },
-	{ .reg = HDMIPLL_CTRL4, .def = 0x65771290 },
-	{ .reg = HDMIPLL_CTRL5, .def = 0x39272000 },
-	{ .reg = HDMIPLL_CTRL6, .def = 0x56540000 }
+	{ .reg = HDMIPLL_CTRL3, .def = 0x6a685c00 },
+	{ .reg = HDMIPLL_CTRL4, .def = 0x33771290 },
+	{ .reg = HDMIPLL_CTRL5, .def = 0x3927200a },
+	{ .reg = HDMIPLL_CTRL6, .def = 0x55540000 }
 };
 
 static struct clk_regmap t7_hdmi_pll_dco = {
@@ -643,13 +644,18 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.m = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 0,
-			.width   = 9,
+			.width   = 8,
 		},
 		.n = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 10,
 			.width   = 5,
 		},
+		.frac = {
+			.reg_off = HDMIPLL_CTRL1,
+			.shift   = 0,
+			.width   = 17,
+		},
 		.l = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 31,
@@ -663,6 +669,8 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.range = &t7_media_pll_mult_range,
 		.init_regs = t7_hdmi_init_regs,
 		.init_count = ARRAY_SIZE(t7_hdmi_init_regs),
+		.rst_delay_us = 50,
+		.flags = CLK_MESON_PLL_NOINIT_ENABLED,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
@@ -678,8 +686,8 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 16,
-		.width = 4,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
@@ -692,18 +700,43 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	},
 };
 
+static struct clk_regmap t7_hdmi_pll_od2 = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HDMIPLL_CTRL0,
+		.shift = 18,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hdmi_pll_od2",
+		.ops = &clk_regmap_divider_ops,
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_hdmi_pll_od.hw
+		},
+		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
+	},
+};
+
+static const struct clk_div_table t7_hdmi_pll_od3_table[] = {
+	{ .val = 1, .div = 2 },
+	{ .val = 2, .div = 4 },
+	{ }
+};
+
 static struct clk_regmap t7_hdmi_pll = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 20,
 		.width = 2,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.table = t7_hdmi_pll_od3_table,
+		.flags = CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
 		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
-			&t7_hdmi_pll_od.hw
+			&t7_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
 		.flags = CLK_SET_RATE_PARENT,
@@ -976,6 +1009,7 @@ static struct clk_hw *t7_hdmi_hw_clks[] = {
 	[CLKID_HDMI_PLL_DCO]		= &t7_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &t7_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL]		= &t7_hdmi_pll.hw,
+	[CLKID_HDMI_PLL_OD2]		= &t7_hdmi_pll_od2.hw,
 };
 
 static struct clk_hw *t7_mclk_hw_clks[] = {
-- 
2.56.1

