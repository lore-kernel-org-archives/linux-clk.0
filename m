Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534175;
	b=pDKA97WiLE9MszyV/zg2Mmk8kNMaK2jYwxhddck76dHXzIa7mTVPjcuZ3RzDEwGbjj2n
	 oUOFxqciWIYesHRtMWXeQrU9QsB5l3TJX5/wCdUD7occnsTnkn2UszFvjpoNMg2Mz8FHv
	 GohWV9CqICSTfxhKgn6F8u5+jhMLkuRA9L1gid4zNDY6da3bgvZdbRiLszEp9WNB8tKue
	 VoAlu/zWHvmySSb/pI5Onvk602OAZyyl0R279llS9Ryskeso64KDJnLJQBG/tjk10azxT
	 DlzwBED539sOJSz2bLEA94gC3UHCxiMW56I/4RV7259VkluJI0Wh47eT9hOG3NP7vWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
	b=v6QgMXklSQnQdZu0Ht9WzfagAXH9caCAA5U+Pef9jIX4TTur2OWgtcnOZnHgwKsnQG/h
	 B6uL4qgOZvUSl92kZhqangj30gKJPqgTqV7gVmQOV+6VM8qntL1Uz7udz6JyWInaDmMiC
	 iSdipisbbiorR9k3yPozKFTT/aq/a8f8Tpkjvvv3uQduwqgo+KL58b902tD+0jV5QGDYk
	 SyEstqlS+/NxQ219FHCnFPhlSHQ/KeUyTju6zHe04YqSUZW941Ba3AZ0FopkVMTZUVYND
	 xrHHC2IlALokELm736qg9g3jUap6MHq9r93OSEgvp2STXvdehRD+OkLlg9JV3tcIkow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn5VxedL;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00A9606A31F
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 05:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn5VxedL
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso2215453eec.0
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 21:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534174; x=1797138974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
        b=Mn5VxedLU6AJsL9jlqmyr9RuGlgYxpWiSnOKt8YX54J+XNCUB5vQn/hNiwDXsfE2ro
         NCXtX+J3OjOSoDXPX3TMQVzGu7Edk3rYZpuBJTHr3zWivDLCN5lHzqKb944qvta/MDLf
         Ykb8zdN2rprlQiWYPqGz2wkg8GVyacHyJ2WYEKQItlcdyQKNSGyFP0UBfHYRzJj/x4ci
         iyzXe2lexRFBeUnTKZTvyfcpkgGdhOcHtTgqGszUfX5MNsY7hH066A9nUj2iLvtYzVRo
         RSYLlGMj+6sESAcxhf1uVM5kfyBYSYgLgi0GWI9XxHEzOOFiBoPyOU9hmlt0YnJuOZZp
         BOvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534174; x=1797138974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
        b=GK3TSa3+fGH7GshHiavZKFljRUT6YUG6aCGt825hgNSVbk2xKg9uEhfMq96HrsgLFJ
         3qMPrbG6xpSx4pgvRoRsL6mc81xkjN3A+L16I59SSCb4aiEEAXqumRYCCQFoZfsiIlVR
         9ZO/02IAYEvBvs0YRirnu0us4V4dl3DBhW0JsiOanH7KBTm4CzjjnWxj/q/z7aGbCV9Q
         tEQvyh2NrbES7s5v9JzkHkByU/lmQ1XKgQ8Yo3mlxN2FxOvzYe04xQLPDsMmhmxWvLil
         8JikYPilYMecxXKJ5n2DE3r9o96r9jiT2CyeCwW1lwD/AG9NlE7F6UxiYzRTuJg5d9+m
         kclw==
X-Forwarded-Encrypted: i=1; AL+hErEHhiepbq82LadCcZCh4mAKHWQqLvc+hn8yL/2MPSSRPfujoeJJlmGWfZsEw/n3DKGCgw46US18GKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG08F4J+MTvsif138KSWhZFXff5zoor0/+fwkrOmKWwbS1r7z78
	FAKYqcvFkXxaaZSVTCImSdrACsWlSK67lsRgOuro8YHsk25x/Yv1cj1wW3eY91to
X-Gm-Gg: AZFdTZctqvlKL6aY1/kyuuWrf07zFj12NTmP6XuzyC4RbdBBUe7WdKQP0Fq/U+7HrM3
	l0iMFHEvyEK3TVqDQq2/KlpniS2W4MB9FDGRUeBMdPNy7MEEZqUqLlPXeJaKquYrWj5SaUR9Ccp
	IGvZ5PyzjG41mf05xcgO74TmIdtr79cu4roPYS3IGLg2WChsmGg/LLeYRlJQ3Jw05pXKarh9xHG
	+iMJH0xcmgWukZXd1bAiPzjOvarU2MjemMgvR3fEdNGCntT5ApUfUo2WO7D//OwWUNJgYKNEN8a
	86upB5MN961KHXG+/oR6NNU8KfBBa5m2MNxr57ocyeDeo4tfS1uKVSnxYYxaOpXQZ5fVKCZFc2A
	1tr7D7IT1Aru/T0JAehny7oP4JtCd6oBex/EySfAhtwz3WykNTDtmAaznz6DltPt7iGWbyVqBGF
	BjTE4KpNH7CFoVuqKRpeJtx5riaNjHA7JnLHnG51IC+nZf7jtRsJXVjhRNT+vcwsXwxRrRvvWTr
	H+1akrGvMnv91cXFfe0ZpB13MQtjIwd8iv6yKqnDjlkUsdzIpFqahdE+lCyokRUXmBbpAqPeOyJ
	aJOHvzT52HdK8NMT2xkiuA5gQ9BuBjqWW78JHrJyv2k4JQ0NxB7LCKl784j7bCADd8yd/Q+4s5v
	m/PpUl2M=
X-Received: by 2002:a05:693c:8212:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38742d6a693mr10169685eec.15.1796534173821;
        Sat, 05 Dec 2026 21:16:13 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:13 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:16 +0000
Subject: [PATCH v18 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261206-sm7250-v18-5-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=2011;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Lxq3CFJseoO9ilL46Y4nPxsD/4r785eSj45LGGuWSIA=;
 b=CMEfwfHoC6es44S56rrqIbE/lAzEpU++vwM7sfvg8UOY8g2ZWVQIlBYbjzPyLxGrFEfwHoFNI
 YoGfV2RSkOxCafnJiXf5XiQ9VsAqeR9H9JQ/3nr67CYb12jg/neud9Y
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
Reviewed-by: Petr Vorel <pvorel@suse.cz>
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

