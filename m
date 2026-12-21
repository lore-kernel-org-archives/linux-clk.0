Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860695;
	b=27OVYMNyONVEeYuYcJRgcI5hKe1DO/YtUe2JzlEhuz8M6vdghaX/dEKmHqdJjEsucW2H
	 R5QiGM2WFnst8U9YRC0F5CC4VlU6FohFTg07uRH1FsaSQAIZOXj24z73ElqSRIZIaR31C
	 bF+jAjkvAFR7lHC47jN5arRuzKiiNRc3o11I4SuvvyTwaDsFdHF6IcWBwZUp2A6KGPRpb
	 dLcFDSa42/sI4AtyGjhwB/MRhCOuaNjYnbHpo2QRgl3sWfWfhkcF9CYdjMBr6lFee+kPo
	 oBQ8ob3oauc/WW9GSJ506Rz0V05no5DIvU9bd4pVDkoLK+i96nZJ9bnQWY5AgFKe29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=;
	b=B1LUwsPUddou752u3s/Gq1xAmwzZoeQpXEKtDhUyrOOAqJqFhu+kkgnLNn/XndiuU7Y0
	 5pQnWyFNXmGkaU1wuVC20/nK3L7Pg0LWzFd6ZUoKrltZrBSPREuk7ip2Hdpc5jn9w/7AJ
	 rEQjqKI/v3TrubZbnsCqizNdDfsyDfxcQFszXxjjY3RypvLQMzUsL9KsGr4diZyn4yue9
	 wOik3nS8xO4hU7BmoE1jVB4r2xv+IjA6e6Nq1ccmuTwXdSBWXsLXMAQLmAAKe/7Ip1SoQ
	 5HLHdUYY6Akv6O/FNUyPEFlGxY4k6L4V084XpqltL8VzV2fVswqNpA6TzjUEW2ksztQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGAUjw9J;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01063606A338
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01063606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGAUjw9J
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so13027781eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860694; x=1798465494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=;
        b=iGAUjw9JF1YKWJ0oy+Vj4q9bb7MkVm5Hi/lU0t0seyRaKFWWafWcHlL3r+NU5HR9Lq
         b2cBhvZ5NqFIwqVdpQr3u3RwUbm8OHkjB0vciiePNZAaDiRZf2ZpgBELqFQEiPdfxUM3
         D+RyZVMWk7h4y/quK6igIjKIj50MuHtZD5V0wlYQY+oTlh0ioHC7nuWORjzUr/FNkucf
         yMYqsomqseI+ur/RsCuRJL6bbova0O6288V68ZVc6rFSRuO4NHZEN1pmiZPLbG0FcoJp
         HXCQsdMZmbVoLPYGg6mAfED37UxKcK82fwCd2v8KSZm77QZcwPVY7KbuIAGZsFVAWp7L
         Qvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860694; x=1798465494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=;
        b=g269SS9txb2FrsanEKRDgICLo9wjaaQEEv2c/jl44q09t8pWIV+f/RpQrYwx+0B7CS
         bdFJAVAc8WF+rw4rLia5juGXJPtopQqrEe4wfdsyLDy5S4z/MbLzmVOnrbwdpQEjGuWi
         AyQ8aCMdqtYCbcX16x+3EG51LZVOs7lLSED64dJ1J5MPTABN0adYVf4QXDQI6UnkvNaS
         GhVUu6fMBiaW7lVPcBhRvsJEo4QTI9bpHCyvpj9pinw9MvXL5jRcY+RIQSHBwPnaiJFI
         eHM9mCH75bhppvbLm73HgHcVWWkpP0rdRbKdtLWg6IRvk+Cb45pIH4WxEteSJIuQsXwh
         Z+iQ==
X-Forwarded-Encrypted: i=1; AL+hErGWIaQBYJNGZswjRL+1QESnjLqQljFMcb1lIM0eYITztFLQwL7QhvyySETDXjKAEy6oJ5ARrZR8pIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOjqaVbOVlDRC0po7DKZoo8R6Kk01oHMqCh2CD1RhkkSigOmw0
	sSvW/wuS0YXAi5C4OOYqpIOVyWWYp6jZRO52QhM2XwjhAlL2+ZPWdBxQ
X-Gm-Gg: AZFdTZcMAaZgMbgtqqthx9zOFnZrMSZv7xJSrsWIUQxdemXfYBGKTkAFH00+lNYak1k
	RdqiRRNCC258JmoEmFz59dIyJQ6gfLiWcmXMp1J6BBsOKGESYdlfr6zy2GKivrwQ3LpyaprLQHH
	CNllPuOyCJ6hwkEGd3krb4XiPsRcn9MWgAErvGOps7lNyA2+MzSKHkl7Vx2aLeZq7SBtsyByKFR
	WcTXAhOli+V3rnSKT4GELa0QGYoJ9PG0nFKujYS3dH9lXwXjlD3OdlNoC5DLnOceF0gDUBOc2Du
	cm95DWBSXJwGKkefnTyyehQp6jwicqRtU58XQ4chMVzNgPorIPiQl80lUH7MZ1mLbNnl/GDc3H3
	S1uLlByzVy9wOP6fWubA7LyXt/Y0lA5y5U/TDrFXIt4jPeiIuEx92H4eWbz/OXac3ZNDbxvHOJ1
	QUf2assRWk96qHVqw0KqBTu7zdQ1hTTKYiVwz06FMlSJDX08zoaEQ7JzkLqcHFmmGYSbSm4s0MJ
	425SYl7pLOvKgWbx4tCD4rAGNOHQx0fAeuedA1XFbdimSeptdqndzn0qTvE5qLtagmvVQ0dS4CB
	ntYxmiaCeGXqy44geAESjxxQB39WrPt/gMStWC7Aege3d/uoPXu9ZEP8SOUWqKM=
X-Received: by 2002:a05:7301:1f10:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38a9a0dbeb0mr9627600eec.31.1797860694049;
        Mon, 21 Dec 2026 05:44:54 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:53 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 08/18] clk: mediatek: mt7986: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:52 +0900
Message-ID: <20261221134402.3672780-9-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

The topckgen and infracfg mux descriptors reference parent-name arrays
marked __initconst. Although CCF copies the names during clock
registration, the descriptors are retained and may be used again if the
provider is probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid dereferencing
freed init memory on a subsequent probe.

Fixes: ec97d23c8e22 ("clk: mediatek: add mt7986 clock support")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7986-infracfg.c |  10 +-
 drivers/clk/mediatek/clk-mt7986-topckgen.c | 124 ++++++++++++---------
 2 files changed, 74 insertions(+), 60 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7986-infracfg.c b/drivers/clk/mediatek/clk-mt7986-infracfg.c
index 8e479ca6be7e..b56c288adb4a 100644
--- a/drivers/clk/mediatek/clk-mt7986-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7986-infracfg.c
@@ -20,17 +20,15 @@ static const struct mtk_fixed_factor infra_divs[] = {
 	FACTOR(CLK_INFRA_SYSAXI_D2, "infra_sysaxi_d2", "sysaxi_sel", 1, 2),
 };
 
-static const char *const infra_uart_parent[] __initconst = { "csw_f26m_sel",
-							     "uart_sel" };
+static const char *const infra_uart_parent[] = { "csw_f26m_sel", "uart_sel" };
 
-static const char *const infra_spi_parents[] __initconst = { "i2c_sel",
-							     "spi_sel" };
+static const char *const infra_spi_parents[] = { "i2c_sel", "spi_sel" };
 
-static const char *const infra_pwm_bsel_parents[] __initconst = {
+static const char *const infra_pwm_bsel_parents[] = {
 	"top_rtc_32p7k", "csw_f26m_sel", "infra_sysaxi_d2", "pwm_sel"
 };
 
-static const char *const infra_pcie_parents[] __initconst = {
+static const char *const infra_pcie_parents[] = {
 	"top_rtc_32p7k", "csw_f26m_sel", "top_xtal", "pextp_tl_ck_sel"
 };
 
diff --git a/drivers/clk/mediatek/clk-mt7986-topckgen.c b/drivers/clk/mediatek/clk-mt7986-topckgen.c
index 1489fc58bfdf..5e0eca5c1e22 100644
--- a/drivers/clk/mediatek/clk-mt7986-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt7986-topckgen.c
@@ -57,115 +57,131 @@ static const struct mtk_fixed_factor top_divs[] = {
 	       10),
 };
 
-static const char *const nfi1x_parents[] __initconst = { "top_xtal",
-							 "top_mmpll_d8",
-							 "top_net1pll_d8_d2",
-							 "top_net2pll_d3_d2",
-							 "top_mpll_d4",
-							 "top_mmpll_d8_d2",
-							 "top_wedmcupll_d5_d2",
-							 "top_mpll_d8" };
-
-static const char *const spinfi_parents[] __initconst = {
+static const char *const nfi1x_parents[] = {
+	"top_xtal",
+	"top_mmpll_d8",
+	"top_net1pll_d8_d2",
+	"top_net2pll_d3_d2",
+	"top_mpll_d4",
+	"top_mmpll_d8_d2",
+	"top_wedmcupll_d5_d2",
+	"top_mpll_d8"
+};
+
+static const char *const spinfi_parents[] = {
 	"top_xtal_d2",     "top_xtal",	"top_net1pll_d5_d4",
 	"top_mpll_d4",     "top_mmpll_d8_d2", "top_wedmcupll_d5_d2",
 	"top_mmpll_d3_d8", "top_mpll_d8"
 };
 
-static const char *const spi_parents[] __initconst = {
+static const char *const spi_parents[] = {
 	"top_xtal",	  "top_mpll_d2",	"top_mmpll_d8",
 	"top_net1pll_d8_d2", "top_net2pll_d3_d2",  "top_net1pll_d5_d4",
 	"top_mpll_d4",       "top_wedmcupll_d5_d2"
 };
 
-static const char *const uart_parents[] __initconst = { "top_xtal",
-							"top_mpll_d8",
-							"top_mpll_d8_d2" };
+static const char *const uart_parents[] = {
+	"top_xtal", "top_mpll_d8", "top_mpll_d8_d2"
+};
 
-static const char *const pwm_parents[] __initconst = {
+static const char *const pwm_parents[] = {
 	"top_xtal", "top_net1pll_d8_d2", "top_net1pll_d5_d4", "top_mpll_d4"
 };
 
-static const char *const i2c_parents[] __initconst = {
+static const char *const i2c_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4", "top_mpll_d4", "top_net1pll_d8_d4"
 };
 
-static const char *const pextp_tl_ck_parents[] __initconst = {
+static const char *const pextp_tl_ck_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4", "top_net2pll_d4_d2", "top_rtc_32k"
 };
 
-static const char *const emmc_250m_parents[] __initconst = {
+static const char *const emmc_250m_parents[] = {
 	"top_xtal", "top_net1pll_d5_d2"
 };
 
-static const char *const emmc_416m_parents[] __initconst = { "top_xtal",
-							     "mpll" };
+static const char *const emmc_416m_parents[] = {
+	"top_xtal", "mpll"
+};
 
-static const char *const f_26m_adc_parents[] __initconst = { "top_xtal",
-							     "top_mpll_d8_d2" };
+static const char *const f_26m_adc_parents[] = {
+	"top_xtal", "top_mpll_d8_d2"
+};
 
-static const char *const dramc_md32_parents[] __initconst = { "top_xtal",
-							      "top_mpll_d2" };
+static const char *const dramc_md32_parents[] = {
+	"top_xtal", "top_mpll_d2"
+};
 
-static const char *const sysaxi_parents[] __initconst = { "top_xtal",
-							  "top_net1pll_d8_d2",
-							  "top_net2pll_d4" };
+static const char *const sysaxi_parents[] = {
+	"top_xtal", "top_net1pll_d8_d2", "top_net2pll_d4"
+};
 
-static const char *const sysapb_parents[] __initconst = { "top_xtal",
-							  "top_mpll_d3_d2",
-							  "top_net2pll_d4_d2" };
+static const char *const sysapb_parents[] = {
+	"top_xtal", "top_mpll_d3_d2", "top_net2pll_d4_d2"
+};
 
-static const char *const arm_db_main_parents[] __initconst = {
+static const char *const arm_db_main_parents[] = {
 	"top_xtal", "top_net2pll_d3_d2"
 };
 
-static const char *const arm_db_jtsel_parents[] __initconst = { "top_jtag",
-								"top_xtal" };
+static const char *const arm_db_jtsel_parents[] = {
+	"top_jtag", "top_xtal"
+};
 
-static const char *const netsys_parents[] __initconst = { "top_xtal",
-							  "top_mmpll_d4" };
+static const char *const netsys_parents[] = {
+	"top_xtal", "top_mmpll_d4"
+};
 
-static const char *const netsys_500m_parents[] __initconst = {
+static const char *const netsys_500m_parents[] = {
 	"top_xtal", "top_net1pll_d5"
 };
 
-static const char *const netsys_mcu_parents[] __initconst = {
+static const char *const netsys_mcu_parents[] = {
 	"top_xtal", "wedmcupll", "top_mmpll_d2", "top_net1pll_d4",
 	"top_net1pll_d5"
 };
 
-static const char *const netsys_2x_parents[] __initconst = {
+static const char *const netsys_2x_parents[] = {
 	"top_xtal", "net2pll", "wedmcupll", "top_mmpll_d2"
 };
 
-static const char *const sgm_325m_parents[] __initconst = { "top_xtal",
-							    "sgmpll" };
+static const char *const sgm_325m_parents[] = {
+	"top_xtal",
+	"sgmpll"
+};
 
-static const char *const sgm_reg_parents[] __initconst = {
+static const char *const sgm_reg_parents[] = {
 	"top_xtal", "top_net1pll_d8_d4"
 };
 
-static const char *const a1sys_parents[] __initconst = { "top_xtal",
-							 "top_apll2_d4" };
+static const char *const a1sys_parents[] = {
+	"top_xtal",
+	"top_apll2_d4"
+};
 
-static const char *const conn_mcusys_parents[] __initconst = { "top_xtal",
-							       "top_mmpll_d2" };
+static const char *const conn_mcusys_parents[] = {
+	"top_xtal",
+	"top_mmpll_d2"
+};
 
-static const char *const eip_b_parents[] __initconst = { "top_xtal",
-							 "net2pll" };
+static const char *const eip_b_parents[] = {
+	"top_xtal",
+	"net2pll"
+};
 
-static const char *const aud_l_parents[] __initconst = { "top_xtal", "apll2",
-							 "top_mpll_d8_d2" };
+static const char *const aud_l_parents[] = {
+	"top_xtal", "apll2", "top_mpll_d8_d2"
+};
 
-static const char *const a_tuner_parents[] __initconst = { "top_xtal",
-							   "top_apll2_d4",
-							   "top_mpll_d8_d2" };
+static const char *const a_tuner_parents[] = {
+	"top_xtal", "top_apll2_d4", "top_mpll_d8_d2"
+};
 
-static const char *const u2u3_sys_parents[] __initconst = {
+static const char *const u2u3_sys_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4"
 };
 
-static const char *const da_u2_refsel_parents[] __initconst = {
+static const char *const da_u2_refsel_parents[] = {
 	"top_xtal", "top_mmpll_u2phy"
 };
 
-- 
2.56.1

