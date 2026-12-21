Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835556;
	b=PhGBYL79Wf8Fd9CdfYr1wQZLlKKd7Siz/cFxztYKGlwbgJT+kKGeYS8SK5H4UbmTaSOJ
	 H01adN9Z6P7YcxT75RFF3VOvPXAH2xlhM9iR72MBpWb11hs8j+sB5Ejfh/rXtHoGnUcwL
	 e7xVBtODdpP3FFwAHMZ+cbgaWmpUyKBpmWJLLyWHghCLvizBp/pOg1Sc9T1hR9gZfJAQM
	 ibkmh2mYIbVsOa5S06YpQ1Ygt/LZbwm9G8M1Cb+/hsx1bybDMFpv6OYRl7bu5Ks10YAuG
	 8fiQkEyJfOqJFMWBrBmrgl2djLKp3zh0ICaUes/EoZR15xIgrKMXLeyPqCxn7ndCMyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
	b=Vd+o4AZcFxHOaFWbBgWdNnbHQYlQGabCvQoe/h9BsotfuLcuX2w8BCnrOV835vobt8U8
	 KNS6tcTVi0R+M+6VzDRyCtWBzso7oShE1jg8KEnIGJ10UBe/3sZ0E7YxSF+/BjiJaVnMX
	 RHuROKGiHyMuzprDEaUIlR4AAwaR0HnWpqVg344eFBkSNP1acS4w8qgRA0/4xxsJyZ2V8
	 yhU9H7EnivJmTDFTT84EAkqIlkImjvbts5O19MmhUGRL4fVllMDWcJth7EjazYFTwh1tS
	 6Vb3yCbwq/AHmucFhUGAqEMjUYtwKmS55nTofVraxyoHsk4GBA7loxWbcoapBcB8sKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lk524u29;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzORp9rf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EC4606A335
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EC4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lk524u29;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzORp9rf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ajQd2525092
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=; b=lk524u29A6g1fr6X
	1Uqg4vn9l/UCSwuovasrnpGaNMrTt9pywxvCCx8gHyKa2Av9zAHNWYe65ZTP7W51
	1cDibXbByjDbtgpPR//Azww1xfdTyrk0A5vIAJyo5i0m9rs/0nldD/V7Mdi+GtpS
	DSYF3RXXkXVa+rwu4Zn+gvBm8pOUUtZwqC00ru3Kl5/VwmW5Quezoo/vZgpZ6HH1
	GyMCRspbIgc2IztOSRCbWE7Eu8WaSkIaBLIkjqGpd68bUM+ILtpJa4z0ycp+ytrl
	t/vqZYo6WNd5CQJuzuw58GfwlrVF0oqOKXGugXMwRrzPeq7TAtHkgqaW+wy9ZFSJ
	0ZwXWw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hw2re-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:54 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso5923353eec.1
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835554; x=1798440354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
        b=NzORp9rfM18JnGNi8CcefTe50mH/lPLg9W1Mgj4kwns0SrVqJy2N6RstMRqpmUjOaZ
         kyB5oxZo/XGAFGFUV9FRFuFApgzw3MN6wEIKIAK/6AMaV6Gu9iAKRkxe0/mzK/WWY0LF
         waYVHe55jCshgiwcJdhsu8zTGpdaYmSeP94Ey9ABW20RyPN5Qz8LEefxcLEQ/DYQZyc0
         tLFi9L8emW52sgydytZTwVmU2PDaMibWlU8jdG+7RC4F5XDrmUbAzI0rrdlffVH7atp2
         0rFjXBz8v8PrQQVvSrN5rUVssBtRHLU17/tkkA93shG4/ZXllRk1sbEQNp2HwCgkhnPq
         D1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835554; x=1798440354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
        b=ABPnVr//0ZvMu6fsRvfKRLzZICL+7iN3j42POQ33X6brAsXWBm0owwyfitqMlR+V6p
         AuJvB90LhTJXq2mVdY0E2S+U0UnGnWYoKmx7UJh3Wn2/+do3WDi+40GhOxgtLErra/Us
         92s/GTbG4/FMOo2smM3kIOrLMf4astsbgWRmoM5U1o5IhOdvDgv1i4iwognWrJVP/0BI
         I/sAPnHLE0Q8AuOm/qjNAPqqkxm7bKpILGeNxWX0UI5kL0VPib1C2K4VU0exUstms4pt
         d/VdZRQG8BhHWStBGnpFAGiD0X8AfvnAlV6CFEEFMD+D8IcT4OTuML2kl6r1MrO/c6kn
         RxDQ==
X-Forwarded-Encrypted: i=1; AL+hErH34Vrqb6ZgziK7yZvdSXPjytfgOkZ+HmgMwfJqu+kSMU1cM9KscQZ7FoOn6H9fHKS4HJY5blDO8AI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsjdhezmi4eg9F2jJfxq0WIbhmKPV7oT72ieX15uHx9xPPxyrS
	5dQgm8eUynpASymIXZQMHbYw2oeNZwTmuZS6fraMGd0+w0xbjjktHMGJIrcePW43iGingzq0+Ln
	Zn9HFDYDOyBHjnHrjWup2qn/0bszQ3LDJRkPoeag1/oLpLD64Wu9HmSgHKgsPFbk=
X-Gm-Gg: AZFdTZflvCDsQGt1JVvOxzjEbpa+ke4INRIzcTB6mi5P0H/CK3aePEeFYY92LjU71e/
	H+4nNEFys/fx0ECbk70AooSYK8wNE/yUP1xfyHKNkGC25OsK4eenEXnHxTMe+MPTZ6dcTJj0e7D
	uEyfDChoD7RGkUwyngZfjk0ex5BWZa4UdwGKtmmsxLbylDOWOFibF19/WLsHuPaGxygmIMw5KPc
	89JFmE/ejSiE6WKUiKXKSifWnHnHNwcFYIM0Tyu7USbNwmXUJHyIktCBpJyZWTIBYFzc9fMoExs
	XT5JPBk9XMm9DSJXmxIjwyNEpfcMueiw/C7sYQBaJGeCQg6uiBlp6uq86LdYPflMuH1fIm3VC8A
	JjHdV1fG48KK/EsFWBiBxQ/pEHOFwLok7RrmTGxHJeEfvnYrv3M2A1gx8VF4hDHbsqEtXDq1aLV
	EoS/4Bjrwy64n2MKSZJX/VzlCiZxh5VbHerr54ARPpDRrHY5gcSEbF+02pEPuQJuOatBBlg1+7Z
	QIwrbodR1WBPAoBQQ==
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr9589998eec.30.1797835553814;
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr9589956eec.30.1797835553317;
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:30 +0530
Subject: [PATCH v4 2/3] clk: qcom: ipq5210: Use icc-clk for enabling NoC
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
Message-Id: <20261221-icc-v4-2-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: ZyDooJLASDAYgKf9FFQTNfprdsUq5DsL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX6Bnwcx8sr9FV
 kW+LNtLinpZxDL7+KgBnNgPC1xl27ne0yvo8ovIDoByM3bPkojzaS3uzPNe5MEdnesI2mpRpbjk
 BGGAJB8KhMRNXjMhTMxOu3APzT73sTY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXxn1PyeL+9Z4B
 BQWTryP/1EKWeKOll8L6vTqn62o5r0TMrF2TLLp2j/o10wXlMFf4SbD1WB08RhoV67Jc+5qvCt8
 kYFr8pedWKEmZrDZz2WbFnFGDZTqcuu35QXdO480L9qqbyGfcxNNALQo7UCyC/GX41wMoFHmRnR
 NPBGMATXqD/FZJp7aiKNuY1R9avntZrRm3v5t9klf6pupawEC0q4hUTCjtWoZP0cbQl8GIxXwFV
 vcNdbPM+QmYx2VpvzAb9XMEtDnPJTje3WQlsO+YRO7JeNV0DpJvVISooUwRFyoWrxMvAz2llN+4
 0PUraCAqUIhApbMuaVUVtP43XoKK8N4Z313driQ4ZfYs9jkURgWjpFMbrfvAuY4IyeAkjMKhf6z
 UfE51wR+44kmXQXWKTLKGmvWCRCHD4FcdQI9PL+O9MQIUWtoL5YsP1JOh5hN+RmkGRIBXuz7DMY
 DAh4n9zQv9pbDbm3jtQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28cb22 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=2vMkRBvVivtXAe3DWLoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: ZyDooJLASDAYgKf9FFQTNfprdsUq5DsL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Use the icc-clk framework to enable few clocks to be able to
create paths and use the peripherals connected on those NoCs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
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

