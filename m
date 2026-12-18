Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583459;
	b=OfbgdttQoohUxcCPh1hocW9uXXVJzu3BNlQjwwxVndRcGe4ekrIbdtt4giqqLE0emh5A
	 3DghEuzNCFY6qKVQEbHB0eNRfaf1adPuj7Hta115T6DH0sEP2Gv5J+3L1xl6aHxoEzi4c
	 2JEz8ZJ+JHDMDAIZhfYzoiJzzysAK9ht5fD92hrpdbn0fopPQpMdYlhSAmpzvbFG/AUtr
	 EDQO2SZjJr5ogZWV0v+xG2kHYq6BGq809v5Qf4uKU0hu5xpooTUebZ7wh3HobbgZ31J6e
	 1Z/ZeVduoRLCiDn+LXVmLIpK9vnnE/u0inQdElc+jAKvaBDknuk5P76p78fE8K4UExA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583459;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=yQMXdswZYLyVi7B4jh8MJV5SusiUB1xyO29v3UhPmi4=;
	b=I4M14Jx/ika3WoCQwtqE/XmwQAiogIE874U9PKH7zo6So7G969GlQz+K/5y8Avm0f717
	 VU8NQE0hQOmQAQxv4ZpJu27GEjEZsnmeUs2YNUauPo+gN8UQsmUJsmneImBzuZuuYwuLS
	 i042+weLteOOevJjI7+wKe9RkMW4ByIz2soZyhMO1jUdnf6TK5XvglRF5bs8q9Q7F59kU
	 XFZEfxcaX0A4Cr7L0jyVfZmbQtnw5hphWkBZ5/eY0j6TogwRNM54l6VwsKH6rM3ScyY00
	 jiTdP4DFsUPEEtx22nww6grvMcbZH4oy4FmtDIfEEp99c3vSznEP+DgRWeWuiPvqAtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="gG/eqlrC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DA660A2616;
	Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DA660A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=gG/eqlrC
ARC-Seal: i=1; a=rsa-sha256; t=1797583435; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZD0JckjhHjO1KXzhTwxixlBk7Usy9GTdy8GMcMOQYuOhSGW/qCX0yDHuxLl3mmgA7K/grwWD1Vs7NS1seVTiR36snQdnIK/tGcU3cdmHvHPEzMmlXPBbB33Sb/lABPZFGPCzQw99+VAByGzME++kE9cLpgsD8/QPNmg35R8A0nE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797583435; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=yQMXdswZYLyVi7B4jh8MJV5SusiUB1xyO29v3UhPmi4=; 
	b=MHg/zukM95WmBx6ZdYl4zzPxV6FavBNAvI84fKHVR6Cc21Nc+z2RzQTl97HGg5cH4pbpBHFvtoW4wPK4T1MAs9sauOAJKUvi1Vi6rrox8LS66HqI+XUx0zBH4hD+tU3JB7T0aioH+tii76XCz+hkRyzj+C9yOf3bAOJqtQRxPgU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=gG/eqlrC5aFa87ag/B2GwYXD4tnIwpkCcwRBUxMNn7uXKNuvx+4vwWZG1ysLdrIBTzfyNHxGYTchy7i3wTjlFdXNb0ptPUK0k0YSdSwTeYydIKvFSPMtYPSugh7q3fpaXJdhDh6b3yquIoP542fhWU1h1/N0d7k77N3VC/KnK1k=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=yQMXdswZYLyVi7B4jh8MJV5SusiUB1xyO29v3UhPmi4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797583433733802.1407789064705;
	Fri, 18 Dec 2026 14:13:53 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 08:43:48 +0000
Subject: [PATCH v2 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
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
Message-Id: <20261218-camano-clk-v2-4-7c392a88448d@inferno0230.in>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
In-Reply-To: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add support for RPMH clocks on Camano SoCs.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

