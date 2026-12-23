Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985077;
	b=TvfWcSocmkzUlMgieJp703wpM3NWTujEru/UFPtWgOg6UdDBGlSPhpmQ3WKAepmMT52R
	 FRVxBonmVLlvpEAtvxeAEupTBz5Bzls5nztxN8AP2m2t6uN3kuuO7iFlKagyF+yOHeaWS
	 JuhYrx87Upn8KSHQmN4s8XSyfp6D0CuQFTr1ett6TMw2EZtJNOyr3A0uI6gb/jlnSg0fL
	 GC8rYNoKQlFTv3vGglZMUm97iU4Vn82XsDRpag9uflrlWYSrTLS2iAiCYz0C0hwNqEk+7
	 QE+EslH/+dwG/ns4aT0LwEo42hu4qnPbkoGUWRYmzuPkVWZM3yHEh00yvqNRDg8y8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
	b=JoKwoNClHOgOx46RZHUeWs9n3FJt+yZTFSGgK7Ocq8nY6FpQCx30qj1qhhUUfRBFjrR7
	 s+ygw66ysTJi+Pw5rmja1K6Q/7pgc9SMjQTZ/LZERNDu/rtWiZefjg1I6NuSS60jx58Rc
	 1vdiuwJBbzhG1gcXRsZa/1F8wJv/XBH0H9AiNamX/dxj6VBVZgM76FeBNobQ9Ua+aW0Gq
	 Zfh+1uibFUZcSI4oHzrPQxRTzoG8jAF3k8I+OcGeQo1Wqy2RNRMUnEIk6srMM2gsmqDdG
	 40aywJwOluJlvW8RR2snIFd3T08cucuVNfc47/TZBe6oVBbweoB753yS/p/tCh45kOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hw0I8I5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXAN2f2w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F32606A337
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F32606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hw0I8I5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXAN2f2w
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaNjH133551
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=; b=hw0I8I5gMC9qoVQq
	rGL4Rqkc3KHic5USa3ngMlmmz1FKUKj+YyH89lwT07CY7VJY4dPQAzoXQLCCdIr/
	NPfFhjDwTDG37fOQAh7bvwJ145rufr0rGp4o640EWAVjkwzJRA/LwclQRKeHLdCQ
	Yn4VduYR1jGka+9VuOqLrwR7VwlO/KhbPpqmtyDeji+aQoOHH8bPwM7jjhQm4Hcf
	OG5C7dNK8VU+7/2D5tf6IZ42rfe83M/1cdCs9o9CEDJ8brqsN1e7oT2bOWKopX4G
	5Ye/TBX0WrxrPCVk+k+o6KLt4uC0cpRhfxSNyVOtIjcJ2Cjma766cx+ftkm1/T/x
	8xYiiQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1qwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953c4593a2dso86985285a.0
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985075; x=1798589875; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
        b=QXAN2f2waG8LpAFd8QogAjNC33AWqhWTnIZ14UU/nqXEsHUDmYFem9lOWTtJC+vhjE
         AYIDiub9vWhmuG0qfOJBIuBVtBoWhKY0I52UG+avxeD+fZCnpZzeO04y8iEGfNbnTZgm
         UBShTXem8kaZ5YwkOIuGJ1e7z5nq9nf7ZwleabgJycZqn/NHRKvlQsbzTUazxRBs8yAc
         Bf8shhyFqqf6KO6wXgtSAaoruznaLir3AVQK3EdHwp9vs4/n9tTmp2vTLa58Pfkm5q6U
         MoAJbgm2GQZKa0sbdHoLuko8znsJk9LkZCKy2BvpVsVT0kU6R8U1hBFn4bmspmExVZVL
         rsAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985075; x=1798589875;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
        b=qtlyLruDQXp9GeFQMlICJKHo2iDLFoXzQdQxNNDWq3H/ZUI5o71+FJ0++BM24iDb6a
         bbWPDYiLTxEryI0BMP3vFgYtdfaxDK/+70oWKDul+4XOtG/FH3EywJY74ere05ShgeUq
         RuaEcY4ikdSNY7faZsHMNJ7nrBkYiAO0Rj7vTba7MtMj8BmArALnd/+SXHa8WqHbd3Xn
         kxdicJeszyIEW+lgJE8PCvKEEnmtgQX++7psae1/ft2al+gb2IW9GPL1SLSTP9Ve3ZC7
         WjQDnbWE5CcHbw0BMnVnMOVk0TniZdRqCYLHZXpHFllgehfQ/Vk/xaAm2td4oMVjOYlX
         EtCA==
X-Forwarded-Encrypted: i=1; AL+hErF+f+lo0TrYjNRypd3uLJjcQ4fQEz5Nq3jNgpxa6HNDTlKtuC+uI3v1gtCL5e7EZ857mX/ZusTVKr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkDgON46HI8y8DcwYtXi2rLO90cph9wHx6jUDkVFhE9natG+TD
	gF9ypiGcA526Hsy6VgE7lWME+nmGThe9C5MFekjkgV0Rd0dEmMZMO/8VykB2xeEYLs1u/lCZdJo
	/cVIW4wqqPS3t1zZTETAAG8NTI+TggQUO6x9O/R4G9a8W0uShEbRV109dw5/BVZA=
X-Gm-Gg: AZFdTZc41IKkPNKG81XB50V8kQuczkhW14b+UTXDNCxKDeBeBd8cGMC/6/Ei8u9DLvX
	92+hMxkn8aFEp5srFZzZfSaHlF8IVcD5rD2cjYWFYX2p/tr6oKntmdPUcra/CtI5vHgKpVSC4kP
	TWRW+RaXWO7HK7aNRnuiDqsq/szNn2P2D6FCUpgLfH9M5M7/BYDwEupkrZD/Q4/ADxyZ7F7Z5mJ
	xhzoCxyH490tgw/8wYzWSqEAdN+MRuY6Hh/L7igRCfw1ln+y6JyUAFg5vvUbFnnWWTguEY42MKS
	z9FnPqY6Br4YcV5QvYGbYiDelYwg0LrAXYC1yC8t5kZtmodFlRtE4B/KN4reM4xg+wzl5osrYfk
	/NLmnUOjyzlVujqNf/2B4xmPAURWmDU3WM4A6ptK8+zBeIk0kVu7xlEuEGXNFmZRgOXjsjCg+LD
	rwYcspwwUwm1OBbMUZGCCDXtfmtWGVbTRSEcMq9um4Cs22p7s4at4B9JDd11Zkxqv6VUzpVz7w
X-Received: by 2002:a05:620a:1a0e:b0:94c:a0c9:3bbd with SMTP id af79cd13be357-9562c1f0593mr712524485a.56.1797985074759;
        Tue, 22 Dec 2026 16:17:54 -0800 (PST)
X-Received: by 2002:a05:620a:1a0e:b0:94c:a0c9:3bbd with SMTP id af79cd13be357-9562c1f0593mr712519585a.56.1797985074156;
        Tue, 22 Dec 2026 16:17:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:03 +0200
Subject: [PATCH v3 09/19] iommu/qcom: support the short-descriptor
 pagetable format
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-9-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6806;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ClkxKCaaEFbO9C4Qsb2lxhh44wBhjr0zw59G4Dqq/YY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMBCzRz9XvImPT9rW0lJft/feyYF3GQKu+SW
 vwpJ14ltTuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAQAKCRCLPIo+Aiko
 1QrMB/4n49MLFnitDAG+9LLlzlZXIUtt+l/UpKQJ+Y+LQYaXqVbREnqPKQ3PeWrXzLRkzxXf4QZ
 mhszO5vpFD4Np2PsCMLDdw/hl8/5si/ywM7lKWHr52AlUa1jFwupYzH4awirA8pHtIebRRKjhBl
 UWtCLinj3pdiTflxmBOz0CgiRYQSkBiO5+42myZb5li4G+QJzqWEm4IzGukoiV/HOnpoAOT4zSW
 kLyR5gQNH5q+Nk7So7w9lspeh6CAwqitf7HK12ReMzv2rEfW7jVf+QNpmgRF7IIjpTc0wVQfKn+
 vN/Dzam4EDaK7m5GJvtJK5hyoCZm5IiWawHIrRwtnH8XdkwO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: fpFLrbSz-WBumaZyUUd2K56mL1nXoakL
X-Proofpoint-ORIG-GUID: fpFLrbSz-WBumaZyUUd2K56mL1nXoakL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX4uOsW5Sosa3Z
 HRe187SI+YgJHq8y9sWNmnLYUsvNq0xsv0wULQCglRLHdvC3iRUVLjeOaobNZ5I4OheO1RhHVt7
 WtA0YNEOrAygPWTN0Zbd1rZ4xcaFUmc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7EOw+T9yfM4O
 FRvfHvuIXMuUqIQ7XPyUPWMDtbgmPEZwaOdkSYTdMnIyxBGwgqwtfPUJGX8nUBIbrBUF0NzxTk6
 OJP7LNmT3JESggFnaKSPHtlbvbeHm7+GnZ85sBkZ7ZhRkkvk32wsl8BYzvz4FAkpnMLCgD4Q6cS
 n6+4pORVWTFZaavNL41ZzmOXlstGH3WFUUlCfIhiMIFT8zANmU6FKoVaok6nkECDf2+Qsna/MFP
 6BRQ3Ezp7k9HM/tTKLlw0mJiSnNWkJvZdOduV36+tWLOUMriQGrF5eZdt+U/WNH7vJ+KhGH0JbT
 osjnTTG2ZeruS4CaQ/Nm0eAma4A2MNEqf2t238cqyGRYCEMWl1VqmspSS4uhWBqnbPuLb7TdYqd
 CmVP5+Y1ZocYg0KHwMnFL0385DfXPAC+MdE9jHJ4ilrERrh6tsOmENlLuIrXB5w+HufD5gbRPYY
 qfdZ15IRNVu0KHLMruQ==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b1333 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=aiaqajgxMVtR3Km9lW4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. The
LPAE tables this driver hardcodes always have the access flag checked
(SCTLR.AFE has no effect with TTBCR.EAE set), so the display and GPU
instances on the APQ8074 dragonboard fault on their first fetch. Only
the short-descriptor format allows the check to be turned off. The
downstream kernel only ever used the short-descriptor format on
MSM8974; its LPAE support was reserved for the newer APQ8084 IP / TZ
revision.

Introduce a per-instance configuration structure, selected through the
of_device_id match data, carrying a pagetable format field. For the
ARM_V7S format, program the ASID through CONTEXTIDR instead of the TTBR0
ASID field, write the TTBRs as the 32-bit registers they are in this
format, reuse the MAIR register offsets for PRRR/NMRR and restrict the
output address size to 32 bits. Program TCR before the TTBRs, as
arm-smmu does, so that TTBCR.EAE already selects the right TTBR format.
No instance sets a configuration yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig               |  1 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 61 +++++++++++++++++++++++++--------
 2 files changed, 47 insertions(+), 15 deletions(-)

diff --git a/drivers/iommu/arm/Kconfig b/drivers/iommu/arm/Kconfig
index 9a7bebe16f39..97d230fcabf8 100644
--- a/drivers/iommu/arm/Kconfig
+++ b/drivers/iommu/arm/Kconfig
@@ -141,6 +141,7 @@ config QCOM_IOMMU
 	select QCOM_SCM
 	select IOMMU_API
 	select IOMMU_IO_PGTABLE_LPAE
+	select IOMMU_IO_PGTABLE_ARMV7S
 	select ARM_DMA_USE_IOMMU
 	help
 	  Support for IOMMU on certain Qualcomm SoCs.
diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 571e92f5de83..0e71b8693919 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -44,10 +44,16 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+/* Per-instance configuration, absent on msm8916-style instances */
+struct qcom_iommu_cfg {
+	enum io_pgtable_fmt		 fmt;
+};
+
 struct qcom_iommu_dev {
 	/* IOMMU core code handle */
 	struct iommu_device	 iommu;
 	struct device		*dev;
+	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
@@ -58,6 +64,11 @@ struct qcom_iommu_dev {
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
+static enum io_pgtable_fmt qcom_iommu_pgtbl_fmt(struct qcom_iommu_dev *qcom_iommu)
+{
+	return qcom_iommu->cfg ? qcom_iommu->cfg->fmt : ARM_32_LPAE_S1;
+}
+
 struct qcom_iommu_ctx {
 	struct device		*dev;
 	void __iomem		*base;
@@ -70,6 +81,7 @@ struct qcom_iommu_ctx {
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
+	u32			 contextidr;
 	u32			 sctlr;
 };
 
@@ -249,13 +261,19 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
 
-	/* TTBRs */
-	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
-	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-	/* TCR */
-	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
-	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+	/* TCR first: TTBCR.EAE selects the format of the TTBRs */
+	if (qcom_iommu_pgtbl_fmt(qcom_iommu) == ARM_V7S) {
+		/* The v7s ASID lives in CONTEXTIDR instead of TTBR0 */
+		iommu_writel(ctx, ARM_SMMU_CB_CONTEXTIDR, ctx->contextidr);
+		iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+		iommu_writel(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+		iommu_writel(ctx, ARM_SMMU_CB_TTBR1, 0);
+	} else {
+		iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+		iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+	}
 
 	/* MAIRs (stage-1 only) */
 	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
@@ -273,6 +291,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	enum io_pgtable_fmt fmt;
 	int i, ret = 0;
 	u32 reg;
 
@@ -280,10 +299,12 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	if (qcom_domain->iommu)
 		goto out_unlock;
 
+	fmt = qcom_iommu_pgtbl_fmt(qcom_iommu);
+
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
 		.ias		= 32,
-		.oas		= 40,
+		.oas		= fmt == ARM_V7S ? 32 : 40,
 		.tlb		= &qcom_flush_ops,
 		.iommu_dev	= qcom_iommu->dev,
 	};
@@ -305,7 +326,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, qcom_domain);
 	if (!pgtbl_ops) {
 		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
 		ret = -ENOMEM;
@@ -324,12 +345,21 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
-		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
-		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
-		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
-		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		if (fmt == ARM_V7S) {
+			ctx->ttbr0 = pgtbl_cfg.arm_v7s_cfg.ttbr;
+			ctx->tcr[0] = pgtbl_cfg.arm_v7s_cfg.tcr;
+			/* PRRR/NMRR share the MAIR0/MAIR1 offsets */
+			ctx->mair[0] = pgtbl_cfg.arm_v7s_cfg.prrr;
+			ctx->mair[1] = pgtbl_cfg.arm_v7s_cfg.nmrr;
+			ctx->contextidr = ctx->asid;
+		} else {
+			ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+				     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+			ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+			ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+			ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+			ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		}
 
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
@@ -860,6 +890,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->max_asid = max_asid;
 	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
+	qcom_iommu->cfg = of_device_get_match_data(dev);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.47.3

