Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680958;
	b=nsH0lMNKC9APVfKYEERqFnSZ2oH+YTRvelKiNtYOFQHrvQEgTeOGBhcldyw7WcKlhlfn
	 nCLDzD1w/5NUkqWrkmyCAaEqQTYCBm/BavlYQhYCHF4hAgJfC8CwQY2/F+sLlIfcAvXRy
	 KW7ZOu/2Sm5PbkD061SJ/Ykqg9ckFcbvR2PM2nycLIDJGMFtMoDkT1E2brjULCKF+6hs8
	 hxwa6kPNXxPLbOUpJnDruxqvjuICSmjoG5KkndNU6Xtwtj9X13C4FIoftx0jadCrzFgs1
	 VJUbutYp0lh1UZVxafvlxmsOd7E7vWhP2xeK/7gICxJI7+B5n+Tm9gtzc9DoadO0JRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
	b=gDgXNe69I0zIYbInFtOM0T3TDjIZc+ovU/gwLttpohxRMVMPm8SyrdWNPD9J6EHkuXKp
	 SXbr0lBVvQ+xa8ydHw3KlZUhRmUjCWeWFvbYd6U9Tli6jKB1JBfi4SJkPbcjgi0u1ByRv
	 jEVoEUSH0M72d+sQArOoHV3HMGhVfCI+SoyhFHNHnLCUgEC8zud6TyGrN5HtNY3ihy7zh
	 r5tmA5dGv+JfBBhMFYr5uNOJMCXPLU7ei7bvRbiW+VpD2lOrXoYL68YsMDm67SBQemj0w
	 5KtYKlTnpPYNlcZ73+mqJG47yUXWFjnjwqmE/H50l0dpEtXCv/9RD71R+SzI80Ssi6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DCYIV0Vv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC87F606A333
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC87F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DCYIV0Vv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u1st2716157
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=; b=WJPodTQkmJpuSffr
	tpU5cj5T4/D4UWQpUS/QLOwO+A/irSAr3iuaVJvZiHm5057n5uw5UF4ar+s+xTSV
	QnQZ3tIFRq11EpNE8ZzMoPv2k7/nOQS43yIDutT2IKFO1HhHcvjnwtNuQOdIH3K7
	8agEJrs3vRbJI17SABbar1VfLCnqf9NKy4YF2+OSi7m+OcA63HRzxW6HVbuH6CLn
	bCdZ2Rkcbb/c4ULod7XvHq+iUzE9cHTbPuN7+2LqiqXnE9/1WcqYSIFPXXQrUslj
	yuWGH5alIuz6kmfUu1e9XvhUjliLragjDMgp3WMDTbUq8yw4gefLkMNx86uZDy0D
	PxhGDg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8qnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9525571f5ccso48239885a.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680956; x=1798285756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=DCYIV0Vv2y8mEeD8Vh1+LA2Ynb1/dZbUy9UacOeogw+DrzxHHPO9rLYw/2O76E5QBJ
         395zAiSbMBMjjvPIVn80UCKvHN0WITefPOc5+edO6nIdmFo12bjge7fv2r21Tx0BOP1d
         EXl7gmFEl9Kjil1XufBUw5YUPMg8gbPs2T76rGw7vuY5GmWe1Qco+8Py2n5lethwfJ7w
         LeLrolV0WREvIBad/dC2N++SUsGjZ2Uy5LphUuEF8y3oWAJk9LjCdryBRMdXrNZMTa7u
         IdTfEnT5Q3/hXnMe/vO8TPr9jClsoPatY0dYWOdDnFxd4dSckdJE/By0Rx/Dw/QJJHpU
         mmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680956; x=1798285756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=2tMvjcFk3Bgpxh9S1Sms88BPpWFy75HEFI4FB02MSP+6vwX7S3vgkFfGQ5ULxpwigk
         DCVrxFGC+9QrwbvhoXfOVfZR+b7f8/lo394dkQaPyxLbTCbLFOEw7Fdz36kFMoRcsu/L
         mo8Y127bxm9JHYDd6Bj5Y/4e6MI1aOSeUXiVe1ETHkcFxxJRv3ETvvcnJpKnZOBBIEOj
         sB1O58WDiU2DoUQRFRwIyXKNffSiX+JxZ/3rTt37/OhM03byI0YKOhL/72T4EhZo9P+C
         70f2r69+PEE6vnFWv79azoCgdCsCfZZCD24Pj1yJrqbjQ9EpWm1RhAGF/g28B139cU+y
         1WHQ==
X-Forwarded-Encrypted: i=1; AL+hErGVAvKutHDz1vG+RHBsuDXxWUP15nqViZYqgdfRz/go1YGiJVurWrX+xWVeGxyCP8rvOK5VfRj5fK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZtMuz11m0OLerLwS/AldXNmbWc55hSPCLVj+qLbDqzgrElpd7
	Y9Nv13Z1eo2Ba7zR5V/UXctn3/oSQRJ5r5QB8pTnp4j43wn3HSv88jXOCcxWOwXgpd2L2c6FqJr
	pTjpEn8tAD4bmQQ/VOmghAxXvpQWbAl2jdxQBYQWqAn7RVHivEJHxoasjBQuRiHw=
X-Gm-Gg: AZFdTZdBUlWq4O44+TFv3QEx3he9bDvrqM3oLB5KdwA5BkdrCTktTDhMNBT4QNLpbkb
	/63eHKY1KXX5h8gErIKUpU0kXH1C3VmC/C6Ia9LrGJuAvYXEjSVIEao/S1eKIhC3i0e7QRLZ7Hv
	Y2In61ehWB+vFQbJsUw91yP6K/xkZFsuVLiMHCwKP8HeJuSaN/R9jj2OMWTIG+GfB41lMguXJxJ
	FVpIQTgmAhA67SQfszRxOHdVd4wxaQ3PT0mrwJeGpaDGqQUQiLX9yw2WIj3nPg9QiCC81h1CePK
	U7xw01CrOZoGzC8Gs9CO+a01WuRAB5MWELSPWsEa3kUlYJr3vsr7Fmje2ZfocBUVegSFEO8fk1u
	ckyOhRCWYE7/TEC/4LnkDibNZM2xp04PG3Tmh4n1//9Nmiahmb/6agxMYoXflxFYCQTw7l9m3V0
	qx28mKSk0JRV33vG5DYOZC8n07GsEqAQs/adnON0N05yDvpX7DdYx4ZvHq87KBIc+X1D1HqnGy
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101772785a.83.1797680956043;
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101770485a.83.1797680955608;
        Sat, 19 Dec 2026 03:49:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:51 +0200
Subject: [PATCH v2 04/18] iommu/qcom: don't report faults on context banks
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-4-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1247;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=e1fGyEYXsJXlB48pNkCXV5HUbMtthePuVtnFOs9J6+M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ogPx86geOZLLJFBV7iUoBNqxi5NuOH+hMv
 Q9JIwNWLTmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bYvCACeYBx6McyuW1utmlHD0T15KeYJIiyacjzB12cFON7ghsX9JoGVsF9lSDR0kf+4GTkAMuI
 dFmZ/cdgXzupRzCWILMCAl4mM2rzNCxLwmXJnZ2Rzx7YuhjlXEhhfWrhMqTiPiC8sbyChLt3Vo/
 H7pu9MYRDpdeetvhOn1Gnns1qwBcAG9egdJhWZJfe8S0l4Sx9SDWVualnjEr4lm8PKp6b01epkl
 1NuKFBMXJBGoqsxi3+xdk7eVVqGI5m6BevLyGP0xPnwSJRmAnfDllA8XpZCQjBQ4tAX1gH+YTTz
 mgm9qTmKn3tVYMIAyMxruhO0Q1Gif0Nw1lwU6R4w35pxMaZE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: EVakYsMBUVNx5Qj2iT_49NrQYwGEsn4A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX3Q4svcv8o8wz
 GWa+Zm0i405D7tZ/T+t/DCRuBaieG3n7K29J6kKr/0EFx02kJ/qvWQ+W+XrIBnek//5GVFlFGch
 o8r4re9OuRB7wJdJr+isoeYchmqNJsc=
X-Proofpoint-GUID: EVakYsMBUVNx5Qj2iT_49NrQYwGEsn4A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXyQRZHqLEOZpG
 VbAfj7fZ8Wa9M4kv7wo4AqXEBtxQ9RGBbGiL3TsoaP7tLc6vh+flayTNtsC4VCocvkDOh7vTuVn
 Wlsbt9PDn92bGxyudpW3/3RgIzg7jbhrJpQduUV61PB/kup2PazR8TIxSE4o2SZXonxtZyO0RsF
 oU5YV40CjiKhRGPs5n1EsdceX6P9KGUADvhHI8Rr7TmfxW0ntztjzgBGBn5aEGK/FDmH5uXClYR
 qEeXFlvyOqvHdP6/nBRo/GcyVjRUyeWQgHklxBVZTBm8B89TWYnmuNkZwSLcaqz0oLoxTB4w9fj
 EeI4f3HzSVJ8/QAjJohulHqM3o/EXEo2O1vvWtPSLv0EPYahDYHYoibI07j86GKHklRi/C+LPZr
 +HU6Lh8XbGLQ0yU7r8Cw+VP9OeTXxIkPpc3J3+dKQIXA7Hj2PpokszP63u9BfoqwEKbi/LPX7w8
 +TV1iBOknqkLlsgPGvg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266f3d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=xmDQi4VeJV1Yj6r8B4kA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain.

Only report the fault if a domain is attached, log it otherwise.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e602732d9f1..a54765620d23 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -202,7 +202,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	if (!ctx->domain ||
+	    report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",

-- 
2.47.3

