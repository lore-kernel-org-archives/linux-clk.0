Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985098;
	b=lG8Yp9poK5aERY2bCNoV9cjAQ/kSoVGb7BQOOtJc+v+kv4XX1XAVeK5IJzZD+GZJH7aG
	 rsGzOHNjMVCCkoPpecjskqcU46ILzc0EnSQz5bMaTw656QNkvkiCdU4yDjEsBTJfZqe7W
	 i9v/fXDhN5Rco7qBrs2L5wUekm4BScJ927yg52tsQwZ7L+9p/lL4rCJ94IWWyMCHnD4ap
	 5WEe5s8pHd6v7wTmdOlv+WcDtHKraKvqKcjDfZrzMjpLWBQ033q1jyW/7Ijm/8wk5MNiz
	 DqvWg0vEY0r4OtDUiUNg3wb/7mgmqQygCJVZrVCcnT9xqh0pfEJpyA5p86qVgmpTj9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
	b=A5uJYKbu8CYN62K7vnK4zs0dVNpdPYQ3Ex9LmmqT5YbBiiZzCxfTDdnwwnM85jounkWr
	 kg6QL70MrDI9VNcIvKsDjQi51Fxq0zURJY1L7APy0+tMjzVNSGD7yDH9w8f7mS+15W6hT
	 5K8XovsAM1cR5hKppts+LTJVnr90ueZ+YCAVvyd60/9d0vUyyMFNDLTB24vrEMsW+QS6n
	 CIvSIN8vY7yn/QvTcRXanIQAscXcWglPdv1Fp1ajZh2pzBsLksxnkVG2DgkoIxUUhw45m
	 lK7530BXEoenVgL0+eVCjRQmBMI56Thyfu+PL2sFmc0BjXm0SNExDIcC9CWzOUGaubA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BRa4L+s3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbFUwd+m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F63606A338
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F63606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BRa4L+s3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbFUwd+m
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaNFA133545
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=; b=BRa4L+s3kQVIUpeX
	NX7yCG3iJKEig7/T4h9jzG0Aju/tqhtAKqUs1a+ipIqXdOI7YKrySf4DrtDJ38Am
	DtZNpGrpShtpq47+CwuB/guefnXLA201V8IKxzys0aaY8RngpoXDxI/T4DywDSU6
	DFDFSmjEe8GPSm965qowwmfSQb5LmokWdhcgbWCu70v2t+/iT2zmNLx6kvv/f9Tz
	eLAsn37T5nMzUxXRYnIsnG2Hb8QJ1HUlEiVmHtMB3DRSsbQLgQKcgx53xOBZzBZo
	pvBoMT5HCCJuzIT/adBFgXU2WCOB+A/fD0h8VPuqTrs5CBpsLh+tmf6aaBABhFXH
	meK9fw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1qyx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95306fbeb58so314736185a.0
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985095; x=1798589895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
        b=hbFUwd+mgaMiQBs57dlXQ9Nd75ihyp21fN7+H+LpCqMAPsHIayBYa6pCRzdtv9fLLV
         fIqZdJgEyiXIwKjua/J8WrgBJGAXA7xQB/nzJ+k96+pf+BxjqmkArUMquYEbAPnqRq01
         B9W+UgjN72sIk2SRAK0cRNqKPBpXRoS6JgE6uMA0F/h2RekZYvRrbmuZuWuaw0clULfV
         J6PMTJrl0m85faOMimGZ6YZwBYQX5tszR/vORnCp4ghVL1V2DVl4iAtpWQuz4PL+bDLL
         KE0Grgvd/sAs4nxY/+HdXojQjKzS5h5vYwheyW0IAcOcSmkotLFmfXIPcQaG/TEjGqZw
         f9bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985095; x=1798589895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
        b=d5Sv2BAlHvphWgi+b7IDCY1QbnnOuirWcjmPXXrMJ95ODvPDqr9iWEysh2nL/j1j6H
         /eR3E6Si+GHK4jVlBZyXD1dJTu3OB14RvGT8vJeqh9GtF9DG8LXbaJu9IibXwzZEs1oZ
         nXWjPhzz8VYbaFC6KOwrvac5ADuXZhQw7vfBmtHESs6jmUHA7eXS/AMI8XfxuiRF/FDD
         jChatSFweVSeYljWOvqCro4KTPJZCi7ks5c3c8k9bBBmwS41tsy3nxxxrqi4n+GjUUi5
         M5efQ1C3EdaY022+wo2McL1UWSG6kl8wYpr5BYXOPm8LfUEk55QJQJxsCOOZoV+P3K1u
         Lhhw==
X-Forwarded-Encrypted: i=1; AL+hErHBAKTfjOjSwnEOywbITmSm/19iWqmMmRo7XB1VaI23IEYi46eQEfQHkyXulIkE4LreoS84oLK28VU=@vger.kernel.org
X-Gm-Message-State: AB4q+uESCH16jcTF74lcji1BFfkQ1wQyrtcing9eIy+a6sVA308sx78S
	SE6/EQoqdHgNGfuASuy+xkTw22H/lohq2Gd9jc+kgSXtRCqBDKGItAlB4o6pFmbWCIHQGY0qA0h
	1cJ/2w3GTVAo3zKxvTEIFpeAp8oBEptSXWnqYLwLyXsfMvIbZUAPTkt9/uNO1BVQ=
X-Gm-Gg: AZFdTZeQxFxkO3MF7QCtX8PmqW4NXk7NnRAXO+apEdMbfzFd/YbKFWqSe06lCtDkQ3R
	D//jsQAD7PM2sOTGiNwE/k2K3/e80dClr9fFiHvMWj4MWqa5zzyRiQcnoNM/0myZETDQ/eqBpbh
	xVBQ/ihqSjtnmpIhLUCYQZFqcQdvcUTb1UR9K2DRQDzNuvMK0ZMU95XrAmuzIEzSHT5CI9GvJUD
	D/rzp5FYSo2iT3/xSbUrbdQPPqyNz30+2PE2eoNW9Uo9sQJKIbDxxzQC4cnaDD0Gy/IhlzFpc7X
	P971LrQ5qgrDqmqpK9Dzd9rRi6Unpuj4W25zB2nSJHpFAiTRco0oplsJyOJKpQW6LmcdQ46WUAA
	4GpXSN/0ck0yKBVCB/BblGBRWW2x9IzyldzQVLwp3zJb9TjBnd0POx8MR5LZepEnpDuaeFtdI/o
	wRdTDp5Qoivk/41MMZctME8XCLf+IF423AIM/hriJgqUHUpNxQxDSzoZjRkJKjUYkADyFGpxAC
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr724402385a.61.1797985094745;
        Tue, 22 Dec 2026 16:18:14 -0800 (PST)
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr724398785a.61.1797985094283;
        Tue, 22 Dec 2026 16:18:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:09 +0200
Subject: [PATCH v3 15/19] iommu/qcom: program BFP (prefetch) settings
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-15-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2350;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mtqBXV3p/lfjkpsYPpPNzfOWiBDjNWJMSElUgDOjeJg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMFia5BM4Y9ZF2BkPl0dqQamKmA1QWHutZEr
 w1neq33W2CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBQAKCRCLPIo+Aiko
 1RkUB/4lgnAzMyei7GAHQqTChVGHAZtUvVh5mA1DDgNdHZ29kpWdKJu9OAGthsZvdpNik7EPA/o
 g7Nxva5+xaCUhZEjRNTl9bCaAgG+x/Y23I2RjzJ1pwXyc+bZM/6bfaMOkEKEobB8llWSVUU85Vl
 O2gYrEN8L9F/KaufS7EV+6DqN8lsSTwdZxwPcWsdWEaf4Y5sxONxugCYkQE8tjmj/e3vhhWXVGF
 tjIomNbYzCpSejZofPw/tbzYFxMr3P8gALx+sDLfi0xjUq+uZr8n05UADT/Gk4IxUix/NIUFVSx
 CY0KvWoKy9yFsskoKnpKMK/FVvdgurZKt1bOUQQ3E4haD3mO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: JOwIOs5VUg6KCJszjf5EGtkNx9_EpqLc
X-Proofpoint-ORIG-GUID: JOwIOs5VUg6KCJszjf5EGtkNx9_EpqLc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXweW5H5G4Jku2
 Lr5pBMOSwA8xQW1RA6W5pK4EykPsSiq73sZH21loMXdQFQpkST0py4tR2zRqV6N1DXa27bRzOVs
 /pkB7pWtxKDVeLVypYp6GP78RO9ZWF0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX74MSXtCSjy2K
 f2V2kcELgXAEbz4RnnT+NYCUgLn3moS3cZsr/oZBZQXdhJls8L6ymtwiByqGEvm4ygUmvSaa7UA
 H3lvEsVa7jhMuQV4Smhl3w866X6DVTrgzd6kT6Xu2W9v0WIRa1UV71DrHXWsKiTO1tNUZ3/IuI8
 HBcgUP+EEt6B+FCLzMJZVAeb4KPXRj69lXCHatsqkCmMpHfFiKpN2rshUCa0O3IxTvwWvC9ym3u
 Dk1b8YiV7rhf2jc6ghBm6CzGaB/ys8Xr9O/jq69vZ5b5LFE1FHKf/MMVq0HK11oCBvqOkE6Wqsr
 PwraoTUW2/d5nBdvnJETjZV//qmB1BXYTg/qGCfsXbTeq9T0xwbBAWSrWplpnMPgL/NlsG7sMcR
 3IvWAKRFZTRmpAEsomkYyaGRbSyFcJlmGb+tatdIP/cI51d2WDnN6fOvUox+Ij39HRe5LGnJh6l
 g60qFqaO1SfBFcFdHHA==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b1347 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=EvwcIIbpTKIbZiPouOIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

MSM8974 QSMMU instances require additional programming of the prefetch
settings in the instance-specific space, with the tables being specific
to a particular instance (rather than the SoC). Implement support for
programming BFB tables.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 011d9ce408aa..09742d3e3afc 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,11 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+struct qcom_iommu_bfb_reg {
+	u32			 offset;
+	u32			 value;
+};
+
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
@@ -63,6 +68,8 @@ struct qcom_iommu_cfg {
 	bool				 halt;
 	/* faulting transactions must terminate rather than stall */
 	bool				 no_stall;
+	const struct qcom_iommu_bfb_reg	*bfb;
+	unsigned int			 num_bfb;
 };
 
 struct qcom_iommu_dev {
@@ -274,6 +281,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_bfb_setup(struct qcom_iommu_dev *qcom_iommu)
+{
+	const struct qcom_iommu_cfg *cfg = qcom_iommu->cfg;
+	unsigned int i;
+
+	if (!cfg)
+		return;
+
+	/* The BFB registers sit in the implementation-defined space */
+	for (i = 0; i < cfg->num_bfb; i++) {
+		if (WARN_ON_ONCE(cfg->bfb[i].offset >= SZ_4K))
+			continue;
+
+		writel_relaxed(cfg->bfb[i].value,
+			       qcom_iommu->global_base + QCOM_IOMMU_IMPL_DEF +
+			       cfg->bfb[i].offset);
+	}
+}
+
 /*
  * Halting the micro-MMU quiesces the translation front-end: it stops new
  * client transactions being accepted and waits for the outstanding ones to
@@ -1109,6 +1135,8 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 		}
 	}
 
+	qcom_iommu_bfb_setup(qcom_iommu);
+
 	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
 		/* Restore context banks lost over power collapse */
 		mutex_lock(&qcom_iommu->cb_lock);

-- 
2.47.3

