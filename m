Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985081;
	b=0PSm8SIku3kh7rqy4AIOT1VIc9cE5Lro5as5vx1S0gDytFymDcNZYluXD1OTONorM9Gz
	 VNg1JmSNZ0LFPXtX64XCLymS5bRJd9tpMwm4yaVnHMF5gG1PCTXgcaHds6VS/cBQCymOl
	 GqYLltTDn4Oe+xBeBfq+Ez9ubU+bRauyUQ/VS2YZXgfwnkD0AQJLrcRmblLWEwuR3B+gc
	 Xwtknqa9909sKP7TTves0Dy1FtJqFxwYLgQTqvJcXMXpvffS4c6/s8EijNkyszuxoZs0Q
	 HrC3T2UPf5ouhbxzN4/g3ViklctfPokvRHu7PZUHmwB+GBLwIWaX1jyqxXWEuit24Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=;
	b=Wk2OnQI3aMCmgMMIReTjMIs2w5FuFLrYW9VTGaziXb/I4wRiDh19t13jBI2Kfa/M/HBM
	 pTX3U+qDCQpaoWT+NIUnxF2RTDdS3t3TY5lLkw8xrv7jWyIw7xjFv+givJZdc9zwM/VQ6
	 3yhghA3L1AxoKXojl836CEYqbR8KnxDzoA6/La15iB0eW9UIvfOwqwm2sO8jKWj7QfHpa
	 gWCmLcv0kMJ/m+94Yzwr0nQI1Hcnq61SdZEU9GfKnxHoOF7aToEBFHOL1d61Js1gGtWKP
	 K4KspcGpmADQFA2W1Iu7nEESbzSpewKNQpyhNzOzPtaMlYiJCADSe5kDlgfhNfj/aOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMGq9cQ9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWobGbnC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14737606A336
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14737606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMGq9cQ9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWobGbnC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZq1O2616757
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=; b=BMGq9cQ9ZehKb9Jm
	ttlA0dHre3jnFH/sl1OPZ1ITFLvw946p6RvlsJrOjDQh0dowHd03OslaDMG7TdcI
	ce6XsT6IvCt/0Lx+a/yOIIIK2I7918jypi7oG+8PUG7s9HfzHTZZFQYTNYK8YXT6
	TWkVnsEE5CC/unzA7sU+7FupK4KjXbUViN3j1piCNd80x+h00SXS3amCy7uU032j
	AlN/8tgqMR6LmKM8sERznGERmf7bEjJHnLS2uRWfIte5BZJK7H0CoPqGBAtK+pKq
	rgBsen3dSKKsNT5sPfTC5IfcJd3EguYUAzX/Ayad1yyIxhwkdpc5eZziFhVQPG1c
	VEE0Mw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqsycv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso318246485a.1
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985079; x=1798589879; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=;
        b=FWobGbnC8q9zn2Q8b77sUYJYuxUV5/P5nymKMCID695y8Xp8pdcNiHHrgeHeUMLxgA
         BlQ71LQg7VmUzMJ4xZ6U4o5HrYKxFboEl3RrYcg07Zzr8KhWt9Ln49dP5b1HAORXEVXE
         cMk2dzf8QiuuvLZjA/HFlgmzqC3NF4bmINqlzVw5v2yzl6MyFBvQDANzC9F+4nP3TijS
         HAnkEm/4nG6gm7qIiJXW4gJWan3V7H07fCHnP5E14v8qgcwRz1tfSsRVcxGKNXtJOkGf
         ABX5T2RcFa5A+Mx5XuSyMLy9juqSEzUhBp6awY/SniMC15/lrbIH8DY3VWSUcJrCeC+i
         1gpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985079; x=1798589879;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=;
        b=1gCNM2Qq9T0tP6xVhbP0Fu2qjcrhlCb98YTFge+h0XjGN8nEAn5e1Nn8ieXwWcEuBj
         zB3vNrhE9LAWARXEQ1YxvSe5SvqoL+vd2MT7ReMW8hSNMH4CtwKlRHnyY2OlqMYK8Cm8
         7GetvLwftGtzdQETt6AcTk507tTZvG9t8WaUkkmuRhRv/8BHXeA29E/bXI8gMRwXt/ck
         1NbBdl/RPa+kipgwfZaet1/KU7LiuR9N4kXf5WK8HMPXgaXVduIuH/8yrVASsNaUTEME
         vGBJj22WTsW01ACGpyUjOO1LKmeI0B4gw2n0uL8TFmoUvErmUwt2yKgc2S8jlUIdveTZ
         CVbw==
X-Forwarded-Encrypted: i=1; AL+hErFKdNv80YeQNahmwyO6ze8znDT9MxLIao3K46cWBPKhLE7AmtZOLvfHMRVCgWfNoGWYOK+0y8Ug4yM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvFOWsWXvnwS4NT58njfnjwGbMk0DeQweNLh6zSxY0jtPtZzBy
	WFwg8wpgu03FZeDk3uJxCJDqWdCw+oh/dJjmRkZ5E4d2xsPOncwIKl+TNoNF0tCkJSdWrrAEj5M
	RuB2lJjYEJ3IyQJ9Sbxw4RhNiWLeBa72OwGRy4XrBjQvlH4ZGDAeTu7qe6Wzdzr4=
X-Gm-Gg: AZFdTZfB/ek8dGspBP3W4TYDH+Sy+x2NO3r3E3EKR10eeTGMP97XV+9V1xli4BSRS1F
	uF6jl4FOCVQ0NqNdceaqefK5tE0PRts3tYT/Eur/XO3Hl0/O4radyT2Qpx9njNMCQpGv2oOgl8M
	R2TkckDMZn0MHSAdYUI7wzrDQHXMByKy0g52Ax38gjIYwrBVEdp3Anza1+abtVKM6p1kP9W+BO3
	musBRbWOLi8RNL/xujdUHhr2mWTEpA9v9hkoSB/k0HMFrKmUHkwb9SGQiBh1tyyO/3AwRhehmMa
	UdMUKr321FjOqz7f1miRKjj/CNbPxfPo1txyV5thFXMVhCZU5sKXnmufKsBdOL5Qi9ZivVDOgS/
	6je5/HEvCJCRcwpyGBwAxRoDfUw/+0Oj5ZwjP2u5/VXXzSWUrvGti1UsC54qIW/TFXRBEoIN0Ae
	28rafoICS4ZDD6/3di0B2DtZw8buscraCByqi8zD2SKRO+at2bXa3N0sawlbQg4zpooaBCqVRZ
X-Received: by 2002:a05:620a:1988:b0:94c:ace0:b64c with SMTP id af79cd13be357-9562c7c8557mr752181485a.40.1797985079139;
        Tue, 22 Dec 2026 16:17:59 -0800 (PST)
X-Received: by 2002:a05:620a:1988:b0:94c:ace0:b64c with SMTP id af79cd13be357-9562c7c8557mr752174085a.40.1797985078578;
        Tue, 22 Dec 2026 16:17:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:04 +0200
Subject: [PATCH v3 10/19] iommu/qcom: allow disabling the access flag check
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-10-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8s9ObB8navRKQ3ITAkQpro/5ARLLT29mhgxcWP1fe30=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMCLvDDrGJ/TR8Tvj3zteq1qIeXvidI1Au2S
 ooUhwLoPAOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAgAKCRCLPIo+Aiko
 1by9B/4hhICSN3/DwjYUXJrvQ1Oc7ImVbwJPmPYi6oD4ZWyRA6UnWQyQ9wW76VW4T9Gz+EGXa2c
 Pc6fRBEHy5G1jUpx2gSpwl4QaObQl7UXFWw6c+3boHB7lUdDxfr7f3GkjEESZc7fsoBacDJbh7V
 lA1rxNnGV6y8cO4fYkXEGxYggqmuY5gS6OYs+le+3PKKy1anuzVvY7vt+HwhlR6Wgzcr25OU3aw
 MstWjCOK7yVHNGnypd3utnDhsz6ekOQ4PKiMv3Zo5u7ywyMJNNfE/WL+zVAsTYNgyz/lH/gHegA
 wbdGiDPr6HRr5dAc0pRjyUaRHVB/U5N/LXp0ZY/Wm5Xp1mJh
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: ysOeLxDgw5vXgowXNpznaTNu672_RZqh
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b1338 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=N8QGO60PzOrCKgfNF1IA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: ysOeLxDgw5vXgowXNpznaTNu672_RZqh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/oGIyTdYv1vi
 OR0MvPmX1iV9uwdOZui66lRDHbbgTFf6zIa/vdY3e2idec9UwbKOx69r4lDaEh9Wza42MF8CD+z
 G6lvFbJ6sV7pTVy0JqWquuw0oLuUYew=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX4GSrpiS2UALw
 9u6ZzNuBJpYqYoomjP5yUFtES5YqciKoG8Ar+WqSqp19XJr90/Jp1Q+5yt8dzFjHxE7RPKauAJH
 qvxyBKqXt52uwM7OEK2LVH7pJMzfSyLzUz1zPkei6Azx+/mXwxBEWMvUweDJK3ZAgMfJ4PIit+B
 CMP/4U4FhTtsr8LFZ4FnBvyvJY4jEuGQQ09THsJBBpBzz2nt4rsFwKy4Bt+WVceCTWR4gz+FiPI
 aVMiPymXfEoDhHgEpYJE5HxQaAwWHra5TKHjkGg7ggR78N0yISrajWesPLMKmzwRN5wfRPu3l6d
 3+bmf1S5EsoAMi3g1sYa+X2EMpJq8zwmSmo1+pKFaj01+uHPp1tPGTaeZADIcBgSlIMkmrge99F
 BXrzmdCdR2HQkN/1A77UnZPzbWBRRjoKE+frjMwk6x2U/fYX0RCW6H3lV5ZOqm4254b259ZgWF9
 VhGZoGC1MfD1EjtN7Tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. With
the short-descriptor format the check can be turned off: clearing
SCTLR.AFE makes AP[0] a permission bit and removes the access flag.
With AFE set, both the display and the GPU instances fault on their
first fetch (FSR 0x4) on the APQ8074 DragonBoard.

Add a per-instance no_afe flag that keeps SCTLR.AFE clear, as the
downstream driver always does. Permission checks still work: with AFE
clear the full access permission model applies, and a write to a
read-only mapping still raises a permission fault.

No instance sets the flag yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 0e71b8693919..89a2c2b26f02 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -47,6 +47,8 @@ struct qcom_iommu_ctx;
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
+	/* the walker faults on the AF bit despite it being set */
+	bool				 no_afe;
 };
 
 struct qcom_iommu_dev {
@@ -369,6 +371,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
+			reg &= ~ARM_SMMU_SCTLR_AFE;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

