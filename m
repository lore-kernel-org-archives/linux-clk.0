Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680959;
	b=BL8OZ/FoHQ7/IeQXIGewpZ1nXyKfgb8gwapTqPROGd+crFlD64l3Q/9tzCgfBNLs7j5r
	 tU31NYp5PXrLrg0Zb0QUAri3ZxFZHeh1caJDUV2nrpTD1zmonmmXIprqy4Io0wVJ7trEb
	 t+MNqeXfPIvIA7fYw0hrcJs5ZmvbQ9eT1XyRcfmBiZqnrj2560182CU2P76dSsMi8GvfG
	 G+mMX6J/OMiPean0nXoZ0gV6WeZZv+YWoJsUlt2Cx8roaFxn4uvArrHhN+EDzEeVWnMXI
	 ws8lT30d5IORpfH01z7Rj8rKTCCRrldyrmLQ0YDk7ZguKUZDIFOYbHATWAG6wSfDNuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
	b=lw7gM02T8wXDAYKQnTCK+pUvIGEIvFo8JK9uYcxq4U8dvBigfQwnjHU5IUve7jN6ui1f
	 KYi45vXkCd0dFRda94giDo7pA38giRhk10hq3RLcQI/uK/qiBnURuQlxD4RuGUDK+LDA/
	 eWa3Y3Zei01mKCyDB91QgSHcxuf351jZabcRJA6o1FW2O+wXQKXDgcrWPdgmEXhu0INzm
	 WnXfB0QQj1WqN7eOSl+liPI4hcm9zaFoAlxEoEUpve59V8NSYMwUSWv0vaDug5Q4NRkX+
	 aug8Dg4YPkt0Edk+tX0nm8BVcK6k6jA+AiEGJwXgbM+Zq4LYBjKdXzg/blO0729Hr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQPHogX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B54B606A332
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B54B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQPHogX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u07I3004453
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=; b=O0fifZC++krO028T
	js55Ovd03QPl83ZJMsiq7r7e9TJ6cSSyiUmVrWq3xcw+o1/Q8tGJ+dUMWZvXxcpU
	05qxt3cuoNZsj0YojK5kvkk3qZhykpbgQMMjAXjPZwmVIu4fOGojG9Yfo74XumTc
	IEDBSRBG7PQulO6tf8LsVMMYVeFkxJB8Bga1N2ilck4iAu3Cx/YFeDKR/6WcbOzr
	vyQE15nqwa6eKZf5FTZ9rXCoOqq3MjYcOwOeaVBgCZaGyjMM2MqTP2TSNheCtMod
	zsiM86XZ1GTKES9T6Fh6gJcC1GHTz1lTNv+QfDWX6ns3PV1MiT9BG0BWXNIbBEzC
	Ip8wgg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so508903785a.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680958; x=1798285758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=UFQPHogXZTKCojqFYO4GKuxPLasPJQwPVYK1P/YwOVEDV73nm0NWdfJzb2xhPsTLfh
         66QV4xQuwqKbkRqDcH/lWFK1iotIySAumWsIR2jUPU6dtJC2gXM1WeQqr4e4Ok7aus2N
         0f9Rl2Dnjh1RDhvf00mVHl+nWHrrolF1ubO6vYzJom/KvhXmrcaA3IFrBh+/hywd+YBB
         Vu+SBDLiGJL0K2nrNUOJm72qHrrXm9eg8bob5Il8wHtdDuce7qivoG6rxpxKGbqrezXm
         zyRZw2orVx8M/QvCh14vfXXSrRba9pLWH0rhIee7TMzW2Ntjy2hp8f1DKjTedIAcbg0g
         n/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680958; x=1798285758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=i7ldtva4SliyyTifY8Z513u2K6ZmfeUykWWKhU60RDVroyKVyO0PhK3CNKwsaUUWxd
         q+v/w4LnnqxweGIlLBL9yZQgVFBRN+Sni9SrodSSa/03ov30cWJn0jDf6Ehz+9oy+5BT
         GgIoIW4rTEDif7otLJO/oLs+cftAP17yNQSCOAZZxwrv29tHo4bXyH/mUBzOwMQyzbkm
         s/t7gECkAIuapBvZMUzINP1lcbc8RXFFjYjr57ovLIbnCg0ZlF7JDnOmkdpcOz9eunMV
         IhSGLGa5KprzGU2m07L3f2woV8RN6DbII5aepN2KEj2sRqQgTJEReaYtMMlXwyI4ovjx
         DjyA==
X-Forwarded-Encrypted: i=1; AL+hErFt4BX1RIpu5dhtrboQofuqN+gnTyQyfeUdQ2z8jlFkQYcYnI5I8NLrubGFOyjvlgFYI0scQEK9KJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9AzNrVmTLiGng7GGmBlUG9cA530uOiD6j9sBB8evT2zihiZqm
	vO0ihzvFOw+Jgug2awsOC24lT/CLW95H9tkk0sJ/qwC2j9xq7ra14nNdicUW/bIYNfLwHv+8WNC
	3V49KDVdmky5IkiZH88KKQ6Xhz+Vfp6+1ajLDG/nCW37koogR0xLpoh66IOdoe38=
X-Gm-Gg: AZFdTZfJM857giPQVUTHweCVMo6BrDM75cxoB5aoSUppp4c2GxwBVPRUZ7x4Er7gF58
	Qel73VnaMDdQ4sJY4r3f1gYA+bBTyufbBArcoF63DiTJ/fF7csPwvcTFgtB9HlvPlwSkqkgd6EZ
	UjyK+yL0nmpXcWBB3xDM5cT5pJIFzKDVPIiFNmWZgmaK9vgN4l6l1vr+QlcP1RqXeTvuSzv09Ho
	Wt2ZVE5N3aA89rVaOiMDoilRSyNrZEhn6x9goKhqgdLyWb0Ji2RxxfHK+Tuct7PCUCKOGU3irXz
	ANNtfdq73+J/lMFgig9sSIfBYtIk5yERzzwtPx4lEadHC21TN4eGTNfU6Pf+ariymOkHJrq0N4Y
	9i+IrLr0fMTceT7HhmF0kyFxiAtDoIr8UhJ0REGKkTuLDDlEo2s8Mrhz+oVBIvQJJ3vwbfiZgSa
	icPAAFXLwQHLiv7GpTsn0cH+o2vx2uNJSM58bcXS6SyAge5qx5PPxkTqGYPsO8liZwj+sdwqUv
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250129385a.70.1797680957911;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250127285a.70.1797680957421;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:52 +0200
Subject: [PATCH v2 05/18] iommu/qcom: don't touch suspended context banks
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-5-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2142;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5VWqUzKKsoPa7CmoPdVNt4rZITetu+uqHvViGSYc47Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8pfKy+ZONz08YMiMURg12x9iElbeDoQc5/l
 djDmaHl2kCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKQAKCRCLPIo+Aiko
 1WiTB/4/aezRdPtBYaZQMB0c0Ap2LhEj3Ym4ab1EwHTEF1MfLdqqnuAU8Bwd59i8tgHyuanwF7n
 gz3TCOD4Zq8LLSxzpcawOGY2RbPHPGF2W566ZvTGiAi9p0qsBgldSFY1l3lbMS3I2r0J67KIHrY
 bsZK91CNf1XARjWJ+hMxFEUa5PT/Ms0jQy0sX7RtnPRpFagDudlIKnjI8YYtSMMxlOcQEKWIVFP
 G6PeCn58Eys7UBStzsbGOlSPMUcdW2RL2VSj+JqdjxkbKarZNN3z0lsvvQX9HgVGvTT95rRSNqT
 LPrebWSbrs4NszNXXqJzr5V0rtGovpjr7iqjbKN/YKY/tdk4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxUPcj0Hgv69O
 zS85qgPIOo2pmq3ULVIpVzoDgew9tWl0aIkYSoMPkZdZzQdix8gTFHD4X734QIJV8902q9dlskl
 FSZIzKpy8ca5wUWFXa/aiNu+UUkgNNU=
X-Proofpoint-GUID: MT1-edAygwoqWMU1xBbyOlTiIeB_nyfz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX6h6WGSwMRD7a
 ITgnpSo9CehF18V6y2UWx2mlpEztAmwDRb/CT0SxNSHMIkdTj9l04d6sI4Ut2awLnHpm3A5qJvC
 symBA4psSZ+7a/0cfcIWoHtGb05qEJT2k5HfDsqTgtXy/VdQd+DtvYkBNnoPflo+tyUNvWZ2pIm
 nBa9sY/9obwaEo5t4513p0iAEn81AGGZhll76jStEeJ1DlY4L02/KsBeykjPxFwmmUADf6Y1nWC
 Ha4H87dnCrPQ4bIXykMXeqo8hQGA8FP1GJsQ6QiJE4WJ9ajEB5Cs7zJSmKUB3+sIQgCkgDrrlY+
 W8H8ftCMxpHy297vENcg06oussjsNLIsmCE3yhGzpbd4W5gJ0s1ftqg/+rdJiUGaKeB+JP8MMJU
 j+MfKMJhYoNLaY49hwMbG5NV/1DJL1mEA2Giq5bBLXxI4PldY0wmLdnqZQuwYhScmxvKjL+laGY
 Uww7C9i5KDM+1VTVbdA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f3e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Y49DhxChu-t1-W4O9gYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: MT1-edAygwoqWMU1xBbyOlTiIeB_nyfz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Only access the registers while holding a runtime PM reference taken
with pm_runtime_get_if_active(). A suspended IOMMU can't have raised the
interrupt, and holding the reference keeps it from suspending until the
handler is done.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index a54765620d23..8a2f803dc075 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -191,13 +191,18 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct device *iommu_dev = ctx->dev->parent;
+	irqreturn_t ret = IRQ_NONE;
 	u32 fsr, fsynr;
 	u64 iova;
 
+	if (pm_runtime_get_if_active(iommu_dev) <= 0)
+		return IRQ_NONE;
+
 	fsr = iommu_readl(ctx, ARM_SMMU_CB_FSR);
 
 	if (!(fsr & ARM_SMMU_CB_FSR_FAULT))
-		return IRQ_NONE;
+		goto out_put;
 
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
@@ -213,7 +218,12 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
 	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
-	return IRQ_HANDLED;
+	ret = IRQ_HANDLED;
+
+out_put:
+	pm_runtime_put(iommu_dev);
+
+	return ret;
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,

-- 
2.47.3

