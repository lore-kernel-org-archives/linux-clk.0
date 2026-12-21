Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842158;
	b=0KJtw+hwWOymNmC7LCrChxtqD58y9GQeYNiXYNeqfP8/pW2vRPmelrT/72hRxOSPMsIk
	 3YO8uxawgKdQz35kAvpIVas7g1pPtKIGMNwyWazAox2PCdVd+Fqjp4S/XxVbebxt2Q7LF
	 tQxqFtRMxnCUu6mwHKLagYGcjYqWSkUg74UUruim7Pd9XSCmvtKwUOWGhm73UCWpgcvpZ
	 EdRrWx7UWsorsPfFQe/x2K8PURJV0qDcx1Mr8sT5w/WfMI5gBWH8uwnLkJIUrBKyuKaan
	 I/UGdD6jTA+7kzBy7VE178wsxQOIok4UIpE6YMqDGu84rikdmaxJytCYaLqfm/ec8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=;
	b=TgfhlZjIbj1FIQ198Gg4DXQ/REgH7pMQuqb4FvL2kV++oU2KRbT8OuOCBMuhBOOyhL6g
	 rZsSx4nGqaopPYEGYfsIskbE+3JlmjH38fBnMAywmXUwzb1c9IQ/exyETkff2MjTCytLf
	 sDehNGZdw89IAAUdDFjJQMLcgwA9KHdMVIkTaGNGI9JbMijHE3+NOst1KAm6hRdtNKbR1
	 joE4XBzJQbfZRgJvz1YlRq6r4usG6hSCN7WO4psAN37Dzndzd/+IPYpVeXr5PYN6t4gmi
	 mCm47TkWWyscMPlm95I9cIZYdjEJX7fXLk1dRpimTKMGqhNIgIwsIH2neEdQCa8LvGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZ1fsw0b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bN0ZBHPi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44E8606A336
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44E8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZ1fsw0b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bN0ZBHPi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p9Zk2742471
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=; b=GZ1fsw0bx8pVFjvZ
	ZImYMTr7aU57XiYVATn96qk8xRQ4nDLklxVKPRCAioA8x/A3/lLwDUBVIjKPq+cX
	6WNKBhuyhE+GtL4jG4wpFuzxr3tw9FUlsWyCJGgi0M3JIRsqnMu+UteVngqTp+ul
	gLRMzdzsrfi0BXX+p3o4DMf3tBFeLPgXj7hEfYMUg//4FnVLlaz2mkYXuXwoTXSw
	gjwZkupjdeP5aD40hcvC6kEt3uzyHvzRUbVxIiQLYFqpQIVCfKhzjhdBrsi56JYm
	/t0Yk5Hop+kVoYrs9u/zKuGZYb6ETo6BbW6CaK6yFOm4h9YdwmW0ayQdHfT1yF0T
	+4QfgQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188dk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso487761385a.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 00:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842156; x=1798446956; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=;
        b=bN0ZBHPiBktogWUW0ta9D9AZQ+wt3evjcyM2C51kykcQIs3M4PWCn9gdPNm52lChs6
         6C3ww3PxiDJduKuVj6ifTt2qTWcfg3i4K49tYKGRDUqM2cAuyieo8PX57u4AXxotJ9pv
         2wne7HMSLSVKXvKvO4cOvk3Ic1IfzhJx684dg784Oz80N4nzo3GBusOpH0Er4lTOxZ/d
         MZrCkIVDlKNLZF/bPL8ky4cImLv7a9WIzKplxCS5q4seFsCZWUUYA3ElGtGum8padDYG
         bj11mY4KPz51yZK3GaPIHpnEt1zheV8Vm5EptcvqJ8C5OJov28w6sKdJd/inrqkZoLMC
         ow1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842156; x=1798446956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=;
        b=iSFSU8WF2ruZ0Ywu81RtT0Gg2tZDA8hBIDX213qLsSssXaTPEHSTmcLDhUfKDD8b6h
         r8q3tg9G1GioIcy52pphb5EXNBvAEsM92/+NZN+pB0LhvE7mWNuO6up4yWmhEhlVKO6N
         PIjmICmwHth3NVnkEUeOtJyu9/6oGsp9MrwyDy005JZeVZOLnlLFXFFflj1XN5gLnff/
         fnDMShs1QE53fJiB5plPWg20Iv4PbMWInXhq0jCUhihNjLc241M7kEQKZf7wOcR94dqo
         2PHw7DHoIQEmFgTWMM6qFc75AqL22j/JC2GngN2s19fMDEY4+BqkygWHWHIwUfyU7Ual
         0WEw==
X-Forwarded-Encrypted: i=1; AL+hErGoh4EgsA1jZBNQbbD0c+2vsaqsvGEogA1voeM5/eTgXBS5sCJzQQY3PqXdkhw6hYUv6d2atyRwk3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVJykgXPa1iq6Ny60OnPGsX+tfUV4WHLml9HkzRGcT9D9Y/uBl
	SeMA+u9y16LzCkxmWsiG8208GuRhVLLkUpaAvE2P9HjIX0/NtY55Zq13ts+YUEMQnbvf8cY6CJy
	scubXYeQWyWW/u2+dpJxCmo++6xu+1lpt4Oxur6ZXjbacRyLjs2XTwmNORxbERfQ=
X-Gm-Gg: AZFdTZcdkzbUL/DXS8aA+BGzJVbx8Vb9psn6YOPCUibycclN+9MYutm2RaA08av1MFx
	Pqne4NAdHIcQd1SOmW/IdraE07r7C8rFy/BCrqPIbFk0yvbq6KsOWF9xCqouPlp0xa+dp31nIf2
	hAWcnDbeQpzTsFq8lt1d399ERlOk9sX2bgmzbQLY5mcJdIR3r8YSgn25Se6g62+JR4XLR1+8T6s
	jjMtNNgKyp60k89NEEkd/1Op/N0ZficLKMyqUSyytjVvXN9tXixwqpRIrq2YooPyHJdQUCeVD8Y
	bI4VlxWkALUL+81+5UJfSXuoyURSM3RMx6ZLoS7ibYUkgexZNtCHtEaqjvZU+SYowqgG2xJCwlp
	yxpNiLrn4kb41hTjYmcW5PFVB/pIpqaHP+Oe6zkoi4h+2HF9XQzhJRU1J/gsIZIWaGwBIjjjhpQ
	TINUYb
X-Received: by 2002:a05:620a:4489:b0:953:1885:7644 with SMTP id af79cd13be357-95318857852mr735480685a.19.1797842156233;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:4489:b0:953:1885:7644 with SMTP id af79cd13be357-95318857852mr735476285a.19.1797842155720;
        Mon, 21 Dec 2026 00:35:55 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm158811166b.71.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:43 +0100
Subject: [PATCH 1/4] clk: samsung: exynos7: Do not define number of clocks
 in bindings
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
Message-Id: <20261221-clk-samsung-nr-clks-v1-1-daab0fa130a0@oss.qualcomm.com>
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5715;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=GC+6E/cwR4TMsq4xMVc5+vX13r5eh13gHXFx1jrWblw=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTlD6pN50kVf0YFb/+8sExyjPMdXutxouh+c
 dnP6+3tujSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk5QAKCRDBN2bmhouD
 1+nhD/9fGUIwXjiQcm3oxnWSLq/UVLgZi+F2oAWZU63xYvcIxwefIZNgiAvxSrWKs7KaTsaiKSV
 MrduFMJTrEXDt7bSHBsfuNpbvZti9Zzbl0E1KWk+RbiKtzJDfrxRUmuAcWPo/SGXRL61uqVvWV1
 LZtT+dafVuRRMxojZcbqhcg6tvttX2ZvpIdApRQEsRimiPfj5NkYPEJxbXhzFLqj2jYlCgxCSbX
 9iKIDoabahwu2KhDqLmNltxc9+eEPWfwhcf1QqjAJIwjnTgSwqlKYWrQq6WEh7f2P7ZYGvwfK0D
 en8Od0m/CQnoEABN56dIUKCO1qjyYTRk/rfEE5yWF4KTh3Wm/5WH21OtjbVlfWvWsL+Oe//Tbwv
 r6N7+sAwtads4Zgtj14UbMIkijmJgCqFNIqfZkJkHRiSbnlbf0kYBx+nAB2u/cXUA/bj7ba1o00
 hiOdZ7CJLtooCgRKSOO/ock4D17WmFgy5xvVRQJmjwex3ApcQZcBwiGeBUPBI50dVXMQYuLInp6
 eMKa/h1uPJPaZAa9s+Ew5tt1qd8TXhRDO3HhW0WKoSjYP7LWD5qxvdBaWugJa2RUFaOMEnxNINv
 6RpY2K9lvDj/67FkFSsaGgGKbO2jvtnZsk2dr6JTgd/lwIRBjug3HotWorjbM1dFFX25WjqPvvv
 Nx8AJQ91Q00kv7w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: dsmm0LFnN56klo24vvEdA1E7_rW1nZep
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX9KXWXIKs53rX
 rWArxk0AzxUlLbLKsD0Uom47LMzWI3do6lgjM9NpPEtZ6l/wvCPKFkSJiS2qMRAkFebBvpLIfq/
 d9LCEkEmpinKiHTzbb9QrdcR8R1HLrI=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28e4ed cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=j1yX0cFe86g4VHQfEvsA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: dsmm0LFnN56klo24vvEdA1E7_rW1nZep
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXx20FmhU3Dq0s
 C5pa6SFHeQkbOxiF2LJDKGqaQLI1+/j6nve00Qczf8vJqbrGOgjHnYFv5Rdi5+Am9QohxJO80xY
 R+D88f8X1q4AdqWyHy1IYAkHDG1GKKqeIVwfv3SBQBPfLbocMWCazZm1JHjQbKhIMeRySgbmdGc
 aURARdWK6jI3+GdRfRoQJlpp3IlTmxpp8mtQtxgBUhUJtCxzY2pdKH+ma8irakygMn9hJClie+p
 SWlGw2SaY+ylNJMDzaR8OAOZGt2KSJ4syA7rAtxQiazXa8SXCNe7VXIq9VCKbKikAJJM56AqIvi
 ONpKMTKHwZy/e6GtqXcjn8BKILNjZ/FRsFUuKWLQ8/7I0LS2hxpbJx5+VS1T8uzJjTLA6HbiOrH
 87WJevJk6mCf3R7j73nmZRIrWatwZXUG3eH/5mcaBST1Ylnx5OfROWsLR0tMTCbkpl+qGVCKmpw
 NPyXlasyGacZTl7F2rg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210024

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5bdbd4b..99e309574979 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -31,6 +31,19 @@
 #define ENABLE_ACLK_TOPC1	0x0804
 #define ENABLE_SCLK_TOPC1	0x0A04
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_TOPC			(ACLK_PERIS_66 + 1)
+#define CLKS_NR_TOP0			(CLK_ACLK_PERIC1_66 + 1)
+#define CLKS_NR_TOP1			(DOUT_SCLK_PHY_FSYS1_26M + 1)
+#define CLKS_NR_CCORE			(PCLK_RTC + 1)
+#define CLKS_NR_PERIC0			(PCLK_ADCIF + 1)
+#define CLKS_NR_PERIC1			(SCLK_SPDIF + 1)
+#define CLKS_NR_PERIS			(SCLK_TMU + 1)
+#define CLKS_NR_FSYS0			(ACLK_PDMA1 + 1)
+#define CLKS_NR_FSYS1			(MOUT_FSYS1_PHYCLK_SEL1 + 1)
+#define CLKS_NR_MSCL			(PCLK_PMU_MSCL + 1)
+#define CLKS_NR_AUD			(ACLK_ADMA + 1)
+
 static const struct samsung_fixed_factor_clock topc_fixed_factor_clks[] __initconst = {
 	FFACTOR(0, "ffac_topc_bus0_pll_div2", "mout_topc_bus0_pll", 1, 2, 0),
 	FFACTOR(0, "ffac_topc_bus0_pll_div4",
@@ -193,7 +206,7 @@ static const struct samsung_cmu_info topc_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(topc_gate_clks),
 	.fixed_factor_clks	= topc_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(topc_fixed_factor_clks),
-	.nr_clk_ids		= TOPC_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOPC,
 	.clk_regs		= topc_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(topc_clk_regs),
 };
@@ -385,7 +398,7 @@ static const struct samsung_cmu_info top0_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(top0_gate_clks),
 	.fixed_factor_clks	= top0_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(top0_fixed_factor_clks),
-	.nr_clk_ids		= TOP0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOP0,
 	.clk_regs		= top0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(top0_clk_regs),
 };
@@ -567,7 +580,7 @@ static const struct samsung_cmu_info top1_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(top1_gate_clks),
 	.fixed_factor_clks	= top1_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(top1_fixed_factor_clks),
-	.nr_clk_ids		= TOP1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOP1,
 	.clk_regs		= top1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(top1_clk_regs),
 };
@@ -612,7 +625,7 @@ static const struct samsung_cmu_info ccore_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(ccore_mux_clks),
 	.gate_clks		= ccore_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(ccore_gate_clks),
-	.nr_clk_ids		= CCORE_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_CCORE,
 	.clk_regs		= ccore_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(ccore_clk_regs),
 };
@@ -679,7 +692,7 @@ static const struct samsung_cmu_info peric0_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peric0_mux_clks),
 	.gate_clks		= peric0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peric0_gate_clks),
-	.nr_clk_ids		= PERIC0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIC0,
 	.clk_regs		= peric0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peric0_clk_regs),
 };
@@ -803,7 +816,7 @@ static const struct samsung_cmu_info peric1_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peric1_mux_clks),
 	.gate_clks		= peric1_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peric1_gate_clks),
-	.nr_clk_ids		= PERIC1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIC1,
 	.clk_regs		= peric1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peric1_clk_regs),
 };
@@ -858,7 +871,7 @@ static const struct samsung_cmu_info peris_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peris_mux_clks),
 	.gate_clks		= peris_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peris_gate_clks),
-	.nr_clk_ids		= PERIS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIS,
 	.clk_regs		= peris_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peris_clk_regs),
 };
@@ -968,7 +981,7 @@ static const struct samsung_cmu_info fsys0_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(fsys0_mux_clks),
 	.gate_clks		= fsys0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys0_gate_clks),
-	.nr_clk_ids		= FSYS0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS0,
 	.clk_regs		= fsys0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys0_clk_regs),
 };
@@ -1099,7 +1112,7 @@ static const struct samsung_cmu_info fsys1_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(fsys1_div_clks),
 	.gate_clks		= fsys1_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys1_gate_clks),
-	.nr_clk_ids		= FSYS1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS1,
 	.clk_regs		= fsys1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys1_clk_regs),
 };
@@ -1212,7 +1225,7 @@ static const struct samsung_cmu_info mscl_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(mscl_div_clks),
 	.gate_clks		= mscl_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(mscl_gate_clks),
-	.nr_clk_ids		= MSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MSCL,
 	.clk_regs		= mscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mscl_clk_regs),
 };
@@ -1301,7 +1314,7 @@ static const struct samsung_cmu_info aud_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(aud_div_clks),
 	.gate_clks		= aud_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(aud_gate_clks),
-	.nr_clk_ids		= AUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_AUD,
 	.clk_regs		= aud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(aud_clk_regs),
 };

-- 
2.53.0

