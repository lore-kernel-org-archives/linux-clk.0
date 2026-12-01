Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133142;
	b=DRdLKMghI0Z/kzFbpkDBGYA+MLUpfVata7RnJXVWS7Zjhl5Iml88JwumGfliLX9C9zVw
	 wfbQWqnPQAftuMt1cSDvkQJihKG2KZQJLamiYuXf+sFLWC75Q8Nd2C49Q1n07ZAno3IPi
	 GUXx5xe7xozbGv/g839BUnIsQP2DTkN1v7m07fJ012a+X7wF0qp6OUH4gIl4ej1TF9enw
	 L1H0UWPborxdr3+WyxOBVoyLplul5l5+GVV3dnDejw2vvj0ZU8q6X1HG+Tbr9d1sFiAM0
	 VNMwYdPofQMPrPm1V7H9RMbRM3T01b+N8XsoKdKoM9/7EFEipJVZ162qk/OW5nyqU6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RDBKIVkXKYLRAoZHBaBmQfYclAHv2hjf9weDvDDeI8Q=;
	b=yM+b71YnF1ph1OpPj7uLdS/WUWniiYQ4sAAbFH1SDweGl+fdFan+CpD8fiy4uANkKHVT
	 kqIjAVeh9Skqi30VzMCwgMeX+43jzNtTJPV5kDGoFqY9qDq0g95c9EhXvfgzIviOKkMDd
	 CdUsANmQpmuv2nPmw1DE97sMUWo9zd/GArLDQuJrs4j4seOlMjn8AU4ILpkIeh31sK3l2
	 4QrWvrzhQvdx6zjDQAubq/G7UNPckaiuv1Ne+THwpR7eIdg4GssZ3kLQLoNEn3Gl/g99R
	 2d/m+gQClA1NC/RiYNqooogvOk7q1aEhGNwxCY8GsWW04kBzZcQjn9ILU/i3OsQ4oxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qwADozuk;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767F1606A327
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qwADozuk
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386cf1041cdso11730669eec.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133142; x=1796737942; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDBKIVkXKYLRAoZHBaBmQfYclAHv2hjf9weDvDDeI8Q=;
        b=qwADozukbm+Uc1roHjXcV/IgiMzAIIfzMLGS+OHywpuW+J73srArl9HK2b6ZbW7opG
         QmgwC4bpOz6H+xtyGGeZzueG4JbuvfjaY78U7dc7xaU4X7oNOm8sNsZWjMowhmyknsOu
         m5yDJI3+V+jbtWaYCv4YTXLbea26ozFU6rUL21nMr/KxSQqqw/8U8KxCi4oXPptNwYs7
         otizh3tN/BwIbI3jREBNQlAKBzSq1Y6szxkauZymSNMmcP1cPSEo8WVqIp1ymOwUV15t
         mJj1dzPk4+umHdJK7/65ndE36RpjQN9cxc5cCPVIuHM38PiOGQeTR4wDUxUc5fiM4Kkv
         aYqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133142; x=1796737942;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDBKIVkXKYLRAoZHBaBmQfYclAHv2hjf9weDvDDeI8Q=;
        b=mALwdhDW2532T1aYrOCX2GtJ/do02ZpfHas1DAMqpUNV1Xz1U0/bMiXpDNJ1xZ6YRN
         i8YdX/ODNYE6ZXVj7czCIa4xJZzGeE4V9qLRTEw0XmwosDEUrrvFPX7pTpKTXx4Zvzrj
         ydQf0YWXcr0sIhrwKpL1vhaW2F3Ls9aDwBqbEYbfhRRgQKwnntfLgZz37FJtBY2K9Ydy
         KOv3ajC6Wsdv3REVehnR5vNYBvswxbe1JnqjgLYI4sIgq/bqrLal5knPVsft4NpMd1hJ
         u6+QdxnbfeXj6KB9J00puud/k1pEaw9pNRGY6XpBni0r1X/zqk3JbipMcoi7n2yD5IYU
         8vjg==
X-Forwarded-Encrypted: i=1; AL+hErE4XX3lX+kOwTH4obWVGa8xC39mnvWanpPJGBiXCvkIwuPIIOGqSKJJHHPJsB150cvsGZUSjWNtROw=@vger.kernel.org
X-Gm-Message-State: APuU4Z87jtMNaAfWTZzUlOJVh6edOgqdqNw6tamIzojMdJYV3QIOTPnW
	jJ0VKwJ7v+ZVmm3AyNYzsabzLLaEIpxhLhd+mYG4s+ZrGeLUNpQY/01/
X-Gm-Gg: AZFdTZfKugYDI0WGDG50rIt20cAp2vHaKrF/0bq199m2po6Qz9OqO8fbTcvfNUZwI4R
	890PnBUcRCbq7NM2D7ss33enEmnE6ZBTK5yDLyhdstJQH/a8OyQpniy21D3UDaiMOOOXG24E4Hu
	qgf/S32TE9CL9pmIu17fir+/HPwpp4u82T/+c4DdEt5Wc6Znbs0DUz3oYt8GQThbfD/zsCeLLGC
	EoFwilu0bATROweOiz9zLR2RtdslSSYtKcUkShBnTa90W8kVZLVT18sVP3mYTnW4qTIRfjZv6s2
	4j6ZBAoIPCYmIGmJT/zgMt4sQEin4xgZ1GJiDPxOf9zu1/USn7B7PN6cIDiDNSPDYSmphNc78fG
	rMwfe8Ig7IU/oocpsRdmgiNSCFDR9rv6K7s7H+HpyTHGEbtH4DAHhhmbV6UwJo1A437hO8Fezcl
	UrL7Eq2QJpQi+WGZO6FV2JUNgedv9WmiQkFNbfmDBHJHM+lqOdxTUl092pt8I+UCNxZOM3Li7qZ
	jFhday3indeZGgP4KC6e+6/PIEALMFBDDPO2IwWX3DeoVUo/CtcMZHR0+4YGlJC0Yl5SLgBZHBn
	/t+/jv/Mi5Hi7SHq41naoAbRO/pC3WQHIi0qTQ/P+En5T/nWuR6wi4HT8UVPz9gQCt0ZkQJOyOc
	GBis/Rnw=
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr33861863eec.5.1796133141456;
        Tue, 01 Dec 2026 05:52:21 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:21 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:39 +0000
Subject: [PATCH v17 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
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
Message-Id: <20261201-sm7250-v17-3-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=4287;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=BMNSit8F5LcAhVgn4e8o4yk/Hxl195RzEzzfMoC2p38=;
 b=9Od/I2FjOr2tdw8nstSURwaRzgSAQnZ8dWtge4N5how4evs5KFDeIbMlLr1vbUwW/LzKrw/B3
 RLScVGP/uJPAXzYHD+m/svVBF/yUOv77ZT1lxLfRJerXofGD2uYrB2a
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
LMH_CLUSTER1_NODE_ID.

This assumption only holds true for 4+4 big.LITTLE architectures like
SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
not register its interrupt domain, which in turn causes dependent
drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
fw_devlink.

Address this by introducing an SoC descriptor structure (struct
lmh_soc_data) and an explicit mapping table (struct lmh_cluster_map)
associated with of_device_id match data. This encapsulates both the
algorithm enable flags and the CPU-to-node mappings per compatible
string.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 63 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 15 deletions(-)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index 6bfe25021..d796fbeae 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -94,19 +94,53 @@ static const struct irq_domain_ops lmh_irq_ops = {
 	.xlate = irq_domain_xlate_onecell,
 };
 
+struct lmh_cluster_map {
+	int cpu_id;
+	u32 node_id;
+};
+
+struct lmh_soc_data {
+	unsigned int flags;
+	const struct lmh_cluster_map *map;
+	size_t num_nodes;
+};
+
+static const struct lmh_cluster_map cluster_cpu04_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
+static const struct lmh_soc_data sdm845_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+	.flags = LMH_ENABLE_ALGOS,
+};
+
+static const struct lmh_soc_data sm8150_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+};
+
 static int lmh_probe(struct platform_device *pdev)
 {
+	const struct lmh_soc_data *soc_data;
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct device_node *cpu_node;
 	struct lmh_hw_data *lmh_data;
 	int temp_low, temp_high, temp_arm, cpu_id, ret;
 	unsigned int enable_alg;
+	bool found = false;
 	u32 node_id;
+	int i;
 
 	if (!qcom_scm_is_available())
 		return -EPROBE_DEFER;
 
+	soc_data = of_device_get_match_data(dev);
+	if (!soc_data)
+		return -EINVAL;
+
 	lmh_data = devm_kzalloc_obj(dev, *lmh_data);
 	if (!lmh_data)
 		return -ENOMEM;
@@ -139,24 +173,23 @@ static int lmh_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	/*
-	 * Only sdm845 has lmh hardware currently enabled from hlos. If this is needed
-	 * for other platforms, revisit this to check if the <cpu-id, node-id> should be part
-	 * of a dt match table.
-	 */
-	if (cpu_id == 0) {
-		node_id = LMH_CLUSTER0_NODE_ID;
-	} else if (cpu_id == 4) {
-		node_id = LMH_CLUSTER1_NODE_ID;
-	} else {
-		dev_err(dev, "Wrong CPU id associated with LMh node\n");
+	for (i = 0; i < soc_data->num_nodes; i++) {
+		if (cpu_id == soc_data->map[i].cpu_id) {
+			node_id = soc_data->map[i].node_id;
+			found = true;
+			break;
+		}
+	}
+
+	if (!found) {
+		dev_err(dev, "Wrong CPU id %d associated with LMh node\n", cpu_id);
 		return -EINVAL;
 	}
 
 	if (!qcom_scm_lmh_dcvsh_available())
 		return -EINVAL;
 
-	enable_alg = (uintptr_t)of_device_get_match_data(dev);
+	enable_alg = soc_data->flags;
 
 	if (enable_alg) {
 		ret = qcom_scm_lmh_dcvsh(LMH_SUB_FN_CRNT, LMH_ALGO_MODE_ENABLE, 1,
@@ -231,9 +264,9 @@ static int lmh_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id lmh_table[] = {
-	{ .compatible = "qcom,sc8180x-lmh", },
-	{ .compatible = "qcom,sdm845-lmh", .data = (void *)LMH_ENABLE_ALGOS},
-	{ .compatible = "qcom,sm8150-lmh", },
+	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
+	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, lmh_table);

-- 
2.43.0

