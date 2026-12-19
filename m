Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680978;
	b=fT4aI0cBU2CzhDQBXCgj1HeXdZgofha1EsaKuYN8SoeC4YmUhKLgD4wwBKmQ0u2eINz9
	 TiLiFkhnfEk9thvzCtW1bYrRcQzG1uWQEO3QTmwqLxXjf3yq7OwcLaBI2O9RRzFFfT6xT
	 AOTQX8tz+uEuEJO3OFxdKZggDSodj8EZw8g0feAwUaFUX8C7qdKVfCt/iRNb5ST/85yLC
	 bInZRhd82QZ9kEGXNLewC7fi9gI7NWSo1M3rWqyr597F5qnS/7HKtEA/+JOtzG9Ymhzcc
	 Vrdjkq7mz2/780Vl7N/vS0rLzYr/zNicrJzdKJtlkGm5AQsEt1js5FZ+ZNl0a3EzlEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
	b=CvEQ4vbD2owxGbaM3IIr5i9q4e+89yZKc1z5hOgvfkNYYTkFiIVzmsI8Vql6pufIuY1e
	 JjvNz/9BvLutQJ8MqE+scuJfXBfxvZiF8TlAmhIHxPVKtYRBwopTXSkKsIS+1RPxm68cH
	 9p8n0UjgFzGc7DReQW6h2PddMVk7QYsCl51KPFCIjZuSzfnmBeOJqkI9uz+5JfdLAHq3r
	 r7Viq4Cx+m8G5lBONPR2jMCb/oKTDX+hePkNe0IcWsBTCZQgBH962Qby+7RLZEnvw8h5l
	 LUHEV2wtbROhvX9Ai/TJtuEqbcUx5IsJHT9R8UDAGZZGX6VXdpRea2OaLm5c1V8C1ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yw3TZTE6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMJzd07V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382FE606A334
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yw3TZTE6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMJzd07V
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uSRf3008051
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=; b=Yw3TZTE6ITLBDlb0
	iRpBws3I2cux2OnJXbuUdjCq+gnycnGcc485FzfrRvCOG8kyExFj3Ezpj8feXJd1
	+TSukYYDEa1MBVlqm2yaIGPRYguQ87uVi6q4KthueNA+yryEcYSLO9lRg1M1Zk4D
	BBY6zLzbmqlyXX0GZ3eGcM21sBIGDOBr49i+C/Cx9JShK/rOdHgElHWdUolxxJre
	RIoYLX6UxdbQrGbRGoocgG8T+phg7Agp5javIg3LzRem2roV6424Bg1kod2zwZvX
	pwniPJ7Px/dcoVyP7i9+57H7nzhZe2QcqxTBdyFQp3NkI8DrqNZJrrinLYF9irpt
	B48C4g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:36 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so483963785a.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680976; x=1798285776; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
        b=BMJzd07VmJ3hHzB5lapb59p6TjNMDStlREQjyj7jVJPcOgL6yhtERHZ6eGkDHVHzFB
         kCjIC6c5108ykc6zUhsJPNjomS2UvtZyPRr1pErusYNJUoQlkN4WfLU8rPsIdCdWUg7+
         FiKmqvzCm97Zk5IVNxNLeXWSJqRTmX5WAY1fiqMlJt06QsAMAmqybn8dzLvIkQ0AsU6Q
         AA1oeIG36YDyl4yvjkNM2VrcM4Hw/TXbIt/ZoKXoCSbGIaye0QflgKnq5WmPTnDFVSDi
         dHl4xYexfZti0WcIqUSPup5JRYuVHK/ylS7xN3Lwvpb252kSfBLY83UrqitnSTFRrm4O
         eycA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680976; x=1798285776;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
        b=KZCrYECAIhF2BH3aS7v2aojjEkwtOgKwVYDuBxj6M/CXvrolMBzM4d4SBg/WiKVNLi
         NC1H257kRhkjwq2GeZvLIOIlKMRYK4cB45FZ2QYhkVZDU/dOhwxfsxezW+jttSG/0bKU
         NJH1O+v7tPHnXf8dZUIWU0hqj61Wb0Ygyh2Ov8GCs6V4Yq/bYBqdZ6R2RJ8Qo/1s36C8
         4cP7xRSz/qxhjpu2xnI0BA699SLq9tAHUQheD44ShgdkFVfLy77iiykg8VAzDXyWXTIu
         bc2II2cb1IRQb3/fnRzpVXRqNfm2koiQGPsofbSpA/haTcS1p6wCbbwiwrP0REHQoaWl
         82+A==
X-Forwarded-Encrypted: i=1; AL+hErHQksz2j3c7ylyW82UN2HI1I2WHx3iWFEID3sWeGxOUhxYC/pfnGHf+fjS640U/79xB27Zjq975OVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+B1WpW2N6/Q7U5B2kxoRK/wZrDAVMrUHd5hRem5xKf82Ydr0V
	HMNO0dfz7EAJNmMnw3xc37/G0rHwISUADNFhW9KQvtqCZtFybCVlU9P5CVvuW+Fffh62T7fjFUl
	v+1gmAW4yaH6H+JiYtVyfp/vC5w6MNMKZk3bGjWfYD1yU92ni6tt7ZCxRxC/MWPw=
X-Gm-Gg: AZFdTZeIe8uVQBxM6fShP2g2NUIkot4sBchRZFvqPKY+i/sTeViOhNi+VFJ9iNP4cHu
	y9G5i3gfNSUha2EsaPuryZpXxO+W/LH5CIoognd+fav1Uk1i2i8uQ4dwvJEYEKVXVhTngaMFJk9
	zpAwTp6oUJbLageNm3QsKZjejWo1flZvMiE+Q1U9GJ/2U3aw8SW+aGF+roOrVhkuZF8vo2en3hJ
	JOzmf7WJhcK9p9NNG8kG/h34vcaT2yvVDHVIQnCoODqWzqzKaFKNUMSZ4riUTNIGVScNNWIUb+r
	DUt4NS0XrSySvBEJn0xGIw1VQoWZBx+l9od0CWEzqXMhp/AOXcfABcouiFHcpNm0QR0i+E+Rk1V
	q9bsHjysoImuywfhabAKClE5xHC5deh45+HC39+MJDKuLOJ8WJO4wLNhr2SYb8quJEo8cz5M0Bh
	/cPihxVXWG9TIO7CHdPT6zf/40B47kFq2sHSs2Hev05V6Tih5/LPtoS2+KKrWmYZ1o+wjav0Wo
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr255753285a.13.1797680975616;
        Sat, 19 Dec 2026 03:49:35 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr255749885a.13.1797680975132;
        Sat, 19 Dec 2026 03:49:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:00 +0200
Subject: [PATCH v2 13/18] iommu/qcom: allow faulting transactions to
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-13-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2237;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=WfwAxu6+2TT5RP+7H/cA1YgGzY+nZqjWrzSNAXXRL/E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8tTyNwNCV/Ra7v0VkptZhU2gz3GHNH3/J3V
 tO0HcuUsbOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLQAKCRCLPIo+Aiko
 1YZRCACkGbFzxxxrzxEWSIR/ZVruSgn+7ySE/l2fccfsdVKxpXdZ4KBCpf4heYD3/lx4vOGDYjZ
 vJocoLn9dfe9Mayx3qybo0eohpo9e8PRYxJKnU6Skh5rHTpHaRsE7QTsOkmOPfcXO3pi8eCbAd1
 J6PnyT/IyV+Qott2Zwl6MhFocXNRNmF1EwA5A3WYs7YynfwXf+QxgoXDtJFCJOvx2efCl3IN3L6
 dJLR47i7qOMaSclxXPpK3uK51o70suecpRq2i2btpzdYDF3dHVswySZSO/wgFxylGMsJMRzhx6g
 mDkJdcy3VITFrDabl9gTBJ+RcGak88dUL4ernEbjxpJNt6+2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXwMNM3Qf1idk2
 AVqrFL5rGOyoELvP9YtRX+2ZAjg9AQLAXr4oUZQQFTnnRgNJJuapeko8iHlAjM1cGMUftN5KdxQ
 7/7FVWI0LLNT2zz/nytmgX10fD3Lbjc=
X-Proofpoint-GUID: wHS13Bjw1JD5pmESTVADC22nDhiHILUz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX8S2L3yTWBlc0
 EM16a0H2D4CsJDM5TiMTDX7y7mgA6ncPhxFiJDwpNqby1v84Kk52MiJW0dV6y6I8erbm4BzXJ7L
 GVVpkh7lnlEOywKKvidRopzjxKEuNj5Erlfnlgy7GVTirJICeFuo7WeYcmqfaL7RBnQB8UqUgKH
 lpSqIWHSBAige1G20PlZW9PRHaN/c7C1Fv5yR3bIrQuLYeaiqJcuEHW7LPo28JLSj/0JCODJnhQ
 U3NgTF2u2dHm0dIIQLuvP3vUO1rCovtK8xxEu/eFtmBZvqg66tV5ziW8yLVvjMPf6VK5JORutpa
 U4D0jnNttmSRxd2+b9cPPDznEEPRt4Lsu6CV3NAE+x+2qfzeDGM5aYPN3EJsFVbd1IIC/Jj+2tC
 WWBDZ2V8YD+U2UsVvsuj/H3B7GVERYhHbFHnuZY264un3HyX18K52ELf1nv5zoJ8+lduxe1b6K8
 mLtEc1W88Pl2dpcZfVA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f50 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: wHS13Bjw1JD5pmESTVADC22nDhiHILUz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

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
index 2b0c53d73d8b..5000899053d3 100644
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
@@ -250,7 +252,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	ret = IRQ_HANDLED;
 
@@ -412,6 +415,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

