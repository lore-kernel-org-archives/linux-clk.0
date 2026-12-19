Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680955;
	b=rNNx99c9vJT4KTZE43I/UpJOYx3SSHv7sJC30U0R/CW5LNGIg06zmhCosVQyxKCVpa4g
	 zNiDgNhg8DRefIeBVM71NXYo7drRRJNP/CzDs+lIW1dZ1UhxqyXRWUAj3aHW3y7LsLGW6
	 ddaGkj04O7X7rgkujBzD671F/3tZlSBNSv4FORQHSdzqHd3kMgVMSQjrOEhUpelfjBnPs
	 uYSAaRrXchbTpzAtv/HseOn16/OCY2wjiGY6jECWpVQDCGdGD2CtXy+t7w4xCLG9PE1c7
	 +ZZChoQ4ENUFuqfbmgg3bMiuvXgb3Vw0GZo2DwGGSozQrMUKQ1wDgFCt31Z1CCLwhBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
	b=inWeET0dsYEhGZFYtUgh79anSgyvGKGkKz5C8BOVUbmWPtTlpWE3A8cbo34jQGjrbOiP
	 MzkOx8crKLxKBaTtN4pkwRP/uUePtxfQXIWj8tggDyEPAxlnH/k6mSJk01vXiWwbsgVeH
	 yLDCGtx0haARkkatjXXjUuSc48V6+Y+p+jmWRU66wauXrkxGjIwZFpGaFgDD5H++M2/r2
	 LHa0hGJ7qiLBygO0IjMd/qwIjiYQPKPeDYAwlO857ADXZZztLdvkBuRrCTZQwytR/HBfN
	 bVmkRIiiJkdSDemoArHecnQm+7P75Wgw3p5u7Q2VY9wJNxE0abwKNnJRj2o97ysLS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8JH62AE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C86606A33B
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C86606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8JH62AE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u9xS4062565
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=; b=Ukbv0AOb1evVbPAo
	Xw9HFpkgXknnwb7c/C25OYso834QZ5BOfpeTVVwnxkmbqePgOl5PmT0eFSPHOjgc
	4i/a11IvFukgYZelKEsMhA5U4oeaz9XuChhZYc0fLEiKp3ybTJPZgZJejjLzHp48
	LoLMsY1p5aYKFf2HYfAjo6u1UMNH4CeucCW2zcyXP8wPrtJ/irzgHNr7/yvIalKd
	5Z9SJarPkMt7KDemv5oxmAnAQ3uTy3AG84y2FDxKnEngKlib8pAFgL9APBjfgRRU
	nTkg9Tji/4/AFEn8pCP7lWVD8/26ZQz0HvnV8nHQt8t6WAqzKIfcylnHVu6cKZPP
	GpUgcg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso419594885a.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680954; x=1798285754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=J8JH62AEaeZso5C4lexpkKRqNAM+q1nbkFKPY5JL+3+TXyzGExhuVyXtLsRGQ2r8dI
         Ab46wdeDr2d4uSb44dlWFQOYZbrUqZrHWeT7oIbmAJJOm/qhRv0xHFbxZMS7B0IrZBVF
         Ot6B6tWiVEoxumaYHeV2/ZiQyeVtra/5FJ/1mNEjs7sRBWhboptsvRYbcbK7AWwgicLj
         66bvMFIPdZ/3Ih9ZlDpFmSn/27cRaDZwLjxhYzJbPhnv6c8J9zJo5m0xhc/GO+vuJ2xe
         Ht5d0iGrSFPz5lA8s5sHdSajmrmsvVYcIugdk0+eR4Xzl+qwWK+W7Td4t4mrqf9qB0GK
         /5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680954; x=1798285754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=ReajBFzo0Z5qeFD/1+izYIJ0IWt1zCJJqLp80pt/SGhgbTX3vl11pFVPVyDl7PTO3F
         l1bTqxsAlfyf2e35dR9e1uenU/VmNjK24c6uaCR/LLnTSqsxOLYsv60dUAcy2Nd575Ln
         549kAiJubmNRaNAOMi9E7ZYhowoQ2qjAABdHGDRfBP/ZtKR6yUySpXphgHRRVkP7MxJP
         xqGDJVj1KHgc08jQWzZ+SAloDuRuL9rfkhymomPhhi6d0NtEkLy/80Ir9Vh0MZUh0MpI
         f/uS0G+or+NX+vjUO6uMfTyO1gv4fr5kES5L2vPJKJYA1KBvBmGlb/8AcUPysyO/OE0M
         vpBA==
X-Forwarded-Encrypted: i=1; AL+hErEr7H98aCi+2FTuU1O+sfqzxCYFU1DrJ222X7uKkX2gYQPWrpZGZmP58y2LFw+clBXWV9T7+EnGSmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoV8p0rQRgSHOh2oI8OP6z0JuXm9xWhQZzl5Fjz0GoeKggbyim
	4AeN+FklEE9hXUkCMTMuroaD7TSYwxIC3LTapy3n2cBsuux+FLHXsx7yNv1837Ig8kDXEtUm3rO
	vwJd8+dB4lfqTJQmJ+x9lrtjqHLhBZuIEvrqNfNoyK5vygIu9zC8JIS3bi/C4coA=
X-Gm-Gg: AZFdTZeWayje64Q0XHUfn2QZluu+OYMS4byU7b6BCfa3y/PdL0BqKYpCL9InuT34ko5
	CM6UQfVjuxtVn0kWXueiNKSyoYXzmq6CeVuiQfepGnlPkRP9o4mtmSsmQ0Kisuh8l9w3VLKulkn
	cTELIEQwK8GQ0GaDaUhNOPygqaACxDoDUXJ7nTz6ehQfOwbDrsWTYtNp3agvDuvlxllHnBzuAks
	jDWaSPM6r+8x6hlA7t1o4EzQ3iFO35XJdjF7EcawZUvoRuW74CH1RZtd0TaYbHvhgST7cz5nU2B
	7X4oJS6cGLTkmmCAJzLYqd3Y/2mwPyZ25p4Vnt1WGOhBgf2ujeqLSWcDSUnIrlm76c1fw4TtK8i
	IFJSsEz7u3D5iLUFOqRiNMupqvQptrU7hzdR95Cx5Zmszy7apucspeWPRSS21uPBQo0iE1GwNLB
	cksy99ldH3SqALrLeHAe2c9X47IGzlct8sMKNPPA1yYXe8shBclyeWaHql9IiXgFC0q2Hg80DD
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452767585a.21.1797680953754;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452764185a.21.1797680953268;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:50 +0200
Subject: [PATCH v2 03/18] iommu/qcom: disable the programmed context banks
 if domain init fails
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-3-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1761;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x2+ca7aiWuYf7YCm/fbRb+Nl0eS3axxs6sXvmgy2qJc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8o3d+EgMSlJsXHFH2CY4woqeiBpczSz+0Lx
 7AJY5ELaRqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bJRB/9/XGdvEINyZOx3MXZ9QhJalpFgS4rXO59SrBpPSuB5i50r3Po4FY+aWTVcpn/kXLmiJc2
 OwU8HmCSm1vOcInEhtVvUzpCur+6DNddi6KciQUMXxLs71qjR0KspvtIJsJDzJ679Sp03lcOj/x
 DacfOgxyBto3PgG+ivpfQe/WHAUTHeoDB+KT+IisArlzoc7dYh9HaF1VLAcAMSh/EpCsPxkbu3p
 BV7P7BQHgmQp/Fo7AmEr7BD53d/yIChAyzVHZEqSalIROZ9IzAwN+29nAt+jEfgqZbZ3itA2f4p
 g7oPwrpgMMqr6vmZlEzd9FDH17jm2X4ll10gNVMS7yrMfacK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXz9eivYvAnR/T
 r7pMTmImbmMuZyl6qnPzyCAJGUz1HgBTnL1t8oLWAASp+AK54GBnV6VBA1DQjde47ANRUB3Uvbb
 dv/t5/xeO11WME71WSMTWxYm4GWVv6Olf4y0S/MX1lpDlIVPsae2Q5iT0P+nqk8QeBX26dCKFV9
 Oq7IA3mPB4AxV3/bfq7d7oHU9AHsksqrb4WYAa1escuuJWVyE3JjJ9MXC6x0Yyk62hhrylcu+S2
 b63PkDf85VBB8FRO4H7CNHBqhbK83/VOrcb9NwNM0Fwzw/q3pauFqyN57L37k/Lsfjux/ags6Bn
 tSm7DtYopCRVpq1XQxl+X7hxH6nKNO4umj21fDoLiGx/8ArN4+79Jg0hxnh08v9reXzQdDx93Us
 nsr7y4RIj5Qg0BCrbNjn0+NlvjXQ5oWxt8wfvlaNP2T/Y4T1zGnM9GkSpHeWc4Byr3zD0t3RLJa
 6kc/IHMHuODFbRk23GQ==
X-Proofpoint-ORIG-GUID: CO1Yjwdn1jI3HXCJJYmNpDmCzDZREAve
X-Proofpoint-GUID: CO1Yjwdn1jI3HXCJJYmNpDmCzDZREAve
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f3a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=X2gUxwXE-2zO49gu0tgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5VjgocNEZBSp
 WxQvprCXkFgWk+bh0WB71YgkstqmZNVlrs6eUM9B96FEYQt5ixiGDFBhT+pDYHX21vqV/6LehGj
 jpw4pizqLEuQdtruSJ2dcIzOwiQjLTg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Disable the already programmed context banks and clear their domain
pointer on the error path.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e602732d9f1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -258,7 +258,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
 			if (ret) {
 				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
+				goto out_disable_ctx;
 			}
 			ctx->secure_init = true;
 		}
@@ -314,6 +314,14 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
+out_disable_ctx:
+	while (i--) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->domain = NULL;
+	}
 out_clear_iommu:
 	free_io_pgtable_ops(pgtbl_ops);
 	qcom_domain->iommu = NULL;

-- 
2.47.3

