Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985093;
	b=P/3X0DoEXkr7afiQzoOw5joaDE4ZN/TKNQwDR9uZllT6hX8KmgHDSAFy8T4aogtHw514
	 IuSD2n6VcqyWEapbGBX3Nf6oBlzmmSK8FC0i9sdCPurjRZbdDAOY0B6Zqcf1kBUSDo/bS
	 39Qq1pwP1Tqoi403QDI2EOhqiNGAexDQdUyJhtDhw8Y81hEgdjm4g1wJLGrDe49jDnwcw
	 GCmOZlmNXfi1B1XgnLN1EaDjjYEABuq+66CV0gS+iNFyPcOGTn9o9dHApnrgRlfp4JWyZ
	 2rKJ7fR5sLro/j6kZAGiikyE/EdI33vH/vQ4S45LsDBoC57sHDDo4Rs20boYVKtsikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
	b=nQdGwWaZQUOkSlJZXxVQ5dYQ5lq/9kRCovYF6ky21sLFWWpT9Xkv5LbtSCi5goQ/uqM3
	 yu4BGrIW2da9zuTUUwt5v+SsIvj1k8dS4PDgXYMUOySd+5pq4hWi8xT0+WcHlsnaYvNil
	 /svILvWJ1jrEQU5+LGzKoqIKUbWS56kWQaCXe+MBQHKklFktWO9PPKQmzRNGBejaa3+VU
	 M+Hh30Ak4wWAXjbaK/vKdvuREYQtClPy3O+98HXlQrwkQSKjkdwTb6G2aVquwfwdJtMlK
	 2fdaS8SSiBnOkRIUGZjcyJ4MW9sYGnMb/2xj//sXV159uKonjyRlpfu3YQeMSwOkECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atTj0r3y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCE3606A333
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCE3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atTj0r3y
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa9SD3718087
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=; b=RobAygSb8DzljPGH
	s9FT8FWq0A0jodd2+M+xw/vARTysKXRrwpY3c877SuWdj22CCj6b8eaM9shCGWPF
	SDDh3FDsEFoGunxAglep6CgilUNdJY+59/vOg8yczCE1L2DkMnAIfxcjpKCjgukt
	5sGTiFuEQzHbVd4Ch3lsoeGJfavn7foCkLihXPgLFz6NYtcxopBC4ic5NXHe75gD
	hdkI2hLMns/8WjHT6GLv7iEimJq4rngla0NlORLk4/kNEPbEGRN34MzMehlHzXPt
	wXovhA0Bg8cVk5EJ6L80z+mVpcZhfUGSlcgHZq4beM/LnvxE0BKKGRjrTMlT5CQw
	MnUXKg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42tmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75f10so249317385a.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985091; x=1798589891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=atTj0r3ygkFSgvBzt1BybbBlvRH/IhiLEc3fFn1BfiR40xlGOM7XF55526AjNVTulv
         e6fPTii7OFU49y8K+EsoXGrm5pMw2qMAyHneqWorYOf7QtvDgDvLBOVTiqZGBGpKWSD1
         jqd5QeeLnQrbzthPQpFcJ/WJPmmIbC85BUhxSSk7NAqDtkWmBS6hK76QoqfpbIp4gRTk
         6m7W1M3drgpTS+scADwuQ4CXYzVLySaZP5DzbLK4WAUM7LIRw2oNwQi697UI5H4QMCgr
         iq4uTuHD5jKEjU0BzwA2a+nGh75wzDfE3MF44R1iKFzAhGgS4SoxaL8iKjb2oZUjd5mD
         R/UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985091; x=1798589891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=uigcflnbK13oYbwEF8bsaBufXYybBKo27Hr244kfn396R5lTGo4r18Z6x95W1ZIXYj
         HDPjWIKwaRRVQLjvx3e2IxVY78ej3o+y2OCfLubVNWNdRIehv4O9oyXY/BOqv4Wb0jlp
         TofTPZKaHEaqQu6mQd8mgJGn51P0Zmz4L+BEXqcSW1GNZ82/XLwn+DDn7wpAZGoUbrxS
         8FEvq/G8RgOsmT84k1ACUC3gBX6QeEqNzuc82eT1Eqbkda2+vBB3jgLbjPSWIJPVr8pk
         Gp6kPWPxbCu8o/D8sMcZIiXG72Gi25syQt0m1lw3lZhhkMuTpjrUL0F3n9KTadxPchDs
         QKjA==
X-Forwarded-Encrypted: i=1; AL+hErG9K6pQ/0tkBD4XI9BOkdWg5rmySc+vdh2hQwN03sNnpBIcDQJuiu4mky5HmBdpYTt+qyQHav3mJjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMPGWHoZoQx2br5wuB7EZmIJ+pGYVwr5zrbJxJOSFVujIw2ldo
	HKZzS0fc/XlbU8ZQ9iTR3tgBVnlffA4DD3FP3y9oydiSTZsNZUMTqfuptAEY+MweO9HeRdKffrM
	64SogPUqfoVbgWRiidh7/YVfYrxR4Gc8xYLoqYaOh4xVF70/byc6sMn1tuUshicw=
X-Gm-Gg: AZFdTZdsrmlThlyah0YxsLJ4dpE4u9LSBNRnzZ9VNKsxu65gl7nSTO2cvn4x+x91sZL
	hL82tvAdFToJtFNNPnVATkvk6lN03PB+82Je4r0xOpvuyvkXAb2Mvumyl0EjMgJ65ObzfVC7tPq
	BTsAY0vHQL+khS0U1xV1SMm4QfeRL9qqj9JD3xueWOunnmU4GYvWcG1Oe7+dA5RsmXIk5m835MN
	LWl/+xvPtMIyAsFsFStYKpbXyZAxrkGmrHyLYnTE8JuqEbdFNf7GBKnWJyFipn+XQ1gDjuACnXm
	pGKrIw7444esijGm8FeTFoosiqWYUSdwWGjC/aDSxcaT7gS8vcrkYlyQ/gR8MloC5bF9OI2C5qL
	x/I1Csud5sBLpDrck9FVVH+v/WNrnIOW63BLI6M+ZEXL6oIMnmHNXKfdsOQXLGav1MPioXr12Ro
	IYGyjDd8JYdrqUDJ2KMzspf0KDgWmBCMYF8k4Xr1hBNqYSj3HzjlBTETlK+dIcFtmjkvXWyjeN
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716923785a.63.1797985090617;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716918085a.63.1797985090064;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:08 +0200
Subject: [PATCH v3 14/19] iommu/qcom: allow faulting transactions to
 terminate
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-14-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2254;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZjgsZMLFfAJ4pgfwF44SfuM1k/7Apfvf1OCPCljgMPg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMEdMLQsKBDLYVdImz3kDphHinJD9OdFEWAC
 ca7GVMx5KiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBAAKCRCLPIo+Aiko
 1ZSgB/94zVNJB/iIoSKWQh1rAsGPg8YEofJnERmIxD6d/anKs+hsQh+LYU4OstQielBN3MLwG3b
 /Jhq10GiwUl5wnZ6h9KLXeUkNBYFHT7TvnHZZ6jLPaoCKJEZLB7FikUlDxMLc/984KpCdDJQbwv
 prQ/wqv3DJHYHVrebp08oSbMxJotPgItFraQCJ8bJHxNwhBMRVYu3brwYoEhoksfYfnertJSLrF
 Z+1K9/HKrQHRP2WaGJML3UFcwQWPiVh4QUkiee7pdMm3ax2oAeYfv6mLQB2zmbi5UhFFKn5iPJq
 GFjprr4l+5LOjjvTax11/S2hupaI759z9I881dtoYv4CSnE6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: CLu1yqv5vAUmvNiv48oeHPdkAIpwZvV1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6qe59EMJ6SqU
 VeQ3jPjC/v2GzEEjGZNeBRO0VhCjP6vHLv0nGKWHjQP8z1VdfkGT3sO7lrGJ9InMCXpCdWAJUXi
 ZODezpgzh5QGgi26G7i5SBm41jpsfNppz+R4LPMl1tFY5mOXT7z7FA+4j1FERr/WV3ok75vFyix
 eEadVdoDyTKmW1vG4XeSlmQ8hVCmC8zKnPyknHewulgSzwAh6ZLzg8L2n4nwoMrHYo6uP5hYXtq
 mGXTsBTvlA2Lq7k4ftXyX8qifHObz1u4n/V1yfRPux07/JhVrjiNJj2zYgxOog2g9KBo/6X9FW8
 DqcKh1L+/qyPYWSk3GkRKDLGYXUv4lUxeIScduJP3BaN6CnIBrgDNFW2EoauXTg+7LsqD02Gi/A
 RsyhMJOWlTlTMmoNUElyq8c1wE9ac+ur9fVm0xxBQ+cS6MMXwdLP5USRWAwc2zgAJVcbZKIYrt/
 RnUqx8U78RsMQbYbwqA==
X-Proofpoint-ORIG-GUID: CLu1yqv5vAUmvNiv48oeHPdkAIpwZvV1
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b1343 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6DKinUfVfRQf
 L1a6yGK64tQRlyBQENu/vNL5yZT+5JOPklp/+m49lYo76QH/WneRfjcWSCPyZmCztfaHMMouGr3
 bZR+/aOU2OIieq0Lfu1naYNFs5pM63I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

Context banks are programmed with SCTLR.CFCFG, which selects the stall
model: rather than terminating, a faulting transaction is held pending a
write to CB_RESUME. Held transactions stop the micro-MMU draining, and
anything that waits for the front-end to quiesce - the halt handshake, and
TLBSYNC - waits on exactly that.

Not every instance wants the stall model, and some cannot tolerate it.
Add a per-instance no_stall flag that clears CFCFG so faults terminate
instead. CFRE and CFIE are untouched, so faults are still reported
through the existing interrupt handler; only the stall goes away.
Writing CB_RESUME without a stalled transaction is not allowed, so make
the handler write it only if FSR.SS reports one.

No instance sets the flag yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index af4159ff0d99..011d9ce408aa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,8 @@ struct qcom_iommu_cfg {
 	bool				 ctx_restore;
 	/* the micro-MMU must be halted while its registers are programmed */
 	bool				 halt;
+	/* faulting transactions must terminate rather than stall */
+	bool				 no_stall;
 };
 
 struct qcom_iommu_dev {
@@ -252,7 +254,8 @@ static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	return IRQ_HANDLED;
 }
@@ -447,6 +450,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

