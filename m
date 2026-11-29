Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991394;
	b=G1766Kqbz15Zj4LM+7nhVV2NHuV7TM33i0gBW5gfw0OhlXLoIBZ7y9vav+TCf7Pys5wg
	 c8eauN9F4oRg1ljlv+iPdhhmREcfwsuCn/H1djcyp4EpIbzVVHf9MraQtGdciYsaeaG9u
	 lXQkBdpNakcTki9kD0//27J49LLHkII5Z00RqUcwzcMQGtC7uR8fPEaSJYslidyKa8kAy
	 AjJv26rHuGp6hrfb3zedCQBnCUzVJkNA4n84QeCyOqTc/KiQO1CTwiFcV/aFsbK+U9fuS
	 Dix3vTYhFkGE9WQ0Lg1PW/RkEjcRMN3lfNO2c5zDm3p3dB0Qztjf8q+hZgb0TCfWLAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u0xfh+GvomeXYz/ZPJIG5wXmU9pca48htxbx++zu1P0=;
	b=lG5lD0Prlck42WK4BXRncn3Ps8DRXwMgCQiPvQAoDZHEYZ0bL3pkyALls0elYG5D1rHi
	 +WFThrot4M2nW//ssUQeXn6qX9CYBMR0a7qIGfVUjWKeZ7XquGymwKfTC8kcdj7CWi5ms
	 sRRVtvtO6m/G9N46cN6Y5/T0i7sUEVbVHwoGDPHJohkl6e8ipLD1amb2L9xohg2pL8Uhe
	 0G6fdEdXFhangOoSJtI47EroaJF30Y/DLjiKSCdlsLEA243m57HPwBVHUeU985NCSzjw9
	 FcJXIaNTbWmXIEf3ZkRTVr1DE6ESWcuBCT65GTVZaFBBYEGN3ZmOMNFC08CIBqwdo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="Je5/7ZUz";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52ED2606A327
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 22:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52ED2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Je5/7ZUz
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1445096766b.3
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 14:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795991393; x=1796596193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u0xfh+GvomeXYz/ZPJIG5wXmU9pca48htxbx++zu1P0=;
        b=Je5/7ZUzQXXp0jkRuX0QEsmn2P97zCDFmd+Ic2unhElB0Gh+eu5xIWNTSPEQALsHJq
         m1azDKSDzzR7GCbWwxo8ijGMCGiBr05R/MVbeWyB1bI46DagNONyvQ86OmGdlsl0clg7
         R+NYxxqxL4GOUx43eNNjTQuPLwjvWL66tT+OrkFY3PX7NfjMn1V70APXzA6BVbYS2YUS
         RBi51P3ZbNMTw/79LCujPAcOYCAYj8GS3/6SZoR2c28dVLh2RpBGr/mrNDPL+lExOCnD
         eV4bnmArBZLYEX27oPY4ySjNumRnTGni3pPj7o65XhMda4Wo6/dkoNcDZoT0aZqEFYQA
         MU4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991393; x=1796596193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u0xfh+GvomeXYz/ZPJIG5wXmU9pca48htxbx++zu1P0=;
        b=aJ0E+RZY/KRP9q50PqkpPTqDuL7agbJWsaOPty8+SaB98x4I58QPB17SMKCTPj+E+b
         Mhrww6yquTphYq53VEdv7AMmkIV91yyyNQXZR+Y/0mx4tzvQdLFvPKG+cX9MjAL7vIh0
         Q7Xq/7HIa/ejZRhzpQ7LbBv5LisiAZa5ZXcz+/Ju0lgpoiXO+HvGA+nSCUvDx/GPslWU
         PgVWcF4WyN6CnJj5tNCTz06hMRH0dvCzuVBF5bhEQ2CebgUXrg1JLcFA9iFe9IeQqiPF
         1cnxT0vzi/nq2k1MUfP6mKqkG96+7TuvSWyceFRkz0k/wlngsCw2Cw6ISwyEa5P2DKkD
         d0iQ==
X-Forwarded-Encrypted: i=1; AL+hErEYoLFHs3mlLbOZQdj5gCgP3GsSsbWklw0hRw+XLCKaOVgzauin/R392VQRcXu4NNPqh5H71nn0/vg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uhBOdSdYnXKpFN1oIviT7CctfUDhs21FSliUAs1T0s9O1dl1N
	6alz/Ytwl/tCvz8ePZgJI74G4SVYmOKLES0gL8KqoYf4LjbmzQM3Ppe1hYK6eriivA==
X-Gm-Gg: AZFdTZcd4xwmvxppJDiCBW/LrGZUrDj6NZvntXkAxEn55nOoIpzu4ZUywepEmcM1QyG
	UEqHmKF4GFi/SPwwChPcjoiaoSR/2966Ib+lh3vkGQ0EjQuFFHlJlV28rgwAT+df7x8tbTc4APQ
	zJwFb1GF0QHehjhkhFGjA0EcgYes464WukMIHoXWpwJ0xg3MF2j64TaU1d22IjhCegE01rZZtuz
	pFKFQWn7ZMHe7DLlv6y8aSeWzESxaKn37R0q2XohV4vmkYRkNco/f/GF18+VOv1YXPfuwLjcAGJ
	fkYBZK6qW9gOrvBjNzySFHYWwtIQ9qcfTQghiC6EFNY8Wm3Cfb34Q18nq9ItHJsJRClTPS9ksCL
	mijE3Yl/qsWfRrUychNLYdZWwT0K/NbN5/SQ9Q0W0khu+QxFdzQUrFjxtrqJ3apxQvfY5I+9C5B
	nMS5/D0wKXCSUKV56jEC5cU3AU3qor9uduPu0gRJl+7E9AJMLgKQkfWBGvknUkxIUQmiaeGuoh0
	jvLeaxOQeZ+3uJIQqoWZplOtzbLvdeTpkvlfqcnH7f5H6rL2nGQfBG7cShVGzOxdHgEUlW9NCNC
	MxaLcBfuP5Fni+CMogfbMNFPKbGdjBM+D6Ju1kMuMYNpGJrtVx3NVGX/EWy5UHMhe6nsEOJqYUR
	S8W21TURgottqSFxUhy+k/EqZVDlC/uSYsTk4a24TEPbAqXjsYwmL7cQcwpbyT92OickZuMK/wv
	BhseYzZTRUEFRi/CFXGH9O0F3eoo0vIpwTy9IOlMLdGUh4hyta8djTWr0PV4SDZp8FcdL6GhY83
	7fDN8jO/lMH+dmYnoWjMwmv/fEDmgqVuFxUorDgZ5hXdzgcInCVC8XNGtdHd0Vhp+2sZ60fctSF
	Gw0REhRWcHSGsrcRo6FxQw7LLEEXQcOMDA==
X-Received: by 2002:a17:907:9693:b0:c4c:ddd1:d006 with SMTP id a640c23a62f3a-c513ab47f40mr2290103966b.38.1795991392620;
        Sun, 29 Nov 2026 14:29:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc679bsm1100463766b.63.2026.11.29.14.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:29:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
	George Moussalem <george.moussalem@outlook.com>,
	Ziyang Huang <hzyitc@outlook.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFT] clk: qcom: gcc-ipq5018: pick the GMAC1 125 MHz config by the UNIPHY rate
Date: Sun, 29 Nov 2026 23:29:51 +0100
Message-ID: <20261129222951.2110053-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The GMAC1 RX and TX frequency tables list 125 MHz twice: UNIPHY / 2.5
for a UNIPHY at 312.5 MHz (2500BASE-X) and UNIPHY / 1 for a UNIPHY at
125 MHz (SGMII). With a plain freq_tbl and clk_rcg2_ops,
qcom_find_freq() returns the first entry whose rate is not below the
request, so the second entry is never used: at 1000 Mbps in SGMII the
RCG divides the 125 MHz UNIPHY clock by 2.5 and gives the MAC 50 MHz.

Describe both configs under one 125 MHz entry of a freq_multi_tbl and
switch the two RCGs to clk_rcg2_fm_ops, as gcc-ipq8074 does for its
port 5 and port 6 clocks. __clk_rcg2_select_conf() then takes the
config whose output from the parent's current rate equals the request,
which is UNIPHY / 1 in SGMII and UNIPHY / 2.5 in 2500BASE-X.

Fixes: e3fdbef1bab8 ("clk: qcom: Add Global Clock controller (GCC) driver for IPQ5018")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    RFT: a run on an IPQ5018 board with GMAC1 in SGMII or 2500BASE-X is
    welcome. George and Ziyang are in Cc for the OpenWrt patch that
    comments out the UNIPHY / 2.5 entries of both tables for the same
    reason; with this change that patch is no longer needed and 1 Gbps on
    a 2500BASE-X link keeps its config.
    
    The selection was run in a userspace harness that compiles
    qcom_find_freq(), qcom_find_freq_multi(), calc_rate() and
    __clk_rcg2_select_conf() with the GMAC1 RX table of this driver:
    
      before (freq_tbl, clk_rcg2_ops)
        SGMII 1G         uniphy 125 MHz,   request 125 MHz   -> / 2.5 = 50 MHz
        2500BASE-X 2.5G  uniphy 312.5 MHz, request 312.5 MHz -> / 1 = 312.5 MHz
        2500BASE-X 1G    uniphy 312.5 MHz, request 125 MHz   -> / 2.5 = 125 MHz
      after (freq_multi_tbl, clk_rcg2_fm_ops)
        SGMII 1G         uniphy 125 MHz,   request 125 MHz   -> / 1 = 125 MHz
        2500BASE-X 2.5G  uniphy 312.5 MHz, request 312.5 MHz -> / 1 = 312.5 MHz
        2500BASE-X 1G    uniphy 312.5 MHz, request 125 MHz   -> / 2.5 = 125 MHz
    
    I used Claude (Anthropic) to help write these patches.

 drivers/clk/qcom/gcc-ipq5018.c | 44 ++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/drivers/clk/qcom/gcc-ipq5018.c b/drivers/clk/qcom/gcc-ipq5018.c
index 37ccdc44a8..d749d940bf 100644
--- a/drivers/clk/qcom/gcc-ipq5018.c
+++ b/drivers/clk/qcom/gcc-ipq5018.c
@@ -682,13 +682,17 @@ static struct clk_regmap_div gmac0_tx_div_clk_src = {
 	},
 };
 
-static const struct freq_tbl ftbl_gmac1_rx_clk_src[] = {
-	F(2500000, P_UNIPHY_RX, 12.5, 0, 0),
-	F(24000000, P_XO, 1, 0, 0),
-	F(25000000, P_UNIPHY_RX, 2.5, 0, 0),
-	F(125000000, P_UNIPHY_RX, 2.5, 0, 0),
-	F(125000000, P_UNIPHY_RX, 1, 0, 0),
-	F(312500000, P_UNIPHY_RX, 1, 0, 0),
+static const struct freq_conf ftbl_gmac1_rx_clk_src_125[] = {
+	C(P_UNIPHY_RX, 2.5, 0, 0),
+	C(P_UNIPHY_RX, 1, 0, 0),
+};
+
+static const struct freq_multi_tbl ftbl_gmac1_rx_clk_src[] = {
+	FMS(2500000, P_UNIPHY_RX, 12.5, 0, 0),
+	FMS(24000000, P_XO, 1, 0, 0),
+	FMS(25000000, P_UNIPHY_RX, 2.5, 0, 0),
+	FM(125000000, ftbl_gmac1_rx_clk_src_125),
+	FMS(312500000, P_UNIPHY_RX, 1, 0, 0),
 	{ }
 };
 
@@ -696,12 +700,12 @@ static struct clk_rcg2 gmac1_rx_clk_src = {
 	.cmd_rcgr = 0x68030,
 	.parent_map = gcc_xo_uniphy_gcc_rx_uniphy_gcc_tx_ubi32_pll_gpll0_map,
 	.hid_width = 5,
-	.freq_tbl = ftbl_gmac1_rx_clk_src,
+	.freq_multi_tbl = ftbl_gmac1_rx_clk_src,
 	.clkr.hw.init = &(struct clk_init_data) {
 		.name = "gmac1_rx_clk_src",
 		.parent_data = gcc_xo_uniphy_gcc_rx_uniphy_gcc_tx_ubi32_pll_gpll0,
 		.num_parents = ARRAY_SIZE(gcc_xo_uniphy_gcc_rx_uniphy_gcc_tx_ubi32_pll_gpll0),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_fm_ops,
 	},
 };
 
@@ -722,13 +726,17 @@ static struct clk_regmap_div gmac1_rx_div_clk_src = {
 	},
 };
 
-static const struct freq_tbl ftbl_gmac1_tx_clk_src[] = {
-	F(2500000, P_UNIPHY_TX, 12.5, 0, 0),
-	F(24000000, P_XO, 1, 0, 0),
-	F(25000000, P_UNIPHY_TX, 2.5, 0, 0),
-	F(125000000, P_UNIPHY_TX, 2.5, 0, 0),
-	F(125000000, P_UNIPHY_TX, 1, 0, 0),
-	F(312500000, P_UNIPHY_TX, 1, 0, 0),
+static const struct freq_conf ftbl_gmac1_tx_clk_src_125[] = {
+	C(P_UNIPHY_TX, 2.5, 0, 0),
+	C(P_UNIPHY_TX, 1, 0, 0),
+};
+
+static const struct freq_multi_tbl ftbl_gmac1_tx_clk_src[] = {
+	FMS(2500000, P_UNIPHY_TX, 12.5, 0, 0),
+	FMS(24000000, P_XO, 1, 0, 0),
+	FMS(25000000, P_UNIPHY_TX, 2.5, 0, 0),
+	FM(125000000, ftbl_gmac1_tx_clk_src_125),
+	FMS(312500000, P_UNIPHY_TX, 1, 0, 0),
 	{ }
 };
 
@@ -736,12 +744,12 @@ static struct clk_rcg2 gmac1_tx_clk_src = {
 	.cmd_rcgr = 0x68038,
 	.parent_map = gcc_xo_uniphy_gcc_tx_uniphy_gcc_rx_ubi32_pll_gpll0_map,
 	.hid_width = 5,
-	.freq_tbl = ftbl_gmac1_tx_clk_src,
+	.freq_multi_tbl = ftbl_gmac1_tx_clk_src,
 	.clkr.hw.init = &(struct clk_init_data) {
 		.name = "gmac1_tx_clk_src",
 		.parent_data = gcc_xo_uniphy_gcc_tx_uniphy_gcc_rx_ubi32_pll_gpll0,
 		.num_parents = ARRAY_SIZE(gcc_xo_uniphy_gcc_tx_uniphy_gcc_rx_ubi32_pll_gpll0),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_fm_ops,
 	},
 };
 

base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
-- 
2.53.0

