Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985070;
	b=QdGsLOASUfkhadc3DFCr/8iRzVC4qawYCdejOx/YoqfvtvmEbrulEQqhp4d2Ru6HQT3D
	 KdDyVGB5Ccm7/mMk2i7t8jaaNJ8vDvsz6K7AWcGX5hf3HWjF11LG6R7mETpNJbKMbk9e3
	 oGQS8Ncy2WLEoJ+Vu5EXUXG4X8GR/HZ2gpk/2/CJUKv7JDpIqgjXGQy8CQiB1hPtUyn67
	 vmibBp5h7EtQxLT170FPjlOvv3VaXbw6MIqwUtqkeG6OXG2Pq0u7JKMQ7a6/5mqZk2j1t
	 qJmZynzABPu87OmyE+2ZSPxnE/kqYzGHLZ0+pzuzR8Cy8RNDygVdpKrP3l/21u+zqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
	b=A4KAuL3O31hBOuo8+m7jUK9HFPxNYTIggMrHQ/qifk4R/8yCZrb0H8+QLxEHYXAn6/n3
	 hENYO2lg9sKFSeVpeLIFBlz7hGCciAmPJ6YaDfDMPPoV9gHbKMn+rAuBxnNLaUyqUecgG
	 BBRLaTQPiP9V9I5TjB3U6+8JBLmtzQyZy60eWMFIwaRAQKUrDMSbbqxzpBcVFrXGCnfxt
	 jjTXWkmHkpQuGe/725Z4xB67JRMwQebtha5q/884Qu9KrMFuOfzjR/mE3BAdhmL6yBuzg
	 3cK0zeG1v41fWltMxqt+AEJBY1+w9GCqxRY/KBcyq78/NQaVCjBvFyA+jOz+pODt+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nG350PPz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z4Ij7Txv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8321606A338
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8321606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nG350PPz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z4Ij7Txv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaJ243718918
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=; b=nG350PPzhNcj9QkV
	LaSVIZwdkRDvN6U3eVIvbHOrgeWOSpGSFCY/29kBQpxVTvV6TmjgAT61BoO9VFsS
	lDXGPyJ3FtEON0RkqipQFZ4+ICzEe/7Eimb/Ui6eyTsgwdHyvPMC0SsLFlx38EM3
	b8NXaKrMRggmoHOMzAg954LKP5zyQT5db7BqRCpy+dC3dCXSUSJdeRoYWFYDCMct
	9o1Nwe1ArJZLxgKDbEv60uqRA6kOvnvbfDoFX1ePeNgyjrV8lHnTYbaPWkxRjLiO
	pD5SKyCODRDfYksjqRLciTQP3MSL5ZknQfQTILQ9fIa4ihO4+ZB68hjS6c3wXc2/
	qu+b9A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42tk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95452706a02so289171685a.2
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985068; x=1798589868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
        b=Z4Ij7Txv0TBkyEVG71DQMYKdZBZL0GTMV2I8/IQf1rNFRGSy2Tnvn8QwvuWrNEJ9Kh
         p0Nfeiq2P5MesJnXCJCaKGOuEixhw8KdCyCrQLskfBsfYpyTLHF4zzEqLQxCNgZfat5J
         1j199z36Zpvvt/RH1RgahbQGfr0EMFcyr3InfUeRhp51vactGi5EjCxwmkrI4RzTdZUt
         nmZPBC8Rt2XLyCt09tPYyxJC0jWm5bnNeBgFzd+mjQDprRjrCM1skBrcv+XwkZB4j6Wt
         TkffDALKPT1lLlKYE+1JZPmwWZf2swQSaS1Diaz1+GVZaqznoFe797JgQkjNVqwYMSJC
         nmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985068; x=1798589868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
        b=ERr7F6TUkYSYj/IvMIm/eAhWLW2bJqzy9EhiGA+z168meOi5gjQF4gzB0NAn+nene9
         l3yAlelosez3//NeFml36yN6zVvrbURNJ+g07chPHzoq3J9ljQjDidwkyXbSq1iyx9/R
         vl/FnbhWxb2X5j8voXBAyBzba6Vzki8uxafMZrS7yyrip5jQKZ2QoprVBKxseVAuQL2U
         KiSdagxIy8/sQGi5J2zpggP0jLKA6h8hGpmG20HppK2t33WqG0AekX32yuRURwwUCmeL
         8zp+58LAGJzPo2VL1CwPUXHGPl7jNU92PHPsiDBuxn/fPr37zCbimVdIZWV1FiRQfRHm
         oi/Q==
X-Forwarded-Encrypted: i=1; AL+hErHmrBUXcQm9epS3dCOW0DywSIMWRb1t39N6QGc8cLAn40m6pxrmKzfqP1bxAe8Vmzqps2/bCGU1unA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiH3pzeSfFKAF6yzacjPvN6aUHYeJxJ0O7QofXdH2pYgZb9Y48
	ntAPi7wu3/Xa9VrS/0iiFsxUJuBk0cZ0H7k166yR+YqzgKPCVp8whbkQ85LfCascG5ZJczkWACs
	z3TLA7yNb/DahZCgiuVakbM1Y2bysq3hcAcPf0ricCZZFyRqLd/wEXuZV7TVAPwY=
X-Gm-Gg: AZFdTZcql0oTO2Y5fVfCh+SDq4HAeu7+1i+5OwBu8IUBLtopPBcZDenB5CxZxgAcOA2
	RgaNVJDM9aODZ2ojnQzXR9rqJlKs+1CfwIFrsHAGSqQ3cqAoYAzt8oUqEqxtY6fqXMEiSnIHQFw
	Wg/gScQLqV/92FSh6Fmlk0i9eTflZ1i4yJX7mxM/NAWyrRxkYe9jtrQ0fZbmIKNKYvOD/hr5mc5
	wVyenpOwTMgz5eqJTYulpqDNqHp2r4sj6BzygAcCfgAZJ+8Ey9rK7OIJjfawQ4OyZPWV7q+tRWc
	KQn5LYv9iz92E8UbWbUL/brtCeM7Ffj7HecEBUigtjulizIdl3awGi8+qmrTxGWXFP/7QcqM9tG
	8Mqmy1+7t1Pt02x/Pjq1c6RtBU7T59Ku642cJystJYDSjE9qBVWbGLWKj3hwga0ccvTdvCK3dCK
	WEAPQ5/qjlS14GHPxBxKKBTT1EhvTQzaPswmjQ3hQQGTjQzNmSMbc2UcXlGblHvdvsazKObqjW
X-Received: by 2002:a05:620a:318b:b0:949:8d02:38aa with SMTP id af79cd13be357-9562c9bdab4mr682831685a.51.1797985068061;
        Tue, 22 Dec 2026 16:17:48 -0800 (PST)
X-Received: by 2002:a05:620a:318b:b0:949:8d02:38aa with SMTP id af79cd13be357-9562c9bdab4mr682824885a.51.1797985067431;
        Tue, 22 Dec 2026 16:17:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:01 +0200
Subject: [PATCH v3 07/19] iommu/qcom: detach the context banks when a
 device is released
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-7-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1346;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IX4tz/L5KF1QTOcRtQlTAZiNL28OdCn+rq3X7FhvTBw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MEPwI7HsstBJ9hOUMp9G6U+euv4kv0Aa+yMtK/3Tm
 cuO6i3pZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBE9sdwMKyOU2e5wh1WN0+u
 Ip35QnimQLWeN1vVDOVVSsyv42MffXXh6Ipe9k3YRNL+5uVDMwyeKbRoMOlGfuX/EHnav0pS1cV
 nYdpHpSe1iqHbnyVlCn33DF27YM0Sp50zJ06vN+N8y3Gtj83D8qSVbldmoLvDsunWSky1Gw6yec
 g3cZ/USmT0OnXj4Q7ja08/ffx23dnNYMr+b9qRrU4dwuXTZJ5KHax/2qXE94J/x3ElrXJpkb/yz
 +U2s4n5LNjcfX6SyyWXJ2qFQaFcl0xCmGcv+5VQevLGVqtmXeNYmxrnJg2xf07qXJ2vfzz//G56
 68vQjjdfPj5feHaRtM7bjcv+Fmqs/mTPVd382r76Y0ofAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: vmhAlanI9mBvGNy_c6_d2UbSOdB-3AOz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX0vMUutw2p5HL
 xoVa/g4D1MKhkZ85kJhsPuL3QnBosYx3fb+QpFuK8/btXtY9rbHq+d2+qdVj1nFBUlcG/Y4k3YK
 l3i8d+UNFHrp+8kkGw9vxRWIQ3fACm1hjEOq5CzJ039hIA2j2mBD3Wk3YPFLS2vQa6UhJlnj7gz
 2x8FDvqMirzHhyrO8UJ0XpP1t39IdkMBwUUSEZtQoGnITx69tkGMk+Nfu9oP+835q+js0GvSxWP
 Bs+A5URWc1Tbi0io1+OgRJ4EcJqtDTHWGOfKDenwmoPGHygiWHrNa/RthEycqmyrXVpOBmEz/hO
 lkcV+WULjh8ZmXWDd2Uv+rO2Wbqin5qpCxU0XC/zWUURmClD4q12C3RDyav7i+yiapm2wHu6tB8
 p7bvjE7FdJGWzMqcRAUJ+ROYkfC9aWKY7tB+CK4f01o7qNM+8VpfSFGQfNYgfyDDLxfarEv6c5D
 QS6gMwTYj2Lg9p1pFLw==
X-Proofpoint-ORIG-GUID: vmhAlanI9mBvGNy_c6_d2UbSOdB-3AOz
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b132c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=b63D7KaSshglDgVTj1IA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXz58jsDl0rcuk
 t8+JbEbjOK/3eviJY/G9tDU7oHinOzvyGJ+k6wxVCIsEtYrm7DAqajHKaYUPbVmCst/nbLRFfCl
 bjsJUkm78uY8EpRI6/ON+p4civE1zU0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The driver provides neither ->release_domain nor ->release_device, so
nothing detaches the domain of a client device when the device is
released: its context banks stay enabled, translating through page
tables the core frees together with the domain, and ctx->domain is left
pointing at the freed domain for the fault handler to report faults to.

Use the identity domain as the release domain, so that the core attaches
it before releasing the device, disabling the context banks and clearing
their domain pointers.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 26a8a94c64b0..841d09838c97 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -640,6 +640,7 @@ static int qcom_iommu_of_xlate(struct device *dev,
 
 static const struct iommu_ops qcom_iommu_ops = {
 	.identity_domain = &qcom_iommu_identity_domain,
+	.release_domain = &qcom_iommu_identity_domain,
 	.capable	= qcom_iommu_capable,
 	.domain_alloc_paging = qcom_iommu_domain_alloc_paging,
 	.probe_device	= qcom_iommu_probe_device,

-- 
2.47.3

