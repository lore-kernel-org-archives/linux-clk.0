Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680964;
	b=GM0x3wvSWdwD+aGXGsJ1X8DA8Io4nefr5k8j4nXIX5yYxAX8YgrLwCByuGF5KNA9G4gq
	 aku+7uYOQthl0PTm9sOKRg22FZoA2LjssmznGkzUP5EEhuKs07n9UmBUgAeCs0gLZullu
	 Rh2LiN2wpIHWHCf16AUyFcTWrAxaIgR/7GFH1vGgcqbKXMmhjqHsqkQd4bvY8eDDhPf5A
	 aUCLMgjB6rVcB2I4BdS3g/Nymz32sE2aNkoo4KG28+zNEd8MNfcmQkamghX2GLb2mEEuj
	 nygrGAfdq3kSLzCk437EYcctbCHR/6Eev3mdojhAAI2jeKP4pG33/0ChEykqrz8g/Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
	b=eBftM/7jackWV2sFC0/0/NkFbBaHG+2gGy0W3vQH9dfLsH/nUpCGuk0Z/t0o7ZFQDQju
	 1hi3DBI50QnwHCfzeM/loCLf6zkZXVTTQMqr2Ydz+DI2RUBOgQIEhL1EhsYUczg//YVjk
	 5ade10zvxn5Tn7NO/ycKZ8v1PZlYhvhFKN7CwIbArfNNqgTbtikHf3baJS2QS2aKAE1YE
	 HPdSRSBKRAh5Vjp0Gy6VFTFIcB5t9MEcbXiZ7tLWVDUGKvaRu7xvkVVET1Kga7vhBwbBM
	 DZQyFwTqOUatDv/9XQCKXjrv1BG8QzIzaVhYUuY6XsXdukeoX1DMPgc6eJsW/RH5V/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGqmShMl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQyuXJ8h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2BD606A333
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGqmShMl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQyuXJ8h
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6vTTb3010514
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=; b=EGqmShMlh7XIcAJC
	qHxPlmF6NedP//KKH4o5DsT0Usn02Pf8VUqRsUdGMpDEHbBG0CRGMaK4/b3YWIRA
	bzxpbmRTgwdFvSUAc5swZN1UiF2p4Fwu2Q0xPr0kYXEK+32nE896EFqWIBdR7D6r
	+N7A+dyM9M31EbMcdBgeCZWhiPAoZXcpPlIxWKWLUTISQTdinCkUgSkNrYnotZiG
	FXPngAW4ChNatewmgkaZTq8qPZqxJYPl14XPcWtgBY9TE7RoRhOP83MehQX1EqJ7
	moGa6Tp9QEXYS5RBJvRdzqWXAKeoGTlNewSZV2uhQaan+Q7ltaq2a4IrfrWTL9at
	Fy+slA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso454992185a.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680962; x=1798285762; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
        b=TQyuXJ8hH4YYYGA1RNUYadZM/d92kQPzx/oaUfnAKP/EF274Avs33PWgqWGwE9N1fD
         chDY/E6hf7tMEJc5zEpZS1gC2J1FIxhGR0M4fdBDC30vGx7K8UjwZ3rWP1Ctf5ORLznu
         ETdGyeVf1ObRrilw5/2CluSc77v7jvajziHKo9NAqXoOwxnp8xby+SsmGUZJsN/2QQGw
         pGSYGW6l71tBCX0VnqEwl8R+q1bBEHJyUkJG6+MZJeXGkadcNT0F2lGFId5+LBKsqmlk
         4Y08K6RD9OLsWkKZutTqk3c8ZoH9sGATsnimA3ljmn2NKiDGgdNcacGBEQBuXrWR1sTt
         TJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680962; x=1798285762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
        b=GINhygnOAPfqeUfUmmbtDfyxvbbHgqkDlgMq9Jsti2zm0nC6xYY0SnWs7FwpOPLcRy
         gpgLvIpeZ+z1sny5HhGlyoBn0vAhOpwrf3IZv9DAFfn317PARdX4++bbJHlpkeX/O4zV
         panKaBfopUrwQWjKFB/JpsAIN1o+O9H+thAE1HQTnEATHmhd6u7M6FPHDbMb4vC/AjMf
         LVM5BdIBaXUM/kak6w2j30QtZ5RBiAU3r2nRKhjiePapYcG6kVrLmk1Re0gO9hXGp1+L
         aRMpuz4eKPv3xtRcxa9jAPl/fXxGrIRVMeFZyy1s7RwZzMFahcugLagSD2xlGtJAuV0C
         hVUA==
X-Forwarded-Encrypted: i=1; AL+hErGgw1vaqkzei0/19QN6GfQU1XmdfF2t1PBM7qaia1A7zsRNmT8jBZSW3dOV5Ko7MM9e/wHIIE/3oWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/AJbREZOn+wdzN2lC3xO+6fFSrCHW63VxEQ0GhAktaD+VQ9sF
	3U3OZdxH7svF47DZuq90k4Ns0S+a11HklgzibLjTU/+1Vesw64NKfdjj6GTPaD3N6lcpMtuhd8E
	1RLGSpCev1nT9Py3oL8Iu3zwDMkUDJkSGWxgc+mud+sIeHIhwECiiiWVAdLw6P8Q=
X-Gm-Gg: AZFdTZeGjrZeLghZx0VFcRok0/H64tDJCaEd8g6PGVjKL9g5IGXR2uZGyAgMbig1snB
	FKio0P35u61nX1/QhmvaovFd4R6ik7IradOD4tvtw0HSyUaXPN8RbDN8jxd7nwEPKtOIrQhnqgm
	pk6fiao/98V+ysYJ9D/Q6oviQAcdi2hcUS2b0k7Vk+AbaTfd0ZUsue7Hy38BO3p4pMrwbGdF2/6
	tA3AuvKWlGQu/eKfEuWRtrXLDsyaRKkzGRDFGsEGQgSOsxKCDJrdNadgcOHbrgt/K6A92yyDhdU
	Z+6DkWLwYtbswtR66iSWk91rd0dbuQFXUGyhmbrlNieRpBtAwE3RWos2vfxTpQGATdc31lgrOI1
	7aqnu680eUxtio533pCqfUtiJ+fh6k/JjLkV7VnbOf1dZVZkHZpuYvVqb4L0GVQ1RumfeVmCj9R
	EX5iCs82MR/6wqQ6X4BMe4u7ppRnzZ/tfuZZziZr82SVm2IH5suRD2W44egV7opCtziqNQqVLW
X-Received: by 2002:a05:620a:4444:b0:94c:a194:bf1 with SMTP id af79cd13be357-9520abe4dcfmr182713685a.23.1797680962503;
        Sat, 19 Dec 2026 03:49:22 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94c:a194:bf1 with SMTP id af79cd13be357-9520abe4dcfmr182708285a.23.1797680961902;
        Sat, 19 Dec 2026 03:49:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:54 +0200
Subject: [PATCH v2 07/18] iommu/qcom: extract context bank programming into
 a helper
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-7-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZGElO7PEYO8bMWOXBzhPCzXjZ2LHGJmZNOVM8SA75Ms=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8qH+91zIO9DZUpoTkfIJsoix4knZtzaAplk
 t8bRE7v+wyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKgAKCRCLPIo+Aiko
 1XXOCACWaXA46ekl/k3u2mp76TGXY4v5wiNjcySL1yi43tjHsDDhoDJ//rk17kdixLX1MawQjTC
 mmdrioBfIIWtqt/biEBcdoU85mqID/SOgkH4paWFor5I/T59wDagE5w5GdCzzpVPa+GTi5xe9p8
 U6lAQio/QxafHE3F6jCogLAmfhCEGps61irj0dx+Q3myZ06SxjlcfsAxFvtJKLwmrPOtUo5FNjZ
 2CP/Jmx75KpJMd2acQl6dvP/dC2tZjDbsBad84vkOuoIrPrpN8cf0Sd6uZSgAU06iEb8V8zc+vZ
 nyW2dBrJMToo2UVrLK6rVNlB42hCTbN3VIJK7bJMUrMERxJ6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2VUZWNzRI15k
 A3H+ec9v0QcYfrm9+3SziQnb2bOu4lFtv8KZZ5qHo0iWCyO/4jVk01EInQ5S3KMCaiWCd2UUKx/
 98bdw+aaOLCDVC9kF9/eQQHyE1SG8lM=
X-Proofpoint-GUID: MOcQHGmZ-jNlajKxrEJrHAdIFYNF72qU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5gmTkHgHcq4l
 FhPRnoLG/YwGPKeu9BDqxpkUg2z+oYKwbB8bMOhlEX3xBTLdL6ZFpjm0Qquw56B9DTkob196rnm
 h+psSZuTtw3+yX/05Tpy45Jt55P2ckR09hoy5rnupOB6X3NIdp4WA3n+l+LAuRJQxsF1VJMjE3I
 ClkpLeMFcbwHSn6NuHCkPcAdr8IWdp4g8Vuw33WS6lmbPKQotyDO9iY324tNeEzocXBD+9E0pht
 AyjeA5MU/1hNFAXF+ZMnmRoA/ty9nx+oFP3Mhi3AHZnQ/KbWjkLc4i7Ra39NVrzQV2j1h1yKuJ2
 veh48Ds3tUbN5nK4g2xPIjRu9k+QMrJe3iNqfc7tq1KAOper2IfUwAm28nT428g3ueKnIlHKfVn
 J+nC8ILfXWyg4q4lECWEKL4k6qnt7hvArRSWg0Yn+HzTH0T7hf471wd6x5qpaely8HAtskyBRmd
 xJAQmSYSLlKZ9LOy1gQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f43 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GTiPovFEgKA3HYAQ8hUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: MOcQHGmZ-jNlajKxrEJrHAdIFYNF72qU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

qcom_iommu_init_domain() programs the context bank registers inline,
with values computed on the spot, so no record of the programmed state
is kept. The MSM8974 QSMMU instances about to be supported sit in MMSS
GDSCs and lose the context bank state whenever the power domain
collapses, which requires the driver to reprogram the banks at runtime
resume.

Stash the computed register values in struct qcom_iommu_ctx and move
the programming sequence into a new qcom_iommu_program_ctx() helper
that can later be replayed from the resume path. No functional change.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 66 ++++++++++++++++++++-------------
 1 file changed, 40 insertions(+), 26 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 745750856ae8..2baca66ffc20 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -62,6 +62,11 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
+	/* programmed context bank state */
+	u64			 ttbr0;
+	u32			 tcr[2];
+	u32			 mair[2];
+	u32			 sctlr;
 };
 
 struct qcom_iommu_domain {
@@ -226,6 +231,32 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
+				   struct qcom_iommu_ctx *ctx)
+{
+	/* Disable context bank before programming */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+
+	/* Clear context bank fault address fault status registers */
+	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
+	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
+
+	/* TTBRs */
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+
+	/* TCR */
+	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+
+	/* MAIRs (stage-1 only) */
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1, ctx->mair[1]);
+
+	/* SCTLR */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -280,32 +311,13 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		/* Disable context bank before programming */
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
 
-		/* Clear context bank fault address fault status registers */
-		iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
-		iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
-
-		/* TTBRs */
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-				FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid));
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-		/* TCR */
-		iommu_writel(ctx, ARM_SMMU_CB_TCR2,
-				arm_smmu_lpae_tcr2(&pgtbl_cfg));
-		iommu_writel(ctx, ARM_SMMU_CB_TCR,
-			     arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE);
-
-		/* MAIRs (stage-1 only) */
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair);
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32);
-
-		/* SCTLR */
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
 		      ARM_SMMU_SCTLR_M | ARM_SMMU_SCTLR_S1_ASIDPNE |
@@ -314,7 +326,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		ctx->sctlr = reg;
+
+		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		ctx->domain = domain;
 	}

-- 
2.47.3

