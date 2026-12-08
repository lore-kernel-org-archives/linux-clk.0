Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705352;
	b=v743T6TWEMCah1VQA9U+EOdmBDK0v/LM+DkpSZOhE0TG2Gni5+tbiN8kDFpcRVjfepZq
	 7TEGGU4Cw5sdM/gbb3CISeWMFZ8QFyJU7XVomf+NIUc6tXLBCxI0ugjyPm93HbsEluqNu
	 J9D6bRqIcsN+4luGcOIny5M1Q3bOpf8IJZ1FH8zDnfnYR25mk8Dlozetj6Qnvqs1wnzSa
	 ElNg/ARpelkiyz2i4UwRiKbgicpxHMaWKxNA6QXOpaVXjgSEo0T29QLCdDKZ71KFZukHL
	 VKEbj33FUA3dpDEFRs70DIuLxre9oQ3bF3XLZHJgM8fRMrHeNZdpANlJPgD0vVkg6aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
	b=MSiLkbKHvCgj+cpHWhfR2w/68FRI1Zhhxu5Urrj4PVWNQHRzxyRAGCOxaknhjqTQK9BV
	 EXbp1sv8/huXHxNNVPWVB7UH+sqaYf2jbXZjGui18SWaMXs2ZDQ17Fpu1j9dEpJmEdHUK
	 GD31sWoav5A/ACnGmzO2UA3yMVnSRrp/ZoccSjmSS/o1D7pgXwffRF64wbEFrK7wbC3VT
	 M7J8NjVnHncahbSrKkISKCu1AB/9VC+v4bBVNYEe0bMIalWjouvE437rS3dMBJgIbwZlN
	 k6GQzW7mLFOw51a3FjomVwss43VX5eKW7FNC5mrZnaX6w6AwIUPbQYT8p65RRN7nTiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwT2nvnq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EBA606A334
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 04:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EBA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwT2nvnq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDNQQ864182
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 04:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=; b=nz7BVjjKSuGmc6tQ
	QJpI45BVa+1heKrNN+TaqeZFqTMXv30T9Z+HH/N9UGw6oCoLY2QGJSX3e3hMOZVr
	XNvFXFceflHCxb3mKFZV3e0S+RYax8DY85RY2fvJl4yliFDlsvQakJaaiwlRFxJT
	3CBpYbBbUXwjbsG+oBcWwuIKYlw24rZUS5HcRrmWRq8Z8xWMvTO3j32Rp2iXcAiO
	R+xA2Tvt0de3Dl6/NmFf8ePi970xLZRXptzzxPF7o8xSCyAK9IeWNiJVrz1qj6lm
	GocEwlFq3RKCiqyw8kBs5BNoRI48hsD1sW3sn1tamo4hR6EHIeXJ8eN5fcwHQyiF
	apIpbw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ebp6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 04:49:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so8057011eec.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 20:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705351; x=1797310151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=LwT2nvnqh/eN5+910zfGmACRhsPLXBpFMZ3W8sW6Khb/uop/mJg6NL6L0EfslvGIio
         fq5JSnDEGEvB3pO4NFg1neaic9yRPGk+usZhbwMC5xPV0Hcgp4amtt+IjuOub+Dhxnm8
         aZg//TcBHWowvIE04g3+SAHcFEyCZS7FUGM2et5TXmo277L3+8HudInh8WNDYrW3tbfr
         mjNe6LvKb5VNnsfmc/9/2uQT5OnDo1R+LBVo5QWk46SLnmYFFLe74745xLg51Q0fOSbq
         hxm8DS6eImIJ3POvmuoNYkQk4peF7I0X7OXQsG9bDl0sT5YV+LvicKS2R6S9LVLf/rtA
         y3CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705351; x=1797310151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=NJstZ/UkpplD9onQjifnIGta/2ZrypFrf+xWrDuYgmROcP1Imr0bq+/FODkLX06QWQ
         xXNG6LkGIOk607U0KSpvSWVh3SHZrDRZ14hfrOVCOqnS+cylZYv5iKhriXFu+/3n/l8y
         2c6+y3yGJOXbGNfyGyUnSJx4FvCN62CnISuAbj+dhbA/WkCcPzPyicyRLlkHtNkdD0gZ
         NYaD30/qa6SgqJoRxIFjFFIQEt6/Wv63XePYWwy0r6Yj9UVg4vcTiGX5shohALBvyiVF
         iREn9CNb3zgoDy9cIDEzotVDrRF5SkDdH8sUZA4WApEH4UktYGmy8fD/arbUo8PpZQx7
         yJoA==
X-Forwarded-Encrypted: i=1; AL+hErHUnV3njdFEpgE4yuY+EzMScfQtTiX48+vJAb1M5oh+afZJT9hRtZDprF7EcavNHWkWWoIf+WlkqEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD8q1S5TlufHup6wDZVhgryFCwMXO/bVaQ+G8cQu0DYj+Xer8Q
	9LzQFWQxRKcADQTBUeCHE56elMdLMlUL9UHDlpE4eY2vcJQHbJwgKhzu3mqqNWYG7V/evuhRoiu
	L30GeNa8cV3YsGGJ4rSmmjmPcLDSkrnas9gPODNvwwA83baeeYaeyg3cKn4IFvoY=
X-Gm-Gg: AZFdTZcTLk7ub9+YIcPKgOM00ScqzF6HlsBfjRqKLlBPwgZdDGZmVpMHOXMiB19nfO1
	7a9ZLN6MKU7G0kTv2i33z/RAZq+Mm+RjyKn6Y1WUZ7XvB592k+EFfiwylYBp9ibpV9dEjLXpp5w
	8jITNwZGfw391oG0ETT+Aa6o7WhWYi0u9lZwAf6S2guBGT1fktQKSkIPbQtFIqfFZ8PdT4KbBX+
	9vzldw2Y33+GM3L7KQ9Xbc/N7Oy+sy8sPUQJPjlPJiUv1agObFbSTK/gc+QYWOpGZBagpMtFz0I
	ynoOoQ2wF8CsjFEU5HHyeQCqPvCSqFKDrfEBw4KV/JTuWW4+2/qY9ZDldJ9xRsAoDqOrDd7+XMu
	yB4vkcx9NPrr4cNZ2W6KrI9ILpbjPJz+HdPLQK/UgXtTnIlH4dnP6tqMl0Fi6GM3d60PYchCdRX
	SqZHAS1XW0Qe1AM9rozEFCfnfRiTB8UI6ZJFe98igX6F1V84LKYLuL1SaRivAbYYK83wxSwmBTt
	0tpXdWSjf4B
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12647999eec.29.1796705350433;
        Mon, 07 Dec 2026 20:49:10 -0800 (PST)
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12647977eec.29.1796705349948;
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:43 +0530
Subject: [PATCH v2 2/2] clk: qcom: apss-ipq5424: fix 'ipa' typos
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
Message-Id: <20261208-ipq_clk_changes-v2-2-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: zPjzUrqxvqwM07jCQrg3zk4ZP_pnQ8zh
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b178c47 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=G9kK3WARaQJXF0m7GhYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX1wIVqTIFFUeC
 BGaN+Hu+60mQ3PbHh88jAEa8Qz0UywaOV6LfXISQ4V9ms/N7iBNA8K9PoN3DYZ6PHyXwqFvCDRH
 FMVu4Fj8s6shIC6VqV/yYF9dI/Owt7+iQN9jwZfFMBBGq14OZc++Svk517ZPUKsF4VKaWZ+V0IS
 qvBouiWRJYRzBhfoiodac99+cyaBttWJKivbawgeN0nop6Ll4Bvtvi1t2iGDTn6VxU80/96AxN/
 ecZgMrsZuRuMcJtNDl1/6Rozgl0gP18GNBP7b0fh9vn+uVxKfVVDfD/wMPkHfsgemzzi2SJ8Xqd
 XnvBjCZbGyyGDmz0jXz0ldeyxEJ5wxxBjg1Fp/Zjq+DNUohKIkZjSybPAU2Ci8QPFn2ubvSlqQX
 YMDbD309K2ao7W7LogflGngdMlDV6Mg/whjGG09AwZPYqE9X/zeMR2sgSpddbJ0Ejv+Wn0v55s5
 tZKQooO0R+ylRBGVw+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfXw39dI34Gy+6o
 Kw2yuXy39vtdJKKcwGJj/wyKaK+q/eu6mWq18fhaVqehQHi0IBCZm6jHfi6J79TZWHM5SfoHdkm
 309Ji9ZxljNL4ObK9AFeDlnB+UCg98M=
X-Proofpoint-GUID: zPjzUrqxvqwM07jCQrg3zk4ZP_pnQ8zh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080018

Replace incorrect occurrences of "ipa" with "ipq".

Compile-tested only.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/apss-ipq5424.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/apss-ipq5424.c b/drivers/clk/qcom/apss-ipq5424.c
index efc9e08614b3..403ecd91981f 100644
--- a/drivers/clk/qcom/apss-ipq5424.c
+++ b/drivers/clk/qcom/apss-ipq5424.c
@@ -205,14 +205,14 @@ static struct clk_regmap *apss_ipq5424_clks[] = {
 	[L3_CORE_CLK] = &l3_core_clk.clkr,
 };
 
-static struct clk_alpha_pll *ipa5424_apss_plls[] = {
+static struct clk_alpha_pll *ipq5424_apss_plls[] = {
 	&ipq5424_l3_pll,
 	&ipq5424_apss_pll,
 };
 
-static const struct qcom_cc_driver_data ipa5424_apss_driver_data = {
-	.alpha_plls = ipa5424_apss_plls,
-	.num_alpha_plls = ARRAY_SIZE(ipa5424_apss_plls),
+static const struct qcom_cc_driver_data ipq5424_apss_driver_data = {
+	.alpha_plls = ipq5424_apss_plls,
+	.num_alpha_plls = ARRAY_SIZE(ipq5424_apss_plls),
 };
 
 #define IPQ_APPS_PLL_ID			(5424 * 3)	/* some unique value */
@@ -228,7 +228,7 @@ static const struct qcom_cc_desc apss_ipq5424_desc = {
 	.icc_hws = icc_ipq5424_cpu_l3,
 	.num_icc_hws = ARRAY_SIZE(icc_ipq5424_cpu_l3),
 	.icc_first_node_id = IPQ_APPS_PLL_ID,
-	.driver_data = &ipa5424_apss_driver_data,
+	.driver_data = &ipq5424_apss_driver_data,
 };
 
 static int apss_ipq5424_probe(struct platform_device *pdev)

-- 
2.34.1

