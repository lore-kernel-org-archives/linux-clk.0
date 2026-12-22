Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797910918;
	b=PpOaZwibjURDAs5/tusKGqDntGVjiyG5DfBE8TgYbtpSfCzulnB2ztghhZycoojfAT0n
	 yvSqNcPsbGV5XZiEgoWA5uBni/uvbp24BK+XRr7cC0z8wfsdpQrvKVQ6N8clUiWoG6z3J
	 tsdz/geqQmbIBtxI6tj6Epp5IYvQEc0hHeUtl8h70vLydKQx8G97rotHjROG8EgTKX0w7
	 sT8CwYdYpYT8+5OYuB3/0FuICe+HnDX8fgTAmMpg5g5ptEvUvexJZGZyYmCfHZPP53Q7X
	 nUiSXQ7yx2HXYFi+4G205agHbcTXMmRARXb1w/OfUSYlIySF//zOU7u+c6epcG2kHMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910918;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=0+d7bXZV7ps4x0uTju6T+LA3tRWQIRhRuMOz4l4XwTI=;
	b=af3hW36qycgYsxMQMC2bK5M+M8+wlDxmVtpMyI4Kf/68S1n82EWY3zjsxmpl+/Xjei3B
	 FXLnca/mOq23BPQt63Id6E6+e7GvLnWGL4LuwWSgq8uWqx8d4PAvtAf+48YTRldsL0Lde
	 bgzBIL016hDwOShWUFOlcIn3dvvbFrEvBFyPkOpgnMqD+AIG0Bnj38aO+JRo3Jpl8llGc
	 AnD3z+RDHOH8gJ3Amng/xQc6ov0GSKxy5REnnki3EiwQZiigNEV3SdqEdo4JFMnyjwTbg
	 eSB9Ty++b3R851eIz8WB3NWjcc85RNkbKZ65hbyuOXiHWKsrCKw4WM1zA96/jjJB9rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=cBdGLpq+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34C0606A33B;
	Tue, 22 Dec 2026 03:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34C0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=cBdGLpq+
ARC-Seal: i=1; a=rsa-sha256; t=1797910882; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=LlWfzHbjqR5KH+WQOYFrRMDawgZEO/D9PebUXqsKXiwUYMNbFiIDs4976Lp6tZzv15jKOK7p/qABBEP1oxp5PY+Rl6XQHgZlMxTQFBEN3pDwbf0BaOw9hvEJ7nTmCDdBVw2sMV4NOMwBpUmNBtOVwEleDILKQDZXdznvzmRjVnY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797910882; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=0+d7bXZV7ps4x0uTju6T+LA3tRWQIRhRuMOz4l4XwTI=; 
	b=J/VLLJ4Jgm57PM/VDrB1CnG8ZtgPoMpFYFKuL9OwZ0y/Jo+tpQ9ZllXCgrbd8utihOl2xec81tdnUDdDRvm2IoBI0kUJv6+VSIyuqPV8lT4vxVzKYD0yO9lfEhXNqEssl4pV1vOt/Vxcgo4CG4xNS49Sr9KweJmBw2SfVp0c9ac=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=cBdGLpq+NKDR2QSHG314fg6LlK6e/FjJB/BjSk1fouCRXq+5Q0K1dQjxdd0wLZyIRv+br1C4XLPfADYpU1UWFHgAZE1aW/qVkcBAKGNoie88YfzXinV2hIOvyxv93V1Rt4blJ/KgGUQA13hpnSQCDWCbZ2wLFSMpdd3Z6PHdZxE=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=0+d7bXZV7ps4x0uTju6T+LA3tRWQIRhRuMOz4l4XwTI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797910880967761.5468692574386;
	Tue, 22 Dec 2026 09:11:20 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:41:07 +0000
Subject: [PATCH v3 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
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
Message-Id: <20261222-camano-clk-v3-4-da92da0af85d@inferno0230.in>
References: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
In-Reply-To: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add support for RPMH clocks on Camano SoCs.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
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

