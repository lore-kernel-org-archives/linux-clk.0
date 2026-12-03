Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309445;
	b=Pl7id9sM5k/U2iilvB1B8He9oLwpqWYugY72CBQp7h2X3TLebOJmi81A88bu037MSq0O
	 7co9ZCDYI4rMFjc5AxRDstBzHDTPCXxv9UUZa9IB61V7f/WJqew8P214lb0mNn4CWCDrZ
	 ADQYdF03vW+SvSRC+bE/FMEP7GPW9CyoGk9reb22WJUaRLCkCGU4yf7zcOvUnztGK+75w
	 t1qLICJl0V5FUIxXn647dj6m/XY6TzSlgJjwBCLBY5I/4i+aYySqUqUZu347E24y3alHA
	 4gUga8sUgFq5jjA3w/CdfRU4iPLVg4fJaDvD/MzzHSOYUrVyEwQX/FMl7ZG2GYeC6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309445;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nCmGo2+eQghAbE2fGYVOBS1mTAXo/arfkUZEC0Kh7nM=;
	b=5r1F4bwMy3/mWgwgDeAa9N/0wbOmbH7q5UEIq6eqw4qQP0Ro3483Qiwz5+vIhJDCsUdY
	 cZSc2n8jClIdlbNWX0g0VCt3YFgUbtsXpz7sccfHoZ3bzmP6bUp66hlRuQROBMEL0x7sl
	 cdA/acAHv56MeLuoRxmFFEJeWsLo61jDwU/kXeQbEQJvkCalyPMp4XdyTGUEzjRHnNnuZ
	 dTYtuXgxuX1rFGWd2AzdE7uil0NPrkj8ajsWQ4uUVj2RicS4QnHR2Wg7POfoRT5JsrM/N
	 pjQ/sLq4KTLgEYg4NoCLO7D1opWl5OlYgxVg6v2RpqMnNr6c9XFgTkDdpaVzR/VWSqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tp9uGYdz;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10523606A687;
	Thu,  3 Dec 2026 14:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10523606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tp9uGYdz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796309443;
	bh=AfTefROCpUsVKysfOXLxcehTf3gnTMX/YZn7pZG6a60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Tp9uGYdzzk69wXJ+9xsXoo2w1wX34ckAgmW0Qb5KiEzjPzRSHVO1kHCGlHWt83NB9
	 QbQp778vr7xjD8Zw1ObjQMCv5pPfYUk2CPHJGQb8mxAWPoJGyFCugVHGqKV7R+ljj6
	 mibz3G5qZdcP/c+j0wrPs+CEPww4vuj4Mp6+aoHAS/HVan6vEH4LtsXwJXlLqz4PAy
	 4EdjoYu2ZD2czs6dYzHteQLaMTjlWGbyPMvi1Y8vx45TMIaxGS3/tUD+4HeCV5kuQf
	 9+2FrWDjWLkwObPTkfSBXSL3S0ZeZVp9NkW4t9jeA/Ugi1EjFY36RDmR2+tKy3EJHY
	 ZkEduYXlhhHew==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id AA13D17E0E04;
	Thu, 03 Dec 2026 15:50:42 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 03 Dec 2026 15:49:59 +0100
Subject: [PATCH 2/2] clk: mediatek: mt8196: Add clocks needed for Ethernet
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
Message-Id: <20261203-mt8196-net-clocks-v1-2-c23567b55dff@collabora.com>
References: <20261203-mt8196-net-clocks-v1-0-c23567b55dff@collabora.com>
In-Reply-To: <20261203-mt8196-net-clocks-v1-0-c23567b55dff@collabora.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Richard Cochran <richardcochran@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 kernel@collabora.com, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6593;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=AfTefROCpUsVKysfOXLxcehTf3gnTMX/YZn7pZG6a60=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEYHAcSdFdGigZJYStZhbomnvPjuGSnBN8wyT3
 HWj4pIow9+JAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxGBwAAKCRDT67WWa7mR
 llZaD/9d6qYNSIPylpnWNC1C526S6DuuXHfiSPJ6SRV7mKmkmE4CkGJIpFJUWcf40P/fDdLQvrV
 3dDdm/f0jPdpZqdcd+1FmSuUzZW8pItZH8H8gEKn+Kr5ifXNvaw8+3LuxHSJi1Lr/aw2rLlhSm9
 UD21K8Dkjf6M+DR13xiElGD7WltALDJz3MvAjlV7MRJw2ONfvdgM2xaFX22Y6hsU03ITwKoi8jE
 k3NQlX3hcdp34SosnADlE9W5SVgh+VSboJdw7CVscVWhtA1+Wq8p0VF15XqeWjAp6c9KQT4FO0c
 ncYp/jQo+BRzhWnaZLDL0w7w9K0QzHQgzlKiWVwMUXsoQ5OIf566kG809hJettvjxVz+pALMo30
 gdhIK5KliRnReFj3qIxLqyWksFDGlyHCCUR5DsXGEvtx0YsfQyMOdCAxW22w1qxlzTonCyg6ZcD
 UDFN4Ve3A/+kRhNeEYV/23slCC02W0GQyqLUVjWuU5gMvxYXLdD3zBeHPCqRIXbSPXkZ7ZKU1Wx
 Q2xbAGxsZaCG/LKchLq00bkCotmQmUcNck7XaUEG9kGlKJ0Fch/e5Fwc85dUedotumaODFnlowx
 1Z9gbVQ9r6kGv4xVJAxWdMP3Y4elOdmqmCe9fzoBShZooIrArsedNO3Gu7Rsph48wDZC5F1ezJm
 O7DVvhP5xUBw3Bg==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

Add support for the Ethernet-related clocks of the MT8196 SoC, used by
the Ethernet MAC as well as both HSGMII PHYs.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/clk/mediatek/clk-mt8196-topckgen.c | 102 +++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mt8196-vlpckgen.c |   2 +
 2 files changed, 104 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8196-topckgen.c b/drivers/clk/mediatek/clk-mt8196-topckgen.c
index 6ace11ef6b694..90d03bdd426b7 100644
--- a/drivers/clk/mediatek/clk-mt8196-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt8196-topckgen.c
@@ -81,6 +81,12 @@
 #define CLK_CFG_19		0x0140
 #define CLK_CFG_19_SET		0x0144
 #define CLK_CFG_19_CLR		0x0148
+#define CLK_CFG_20		0x0150
+#define CLK_CFG_20_SET		0x0154
+#define CLK_CFG_20_CLR		0x0158
+#define CLK_CFG_21		0x0160
+#define CLK_CFG_21_SET		0x0164
+#define CLK_CFG_21_CLR		0x0168
 #define CLK_AUDDIV_0		0x020c
 #define CLK_FENC_STATUS_MON_0	0x0270
 #define CLK_FENC_STATUS_MON_1	0x0274
@@ -154,6 +160,14 @@
 #define TOP_MUX_SPU0_SHIFT			12
 #define TOP_MUX_SPU1_SHIFT			13
 #define TOP_MUX_DXCC_SHIFT			14
+#define TOP_MUX_SGMII0_REF_325M_SHIFT		17
+#define TOP_MUX_SGMII0_REG_SHIFT		18
+#define TOP_MUX_SGMII1_REF_325M_SHIFT		19
+#define TOP_MUX_SGMII1_REG_SHIFT		20
+#define TOP_MUX_GMAC_312P5M_SHIFT		21
+#define TOP_MUX_GMAC_125M_SHIFT			22
+#define TOP_MUX_GMAC_RMII_SHIFT			23
+#define TOP_MUX_GMAC_62P4M_PTP_SHIFT		24
 
 /* CKSTA REG */
 #define CKSTA_REG	0x01c8
@@ -219,6 +233,7 @@ static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_UNIVPLL_D5, "univpll_d5", "univpll", 1, 5),
 	FACTOR(CLK_TOP_UNIVPLL_D5_D2, "univpll_d5_d2", "univpll", 1, 10),
 	FACTOR(CLK_TOP_UNIVPLL_D5_D4, "univpll_d5_d4", "univpll", 1, 20),
+	FACTOR(CLK_TOP_UNIVPLL_D5_D8, "univpll_d5_d8", "univpll", 1, 40),
 	FACTOR(CLK_TOP_UNIVPLL_D6, "univpll_d6", "univpll", 1, 6),
 	FACTOR(CLK_TOP_UNIVPLL_D6_D2, "univpll_d6_d2", "univpll", 1, 12),
 	FACTOR(CLK_TOP_UNIVPLL_D6_D4, "univpll_d6_d4", "univpll", 1, 24),
@@ -232,6 +247,9 @@ static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_UNIVPLL_192M_D10, "univpll_192m_d10", "univpll", 1, 130),
 	FACTOR(CLK_TOP_TVDPLL1_D2, "tvdpll1_d2", "tvdpll1", 1, 2),
 	FACTOR(CLK_TOP_MSDCPLL_D2, "msdcpll_d2", "msdcpll", 1, 2),
+	FACTOR(CLK_TOP_NET1PLL_D4, "net1pll_d4", "net1pll", 1, 4),
+	FACTOR(CLK_TOP_NET1PLL_D5, "net1pll_d5", "net1pll", 1, 5),
+	FACTOR(CLK_TOP_NET1PLL_D5_D5, "net1pll_d5_d5", "net1pll", 1, 25),
 	FACTOR(CLK_TOP_OSC_D2, "osc_d2", "ulposc", 1, 2),
 	FACTOR(CLK_TOP_OSC_D3, "osc_d3", "ulposc", 1, 3),
 	FACTOR(CLK_TOP_OSC_D4, "osc_d4", "ulposc", 1, 4),
@@ -612,6 +630,48 @@ static const char * const sflash_parents[] = {
 	"univpll_d6_d8"
 };
 
+static const char * const sgmii0_ref_325m_parents[] = {
+	"clk26m",
+	"sgmiipll"
+};
+
+static const char * const sgmii0_reg_parents[] = {
+	"clk26m",
+	"mainpll_d7_d4"
+};
+
+static const char * const sgmii1_ref_325m_parents[] = {
+	"clk26m",
+	"sgmiipll"
+};
+
+static const char * const sgmii1_reg_parents[] = {
+	"clk26m",
+	"mainpll_d7_d4"
+};
+
+static const char * const gmac_312p5m_parents[] = {
+	"clk26m",
+	"net1pll_d4"
+};
+
+static const char * const gmac_125m_parents[] = {
+	"clk26m",
+	"net1pll_d5"
+};
+
+static const char * const gmac_rmii_parents[] = {
+	"clk26m",
+	"net1pll_d5_d5"
+};
+
+static const char * const gmac_62p4m_ptp_parents[] = {
+	"clk26m",
+	"apll1_d3",
+	"univpll_d5_d8",
+	"apll2_d3"
+};
+
 static const struct mtk_mux top_muxes[] = {
 	/* CLK_CFG_0 */
 	MUX_CLR_SET_UPD(CLK_TOP_AXI, "axi",
@@ -913,6 +973,48 @@ static const struct mtk_mux top_muxes[] = {
 		dxcc_parents, CLK_CFG_19, CLK_CFG_19_SET,
 		CLK_CFG_19_CLR, 0, 2,
 		CLK_CFG_UPDATE2, TOP_MUX_DXCC_SHIFT),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_SGMII0_REF_325M, "sgmii0_ref_325m",
+		sgmii0_ref_325m_parents, CLK_CFG_19, CLK_CFG_19_SET,
+		CLK_CFG_19_CLR, 24, 1, 31,
+		CLK_CFG_UPDATE2, TOP_MUX_SGMII0_REF_325M_SHIFT,
+		CLK_FENC_STATUS_MON_2, 16),
+	/* CLK_CFG_20 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_SGMII0_REG, "sgmii0_reg",
+		sgmii0_reg_parents, CLK_CFG_20, CLK_CFG_20_SET,
+		CLK_CFG_20_CLR, 0, 1, 7,
+		CLK_CFG_UPDATE2, TOP_MUX_SGMII0_REG_SHIFT,
+		CLK_FENC_STATUS_MON_2, 15),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_SGMII1_REF_325M, "sgmii1_ref_325m",
+		sgmii1_ref_325m_parents, CLK_CFG_20, CLK_CFG_20_SET,
+		CLK_CFG_20_CLR, 8, 1, 15,
+		CLK_CFG_UPDATE2, TOP_MUX_SGMII1_REF_325M_SHIFT,
+		CLK_FENC_STATUS_MON_2, 14),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_SGMII1_REG, "sgmii1_reg",
+		sgmii1_reg_parents, CLK_CFG_20, CLK_CFG_20_SET,
+		CLK_CFG_20_CLR, 16, 1, 23,
+		CLK_CFG_UPDATE2, TOP_MUX_SGMII1_REG_SHIFT,
+		CLK_FENC_STATUS_MON_2, 13),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_GMAC_312P5M, "gmac_312p5m",
+		gmac_312p5m_parents, CLK_CFG_20, CLK_CFG_20_SET,
+		CLK_CFG_20_CLR, 24, 1, 31,
+		CLK_CFG_UPDATE2, TOP_MUX_GMAC_312P5M_SHIFT,
+		CLK_FENC_STATUS_MON_2, 12),
+	/* CLK_CFG_21 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_GMAC_125M, "gmac_125m",
+		gmac_125m_parents, CLK_CFG_21, CLK_CFG_21_SET,
+		CLK_CFG_21_CLR, 0, 1, 7,
+		CLK_CFG_UPDATE2, TOP_MUX_GMAC_125M_SHIFT,
+		CLK_FENC_STATUS_MON_2, 11),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_GMAC_RMII, "gmac_rmii",
+		gmac_rmii_parents, CLK_CFG_21, CLK_CFG_21_SET,
+		CLK_CFG_21_CLR, 8, 1, 15,
+		CLK_CFG_UPDATE2, TOP_MUX_GMAC_RMII_SHIFT,
+		CLK_FENC_STATUS_MON_2, 10),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_GMAC_62P4M_PTP, "gmac_62p4m_ptp",
+		gmac_62p4m_ptp_parents, CLK_CFG_21, CLK_CFG_21_SET,
+		CLK_CFG_21_CLR, 16, 2, 23,
+		CLK_CFG_UPDATE2, TOP_MUX_GMAC_62P4M_PTP_SHIFT,
+		CLK_FENC_STATUS_MON_2, 9),
 };
 
 static const struct mtk_composite top_aud_divs[] = {
diff --git a/drivers/clk/mediatek/clk-mt8196-vlpckgen.c b/drivers/clk/mediatek/clk-mt8196-vlpckgen.c
index ee88dc4a231af..95d65d4e52045 100644
--- a/drivers/clk/mediatek/clk-mt8196-vlpckgen.c
+++ b/drivers/clk/mediatek/clk-mt8196-vlpckgen.c
@@ -169,8 +169,10 @@ static DEFINE_SPINLOCK(mt8196_clk_vlp_lock);
 
 static const struct mtk_fixed_factor vlp_divs[] = {
 	FACTOR(CLK_VLP_CLK26M, "vlp_clk26m", "clk26m", 1, 1),
+	FACTOR(CLK_VLP_APLL1_D3, "apll1_d3", "vlp_apll1", 1, 3),
 	FACTOR(CLK_VLP_APLL1_D4, "apll1_d4", "vlp_apll1", 1, 4),
 	FACTOR(CLK_VLP_APLL1_D8, "apll1_d8", "vlp_apll1", 1, 8),
+	FACTOR(CLK_VLP_APLL2_D3, "apll2_d3", "vlp_apll2", 1, 3),
 	FACTOR(CLK_VLP_APLL2_D4, "apll2_d4", "vlp_apll2", 1, 4),
 	FACTOR(CLK_VLP_APLL2_D8, "apll2_d8", "vlp_apll2", 1, 8),
 };

-- 
2.53.0

