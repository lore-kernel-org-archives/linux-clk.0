Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128748;
	b=HFiWIH6qn/WRNQTxL5ygvFNzybNFG9hJ8skSZKTxFLhYC8y/uSUXhNMA5ytbdZzE5DBJ
	 2yaarmhkHf3eilT02AvyFGMeiK8SlVISb6/f7sVY700sg0RR8iFH+1dKaU1MAlXGRhi+t
	 udMbq3m55w/adVwUR12bd8OwMVIZ5YkXC6U4lm3ztpvsNHjBxyJJM3YI9D11Q5dtwj7Lk
	 6HN2rm+lAtlmPx6B9QgAx70NBs/qkBx3MR/IMctI6ZIbgaNlR0bwsrGZeC26ptVeN+Dkr
	 n6B+EltprMdamU0YVIcE9As0D8+bVdhVxcUXK2KGZqxLCq3IbY2ZoT6DTW6NWiN5mXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
	b=TXdMMuC0by+XLNWIDBuktpXKBFOzwJMKaOZBn7mNHld2awfAYWcYOeNrabCug1DS+fix
	 QPzfUhbf8SOqhD6Z8y3eviqfHM2OJ1IVyM+hqebDnh4HqZ65I2h7pNzLD3uTvtPWGWuy4
	 v1ZTzDr8JCkeW783KD1kmRH8t55l2uYdS4PSTtG2FCJSF8vN/EHnTsMXpAl2KL8S9lixN
	 Oijwni9VNtPPhL2JujhgcLKJg2x5n/tb9vj9m8y2xhHUdF/y2Ug0TPXTw0rGB7B0f2Gdd
	 bsqUjaPP10t6Mhao6w+xeIb6JGTV/O5dsPr9/VqLuEC5WnJHi+u2K3cm3QTcU2LWYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNGy9uev;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64109606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 12:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64109606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNGy9uev
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11574950eec.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 04:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128747; x=1796733547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
        b=DNGy9uevmwZVKq3RaSUWh9gdrPnWNtwyg/bjJuneEohYWsNl4HXq6Xgjf9iGIcNhnr
         FNTv2THOJ2w4QacxggQ7vlrpIGtMss8Dt7++C0C+dwbRcvAasWX7Ys5ZiXlZ1aS/TaQW
         qdDZSDRzxK352JQm28yqj779shXy710H9a+Am46HVdzgLOLVaMswWeMts624RNkhzfms
         AuI/UNhb/s/TO9fq2Bbrjh34MCAjSH7rYJZ9GbJTpTv4UwR40hLICvsSOh0LdX0Q70Ch
         KMPiAHxA+VJ9uUusrAzbg5MyJIiy6ffeus7tTybuIx1RnV+h4QV5vhST7TcuLaanUL37
         bXFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128747; x=1796733547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
        b=kRpKtg8bOMyHBLfhKLvktJezlRx532J+IqaiuyE/RZIf4uPQeSMrYMg5QKkH42GaLd
         eCBOy68ecizJEZfqkbrzUeJnaB1vhQUARdg0ve5gVGcPLQz6JQzAiOEhUhQv1G5em0W8
         cr0j1i+U0coFyTfSjQqDmID7Xq3COY58+2YTrizYTcwwXDMmDeCcbjJXOedLx+hSmBw5
         4V/A5vUAGvZP36dYOZzi7rs9K9PIVIeYOnF8W/C4BC2EtlaMNKotS4fHckSAgoubq+Ak
         Uo+lnJ2w/0NioVcz+mVKrw8SOCD/avxJp3FAedH6gbb9tDN+DEAng1gO2fdtPXMOZt/g
         ONWQ==
X-Forwarded-Encrypted: i=1; AL+hErEPdG/HKMgzYOJgcEIQBo017CUV8OIA/PWbApNIL1e6iq7Xr7ZJoj4zaTHBscGcU++vMyZMjfmwCBM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DmHDMRZzdEtcFqHnYSp1G86FvlwzZjFkFIohuy5uh2jRKjd87
	kJl/UdlTRVUHiurRTC9w7LMbCIttMwjeXg5QaKLnzPWewREVi/T3fu6O
X-Gm-Gg: AZFdTZc/cflqSNN0QOLaPAeT/kCfhhf6u9AvTHcLkhkJPZQSvVvh6n33SQqAQwId9bM
	Ui3AUphMxSooXWgY3o4/dGTsTwwpF5I2e0FGipeJB6Ja3liuGnB02nnOSwmGcU2cmxMjDDLQVW7
	NFC2qKd9TKEMCpipHa89kVvISArICLXsdvK9MboknR3X76Gob8vmDP/UdKkjr4xcM79FNjP+SEi
	dAD95ARldhHINTIds/exnFnP7i/JTNy73IukLl3runE9aIzRimcignsJvMq4p188X7dgDZAlL7h
	dW09Dlkpg66rd4NbWc5mOya1n0ZL3oR6AHyCDfHdQP5nUyyLAbkUgagODv90kXPpJXG358Oaukl
	xTsDzN8vwK2K9m+7L57FAd0yhUcLkA+WfSyYxcUczvpXLMtshohE7iN2kPjGaNoRDM7XOtNhnBb
	btJBO0w40aFs2RdXs+D42zyxAiMd4VNsaGNIO842NMshlR/cFH31XTRSDk+PQSZbovkoNw92oGi
	e3t9w2fEmxKisCxqFQeO/oBjECcHFDndD0+0iS2u35nnR3IC51HMcRyRZ9Ib40KMuYxys3hKDXr
	DETFQAwf1FYm58g5nLMZUGjTNxuZeO32zcgiMkk0VzHp+b3IpA0xJeMfnD4N4sQqhPLAgJDZOAA
	EnB9Cy4s=
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr34358360eec.10.1796128746486;
        Tue, 01 Dec 2026 04:39:06 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:06 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:57 +0000
Subject: [PATCH v16 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=1908;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=2JCO2lANIFiY9tL7i+7B5REePcXe+2caBe3H5lxmiWc=;
 b=zxLjvZ6eprrs5aZytKBbOSFksKbVZyTTq7dBIg4frDUI2TJzE1CnLkxl2Q+wpWtxDjejBmBUA
 Qa2PCyqXaDFB9fXqFAcAbyWtc+NzIlfm/KHL83oulyMPvZihosKn9/9
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Qualcomm SM7250 features an asymmetric 6+2 core topology where the
Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
starts at logical CPU 6.

Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
can probe and register their respective DCVSh interrupt domains.

Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index d796fbeae..037f7bc8f 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -110,12 +110,22 @@ static const struct lmh_cluster_map cluster_cpu04_map[] = {
 	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
 };
 
+static const struct lmh_cluster_map cluster_cpu06_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 6, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
 static const struct lmh_soc_data sdm845_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
 	.flags = LMH_ENABLE_ALGOS,
 };
 
+static const struct lmh_soc_data sm7250_data = {
+	.map = cluster_cpu06_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu06_map),
+};
+
 static const struct lmh_soc_data sm8150_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
@@ -266,6 +276,7 @@ static int lmh_probe(struct platform_device *pdev)
 static const struct of_device_id lmh_table[] = {
 	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
 	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm7250-lmh", .data = &sm7250_data },
 	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };

-- 
2.43.0

