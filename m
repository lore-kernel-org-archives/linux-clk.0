Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860707;
	b=hEtKBjXYUyU5f+/FAOp321sCdj7ByGhkZ41uUMYVGYTnHkxcNABdhhM0Ck2cQWfnNx2K
	 xNfXs/GAyOZqRcECveEF38yeOJmZquDkQv1SeYyO1iy2Y7/vSPzOYvpdGUVOXH9xTAkDP
	 m7O113pO3KI1gBUeyQPKdNoHcJuAX3XGHspKeSInlji9fbnu5NiNWJN+F59ma2QCxFa13
	 YUUlOlt122relvzu3O1Y4DydXVVr4/AI+iDIfo6dVxa6ApGTlzHBHfkREenwc1kcM/2nB
	 eV+JY4Yl3U28kMnhwkFxtfikWvCPcM/ZgXudtMGmAAhQ/qoGiY6hl7VDfPM1aKBlp0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3mAlZ3wVgx3qg6pNFeIHPsjYBkWrXsFcqzoVmEEDgHo=;
	b=GIsdGj5905JXFFO1zwPUezAI7e0vkMLvJfjxICIE7g6n46Y7/o7sLkHhHyZyyRwBV09s
	 SjZJJqsHtHJ0utVvmoWpBG7pps6bv+BtdfdAXjHTnHRHs+3t5x5omzptLq87PTl00oPDM
	 RxQoYyyVXYeNQN68AC5LFKZZWFIPDFln8ctpUF1ha9nu+k+HoHamxLCWG2VJl9SJoRV92
	 Zcir17KMINkWS03kdOXaqQXCLsJxt3rCKXYkeXuk3nlPnlfgVXlX38gKkCiV8m4BgE1J+
	 qBbOCEED1cuapqN2oRZMO3wdotVl0efNzNC36lEIXQ8NcQHN/6ydAg3HhcBr10Wx23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3BShfH;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC8C606A337
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC8C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3BShfH
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so8965642eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860705; x=1798465505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mAlZ3wVgx3qg6pNFeIHPsjYBkWrXsFcqzoVmEEDgHo=;
        b=rP3BShfHN409tjGRFZYCI8Fetk6TeSV5FiIw1x+WrdSIFxN82r+xbfAIoZQeBbhS9q
         STqdopCGVlRY6CSS/6MdJ4iqkPlgXQUl2+x37Eh1c23bIQfxe4YGkxztXrdh75pRx2Eu
         BOjVYWkJgCLLUfqZQgguASgNJEOS+Cmmuv4iccAv7hLzKVp9yRAs2z0+ADHH29rLys8c
         +r6GIlq7o4X0yj0/2hGIsFTYt/T/JhiYGVWNIUHWf5XCLE6bSumauXOEE0yTE3RmK9zf
         XJPKNCUK8hh0CyvALUWlC4r3HsFBvi7HwnLmZipf0MWKeBEJuoEru/bgvN/Yn2+wn55k
         QNEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860705; x=1798465505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3mAlZ3wVgx3qg6pNFeIHPsjYBkWrXsFcqzoVmEEDgHo=;
        b=WqXQd3CSsAwcoa301QIQB1rMkgzSeIZPhQI1zriZJqb3Ci6yaLg0yA3XEb5BUv2OSD
         X4NwqIPZbY++J0km2jJlYKdqa4gBmJwzKyd7HR08EzBDgLKa8n5lQi9fnRmJSJZKpU3T
         FSLx+QWJvLdBSENqEXtOLTkgzMUmaNcmOTs8Hmr8XZzX4IMXn1BRc4XKVncGD0ew1bJh
         64b6o3e2IzsyN5qRV+pKo55V5Pq6nued2xbP2P1Ar9iZtpuDX09blnKxv823Ptb6dI89
         36Ikpz+mXMhbtLA7eBLVJBdOzIt/gLt7UASeVDNBFUJglTiosiF6ZDDcQQfJ8zre8xao
         SusQ==
X-Forwarded-Encrypted: i=1; AL+hErGvutcRzHEVnArurmST/FGuj4bopNrBf5tz0zs3s8vTaCILhXvUxl+uiA/o/GbnAEeNZAlMZkO7QJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXTY2FhpNS++58WAtZtzzGjhO578xslB0szewafh4ECDfMpmto
	sZOs+We7mdCiyJn6BA1UC4Rx+LUmUULaRNEtqD+G2sSA7O+UqDgHHvTt
X-Gm-Gg: AZFdTZfOuD0HD6tBYT6DqZhGzMZKl+polhElCoE2Vjw2LCpE1R+Yikmnhb3NBnaBhEK
	uza9F5r7zC1nOFZlEqm+oSyhe8mejdRnCcYvjefByg/ym2hwL1KbRTX4lTgEbneIokhvrkZUYlu
	8wSMlIXu5rEMdtc6abp9VarK+1aASbWPSeGa9BJ2/NNmOMUllCL6KaOjDPot6PW/MskmzSULJlK
	XHakNvgIUqV1iUrIAuw9k9EVhBD0MX5XFkt78MmQ2g2xyq46OYYmFwF0Nux3TyC9xbPm+3Mbr9X
	99w6rxrwh0wpXBxtEHiaUPKTienp7dI8JBtnkibFPtP86FyLFc4UOVcUvJhNfdKYM3kmnNvMXBw
	V9ZGK+P31hpgQcITEh2OyjPWS0NKtuvcfRNsKE+UIgl76wqY5IYIdA3ZAcmWmGsNRHcxLq/xPZf
	RWo6zX/+ZKyugM2/LVk4OzJnO1clvIE/IdQAAao5dUSc/VrG31bkQLAnIynuO4B8YEkG33KnRII
	xD7+uLeyM99PTgA2Lt7NpfQNWBtMdlvsHdAPJ4hJWFIdMMXrSFFbGlldkkfm6F2JwWU/d6kZ0S4
	dMFKQxSxN69QbKe7BiPh7ixxxR02tg3oFfW0/q8Wiv65pOplQpDg/0CBWZhB/iE=
X-Received: by 2002:a05:7301:1f10:b0:377:678:2309 with SMTP id 5a478bee46e88-38a9a371bf4mr9802518eec.15.1797860704939;
        Mon, 21 Dec 2026 05:45:04 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:04 -0800 (PST)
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
Subject: [PATCH v2 11/18] clk: mediatek: mt8516: Keep clock descriptors and mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:55 +0900
Message-ID: <20261221134402.3672780-12-akkun11.open@gmail.com>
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

The MT8516 clock provider uses the common probe/remove helpers.
Its remove path walks the clock descriptor arrays to unregister the
clocks, so these arrays must remain available after init memory has
been freed.

Fixes: b8390192f275 ("clk: mediatek: mt8516: Convert to platform driver and simple probe")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8516.c | 70 +++++++++++++++----------------
 1 file changed, 35 insertions(+), 35 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt8516.c b/drivers/clk/mediatek/clk-mt8516.c
index b64674559878..c8f5f0988d94 100644
--- a/drivers/clk/mediatek/clk-mt8516.c
+++ b/drivers/clk/mediatek/clk-mt8516.c
@@ -20,13 +20,13 @@
 
 static DEFINE_SPINLOCK(mt8516_clk_lock);
 
-static const struct mtk_fixed_clk fixed_clks[] __initconst = {
+static const struct mtk_fixed_clk fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK_NULL, "clk_null", NULL, 0),
 	FIXED_CLK(CLK_TOP_I2S_INFRA_BCK, "i2s_infra_bck", "clk_null", 26000000),
 	FIXED_CLK(CLK_TOP_MEMPLL, "mempll", "clk26m", 800000000),
 };
 
-static const struct mtk_fixed_factor top_divs[] __initconst = {
+static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_DMPLL, "dmpll_ck", "mempll", 1, 1),
 	FACTOR(CLK_TOP_MAINPLL_D2, "mainpll_d2", "mainpll", 1, 2),
 	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),
@@ -72,12 +72,12 @@ static const struct mtk_fixed_factor top_divs[] __initconst = {
 	FACTOR(CLK_TOP_ETH_D2, "eth_d2_ck", "eth_sel", 1, 2),
 };
 
-static const char * const uart0_parents[] __initconst = {
+static const char * const uart0_parents[] = {
 	"clk26m_ck",
 	"univpll_d24"
 };
 
-static const char * const ahb_infra_parents[] __initconst = {
+static const char * const ahb_infra_parents[] = {
 	"clk_null",
 	"clk26m_ck",
 	"mainpll_d11",
@@ -93,7 +93,7 @@ static const char * const ahb_infra_parents[] __initconst = {
 	"mainpll_d10"
 };
 
-static const char * const msdc0_parents[] __initconst = {
+static const char * const msdc0_parents[] = {
 	"clk26m_ck",
 	"univpll_d6",
 	"mainpll_d8",
@@ -104,12 +104,12 @@ static const char * const msdc0_parents[] __initconst = {
 	"mmpll_d2"
 };
 
-static const char * const uart1_parents[] __initconst = {
+static const char * const uart1_parents[] = {
 	"clk26m_ck",
 	"univpll_d24"
 };
 
-static const char * const msdc1_parents[] __initconst = {
+static const char * const msdc1_parents[] = {
 	"clk26m_ck",
 	"univpll_d6",
 	"mainpll_d8",
@@ -120,19 +120,19 @@ static const char * const msdc1_parents[] __initconst = {
 	"mmpll_d2"
 };
 
-static const char * const pmicspi_parents[] __initconst = {
+static const char * const pmicspi_parents[] = {
 	"univpll_d20",
 	"usb_phy48m_ck",
 	"univpll_d16",
 	"clk26m_ck"
 };
 
-static const char * const qaxi_aud26m_parents[] __initconst = {
+static const char * const qaxi_aud26m_parents[] = {
 	"clk26m_ck",
 	"ahb_infra_sel"
 };
 
-static const char * const aud_intbus_parents[] __initconst = {
+static const char * const aud_intbus_parents[] = {
 	"clk_null",
 	"clk26m_ck",
 	"mainpll_d22",
@@ -140,7 +140,7 @@ static const char * const aud_intbus_parents[] __initconst = {
 	"mainpll_d11"
 };
 
-static const char * const nfi2x_pad_parents[] __initconst = {
+static const char * const nfi2x_pad_parents[] = {
 	"clk_null",
 	"clk_null",
 	"clk_null",
@@ -228,12 +228,12 @@ static const char * const nfi2x_pad_parents[] __initconst = {
 	"mainpll_d5"
 };
 
-static const char * const nfi1x_pad_parents[] __initconst = {
+static const char * const nfi1x_pad_parents[] = {
 	"ahb_infra_sel",
 	"nfi1x_ck"
 };
 
-static const char * const usb_78m_parents[] __initconst = {
+static const char * const usb_78m_parents[] = {
 	"clk_null",
 	"clk26m_ck",
 	"univpll_d16",
@@ -241,7 +241,7 @@ static const char * const usb_78m_parents[] __initconst = {
 	"mainpll_d20"
 };
 
-static const char * const spinor_parents[] __initconst = {
+static const char * const spinor_parents[] = {
 	"clk26m_d2",
 	"clk26m_ck",
 	"mainpll_d40",
@@ -252,7 +252,7 @@ static const char * const spinor_parents[] __initconst = {
 	"univpll_d12"
 };
 
-static const char * const msdc2_parents[] __initconst = {
+static const char * const msdc2_parents[] = {
 	"clk26m_ck",
 	"univpll_d6",
 	"mainpll_d8",
@@ -263,7 +263,7 @@ static const char * const msdc2_parents[] __initconst = {
 	"mmpll_d2"
 };
 
-static const char * const eth_parents[] __initconst = {
+static const char * const eth_parents[] = {
 	"clk26m_ck",
 	"mainpll_d40",
 	"univpll_d24",
@@ -271,72 +271,72 @@ static const char * const eth_parents[] __initconst = {
 	"mainpll_d20"
 };
 
-static const char * const aud1_parents[] __initconst = {
+static const char * const aud1_parents[] = {
 	"clk26m_ck",
 	"apll1_ck"
 };
 
-static const char * const aud2_parents[] __initconst = {
+static const char * const aud2_parents[] = {
 	"clk26m_ck",
 	"apll2_ck"
 };
 
-static const char * const aud_engen1_parents[] __initconst = {
+static const char * const aud_engen1_parents[] = {
 	"clk26m_ck",
 	"rg_apll1_d2_en",
 	"rg_apll1_d4_en",
 	"rg_apll1_d8_en"
 };
 
-static const char * const aud_engen2_parents[] __initconst = {
+static const char * const aud_engen2_parents[] = {
 	"clk26m_ck",
 	"rg_apll2_d2_en",
 	"rg_apll2_d4_en",
 	"rg_apll2_d8_en"
 };
 
-static const char * const i2c_parents[] __initconst = {
+static const char * const i2c_parents[] = {
 	"clk26m_ck",
 	"univpll_d20",
 	"univpll_d16",
 	"univpll_d12"
 };
 
-static const char * const aud_i2s0_m_parents[] __initconst = {
+static const char * const aud_i2s0_m_parents[] = {
 	"rg_aud1",
 	"rg_aud2"
 };
 
-static const char * const pwm_parents[] __initconst = {
+static const char * const pwm_parents[] = {
 	"clk26m_ck",
 	"univpll_d12"
 };
 
-static const char * const spi_parents[] __initconst = {
+static const char * const spi_parents[] = {
 	"clk26m_ck",
 	"univpll_d12",
 	"univpll_d8",
 	"univpll_d6"
 };
 
-static const char * const aud_spdifin_parents[] __initconst = {
+static const char * const aud_spdifin_parents[] = {
 	"clk26m_ck",
 	"univpll_d2"
 };
 
-static const char * const uart2_parents[] __initconst = {
+static const char * const uart2_parents[] = {
 	"clk26m_ck",
 	"univpll_d24"
 };
 
-static const char * const bsi_parents[] __initconst = {
+static const char * const bsi_parents[] = {
 	"clk26m_ck",
 	"mainpll_d10",
 	"mainpll_d12",
 	"mainpll_d20"
 };
 
-static const char * const dbg_atclk_parents[] __initconst = {
+static const char * const dbg_atclk_parents[] = {
 	"clk_null",
 	"clk26m_ck",
 	"mainpll_d5",
@@ -344,7 +344,7 @@ static const char * const dbg_atclk_parents[] __initconst = {
 	"univpll_d5"
 };
 
-static const char * const csw_nfiecc_parents[] __initconst = {
+static const char * const csw_nfiecc_parents[] = {
 	"clk_null",
 	"mainpll_d7",
 	"mainpll_d6",
@@ -352,7 +352,7 @@ static const char * const csw_nfiecc_parents[] __initconst = {
 	"mainpll_d5"
 };
 
-static const char * const nfiecc_parents[] __initconst = {
+static const char * const nfiecc_parents[] = {
 	"clk_null",
 	"nfi2x_pad_sel",
 	"mainpll_d4",
@@ -360,7 +360,7 @@ static const char * const nfiecc_parents[] __initconst = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
@@ -436,24 +436,24 @@ static struct mtk_composite top_muxes[] __initdata = {
 		0x07c, 13, 3),
 };
 
-static const char * const ifr_mux1_parents[] __initconst = {
+static const char * const ifr_mux1_parents[] = {
 	"clk26m_ck",
 	"armpll",
 	"univpll",
 	"mainpll_d2"
 };
 
-static const char * const ifr_eth_25m_parents[] __initconst = {
+static const char * const ifr_eth_25m_parents[] = {
 	"eth_d2_ck",
 	"rg_eth"
 };
 
-static const char * const ifr_i2c0_parents[] __initconst = {
+static const char * const ifr_i2c0_parents[] = {
 	"ahb_infra_d2",
 	"rg_i2c"
 };
 
-static const struct mtk_composite ifr_muxes[] __initconst = {
+static const struct mtk_composite ifr_muxes[] = {
 	MUX(CLK_IFR_MUX1_SEL, "ifr_mux1_sel", ifr_mux1_parents, 0x000,
 		2, 2),
 	MUX(CLK_IFR_ETH_25M_SEL, "ifr_eth_25m_sel", ifr_eth_25m_parents, 0x080,
-- 
2.56.1

