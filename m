Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680975;
	b=khT7U6656y2FOwe0XIfXpTTLXqDsPibOtCFmMiXGfPO0F1a4Zgdbu9/uY9SEIo+55N1f
	 sPK39lRfd7HF271TYAxhmarXaunYkpOKLkgUlHNs9eTqXRjOcMcORERXAv3xi4v+sLTBY
	 JDSClEwEKoJnQPP2ZH/EEh2YT7jRxkktQNfNEW2BPGVkp6N73KSqxIJRKrsn546LFCTE/
	 PYgq4u5pO2vz6lKIA2ozQW5oerlwOqIAgd9RNe61vaMYmh4T6DsXgI3tRHBmmTvX9UylC
	 1d1NFPkdsVv5338qRe/j8BYFDnPFi8QR4XJ4uxO3gzu39tn0PztZL5r34lIc+W623Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
	b=Cji4zTgY2jim5Xx1IE+Y+u2BqosZ4gagOuvpdv2rj2XkBue1UFsibsyQbumCD/dFW8BE
	 Id4rz42/UJjZM95i/F6MOpOFWBimUUH/AX4pRLmd2fIitmet4M/SjpJnPXEoGL8n0NqvS
	 lM+LWGJYhGTktkSMyGvQe2/5xBIQkwQ6aUKb/AfwBgULLNKgWAqmGGuNcmwIGFlbq8v+f
	 OMIeekCEKkecSjXGnn5crG+TdskuI9D50J6MLmxjvTMF35kaQsYVGKZ+ePZdgNPStJZrf
	 PXfHeybS2blPdohoi3VjWNLtCxK5H4DXoT2M0Z46ztmpfgAHpItGXyXg2wjw11tZFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LQ/zET4X";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C47606A332
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C47606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQ/zET4X
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tpJq771669
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=; b=BfThjf7FKAwGp8lH
	M9NRx90QGu+Gg8veOKjYYvYkI+J+ED2cdFLd//dVKevMGfXtC9scjxp7+5YvyiSX
	62scc4IbcqaCDANDY33PO9PNaV/Wm4lSqh7mLRd/71V6OaVTebMvvhX7PaLFfyid
	MmIftrSCyWVrh3IsaB5XWc+nA2iYSvndrwJJlvAoNBjO/nGp6iXanYUJyvQbwxbD
	BZVn4vF+u2VhMUqHiQv2tuJyBrVaqmO997PheiYVdOPP1nDjKnFR47y2hXPcN16j
	47Xb9NIK0nwGZTUs7T13UPcGLUx5wK7+pgneZoph3KPbX/em7ChBsFBCELNd2P3J
	0/q9lQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so535387385a.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680974; x=1798285774; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=LQ/zET4XaXAvQQZx8jK+e5IFrx/IMFjkwPMtQCJk8vfTVdNEeyufb7cSsXwPXLwhGz
         q/cSxbkLU4qUgwIiw3Y8TIhUeQyuJU8yUCKFnjyC60vzHr2JfNIHbe5CjywE2MWRmnh1
         bzVmTcazh1VI1O1JXDfP4BkMThEHJyCtTPM4d8KanYMk2npEjpkqRqAmCb9xU5pK4bC5
         QcyAUvbsAQNeq7Noa/l+QezzxyelAiFJD7QFvd1FUq2GJ/zVPvpiSNJxyJwy75s9kQTg
         FmLGcJCRpdG9tdGxhTYG19jYNEfq6wwYHo/PDGdVusaq7lmvFugJbnlb8HXwfjF1MQeI
         07dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680974; x=1798285774;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=XrfDa40cH2GQPF65pZPzmSm/OxF6BHMC3UC0LyBCAQl0uQ20HKA5TiGc1wGNtUaazp
         XKviC4rkVOo/ORLvAjZ62k0R13+XS10HW5zWjeiRsDlH+A8yvIXTj4+yMs03rJTzUCCd
         dFLvOEQ7Wwb1oINORw23/ihV4CDmjC+PNx59oKgYo4Wv0q3jrZMNf4RDUJ7tdHCA+uNT
         2J0i0qHsgORmMcRjmNB6AKQvlXLTsYo4NlOk1cND/Gf7sFVWaN7jkSPahDEsDOUJICwF
         ULEFkHjUdXtiQMN7lFDmbPpqlzy+0wU0hJ65uD8gPhfpZbFgh0ulBGHsds/Kcc9sks34
         MRkQ==
X-Forwarded-Encrypted: i=1; AL+hErEC4cHQZlvwI8IIJ1fjPVc+P/0jQXTi2px1KVMnOKelsMr0GiM+xy+31MARDsbYdIT5wPPknM6O7eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAmbGu5nI4UD24v7HXexZarUVfo7H6S7n1F+8TRwg4H9IXdwfy
	a3iRxVgIUHp03/fOknX+N24hOi1uHi0UviDN4D9awtv4394Z4ZCazukNmnTS0HjEXfmeUKzKCeQ
	ZWXXyaAmNnbb0cxnPjupuYgtaQ5Q3eRK7dzJed8pJQig3acOELFa2AetbIMCrRtA=
X-Gm-Gg: AZFdTZfD9A1eEo/eE3xvQW+KSf3oOE0KZkaRh+uJQdIiaY92Wr4ntbdW5EcSxbSTmvl
	bonV4PI3S1IegjfglEYldy+xG2ON39G/LpOOyxvCYc3g62D616IdquENdRSxKhPE6VcV3lUGjRN
	gXWDJZT93K6CkosIgAWHQYJyvsvhaYNiJ/uobKypqgC5ePLrQhLspHSLBmtowmuEw8g2hUANsOg
	fCt/6XIuUiO50V5jDqupjTJkkzuzoWbijTokMBNcbpLeuizaJO9s8tF0XEH1iN59k6dr+o0tnSS
	66cbLb/ppaWI8snJNyNdNDgMUviABnnOdHSERXxcBIsxvftFRQ8LHU4QBILBgt8FULipI88VHRv
	fxy9Xbg4VjKXqPJhXOGZkBRKy8ySNCjXmksYWoh2sp6otwGD3ga9KLBxH8eJarl6USa2Eju087g
	zZAPOicP2pJuLpNwdrOGXbS8YC6RAXUcHT2EiMIJobagzBm9CmZJasCjGbxmB8IRFSvqGY7/3o
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162859985a.45.1797680973946;
        Sat, 19 Dec 2026 03:49:33 -0800 (PST)
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162814085a.45.1797680959128;
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:53 +0200
Subject: [PATCH v2 06/18] iommu/qcom: keep the driver data until the
 context banks are removed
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-6-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ClZkZVe2/h12nUxMrKykHnBSd+hrXEctTd/VBeku4jc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZavmZbscHhiYtCrjgKZTf35NytzX3a8W4d4/bqJwJb/
 H4Gv1rayWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJhM9k/8OttVWoQrh183F5
 bwnOyQ4KQec2zw69KaGmWtjUe8s9bJPNtrmyL78/MmXg+m2+Zt5GX7GXm9JE31vYxH3bqNweZsf
 Rx+dftfPWTPM/2xVXJ2aahqVrTTHzfrphapqb7rPFhz2YdP+pvC/pWBPVNEPfimXq/qNWJ6Kmf5
 UuZeZ7WhW2oyq34khthfKTOFsh5aNFU3W99MWnl0tzL+5sEWTeYRtYE9T4yCw58Pw5242brGp2x
 3+1cjY+GPMip7u6q+RI9SUxmazV/ZXmn8svLXZ/1/XZ2mBKpxmv665adsW7B9eIpfid38ygJbNr
 6d1zh78IKvVfsn6ZyWJ5dtOTij3nTNaLXHz1KWjGY9V0AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: XIRAj9frxLwKfvYcn6ggafoxG8dkAzyd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+beKasc++zcE
 fPUfVx6gEeZcn5OguS/pO34RM9Cx2Aj4s61qXK3BZLRzZ0b8U+INc7rCGCkO0In1jYh+sNpSpz5
 psa7EFUuh23M9Vg9BzDzYRSR+aqHt4Ns7gYrIhRD+HXy9dpywSxBpByyWCAn30oS7aYqzCxpsah
 BmPXLPkE8ctei2hVdIG8QCopF1+qXUJ0vT8rlD9Okax+FjmFCIsMDKFVoE+CCRW3qurkxYg2c0g
 3H7QyoMiiULFvOZJwCZ9Jf6nvLe2pFnWRvCr6Wan/RtcDvg3XatacytsYRkLebHGVGnmMilffpe
 iDTrymcQz/eUO9o8PUi0lsgoi1512MgbgZGR26RMUEeFebAfoy1lRMTlywTUZgYQXrpVi6e9Tjh
 9O+v8Cqx4AXk7qbkEv9LaihnMiVCwGkzU0JndzTcHBp99myY4TMlDPBPGSE2Bu5vY9l0fg/8oRy
 TC43nSpyzVa2YOWdFAg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f4e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: XIRAj9frxLwKfvYcn6ggafoxG8dkAzyd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX7XMWG0m8ivWm
 jC1vnc6GHN4CeA6ngOlL4oGZMoN0EMas9O0qVIdzcY+vAbzgPE7uOgSXY0az6ICDVReCipc9QZk
 WicNSalVsfvcGgSppc9G7DG+TIjHOmA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

Unbinding the IOMMU oopses in qcom_iommu_ctx_remove(): the context bank
devices are children populated with devm_of_platform_populate(), so they
are only removed by devres after qcom_iommu_device_remove() has already
cleared the parent's driver data, and ctx_remove dereferences the NULL
it gets from dev_get_drvdata(pdev->dev.parent).

Drop the explicit platform_set_drvdata(pdev, NULL). The driver core
clears the driver data itself, after releasing the devres resources.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8a2f803dc075..745750856ae8 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -928,7 +928,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3

