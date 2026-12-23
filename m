Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985084;
	b=Vy3oG2hq0ZssjKdae0GfntfOHnrMQ/ophOj8JSOb0tiwl5pdYXmG7kHbfIMqbCuTmG3E
	 MOVxF/jhM9x2IyJLSmpgLd2pCL3wS+Vpf56hQr0lTActaS3sqeC5fxOaTfpMj7uZNA6X9
	 neVqEtdFbmoZKb0kz9Yp7mCv+JJwToWzoOr/gAXMC90VU6AO1Gg4YeszifvI0VS4Fqzbj
	 6xML9LiSjHSqeuavbPDHMRLhbmYYJX5UB/599C8j3lQ4r5ibfnUjAJn1bKiriB3w2sF3y
	 FXKR6MDRWR5qEf/QvPqK1PpTgR5/lb342yVTR9N8u79ABJMVyLUn+lmZXAgx8STavBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
	b=PgAKPRDuNQpfzIgxLgNy14N/089WegIFWKncVbjVNngWwEumvStuIZixZoBQ1ga/zKxI
	 uYCUo8bd0zgXt1lN7+BW7Ixgtg1mDy7NNZts+XmAB6b3hJaZG/IPWv3n2xepYeQDclV4t
	 oUkVRmPcIzK+h1Freet6mibzdxg1cwaYRciPvdpQuOUz1dZSHsDUmBqHBWcJX+WPwPMVj
	 hQXRTAFymfmtdGorBQ8OuG69tFXXTx5wmTa41bySKqKjnWyHiwXkri3TNODiPQ/dvhi+6
	 HrQnEj+S6Y80KNX0qluvpZhEutM/gxhXorvg7hnWscL7aFo+010+QQkh4GaR+B0bDcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd0dchnn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnoIJz1k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC53606A334
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC53606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd0dchnn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnoIJz1k
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZrJm2616825
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=; b=Rd0dchnn9VftpT+3
	uPlM1saz9VowLI67CR2G3D4Gz8SdPt1eeCmbpNimuLp9KPstn39VewtOpnc4AYgS
	1eoLay7anMWVD7cdxMf8JENZQChKzTKXPXzw3v6FQd+M+dI75yqDlo+jhYrm6VHy
	15Hq0LtUqWeJnGxW+WZ1dvm8rmI9DmNlEDpjX8tQ3zGKdgJDbfCinXU+edBFFTFT
	UkC42AXACEfMiYRaNuHABsUBcwKxjpZdXpihzbPX0xFoVbWmklBeuNjJqUYXnwQZ
	wWBe128g7KR0QwJ/l93MHHk6mYyxvEPjwfR8rboF5CcSjx2i4y+8oqXK1fXbPvAW
	gzgK5Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqsyd5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso197240285a.1
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985082; x=1798589882; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
        b=KnoIJz1k5CK0CoHl270yrCsOA1COl54Ehy5QHWH2FcepPnvDn+QbduKKBf9NpeT6OV
         GiVmcYoEdqefvtE0AGbjUDnmeybJU8O6C0Dmglt5eMh1BB4jqPWzjTVZjVcFT1xlCEPV
         95Y6AoCWU3SfgNX87h/4cUrdfjcfr6OH90MMW9195Z/3GNG/sj5MGSvWPPEMczz2Wq4s
         HX0tpby8Xv9GXKmTUK111NyiJ6G9eLW1JTjJuGj5F89ZeZ1XT4wRBiw+DTGGQ2ELJtzQ
         mK7hwgJzfLpddnFKYG5xW5M6TvzwaT3gnXJS0tFHWcnl4PAInz8wove/tNdVGDY0v2NO
         y4fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985082; x=1798589882;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
        b=CYFZayY+ssZ1JeKRJuBGmUxuhYQxl2p4OqZjKNM0Gzkw6V0SqSgBpK2mkaSFQOESiR
         c5uSMYhLyN1h6wqhloue3obB/LIQxTdn4PfEB2pL4kupfBId1j+QQu7Nv028EqO4nj8a
         Fn4xMH82QVC7hBoJcDymLYYUbgIqfsxg1F50kdt62Lqb6VUrDh/YR6Kgwp3kddNYMfAe
         f261DcVZYYskI5r2KRc608nPMVYjQrDVjTmBxnzEHPOm95P1mcW/UlziFOG0VzMIyGDE
         CYSCgIThy2M8WWz0dQHoxQJAR1jOiGl7LHli/D2r1HeyoROxww6YjiMFP4imP/QguBbb
         AUlA==
X-Forwarded-Encrypted: i=1; AL+hErHnsvVgNhB7pd5tK2SWYlCI4kGA7w+o9bX71rxAhPnywblxi+okmp+UrS9E2aeIjaBIBHbbDEkSqRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLKp6t8qfnPpF5D5q9bEntxQa88BFd2MDcRpbApsg2tGt8IzD+
	ocn5HRduXLGbsCUWhKWPkIxfFOR3CcbTnVWlED7oGh3O1j+fVS/W9doSk/nhIkGRqGt1alh/5sT
	L6sn2Rkus/7SO0wDvIOUfQPfpWV8q47yhxk8zwqXceKi8awSrSf1HrZsjRIcDiEM=
X-Gm-Gg: AZFdTZdJ2t24dv6KQIRpMYPdE6FdnteXRLm5XXca9dNDpIiPh0IVf0YFvtX/KfZ5Vin
	3c5SUn7NPOC5ZNVV57zf/5S+rtsTbDvis+ZRr7noGgxcoOobXjI0SSbkvR/w6yqHoQiZiy6TbzA
	gXJHt5mlVFZYre6zxmi+kn/eS+zZC3ZSvNlfLuE6SBDx2mxjsmaWWAsyFnnIqM2WzLCD2OcriAV
	85hqF89TG4SjYrmaKOsvcvHLzu+KMEJ1amCoVdqZPjGnb6Jr4rsmBHbBFhLKXWWxrzczfImjG42
	/OcWzaweyw4GgqJYg2B1jAz5tXGKSO6ckXDqCGNlA708iaxI2s0gH7WsIh7VlXOLYH4vKyyydGr
	PlK3gBhlWsORQwGshIFFWkyyfWLUQjDRww580BUzHiGHWiDsjqf8OWw09+UeTG7hG7rgit6UIPa
	rE/YHN3zN7rvR+5wux/g/kgObXteirVZ6H7lCHQ7Bg/HRYHYNu0ZTtjIluo7+MBwsFSbKlNJh+
X-Received: by 2002:a05:620a:414f:b0:93f:2d10:ea49 with SMTP id af79cd13be357-9562af803c6mr705381085a.45.1797985082192;
        Tue, 22 Dec 2026 16:18:02 -0800 (PST)
X-Received: by 2002:a05:620a:414f:b0:93f:2d10:ea49 with SMTP id af79cd13be357-9562af803c6mr705375285a.45.1797985081684;
        Tue, 22 Dec 2026 16:18:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:05 +0200
Subject: [PATCH v3 11/19] iommu/qcom: handle the SMMU global register space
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-11-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3927;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=d3QKE0v46bpjXoRRWqIH7uRVHBdK0TT0Pm8AkUYCq7U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMCTsRMSR6LOFn8dB4miweApPCDq9R02S5ci
 3jysxTzdAaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAgAKCRCLPIo+Aiko
 1d/oB/4isCn41gLXuEeJBmTOco8S7wyKqIqRSy+yVjYtbRtVjtb/mYwYFTGkbUAjqZ0xZ4S2wSy
 IyKjlSzLa5LmZCNSmg9E/MZZRNdmsOe2pKczaAsvJ6R1O/htFCNiBB6HLKtlw/iPumTqFzP7x/S
 t1rY78bXchg/mNp4Kfw2COVt0Rx54cpy/7zU6Mv/TRS025yfa49nLEp8guI3LBXfdwh4P4mrXlR
 TUuF9s1mvdbCl9pGVLUQM0oog2aqg3R5P+RL+TJun4WMeCL1OZwjazKpzMSuidDkLhXNhmL6NFs
 rBacv69bdRBGTpII44CNNk9eelPY5tZBR/UpBQeVSod/jE4v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: juSgquUZX7yASIA-AxkWKShSers05y4w
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b133b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=Ci0EviP5yyffGhYJtvMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: juSgquUZX7yASIA-AxkWKShSers05y4w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+NQlWZpTS8zh
 tbPL+k1qJ45mntQ/t6TONC4fW6TnIX7gIPVuF2MYLH/A+/NZ0zAo4AUhIZR6JA+Pejx6X9GY0Qk
 1rBUk+YHIKFIdONp4P36GCLp8mbgD8w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+l+y6H3ufS5u
 LtcdoVkvn4Fd5PYR7O/WNNtPR2hraQvFDvTNl8Q/E3IiTDiTnA9i0shb9qPRuVTFr9pQWK/t0gR
 KPhQJBX661NFDwvoJcTyM7WDgvNAAr8QUdfkqLDuCeyJxhnT7kJqBnfsBEjAzfCz2jOmBYG3TUU
 1opd4RVEEm8DevaMNrWZg8IHu/NnJXqopIv3mQuzYLK3fp7qoF20NWzG8tkvaRoXEYV4YXw0Mth
 sEF8KNl9IMcB3hk/tUfeYFGwrfu3QuvitDaoKLmYD12Oy+gp8HAzceWvmLt5OxdR+9SYheeI9MO
 qSU4jqnf1TfuhQkQHWP44t+ImTmZwDgeZqznpAU5SXOw8yps+wioOjcbQilx7wggMHNtZt6y7vh
 4skVRAM0Iip0rCJ2kHc+SQudKwXxoU8D7gj+vsj07PQ5f2UiJ7Hf68EFNepM2gHkwcQvMKdntK+
 00CUIMe+XlcigHnVkyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

On msm8974 the OS has to access the SMMU global register space: even
the TZ-managed instances expose OS-writable implementation-defined
registers in it. The driver only knows about the msm8916-style "SMMU
local" region in resource 0.

For instances with a per-instance configuration, treat resource 0 as
the global register space and require it. Never perform the
SMMU_INTR_SEL_NS write on such instances - offset 0x2000 from the global
base is the implementation-defined MICRO_MMU_CTRL halt request register
on this IP, not the interrupt select of the separate msm8916-style local
region.

Do not clear the FSR of the context banks at probe time on such
instances either: they sit in MMSS power domains which may well be off
at that point, and an access to an unpowered register block stalls the
bus. Skipping the clear is safe and preferable to powering the domain up
for it. Safe, because a context bank only raises its fault interrupt
with translation and fault interrupts enabled in SCTLR, which the
bootloaders leave disabled on these instances, and programming the
context bank at attach time clears the FSR before it enables either.
Preferable, because taking a runtime PM reference just for the clear
would be a power cycle with no lasting effect (the cleared state is lost
again when the domain collapses after the put), and the get/put pair is
actively harmful for the MDP instance: at IOMMU probe time the display
is still scanning out from bootloader-configured state with no kernel
driver holding the MDSS GDSC, so the final put would power the scanout
domain off mid-boot. The same treatment already exists for the
TZ-secured contexts, which skip the clear for banks the OS cannot reach.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 89a2c2b26f02..820051d6b6c7 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -58,6 +58,7 @@ struct qcom_iommu_dev {
 	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
+	void __iomem		*global_base;
 	u32			 sec_id;
 	/* protects powered against the shared fault IRQ */
 	spinlock_t		 pm_lock;
@@ -803,9 +804,11 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 		ctx->secured_ctx = true;
 
 	/* clear IRQs before registering fault handler, just in case the
-	 * boot-loader left us a surprise:
+	 * boot-loader left us a surprise.  Instances with a power domain
+	 * may not be accessible yet; their FSR is cleared when the context
+	 * bank is programmed.
 	 */
-	if (!ctx->secured_ctx) {
+	if (!ctx->secured_ctx && !qcom_iommu->cfg) {
 		ret = pm_runtime_resume_and_get(dev->parent);
 		if (ret)
 			return ret;
@@ -899,9 +902,18 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
-		qcom_iommu->local_base = devm_ioremap_resource(dev, res);
-		if (IS_ERR(qcom_iommu->local_base))
-			return PTR_ERR(qcom_iommu->local_base);
+		if (qcom_iommu->cfg) {
+			qcom_iommu->global_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->global_base))
+				return PTR_ERR(qcom_iommu->global_base);
+		} else {
+			qcom_iommu->local_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->local_base))
+				return PTR_ERR(qcom_iommu->local_base);
+		}
+	} else if (qcom_iommu->cfg) {
+		return dev_err_probe(dev, -EINVAL,
+				     "missing global register space\n");
 	}
 
 	clk = devm_clk_get(dev, "iface");

-- 
2.47.3

