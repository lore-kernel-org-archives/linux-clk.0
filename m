Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133162;
	b=f1UWhbZtjSKiovnID/l5fyG6wt6nPn4AR2/UJtRG+LBGL+KBVgWGuUOuSm5fss9vebib
	 XRAFQc8Jbzth/jmBsywYOeCPzen5IaAN82cT7ZpBG3fwR0+kCw8xK6h5axafNqJroAcWP
	 H8zzSh0lIfTkuDpqwXwzb2uQAiI9vROm/bnHejr3AKvAiRWKAapZFUjNX09f7TEiMDRTC
	 OM5YP986DuM0K5IOTg+FMVNC9OTsXP5xoGRrkSIpDvI/NX8tKk4FGz19dDJ5ZGB/p4Zhv
	 U/bgQopvzTi8ys+MGtZHT2YBO4Y175Ypt1uSSJ1/TlLP3+yz/Y5ZQD15x0Ygn3HCDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
	b=vwIdWLjkqcTjexz/MqkRoC25NG8daf4rpJqmVAyvKl9BrT4vnLSs6+1Tw9kjreZKx/jh
	 7lTo6u39o3hn+Yb38LYuWgz1ymWClfNS14+dXXX4V4/ekaik5d0LDxadKMWI5RoaMouL3
	 jLqdclhBtl8wiDiqKOtaZDKlHd3o/NriFqHKfDwe0veBL4RWdkfB0+IzcDid7GuD/NwMf
	 tn73fOeqHiI5aFpdviSg9R2uYbji79lUK4aY5tn8RNc5i/1DkUByzcZRj0Qs+Y24Wnrxg
	 hc5Z/wTqeXLtT1Ii5xNcm0n+XSUik6neEiOcDDOcCD9Amc0FrvRBPfyKrhcqCdDgnEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D73606A32C
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D73606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so927338eec.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133161; x=1796737961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=GDNhMBq4grzgWr3fTxJyIk0VWXp/4GZc7AIxMoomg7MPdHHPHWwwaAcbiASzM2mmst
         Lt8ckkvzxTWD3pmXF0xRMfu6lFNhYrIzzuCQcx+/OxyszOpoB9w7pk3s8/nYwArsgTkA
         b7NMcnHzmGqquNMyF4sMqu0C2iMVUTs8rVoPMaaIxacgwnOR6ezCPTxO+tuOAewkWEmw
         eNQ5LOc2Gu7Xrl8ztskRtKhwrnNrZLopeMHrqjIjQWlpKlFLDwS/DOL8dpvjOMiUwTHZ
         +Z9a5ZR0QvAhI7ytEXIvDnvvhs5FXUfjieK2jF18acdQHnPuoEaZgqbot65vadEUC4D+
         de/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133161; x=1796737961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=A4CMxybX0NKItLN6SWEapCXRTeof+zJdCn31zApfI28d44pJ5JyrCIm4RRPbD7g/gz
         f/SVZAGjRarlPsTRx5FoU5bW3bzwl2LCaFyMQRpkLzEPPLm4Ms0aeuecVZt9TMCWPdFk
         UE6+s8GrrHbCjkJ4B70TeTYQ9sL/fYA9qK78zmaSfanGaRkBQU4zdjElPDK8MBPd9KzQ
         RBAtymsN2qrqhXdKpakg8FZJFNBg2TKPJYptDgdzDMG920YSgvXOoCzG+xxYt9LHyx60
         aD0AYlNNN7hooKSRBLmAcOnTgvG8kztm/5BT7jWCuwTkT2JpIzpL0cgtn2k0/JD+7M2J
         KhCw==
X-Forwarded-Encrypted: i=1; AL+hErEolvuOaBzSPBjMRuBetqjmxk4KxwnJnyx2ISIwTtrhzdVutBY/wHjv05Kx2dG+fBgN6OFgjq+oMEs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EVKfLte6XW+JgygAqvBgV/yeftcFAz0w+/f1+EZzylfgVQfBe
	nHfkaEO76EuGjbgTwTF1H8bjRtmQx3mCpjGcWmnlculIUJynON20k+gq
X-Gm-Gg: AZFdTZctdkG8qeiL6gejpERQ7J68PtODKreF1Q8prR1+54NLZ9q7PR5+BdQklNRfKAe
	SWJ6I11w9ghHmOBRst3JtDsA3l30JWlVfDRPhRdqoud1zsTD5PbdQYan/Z+QawFeLfX3X5w7woQ
	2LYYjm+4VxvRajQqb0E8m86IY/hxbhDjuy1F3ZQxuGXXmO0YUDqxGUJzAXuqW7pcqKneO7GUZsh
	rED2EHQG4UAWbHMxpn0BNRbkCoMt8YwCFo9Kl813mSVQQSV11i9gQ/IDlUKUL1X7BOfFdcsfGOO
	HFLa1iOBxB1CTiSniG/MKa0XHMmix/qFsPJ7z/U1IgzqeK/hNTnvklv1n9j/8Gxwq5uQTSpTQ69
	ekb7Z2AHehHibG+AUVDLN56jS34dekRMieB6A8XdbeepKz2sntVEIPsPWpvFb5S0GqRYpph8Ef5
	5Cqy3ZmjOjCZ/cZB1DzdbSWZTf6WaJfGE2AjInwvXsUvC44n5OjcNefdnOtTzkPkYIx8DgxnJHB
	uu2z2SRsNQz1iNGyCMo2BKqh7TbD8QSjrZe9VC4h19SaaWRtPd3FfOYED7pz4zRNjz3rN7wK3WV
	di/b7gf+jPDP273q6+cwQvjHmrIrhRgr3bD3UhiTvZVb5pzflenKJFARVAWDOPypYhwHbmislp/
	Vh6hwOekkdJ1CsCXfmJhIislueHiK
X-Received: by 2002:a05:7300:7f21:b0:386:9a67:3be with SMTP id 5a478bee46e88-3869a670d85mr33190427eec.23.1796133161299;
        Tue, 01 Dec 2026 05:52:41 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:40 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:41 +0000
Subject: [PATCH v17 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261201-sm7250-v17-5-1477c54422e1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1969;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=zjDRfGONawL8smSExqOjqGx7Ve+lyWf8uFkSISqyuAA=;
 b=RDxZtCqDQrh3P4ku67lcYIsk8N3aZm0xj3frk7okVT6r+wrvCKKOiGQOHUSKbMA9rfGwHgxAO
 wTOJuIHKK30BrAymq6ApkXkxBxOSc08b9sSULOT5Jy7tgTeM/ZsS2qB
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Qualcomm SM7250 features an asymmetric 6+2 core topology where the
Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
starts at logical CPU 6.

Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
can probe and register their respective DCVSh interrupt domains.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

