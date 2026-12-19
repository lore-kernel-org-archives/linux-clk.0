Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653819;
	b=YO5HVRfSf8P48eW3SbuEgssWn5favdZd6Kmhp9Eq4Vycj2KK190P9FzER3Ez21hq6ojh
	 9cbfqABK6d4O/VgStq1X9GHNKI91Ma1dYq5rWeJ+evcgvCTEX0XTTG6HqvqELDJ4CutZM
	 MqTlr548mvbt/f601nk2vXvKzFemVmdkezZogfXH7AkRSt1N1U837ZkqZC31UsxwyOyRZ
	 hYIgaQQ03A9Od3BDRYBhcwNZkvh+5HJkhTryZf5qp+VOYnqy9oVHUO5NzwTXNyK/1VRN5
	 zR7mAA4e5TmH0Bqo7f8rbX4Ik0zCDQm2u89BNTEfkFiMD3T1oE/rJkXRbd5ZvtirJEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
	b=F54Y/nXATPJrhkDW9UspyIBIpm9UIwvPe8IJS+fxFz/NZiy709P12+N8zCo7uj+f/1Sp
	 KwclPOtZqfS5kne1KfW0LTgrzAa6IOXyMDqXpOGZc3AzRa0TRRnVtrlk0ObC7nfAKW8a1
	 cgKdmvFCo5aQbGaBN7hb0BS9sPIqB5bgNwAEGdT2lgO604iq3oE6sEVhM7ma6MpoRbd6a
	 8xqnwbAH9/r1n5iysSyZxTzshUCX/c5D/PHDafNSPKrG7LLTR7B5p7PNpKELb2SoOm96e
	 GFQX8VG/qK7Qu2dWW16K4i2PRGocWL7qjIq/zxziOcOQtiJi1Qz+Uysr2Z1p2/Zn4bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIJBQcBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCpmpt6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E774606A33B
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E774606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIJBQcBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCpmpt6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ4C1qe2388271
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=; b=hIJBQcBQ7qPamUlQ
	Z6qFijCOVzO0U40v+ZcNmeVmmOHRMkQdzXtpq5XqZaAiT7QofGMPJqKNUAKpSU5t
	4+p+5mthwA18VfccVnOtfezNocj+Cuzf4gzi/pbrHOc1AFw+EvJ4Y9vEcWCaZrUO
	SdxCdnUce4sgzNNtllAKUnq4PnS5JDeat6zDZ5ExHE4zooK6YnsIzbEVy0ohEyok
	t6pUyIp0K7HbhEu98QvAwPHW0okUup14mLQ0rO9bzIh0xA8ov0y/6R/spxCMWbDO
	qluQVFpeAtRayqzPbeEDEVw7Ke0cxVhsN5xTExAHz6hTr6fLrIjjQW1WN+CRQxYp
	/GSTXA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf80ay-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:57 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f81059so1860499c88.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 20:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653817; x=1798258617; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
        b=XQCpmpt6rdZEwKNoMUjtmXSHofoC+Bn4atfyRv1ZojjNzy6QXgeAfXfTw3RkUL3lZJ
         WI3yHeByBv7X6AMukp8/736BuIySqRtsXw+wFURoAoqYQOmfBKaJNMoUDA/Eko7AHJDo
         isFPe5OzR9IKKUgRSjZGIPX7NrY4FYToZJePROcsQ99EL0lS0napwIL0Rs172S6Jo2bW
         00PF0hAp9Axvvryz+es/CTzVCzEjqChHIefF9LKReuF2bShmU5ccee95FnXqk110rwDy
         /WbhlZj1PRUnLy3fuwRRsedhWPv4opeS0BoidUFwJ2CuSj9MHJb0bGfOzzfiz1zCNAS3
         Fk0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653817; x=1798258617;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
        b=Tw1Rs87338uACcRPnBT4WVKZfIBO+xPmGVqd6fDfsLSOi9JAMJ3lSyQB+RJDd6+e9H
         E4lTE9BRa4vUsba0+u1ZkZu4S1AgXALMzFv9LqsjhNws2s8vS3GRw+Y6cdoeH8VY6+zB
         9klS27hTlggtyaRQ7XEVrNPLdbjPpKrvkwIyyQknS3QrJ9p+Sp+vEFqU5bscFIOmoYMm
         bREmwFhAftXIKeZaB8RBKRiGOhc4KFg+ndVpuLqF3YS9Sf10NmWHt81e5Q2nNKKuMj/1
         fBqiCV5mphz3+V38T+ebGZbCWnfztJuwBWPY0CxqgZJpcPp23oSbQsOFZCcobcNI5dnQ
         o6Ug==
X-Forwarded-Encrypted: i=1; AL+hErF5/CUqaZEeX4dmLMdrCz4VwZbRvPyShy/qIktg3KRlCcVp6VrPndnUXmgZjpw5oQexOyw1ivwNq4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPe3FBfMpF3Y696lPBnN8MucwmHrcCe0qLX3mpDC95OZPrVkpP
	sXdahfMZXG5cchEW4qbKi4kNHiceS2DP3zrFLdT6qkQA8WyL8s8WuoYb61DWfjGAo1kwuA2Yek/
	ou9xta1im7RJIg4LAE3ZYgtcMAyh05TpDbmvHBpcMd+NUyfGw23jcwnBvbZnM5ZU=
X-Gm-Gg: AZFdTZfkTZ3tp54ceVPWl8Gyh5HEl30d+80FjifUBFwDWc+E6knl4yK8f9g9iZXxGgQ
	qmoHhXS9vgDEWZlb7ZuHU7AcRBDflU48/OK303Jce/agnApIYeah8s1i2cUvHVaKyWQm5mQU8kb
	GNl3vg0W9SwtMwh1vaSorQsyVLPsLxtaPUkeiE06CBSoaMeEApLZjALp+Z72I/vEK0x6COHmvAf
	49mFEOGbeQOwF4n91SqHX1Iq8xqwuIt/NBZcDGEnufRi2X7d60KS9ao+F5IWRiRwKw2wTMSChI1
	zHSwSb1sMprMAbD1iwPkwfxkhi9ddv5Wdl/BUIIKHjY3P/Gmji9JCg3u2VzAwNUJqmHUzrf+uaV
	LTY/luyBKYCm1SQD+aOGajlnKxAOFnlEQUoWZL3MaAGzKSf1Hecqr/gj3/vKHQ93zFplBR0MZQK
	yy5t/+ovniZ4CXERwn0mkrcEAMlkTMAmuyKMLVxcdevLbmi3XmRdGd33fNTMpIw4LufYIrM7euX
	PWwQQVQfvjYcW3N8Q==
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr931002c88.17.1797653816759;
        Fri, 18 Dec 2026 20:16:56 -0800 (PST)
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr930936c88.17.1797653816224;
        Fri, 18 Dec 2026 20:16:56 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:55 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:34 +0530
Subject: [PATCH v3 2/3] clk: qcom: ipq5210: Use icc-clk for enabling NoC
 related clocks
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
Message-Id: <20261219-icc-v3-2-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: rq7NY-AFAzfAsJ6ARHc1V11Rgyc10Nqo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX8/8pnicTHRkM
 huNxeaGiwbK16mK0tZr+bJ/Bfyar1rQPf3xUKAWlPoe8wlFW6QqTWTU/5NYeaWh175Wt+5W6UD6
 /L+OXUFQtSZCttKZdhIfqdgFN8w7rzg=
X-Proofpoint-GUID: rq7NY-AFAzfAsJ6ARHc1V11Rgyc10Nqo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX3XJJFsTBylR+
 LJYDw4cWZmOjaGvjzD9YbAXRz9Eu9Nekj8GlhWLQTaL3nbDwad2N1CNTMVV7ZLZ4cbVQFRFgFIp
 s3n6igzMDhO7L5D8xbAlYkPniJziGlyzoSFQX0jQV2/NmfvV2l41SyBDarOr3LSXU0UPsx7bYZ1
 yWufniCaiiZ7bnlwSpitY7WlwDVXufFtBOMA5khVnxexwhPtRaItVSGwdDqvWabNs2LMyVNiAXd
 tNqPhzIF/QwR2IIbUFlaBZrXOGFaNvrCovk2kguKMdtmeXPoUgxFES9TSbf3Yl5M3pg0rjFjTgR
 cTlAtqFnaBWdzJnXQb2uMx2kAi0zko07wcuuucfWYjroE1a4qzbHDwMueQ71vN+DFVzRDeJTzfm
 waAQYqqI2a84JJ+F8ofW2IeDI68TIf925hoc65NZMYhyNAN6I9zmgoQkggh9o1nSCatiQ21+LPO
 Kmd9l+RN9Sn8Z6XmbCA==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b260539 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2vMkRBvVivtXAe3DWLoA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Use the icc-clk framework to enable few clocks to be able to
create paths and use the peripherals connected on those NoCs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index d15bcfff1759..a89fec2b565d 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -4,11 +4,13 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/interconnect-provider.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+#include <dt-bindings/interconnect/qcom,ipq5210.h>
 #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
 
 #include "clk-alpha-pll.h"
@@ -2606,6 +2608,16 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
+#define IPQ_APPS_ID			5210	/* some unique value */
+
+static const struct qcom_icc_hws_data icc_ipq5210_hws[] = {
+	{ MASTER_CNOC_PCIE0, SLAVE_CNOC_PCIE0, GCC_CNOC_PCIE0_1LANE_S_CLK },
+	{ MASTER_CNOC_PCIE1, SLAVE_CNOC_PCIE1, GCC_CNOC_PCIE1_2LANE_S_CLK },
+	{ MASTER_SNOC_PCIE0, SLAVE_SNOC_PCIE0, GCC_SNOC_PCIE0_AXI_M_CLK },
+	{ MASTER_SNOC_PCIE1, SLAVE_SNOC_PCIE1, GCC_SNOC_PCIE1_AXI_M_CLK },
+	{ MASTER_USB, SLAVE_USB, GCC_CNOC_USB_CLK },
+};
+
 static const struct of_device_id gcc_ipq5210_match_table[] = {
 	{ .compatible = "qcom,ipq5210-gcc" },
 	{ }
@@ -2634,6 +2646,9 @@ static const struct qcom_cc_desc gcc_ipq5210_desc = {
 	.num_resets = ARRAY_SIZE(gcc_ipq5210_resets),
 	.clk_hws = gcc_ipq5210_hws,
 	.num_clk_hws = ARRAY_SIZE(gcc_ipq5210_hws),
+	.icc_hws = icc_ipq5210_hws,
+	.num_icc_hws = ARRAY_SIZE(icc_ipq5210_hws),
+	.icc_first_node_id = IPQ_APPS_ID,
 };
 
 static int gcc_ipq5210_probe(struct platform_device *pdev)
@@ -2646,6 +2661,7 @@ static struct platform_driver gcc_ipq5210_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5210",
 		.of_match_table = gcc_ipq5210_match_table,
+		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.34.1

