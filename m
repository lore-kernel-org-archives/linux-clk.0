Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985058;
	b=EPTnnsfDKURp0/fhPQsdA20HejVM9Gl5F+gO+pqWQyHpBnVtLMYkmsLrTkshPZvD4uho
	 w3miRjRAHXXQmOrPwDUMY9LN4VnQm6aEBhTYT7KRMgE1NJms0MaMCNqX1ghGkBR/ZFLnp
	 EREg7H2hEqDrtb2gyNuipkIKOrMgIcphyS5zQa6wPp5P/0AFdMYfrVbiK8/AUYxs5iypH
	 ajqLh9IHgTum7OgJ16u2NngrJfphTxPA8iyZwe+tYz68PO+YR6GH7K+R+rsRewZyfXWxq
	 EBkSJv5IB8Qv7+bicCIi3PkB82Usb9K4TFMvU8kro9phEWkKv7qFpSGaEaVL55i6Mxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
	b=myXqy69yoZN8YGYiNpeUbwTlWr3xIEEkuz3zSIU/TLzy6uhhOc2j9GETzsrlHryFCeuE
	 E/xz7fX25wHL6nHdnJO/2GvlISBp3sJPYAGHuNSkH371g+hhTPdo/XhgaQ7223CwcqgUX
	 E93fmbeSWm13DkZDmf+7OPDDVDovaJLtAzXuonQNBTmH/h/MpHpodf7B8aAcK4Nyx+2v7
	 AwV0cYzOJMHwg8eMgpOB4bSuEzrTwsYFIN4HNpMqd2iyUzvGe22xgLdNS9dPu3oVPNN/O
	 leF9cStJDSREePEioLQfTV3ltiOW1ocCMpjXmArxwPcUtAG49nelrEaMjNle3wCC+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVV8aKxm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FyRdixog;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D866606A333
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D866606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVV8aKxm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FyRdixog
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaRtM666442
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=; b=RVV8aKxmxVj0t7vj
	0hHipuy4OheKxaK6adG3lFT5IV00tHxvh/9+D5FNxWDH8i/oVgLM6mNmVOq4WKOj
	7Vc3aultEzmEgKBzpn77gmeGq5McEt2e8MLYt+Q/qvs8clrYQGEzVBOwNGFWdbcy
	Co3VElfiAVmdzcqZDxHftelAcRDVWpnaS6uHWnwMjK3gAtTWUAghJPQTQarDmS1T
	f0Y3DT8KIKyJt+NLRawjV7iIBd4u2mUHdRqkkeHX/QO1svjrCf/IlGJmUDNeuYmq
	l4A7EALV/waXLlQZWDfluCmdXQrGgPMgJZbc9btBRitFVkrVFVL4Z6quY2dnMWd3
	GKWk9A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:36 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95275a70b81so300971685a.0
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985056; x=1798589856; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
        b=FyRdixogyUiOiq0Fdy5X4T2iB0SZSiC0Fw0yHlsFa9vUN7Kb1O+Nd7wrF4Mdm30vmh
         flPeYNyZHVdZd4DxfVg2k0SxWFhuzg3e8sEyKCGDjo7CM3axx4l74OEVuCIreZHclL3a
         5kfqSx8sXhW4L4e5jD/ImoL6tdt8p4uSZxJWOiJz8R3+/haNO7Vt/C2E8qL9j6KIzv7F
         hqoOVZOjgyct1nrsmz5prNSEJJAmnwrpCtzjuwUH3rUaov8kVBdUxbwoinZf45UGOLuI
         /PQKct7S+QDFCiXmTnkUcVHMd/RGDwwW6tQFyaa/NdLHq9+rMQLQqkyTvZ4pfjnMmAEw
         O1KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985056; x=1798589856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
        b=JXESkfAA7K3bioDiES8twRNiCeKVU42JeXC1/r/xjsNR748RkX154A14mgUO9ZWcpc
         E3CEhzDFc10SwVbe3vEDz3gXpSj3CWP23LTUZhclNDYuL1vYjId6X8bBrBDc9stY5okq
         rYp1jyre5j6Dit1cTzZmMucVVa2QfoCsFvOgHgxOgtFGGEQDehjzkS6iyzp8dbSg7F1u
         bdUMnGd1RnMTiruSTxMUMvEaids99phgaD1WkX4ZAfHnrIizo1/v2Zz2oaETqdjdY9Zq
         3hz3cnDqu4RPR1ybFfjDSdbGdqIw1VIGDpobBbP1Lt5+JqqRWsQS9x9kInTxDPTRD/4u
         /uLw==
X-Forwarded-Encrypted: i=1; AL+hErFexbUOqPXtvGbRP78JctJ1l6emVTd2kCj9jVHEJe0tR3Mgt8TkidgNfra+3acrhigCLmyI+up3/AU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl7eGSEia88pqfsTSeJEj5+V3GXAgOrQykcxuISUqvDGbYE8q3
	4RaVDH1gHfWlPwPCUDNhWRuKbWG162eGV1gYe3XfdwINKtWpMcnwZ9/fpMCNlXTuOqQxdqArjoz
	nxHYawt4HqjdQTggFjGJvWLxtP0AVLwpmXbb4e8B9s9NenZIF4E/2GAZJETwHFoQ=
X-Gm-Gg: AZFdTZeb7RqpNmAsBCh13Sa7rq35WwrwPMaZas5/3dFY3afiRM7HtZzhH+gQl5xtp33
	5CU9G/LAgVp2H764qsLc1KF1OQr/fdgBrFdIn/d0PMGhZpdf6+9kmi39IgzVIAHRzTVy1zQZmtF
	X3mdUJ7eHPkq6bJGmMOmKvUAHnYHl82s27b3QIZncGPNtxXEFhRSUghLxbxokfyw4CIA5obs2zz
	uJMuA1t6Jz0WwNe+Me6a+WhlBtBeNAR+I2pc9+imTtxExwOTyNogpu1Ig3rgGRVJKugtdajJ5ft
	Dh3+ZvF/Wg3KtRd7XzTNkjNH/FyWOc30/NJC4NGaDKJNP6k5xn3bsK0ztdZEGOkEjb53xDhh4oA
	+DQFwM1rPyl9bDpCRHSrMkFOehU0gboUkXKDuia67fe4rQL5N8TeKvZrp5I47l8RfLtF33Pw05V
	r7O5/2Rw+jq7WA6121qzLQcvkMRW3Xfr7502mY0jwlzVtYFFheryrXJVlinAed6zKQBDDxaonf
X-Received: by 2002:a05:620a:541b:10b0:954:3482:d5ca with SMTP id af79cd13be357-955a1c82e6cmr737019785a.21.1797985055828;
        Tue, 22 Dec 2026 16:17:35 -0800 (PST)
X-Received: by 2002:a05:620a:541b:10b0:954:3482:d5ca with SMTP id af79cd13be357-955a1c82e6cmr737015985a.21.1797985055342;
        Tue, 22 Dec 2026 16:17:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:58 +0200
Subject: [PATCH v3 04/19] iommu/qcom: don't report faults on context banks
 without a domain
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-4-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Diec0FN16Zz06FBQAS4twfdqfyZScZvxh8xHgDYweRA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL+I/IKrLnA4Hr5JXUnLv6OxlGeSKVf1xGFd
 KmXO17XexyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/gAKCRCLPIo+Aiko
 1XY6CACMXUm0dGhLwl5tr7LHcEWirrYZNLfzzDquR78Ml2/6WyltqWh1qcw59f0PffCDexKg3HV
 2eqW0r62ByUU5fNhFbmzWTLtS+nll5MAERd9h2dJf/MSZX69zfxYC7BfzydbeIZotRT79dtZaml
 7dBLBxI6QxCA9sHUxaaMenOu3M/0wTxZqPf6pRs+6FGGDUFrwq6yJQQMo0g4y2nznDHCPttb8V6
 ztqeOqz7RFuZyDPsznUF2x+4IHIdgpc7H0++j47vSC/R8faHqbWVnLUwBk8HVXQ5E3GohsVdY5N
 WQGlny5vevQdsxW2CVox4dry0hQi2bW/d59huAtNIGkxDP5O
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1320 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=bieYQG2z9jeEDpsVe9MA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: vyLk8CENVCYsA9spThQlKoLUmh5L3CVU
X-Proofpoint-ORIG-GUID: vyLk8CENVCYsA9spThQlKoLUmh5L3CVU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX0W1+oBp0RZ/O
 lvDJl3Dtk2/1tzYLm4+oAn8edt5g5WpkaCanoVRxpPbU8NRmrYLGk+ThC3MpDQ8AslQnA/eY5IE
 qjGB9GxBkK4u5DwuiinSL+U6uuC8fEA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6goAdeNv33xW
 vBpBTyIcwlcf1FaOGeuXA9TlfG1UtAv2vwGhNjDHmNfGIRtKuhFidplz6lKb7F1jlDn94bG5zIV
 belC/Q8lfLMDPbFZeFHbONrCewI9QL7FmI/eWtnXjavNkNqE8uXTCQlOPqz0yXMIXpnBRDJXUwJ
 mfmRGaP6z14TTEUyGw3VCrfa7Uire3RbwkFXyA92UtCdny50yIHXURQXehKoOM8N/Ye/lDY+0vC
 qskNbhYupXSvsnJxHjSZ0TJbYgykB2D6GnWOyft7E4dhiWCDiy12r1s4zmRPVGkXCo0H2pw2SFY
 T61qnQ5g2RTb9MddRl1VSZTO4eiuI7E1fRw2yKiEEd4Hv8rfApJjDAXgtBbQ3iZutign9y7vmgb
 IFF2iEkIkLovM193BQs3HV8jHuSlTYGV+X3raLtjyWVDpZYBQFX/GhNFgUSGTsRUINzCVhaKjhk
 5wN3+ygeEvDE/lLFitg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain. Detaching the domain races with the
handler in the same way: nothing stops the handler from loading the
pointer before the detach clears it and using it after the core has
freed the domain.

Read the domain pointer once in the handler and only report the fault
if a domain is attached, log it otherwise. When detaching, wait for a
running handler to finish after clearing the pointer.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e2fb0fd22ff..32dfbb04b002 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,7 @@ struct qcom_iommu_ctx {
 	bool			 secure_init;
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
+	int			 irq;
 	struct iommu_domain	*domain;
 };
 
@@ -191,6 +192,7 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
 
@@ -202,7 +204,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	domain = READ_ONCE(ctx->domain);
+	if (!domain || report_iommu_fault(domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",
@@ -270,7 +273,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
-			ctx->domain = domain;
+			WRITE_ONCE(ctx->domain, domain);
 			continue;
 		}
 
@@ -310,7 +313,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
 
-		ctx->domain = domain;
+		WRITE_ONCE(ctx->domain, domain);
 	}
 
 	/* Publish page table ops for map/unmap */
@@ -418,7 +421,8 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 		/* Disable the context bank: */
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
-		ctx->domain = NULL;
+		WRITE_ONCE(ctx->domain, NULL);
+		synchronize_irq(ctx->irq);
 	}
 	pm_runtime_put_sync(qcom_iommu->dev);
 	return 0;
@@ -727,6 +731,7 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	ctx->irq = irq;
 
 	if (of_device_is_compatible(dev->of_node, "qcom,msm-iommu-v2-sec"))
 		ctx->secured_ctx = true;

-- 
2.47.3

