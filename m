Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985062;
	b=B0a44mDVjwgROad0dlfdilewnBXCWWFMS+snnzMWcc6Nft07aW/MhcAX0WNWShkRbcrJ
	 TcPWTp/XG724DKaYR6CfJZvyV+oUnZhDA8M8PdQquiao/OjV7gqcHBvFtxWqKCDxwhaUG
	 zpAm0n808DUzrFwm6y82UdoSz0pDAcle841qxPaqO4yL2oCk0srqCwgNtYjUxkWeND47b
	 /6ChpDnTCsb4WBr49cTmZfz9aq7SAD2IKNmfZ5ktyBsQQjLbx7nJ6Z9XT27AQPVJdNATZ
	 /UPjLhYUfRXQ/xDHloJrk6ZvgO2fzo4PMOihWa0x8y38gSilXONg2OdelRUPNRaKxjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
	b=wa3yKS3YBfog8lXWi52jI7b9clQ8iRJeUO12G+4DFfOfbdpi0fE+hyiiELcpdGk+uz5q
	 F/tx4MgS8KLviUsMADnLygREhgLsw+0YFURiBr34pS0VXUr0BSC/FhKc5AOzGZqQDmtNQ
	 pTKj+3r03oD9iKGossVD2bueqHjMPVAztKbMJ42RqhTV30VFruXDsbhx+xk/mAwyjZRhF
	 G60V1Dk2VWI3qJb3elJDw29vKa5jrApYYT9aSUlBerQguiZZKEtMWm9KtS/NuRoW8WqJ1
	 xWzeddceBfyIsp7ldyKQWCMJx6tO6qN4w2ZkCdkqW33YSLZtNgKNmv50Nc9+cCzs8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0JnClDy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26E8606A336
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26E8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0JnClDy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaLU03718932
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=; b=LuThoKl0mbIrVu0P
	2+rpZPwepdLaCunYhPUGRUjXnetB8zKT77nvoVhM2gOKbS4hz2LuzexZbhaclnIK
	cHYB0Y09EgroshQkZO5K4YmSpI8/k83A/t92wA7i9R9/PMV1smPu1beLeYXr7N5N
	vpck8p2Po67ls6YVmr8huR/QSruB0PqE+05zsnT3954jrFSAmoMMqUXO1iaeT7bS
	o4cUf5ZftZojWmpgXWwBygxfLqgIZzlMQs5O/iFOeGMV87MAZdanDcgtrtZS7U2+
	BQ4610QUwuxYa/C3fmfkBnswnrqQ0VKhxMlI9g3AkhTsq1NDClSD6JWjOigYPJLy
	UJUVNg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42tj5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9541f7a9888so194680685a.1
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985060; x=1798589860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=e0JnClDy9kDbr1j2YilQpl8sCrO1oCVd857xYSeX6YbPYnbC+PhFr/szayfAdq1d3w
         yBJO5fFP932TEXxs3c9y7JjJ92BAt8fCccGYls4zgFrVfIUNyw+ju51ZKiUsfCzf8zTY
         +0X7Ctp6AHFfTtr3uFrf1W3+Xa2lEbPN//hSYk+tikeEhMzilczkua7GZGyq/NpJsTVW
         XvzGzScWoUptrEC/eUkP9Li3/0SctW2QF4p2GD7whR7lYG35/TmwPGAmCPJj3hRsaiKU
         KpdF6Bh/yU/AdmUCWNIiX4eZIH5Dv3yyCeO4GgGFnxCRZpU5snLS+nHChRajWj+btgOM
         Rn+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985060; x=1798589860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=ce08qB7DOONPPOvEFRh2Bf82lE1TZZiRGkUZzB/YYwkRFKa5q570yFsYn07ii+0bA4
         T2KZdClCIrhI6/4Zmv0+dErwGc1yyTqNtcL/QNyQ0aoWK4JJxUKE7JM6I8L3Wc9NicIA
         LILYkNUt26iaZBBuks1C9FVu4bK178OBTye3aBYNqIaLvIYsGob6StrsyOJu34BOG3yk
         m7XoOleehkiHp6BpSlL4ko/6DjJB1UrJ+nq0AnaJu6cV8qq8yABe4TRNaCAUGdz3OtXU
         PfMIvRxOio1sLDTirs9B51aD6bxPCrUcRHAZyvv2RLkd46lCSnbDwawcPfxIIgTur6pM
         Gy3Q==
X-Forwarded-Encrypted: i=1; AL+hErHXC22MOWdrEip0KPKDDz4LT/QQNzXkj9SIsO5SmhDGuAtm6umXjfcrTwws4W+9KmrnaH4Do0RLCpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH8NtQDSOOan85vuWK48UvvKhkVV1sk/wworG8jj+sUK+7p9N+
	3Q0uM0slEHTfx4q73pYVXbyzKtqbT3gC6Rx9Zba1STXZbbqijl3jkwSiQMbEpR7X7rWiR8kxoF7
	fsBtiSralH7MMgl3Q1OS7gOSBbc+HSyX/JXiPHcP6EI1gfRwRPdIhkyG8eLoT4CM=
X-Gm-Gg: AZFdTZdqzDxSTPTPpaEFiCj8sLEfT52PyKVrwKuKZxgemHIC07cd7vZDqedqqSCyiOe
	Vt9EHPHXL3pzYlunGUtqyCmJG/5YeaEn4Z99zg5vt6B/zH1UMVLHEZRPl6j1kYS60Gt1Y+xqi8S
	HXuXbYWt83K/llSzHcMTmf59sy7MgH7/YXyAVliTcnJyuN3smfh4bS/IoD91EXnZGLpYX7tEsa/
	1CofI6CCTUyik9Q0iu3dzxrpGGwAqJ0ePn8fCzLbeUppEcX8noXYmHI5yOaXE4b0XzxSicTdCFT
	dcUq7EXFNAM0te9+obdO3GZHwpACbx2T5ER3sxE/muFeqa7lcCmBQ8WC48xzHz4NYVCk2waRuN3
	eXji5WJNkb4ropxhxqw5+z/PDLEVeLtWnkzlNuGlCSzIkvGp0P6yO9Aby57w1EXH7YcNclKFc5U
	+4K87zUZTrzovfGqRTIlpG7Zm7z1ZLFo8C9JJ5yatf1vpW8BSLNEPsJ6Uj8hT4E7KT5KUom3Jw
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733431485a.61.1797985059864;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733425885a.61.1797985059340;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:59 +0200
Subject: [PATCH v3 05/19] iommu/qcom: don't touch suspended context banks
 from the shared IRQ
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-5-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3768;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uVg/8gzmtSOygKBOqyc6ccgd7vDDd/NHizb34RN+tzg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/4ny/eOJXfc07/7s/RG+9RXzJIpWB9JTi6
 CroKCH/y22JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1WARCACaK+oSXfaULoZxKxSLXgXV0YDzfUZhCvqGAkLzNHgm/BKDADmXvnOKBtnwly6LAWK1/CJ
 FRMX7J0cCEZuPbKJKEE5M9FLFI5cNaUP5KvHdfGjVbz6cn4BhK2kzM5yZvhI4l88+d5gVvLVSUk
 aSLDBADXXO9gLZM8py5xQDmWbzNN+cc1vt6hqumiuyBvXBgCN9uGoB2EpfMDq1LJCBaUGxxhukt
 xat66x5aIKyz0AM2cM5Bd12VhHlPgninNul4c8/vIOafduNAooKv6jl3Xw5AbHKDYBEd+G9iEIj
 ofBhi3WxdZIYUCbl310KesETjnja7StpjqpeG9bE7oPSb0cY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 93UvJYJ8rofDw2ZidpvPjfEgnhe4vrvH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1w4MWabHy1N1
 hAyN7fzxj9mw6/YdIM9XguxDrTDm3G2ief15XPJIgB7l95dFTPDoP4G/aMM3jvNcvN+z2Fl3Ra9
 hhSSq1o61kL+tyHvnweHLV84PXvDrBKa2xwJWIzovkE9gfgwJ9Rz5mVuHXuPcwV2ykXD4588h+z
 NK50s+FW15a+zmQCX+IT2dEfN84OqtrBxtDo1GI6i6e+9EQrui0TocJpLs7wqIG4j2NGv8Sdz7a
 QL4oAuweazH1aPe19c4J4JtlkUCTdCSG0HDb8LGEXXJjEReYOiN3QjNSZBbzGyXWFMQaWe6FiyH
 9MjK9T6h7BBdOxbyr/eaQeawqdkbBAK/bHqxve6Zy2E5HQW/C+aaMK9X+YTkp3/88joTPRR2wH/
 tUM2zCfOdcvHvLQCu2pO3kiIC5f9uKxQvhZQMvp4fWIAoFFfTeLnEM0T5uqgnNWqEYd0LIWqC1t
 D87f39SHLu2k75OTBfA==
X-Proofpoint-ORIG-GUID: 93UvJYJ8rofDw2ZidpvPjfEgnhe4vrvH
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b1324 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=MoXYhBvdWetROAcPBqQA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX5EtBUezCLw1c
 0EtdwT90cpep+QYlI1Duq8s2Qjzegklj82El3Ri4ckDupHDMjf1eKuDk71uyd/E2BvXlon02KnI
 sNlt0Ae2DEKxgYRg5LBH0dM0YO+6Plk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Track whether the IOMMU is powered under a spinlock which the handler
holds while it accesses the registers, set once runtime resume has
enabled the clocks and cleared before runtime suspend disables them.

Runtime suspend does not handle a fault that is still pending when it
clears the flag: that would mean reading the FSR of every context bank
with interrupts disabled, and on MSM8974 that read on the Venus IOMMU
sometimes never completes, wedging the CPU at boot. A fault left pending
there is cleared when the context bank is next programmed.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 32dfbb04b002..2277ab8263fa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -51,6 +51,9 @@ struct qcom_iommu_dev {
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
+	/* protects powered against the shared fault IRQ */
+	spinlock_t		 pm_lock;
+	bool			 powered;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -189,9 +192,8 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 	.tlb_add_page	= qcom_iommu_tlb_add_page,
 };
 
-static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 {
-	struct qcom_iommu_ctx *ctx = dev;
 	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
@@ -218,6 +220,20 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+{
+	struct qcom_iommu_ctx *ctx = dev;
+	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(ctx->dev->parent);
+	irqreturn_t ret = IRQ_NONE;
+
+	spin_lock(&qcom_iommu->pm_lock);
+	if (qcom_iommu->powered)
+		ret = qcom_iommu_handle_fault(ctx);
+	spin_unlock(&qcom_iommu->pm_lock);
+
+	return ret;
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -827,6 +843,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	if (!qcom_iommu)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
+	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -939,6 +956,12 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 	}
 
+	if (!ret) {
+		spin_lock_irq(&qcom_iommu->pm_lock);
+		qcom_iommu->powered = true;
+		spin_unlock_irq(&qcom_iommu->pm_lock);
+	}
+
 	return ret;
 }
 
@@ -946,6 +969,10 @@ static int __maybe_unused qcom_iommu_suspend(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
 
+	spin_lock_irq(&qcom_iommu->pm_lock);
+	qcom_iommu->powered = false;
+	spin_unlock_irq(&qcom_iommu->pm_lock);
+
 	clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 
 	return 0;

-- 
2.47.3

