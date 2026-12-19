Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680981;
	b=kt5vW37qQJ0aLRCbkJF0M+wBn7VMbyy/SmhLTZ6uWUtXHYJ8+c41V2IRy+kiXj+ylUeH
	 RK17nvU+ifVEz4+n6tMFheFD76fwPC+2dS8CxyGCvi2G+A0Wo906EOmM6pef21jAyLfbh
	 xcx00bIyxfhzEJnrWHPxT4A6/K5zog0lUBAsHlXyNmTiFLSJwy/Er0jVV1yl3HimPYisW
	 9MYI3257/FP2FcdLqWB+csJVhsijWxJTeGmwAxxt4wEq7c3vDPS+64vWFU6Gy9DkaAxCp
	 onaIGbsY2oCwBMyLlfwK8RwFcpv1mOCddj8eNORafnuk4RxLOG5pZ2sjPuCR9RJg2rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
	b=a+gt0LUCVXeFZC8xvX+WD70dsYsCmpwu35XDlrux6evnocKghe3/xNdKIKXOmYPnFefq
	 xwoKUjSRWvPSezwM4tBx98yaSJNtMlaX8arXpp8xQoBj1EV+y0kDWN0nad/3y1PZ1fMQK
	 mxQUviWtv/codzEyIDRfVWT5Yq35iUPCJij9bjrhzgCpP8D5ZI3m+Y7CV3FjiS4z8m1rg
	 kLjvDE4jjXdUZSb9EVx2wa2wryx5jieHfrHd86wYX2r/LQRZOz1wcbhpp4vSnRKQATEWw
	 y/sJNYux9+mKFIXpVqxMZRNvsUFyP/aje9v0onqR5XFHCIZSWADvBdxB5OEtt8cDqXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kziA6Wwb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JfJ9NjRb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A20606A336
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A20606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kziA6Wwb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JfJ9NjRb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uOim2718870
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=; b=kziA6Wwbhw4UXh9z
	n2NCvpzr+pVsOaUkda3n4gSxODGNG9pBnUsQXyFpxpGKShVIPr3x/27KxadkVl0B
	EQODYNwKTtBFwaJy94QAD41QwnZHNT0NCnH7rZIulsGvi+57vrghvcREoiDe2RM2
	xpOgkAG6JGYP9W7d5nZThrJ0xd0l4ilrmQaEDy1Ue1MEA2LCPPePC3bUNWb7eN1l
	dnqdkQfFtqI/Eo+UNPNn3xNPGQipoZSPsJdaqDSbFuY33fyOEwp23G38VLVBOYGM
	hrGanU8OLdefh0oeh8xYO2b99qEsiDZUO6ZuZtXrQT7Cw9YtyhE72wCmQ+7gkemi
	XmvcgQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8qpy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so587490585a.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680979; x=1798285779; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
        b=JfJ9NjRbwwr0qaEmb4a8Th0ivWgyB9Krh0juGF3koBk5oYtMo5E/48L5Jtg8dOZCSI
         fe+uHaNbTVtC/ZL8o2sr8jsOuHpWOKIdxVrCFfrhsZPBE00o1OKqhaFW66QFclELcdD5
         ScVjOQxmpWJKU6GMAfpdHfB4b/EZmrF45nhB+3NgGK9GUbzTDHLJQNJi+QddXojXz89u
         x7EmrlhEiHu1aa5YL8XhgL8tSKwtjKEfSiuf3Kr6ZuDq5TEDvbzUUbnMjw1TtSjfJPGa
         Tmn/4G7WmTWuBsDhbcdDhiY+zoIn95PGSLOe0Pna25jJrhlo6oJ+0NecEDtY6aSlvfra
         pMaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680979; x=1798285779;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
        b=Apfzf32f06Qu4GAzARqO3qtmWde1ffxZUsgt92VOd29riaPmU7Vt/HlNcd6aYodDaK
         P4IPhgiD4o0DOfEdJDArOVG54XfCJ4FxWtEYqhaWHYBWEoJ0f1raN6lVpxC0iqp5QvS7
         aLvBdpk+7hJjTra4MTRGmE07lL5yE9q2Z9d4iVdKszFVAaVuUu4v8e0x3mBXFB/wiI9h
         bH5hRiXJdVb35mPN98kzqKLwjuuO7IWIaGnGZYJ7tz1I1gE/fgcHp1qaMf20iPtkWgkj
         Y8U702xRSWjPmuRekUp3Hz+FFd9SKD8bXsiaMV/ENYdqnloMmnKTTqeQLdmqx+ktiBfY
         4oCA==
X-Forwarded-Encrypted: i=1; AL+hErEwulawZpA4kyiPIDDrQzG1sy3Gkg8jdxMTDQSBgoLKKeD1Xxj1t/xxwr7tC01bM//CpT77ZEGRzso=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy3B94IvDrsYLaKmBhXZcajXjRXOy8kHbqoiZ6HEe9Idke8ppj
	BHzo1F62EPCxyUfw1YGXyOgtT2ABoUmTiuYe6l1qEPcEjDmKElsqTlDdjH4TAVAFuboCjOmG9Kh
	uLMKjk9RtRrb4OlMoIknJbC012hcBS+zwTSeyuyfId07yCF8mL/O1YmUGbUA8z3c=
X-Gm-Gg: AZFdTZcadARyp5wPWxjk+0OWfz9Kl0YX8gHSLNfBCsxB8suBwSnLUv6XcFjKk0WUbd3
	Re1FFBRxYErXI5Pu3v2B3r18APpC358kkrkb7CD/bXJ7uB9YioKY7qkvXyh+Y1TxIN2W4TgNAVl
	pN0wI2qBCPGKJpUXMOVe2lifxY9c9Wf/Iif7Yu2l8rOO0Z8yvIFLxKVT1/6QDFrWeqdwmG+o8jC
	/tl3eXuzFmTz2vZjCEgFLbycosyVSBgU+yBDZF6+cmsKDkSfxcAakUGVakOpuOStKuZCbXrLCQD
	yXl/OfVuFqN38dCYYpIlAs3n9GtCCZniANsGz9X5AWhwYUIR06X5k/aK5gHsMN7hsMsySkpeV8L
	K/4j4YC3ZCOcH8XF9Oppa3hJF0fOtIdbBOxUiWxIXal7sKqoTfbR15QTxjNpieCTqRR15lGyf6v
	SO0qR0O5dkhw4cjrwrSRRKeMj2gLBNjjf4FtjoxswoPdqulnZ8Y2Fy3cZvRpHxPjbBoz5lgYHF
X-Received: by 2002:a05:620a:4002:b0:939:fde0:a71b with SMTP id af79cd13be357-951d779bdf3mr271551285a.0.1797680978740;
        Sat, 19 Dec 2026 03:49:38 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:939:fde0:a71b with SMTP id af79cd13be357-951d779bdf3mr271548885a.0.1797680978294;
        Sat, 19 Dec 2026 03:49:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:01 +0200
Subject: [PATCH v2 14/18] iommu/qcom: program BFP (prefetch) settings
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-14-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2362;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GBgTdSba1+Ma1fwLHoykLKG4WC+jlDGEa82OK2sjHXM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ufW4Oc3QOgqb6f1FgTPqdcxKfG3uwJKopH
 llnd7KC4caJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLgAKCRCLPIo+Aiko
 1QG1B/41RkEieUQkwkO92wWeA/TaA6hYIpr2EbaF7W2aPWdbjn6sZWZkdCIYvwy6xfrhmyDCUyL
 EHERZ1vBvjC2v5xKu/rvWS/A7JjyhKXiPyEmUBnIo2Jmb8QcICTsDB/Ef/jRQ/W7cB75OJAotwa
 zU6AtN4c4dYWiF9O+jLPPEqu8kE/C3v+2xjOPOinT9eXEzpDie9Naa6eqFoS+yhCl1gr9kFwNGR
 5OL78DvlJ8N/xsGqwxE4/+33nxcfQVjHR7oa/tZLoakigqXV5uSQxBJ9r4St1F8bd/bSxQ0oERN
 a4CdlUkITamSbNhRaZg9zWD4BrKF7fLyps2qYylp5P4x+5Wy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: pPU9ONCwuRs-CZOaM7sRc2nXtG-DkF1M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX7/ZqIRgI1Wis
 mqXOlz2BtN3VsSfTpgyG0mxcUHGMym9eKkEDKqebVvch8GWFE5I/NjbfOoeTgvzNrRsamqkvH4C
 Cl0Xde8M6d6VwW4rmgzU+YqaruB96/Y=
X-Proofpoint-GUID: pPU9ONCwuRs-CZOaM7sRc2nXtG-DkF1M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2hzfj1eigVvD
 vaEsnghPgApEtmagVqW18tYlp3PllZNQtXY25erzJzSwri7+JVJz3sJZO3XIHMCC/1p/E8XLNjq
 wAEflsJvuUSkzFg1VosYFLCw8AVMwTKif8MXjtHW6CbvleVO1q3HXaXHnztZZNkI6Kevc/JM1dk
 qWw5oA/BVBadcjeRVTdkl0Fm7cHiVjafZD30uXcuQiDGFlQ1oQw01FYsL3N3gGX4bL1u2MDF54m
 rpr/SRWax3oduVUy0ELtMNB8NRQPlRw4AiLzaq2AxlwuvNqMxEdIQekb7IQ1dd1GRizsaIKX+pv
 IKk+GMCy1PKA5T+OSuyg3vuj4Ab1hNJin3/cfwm9HfDZDL4NA3mTwZNjFDx0E8QBj1ybO2ezCwT
 slgKyXEG1L6CFarAtk1jvr2yH6lx0JfcDL/g9ubWZz469HfslDj2sPFSF67kG2jsm49kYGqaxEo
 EAj8GYGT73Xhmn5yA8w==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266f53 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=kMVu1NuzAXraACmdzHoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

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
index 5000899053d3..640e8d4e3952 100644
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
@@ -263,6 +270,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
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
@@ -1071,6 +1097,8 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 		}
 	}
 
+	qcom_iommu_bfb_setup(qcom_iommu);
+
 	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
 		/* Restore context banks lost over power collapse */
 		for (i = 0; i <= qcom_iommu->max_asid; i++) {

-- 
2.47.3

