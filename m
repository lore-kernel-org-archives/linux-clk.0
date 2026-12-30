Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609831;
	b=CoJSLCPTn/qlMXgZuZmLW7v7L/rwgriDPyX8sU4Hp7fggRoMA4K51eII9D22OhyzgYUQ
	 t1TP9qD8xcYa9mfu024IMO0v8uwnNNDqhZmi5wZQoSVvJA+a2BdWAJFzCI072lzEoHbBJ
	 W1GGrGsUSc39nOCDV0PDGADl7eIFGHZ6Ajjw09i7P4zluCRHls2hWrQpfzoR4OiwAAajW
	 c6ibwwAvzDpD6Hnfs1g1g9A+JBuLF1+upT0/E0Z8Z8nEz1+CvPgyJemeHG1HsHh7ur9l8
	 R3XbrFYEh6XxhY+EAvdeTukkmrIY3pVHBcnZWVnMjVDUM7W7vlzy1WjVubV8w/sfC+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609831;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=k1DiKHssGMKoVLoIEwtB97dHBZpRJrzveNwbpCBbbOo=;
	b=wDCv2N+YCkqL6inKac7b6RyehG8XuwJY1MewH6aG9gTIontFMcQCiEvsbsNVhzUcvNOr
	 sQ6p36ZTvm2yLmbNo3uRDPzENd9bU1CrXMLTwOZaxMBVw/PsKr5LLQG+SMaK2bxUaPaYl
	 /Ti0QL0tXmja4cshKcJ0c6vBcmV6idNhgtX2mvSKj3zljkfMvEuu6JvSbpQRN/dMlL3zg
	 5mzsqhmIcbTGnApek4f0DL3pv9kfBgyAYRcq1s/r5T8E8tiP3OUEuFFWAJZGx+Hl/12IB
	 klHmHJywyXvp1nIXEE/76JNdQJIXqNtNMCkPf6sO7k8rU0tepannY/GkpzvbFv6wcXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B11AA606A31F;
	Wed, 30 Dec 2026 05:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B11AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id EB75982B;
	Wed, 30 Dec 2026 11:20:26 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Date: Wed, 30 Dec 2026 13:48:24 +0800
Subject: [PATCH v4 4/4] clk: qcom: rpmh: Add Netrani clock resources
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
Message-Id: <20261230-netrani-clock-v3-v4-4-d9c833c70099@krgm.moe>
References: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
In-Reply-To: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, SignKirigami <prcups@krgm.moe>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Dra <oss@bydra.dev>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2104; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=rBHSVUav6dsJQnJX6pOXws0oSR+8N5IQRmVcCkk67qE=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrNJtC+PURqYleSjHU0lqM2Z3YspKfv3OmxLYhc
 PX/2aV9H8yJAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCazSbQhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmPIkAv9GjVw1ga3n9HFXm6rXfokPQzrgpEQjZp
 g/M31KuYE3lWqOlpP9Ytavj7dTPxo+y5z0Z8RPlVyCMql1ASmkUy35HAuVyHE67TjryIhclD4Y0
 Fj9nB94Osc4b55djtEFstQ4yAyDjSNZviJB0ZPbzqXwEboIHx069MWFs1kHwxK3aDU9CN/wbz/D
 3ifdMROQu9+Db6jmgzLiuKcq1JIvqrgoET4n7o9YkEDTFGIkB91ohdhNRD+C2Woca2wPWG2v53R
 vKZZGYFFpTt121TxspdoxRlh2jSeMu58R7Sn5GLHrEQg7wgP/j9OaPb2085KSeBjo+mbL6gJcbm
 ZPO7ay3eB9gBngkzdb4Ru1LE0dRDwPcrXG/8EAWvq+lwdQrIYeVsYGf2guqjy8lXTmsuPhlOXuK
 o5EBVfX4bQ9T0rj4bFtPiH1NWg2isQNKjCj8HD8HdZ6AF8uI5mDr0WKdFiajkpwDNdHk2YY+HJ+
 93kW2Eqz1+44DUBQOBg3uPZV+ZFJTN2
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

