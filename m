Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232676;
	b=m+P5eqyZz380T7CT1n4dqfCiBN6LzeEa+060tJ3cdkK4YgENZutgQk6Ttc6BEPfJWi1P
	 mbQ3Gr0R9+IhbdAhokjBZfah/GGU9sZoONI2FWrcBmbUjPbv/epnCKrCeE80Jd4JYYPq6
	 NP4KSx/EniuyZrFgDGKyt61xKaY3/QgHE1fo22TK9sJKYDJZ2arW85gCLB8rpHuh6ZjA1
	 nUznTddvgBaOGpGxo2kHRcTdHYp+iO2SpmDG8w2FAZXvdpIV63lpxqJ5MniyINXqeCxs/
	 DZmIarI+saHX+T5K1v+BKl/12ymUQ2oPnTyd44RPT0lAOFyjHStUtMn12C54iVeceqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232676;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=8bEPNTumAWNMVIkP7mzI2JW1sTrDuPlma+EirpRvEV0=;
	b=ktcNzdmiSMJ539pByuapkunchtP5gScAKCKIJ2SFt1klFbStHCyKFnqs+22zRoueAdMS
	 Ou0Z+kJl2GAezdLYfbn4Y9er+pjqFDnminPRPzRZabh7bco2WcqeEwlzyhYhh+rCE9Td3
	 bslFGzCi87/rqOG+U48NhdjLKMCo0ucNsn9nBTnTUXDUVBCvNWlbf8nIJTLVWecH18Fv3
	 mGmG+5oKb+0m92nVNv2EOWiG77PKzkVMdpy1Adu6a5YsoV3lo9O+vXGzh+rRvqF/wTUZQ
	 H86Y09ogDc2IaNcQaiw1iPnL7n4N54vPvIadZauyVOswsHcw5QhMjHJxbIyJvvFjVqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=e2qA6+4w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B99606A32C;
	Mon, 14 Dec 2026 07:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B99606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=e2qA6+4w
ARC-Seal: i=1; a=rsa-sha256; t=1797232652; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=VFNRXkNzoq/HYXNsoBvShNjKoS7YN3iRWErtcl4f9VEhAJgcToimPoIm1BgYCzqJ2llkRB8FvOyWzhygOQaZVyPpGawfG5Kj4fNFNyqTd5DM9+5UVsUSSncmrCV3SrnFsvwNGYglS1iXv5cLGRnIDfVHhOxZY8SbQstQCSyG/rI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232652; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8bEPNTumAWNMVIkP7mzI2JW1sTrDuPlma+EirpRvEV0=; 
	b=EvzpX4tBBNPYpNNfjy1HtUM+nh0j9IWc5qnHWC1ngTcu8bpm7/6SS6yPPeOq6uVISswjK/3NDdEIwp4h1XXlEqCCmhweCaZnRLOvtpTnEa7qTby+QQnynq55BKySwoefDwb2pCnKPpjM97gpc2iCXSuYsDLqGjhxoa8YM1HH07w=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=e2qA6+4wxtTe722DDerArywldUclLOJWMlEGd8R1zWgD9MMJYNDG271adOrYNLNL76pb+PXKo3GrRF5U6fkTP0jp3F9VRw6kMPHtecqwAD9sZw1txy2dBAXYxWthgm0F4NppaCfZvldyG7wyWAB8GtaEX3N91UZsrcx22BeTW6U=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=8bEPNTumAWNMVIkP7mzI2JW1sTrDuPlma+EirpRvEV0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797232651694819.9071028038921;
	Mon, 14 Dec 2026 12:47:31 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:17:22 +0000
Subject: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on Camano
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
Message-Id: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
In-Reply-To: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add support for RPMH clocks on Camano SoCs.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/clk/qcom/clk-rpmh.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/clk/qcom/clk-rpmh.c b/drivers/clk/qcom/clk-rpmh.c
index 2c3c1a435cf1..08f2bf6f5c55 100644
--- a/drivers/clk/qcom/clk-rpmh.c
+++ b/drivers/clk/qcom/clk-rpmh.c
@@ -690,6 +690,27 @@ static const struct clk_rpmh_desc clk_rpmh_sm8450 = {
 	.num_clks = ARRAY_SIZE(sm8450_rpmh_clocks),
 };
 
+static struct clk_hw *camano_rpmh_clocks[] = {
+	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div4.hw,
+	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div4_ao.hw,
+	[RPMH_LN_BB_CLK2]	= &clk_rpmh_clk7_a4.hw,
+	[RPMH_LN_BB_CLK2_A]	= &clk_rpmh_clk7_a4_ao.hw,
+	[RPMH_LN_BB_CLK3]	= &clk_rpmh_clk8_a4.hw,
+	[RPMH_LN_BB_CLK3_A]	= &clk_rpmh_clk8_a4_ao.hw,
+	[RPMH_RF_CLK1]		= &clk_rpmh_clk1_a1.hw,
+	[RPMH_RF_CLK1_A]	= &clk_rpmh_clk1_a1_ao.hw,
+	[RPMH_RF_CLK2]		= &clk_rpmh_clk2_a1.hw,
+	[RPMH_RF_CLK2_A]	= &clk_rpmh_clk2_a1_ao.hw,
+	[RPMH_RF_CLK3]		= &clk_rpmh_clk3_a1.hw,
+	[RPMH_RF_CLK3_A]	= &clk_rpmh_clk3_a1_ao.hw,
+	[RPMH_IPA_CLK]		= &clk_rpmh_ipa.hw,
+};
+
+static const struct clk_rpmh_desc clk_rpmh_camano = {
+	.clks = camano_rpmh_clocks,
+	.num_clks = ARRAY_SIZE(camano_rpmh_clocks),
+};
+
 static struct clk_hw *sm8550_rpmh_clocks[] = {
 	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div2.hw,
 	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div2_ao.hw,
@@ -1156,6 +1177,7 @@ static int clk_rpmh_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id clk_rpmh_match_table[] = {
+	{ .compatible = "qcom,camano-rpmh-clk", .data = &clk_rpmh_camano},
 	{ .compatible = "qcom,eliza-rpmh-clk", .data = &clk_rpmh_eliza},
 	{ .compatible = "qcom,glymur-rpmh-clk", .data = &clk_rpmh_glymur},
 	{ .compatible = "qcom,halliday-rpmh-clk", .data = &clk_rpmh_halliday},

-- 
2.56.1

