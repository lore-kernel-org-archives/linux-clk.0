Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436819;
	b=liWb7jWbkYsJJ5ML7iwdMq9IUT/Zj+ciDvA06IhwB5Yw7vnz34qgttmrLX07BQz9Qndo
	 bmKSdbVQVbggt0vXlH+VJxWsDYPFUhJXk44qXEY+u7aj5qHJygZjoQHYuP+IXEHjMIPwy
	 ePVFFsLD3xDHYfnrnXkKqAPBFPRLTXmRNCNjCAEV7J3QbfYpAyivcLgzYYZ3nIv2JnrHv
	 /J4NdS+uRrGzFQC13tUh/JRT+xHbqxrT7mqZFeHN3sYyqMLXOb85nmU8qcdyba8k9DZSW
	 aDhZXUI5r9FQAvjtAYStQ2miCEFmfv0GKamL022Oo9ujkr5HsEn4XV2Z24yrr8jkbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436819;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=k1DiKHssGMKoVLoIEwtB97dHBZpRJrzveNwbpCBbbOo=;
	b=nHp61rrX41m4Cmd6TlFROXaRpE3qz9Oj9uVfA8Ckqs6rrwjRHpwg+DiL/HBrnHonCnbZ
	 l5cWua8M5YEBGpUVGLh4XqWiipwSltIz4QBpbLSzCOyBlHUpV4uJqKwTYGbOaEQCudafN
	 LOlUFoTkLWf1xOshMre5V3L9KAD0Q0WW2goBcwLxszLSe5qes4KTtXL6v9Cp7nIxTb3rB
	 i9F+md6XQPbvQzWZNSwwAbw9jIqNU6pkbm7P3RcJaiXkFP61cUG1Z6upvFCOkdVljtM8V
	 76Dq8Sk5g+r35c4ZxRotXjuDtjRp0oj/tOuZasqpl6SyTXl7T4ynpzpBVxt4yo8ElYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65D19606A31F;
	Mon, 28 Dec 2026 05:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id B404985E;
	Mon, 28 Dec 2026 11:16:54 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Date: Mon, 28 Dec 2026 13:44:58 +0800
Subject: [PATCH 4/4] clk: qcom: rpmh: Add Netrani clock resources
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
Message-Id: <20261228-netrani-clock-v1-4-72194960bb04@krgm.moe>
References: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
In-Reply-To: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Dra <oss@bydra.dev>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, SignKirigami <prcups@krgm.moe>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2104; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=rBHSVUav6dsJQnJX6pOXws0oSR+8N5IQRmVcCkk67qE=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrMfdub2c0WWlgwE7Y3cVYJlx0WFPLe/6Xf5qfx
 nlpuncFB6SJAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCazH3bhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmMB7gv8DbJ55u8/rEcE6l+FsQeYEfadJFAhBqj
 lPYc/3H/gDCLB2rryexJZUJpayFoNdpgwfAguwVQdHrXPwmsrU3OqhteIJBthQJwvSMoQ5+pBD/
 +ILRIScueB2HZXrQnNvTtgWA+u058zpTGOVA9rsEdY/GqLE+t6rvtTrytH28Qw7JcZi06HZi3RE
 OI+aYHjNgkTG6r9C2dIFLMaEXn+GQbEfNdiXUwOmGBgNwVek1hyY1FZ9HRCEGScRMfl2VxvUDSu
 YCM0OC3r92eZkpNBXfq8Y36Ekx+sheLSX/QnmCZJL+7Gv3XMAzrg2QPkLmlQxSc+tThrXPza7SM
 VEJz/4fKO3dwfxBvfFOg8kFLf8hfvEYD7T+U+zmv58IBfFPWK981nQrWRRpmtoVKU+c0Mmi/fXW
 PJZZySi5/NyYc/6rCCVVd4wzGuEameCzDQRprVulJFDiG+7GDBDOhdsCYL5p0u5m6zYUt+4ze0d
 2Pl/nexvdIl4UPRFF3qG1ogETkiXr2T
X-Developer-Key: i=prcups@krgm.moe; a=openpgp;
 fpr=520A5276CE39DC51D354D0515D1D389B76BA6263

Describe the Netrani XO, line/broadband, RF and IPA resource clocks.

Signed-off-by: SignKirigami <prcups@krgm.moe>
---
 drivers/clk/qcom/clk-rpmh.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/clk/qcom/clk-rpmh.c b/drivers/clk/qcom/clk-rpmh.c
index 2c3c1a435cf..9a067d5af94 100644
--- a/drivers/clk/qcom/clk-rpmh.c
+++ b/drivers/clk/qcom/clk-rpmh.c
@@ -520,6 +520,27 @@ static const struct clk_rpmh_desc clk_rpmh_sdx55 = {
 	.num_clks = ARRAY_SIZE(sdx55_rpmh_clocks),
 };
 
+static struct clk_hw *netrani_rpmh_clocks[] = {
+	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div4.hw,
+	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div4_ao.hw,
+	[RPMH_LN_BB_CLK2]	= &clk_rpmh_ln_bb_clk2_a4.hw,
+	[RPMH_LN_BB_CLK2_A]	= &clk_rpmh_ln_bb_clk2_a4_ao.hw,
+	[RPMH_LN_BB_CLK3]	= &clk_rpmh_ln_bb_clk3_a2.hw,
+	[RPMH_LN_BB_CLK3_A]	= &clk_rpmh_ln_bb_clk3_a2_ao.hw,
+	[RPMH_RF_CLK1]		= &clk_rpmh_rf_clk1_a.hw,
+	[RPMH_RF_CLK1_A]	= &clk_rpmh_rf_clk1_a_ao.hw,
+	[RPMH_RF_CLK2]		= &clk_rpmh_rf_clk2_a.hw,
+	[RPMH_RF_CLK2_A]	= &clk_rpmh_rf_clk2_a_ao.hw,
+	[RPMH_RF_CLK5]		= &clk_rpmh_rf_clk5_a.hw,
+	[RPMH_RF_CLK5_A]	= &clk_rpmh_rf_clk5_a_ao.hw,
+	[RPMH_IPA_CLK]		= &clk_rpmh_ipa.hw,
+};
+
+static const struct clk_rpmh_desc clk_rpmh_netrani = {
+	.clks = netrani_rpmh_clocks,
+	.num_clks = ARRAY_SIZE(netrani_rpmh_clocks),
+};
+
 static struct clk_hw *sm8150_rpmh_clocks[] = {
 	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div2.hw,
 	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div2_ao.hw,
@@ -1163,6 +1184,7 @@ static const struct of_device_id clk_rpmh_match_table[] = {
 	{ .compatible = "qcom,kaanapali-rpmh-clk", .data = &clk_rpmh_kaanapali},
 	{ .compatible = "qcom,kuno-rpmh-clk", .data = &clk_rpmh_kuno},
 	{ .compatible = "qcom,milos-rpmh-clk", .data = &clk_rpmh_milos},
+	{ .compatible = "qcom,netrani-rpmh-clk", .data = &clk_rpmh_netrani},
 	{ .compatible = "qcom,nord-rpmh-clk", .data = &clk_rpmh_nord},
 	{ .compatible = "qcom,qcs615-rpmh-clk", .data = &clk_rpmh_qcs615},
 	{ .compatible = "qcom,qdu1000-rpmh-clk", .data = &clk_rpmh_qdu1000},

-- 
2.56.1

