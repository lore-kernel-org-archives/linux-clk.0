Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985108;
	b=z/iuNRzw2lREEr236oATs7J4pbIOYTDbHAGR65SwEMOyQWIUob8r73UA0WaTiy/MckS+
	 xJl1L9uPt6IMK4yFLaROFOdKtMnlumN29cvMqnG9ILCN2Xipj/rCoov8m22TzfYZTNTY8
	 Sa91+7PNorqJt0Lx8/BTT5bvTa26S4zHOlzaa6hpJD1rF4idNiZtkw778eGsqj/EsNhKP
	 uthm4kgRi3g/M02BzZrENnrR5QjGMLbdkWipFvl6cJjvGTgiEFRQ+5++QYX731lcUGNFU
	 eCVnTQCn1LEk1OVzZsG2k9vWi1cW1h1Y7T/kaDIXEC00Qkah+7btnmI+Z26YRKZq8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
	b=M8l5/IqjlyQgUenYwKFSIuglCk53QatmlZNOzBh6NCJPBpX9jEn56j0gEIFeCj9ArN5F
	 UyHfdwhpXJas+Rg96nKAkcIpXfCPwPs32Amf0oRonkuldOlB5N5/k30c4o0KuS6YImVSQ
	 bp8OjboJn8E+WWlMeqy9PmZycdXoMEojQTkJj/RIF/s0eEjhOMGNPQ1sC5Smvml9D5C4T
	 P5Qg4dTn7NmUpG9/mZ7KTyX+85Md8whbUMdq1SNL4RHPMBt7H3vvNqyQKxX8YsGnUXEza
	 /R6pZfEqeXHry6e1EGEu7V3xIww9POVAleQojVP4NupA1KtI6cds92gTpHrmV1RLC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ONV/Co90";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR5esmFc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBCB606A334
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBCB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ONV/Co90;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR5esmFc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa8a53566556
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=; b=ONV/Co90iRdatPTl
	TGhG1jCngy9PtFgLbV49itcPfL6YXtkwsFR6IgZ5PI4Cjma5tp0JTOMtE6d1jYvU
	s7ORv2fiD55TaFJcYWyoCgDaJGk1a2aSZN90qjyoS4WY7iycelbb/6nWC55LBKfe
	ulONF6Bp79ktZn04fsgG4o3LdXc0HSLPWZZ9YjYOQXxwDkCO/YbqFcwv9ziSuA9r
	1iysA1l1ptX+o6DWqmtGaCANALLcCIpotB/LNSq6n/T6b335kahHp27ZkypTWoPw
	EHwMeYCRU/4J2tdqiiyjLewK7TI0tNFp4NfeP75825xsXoUd28jEjJIOi3nz5qQo
	mwf6Tw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj1s35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9528b562a8eso264865485a.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985105; x=1798589905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=XR5esmFcOOKTHMXG8sn3z3hGekX/doT8bbRCPqUoFULB5ErHjM3uScElKpJOXmVGFk
         hjSv2V334f16mtvRoe9h7PE8CVDUKSwqi9QshKozPz0um597f2RpH52jbtx+Rq3ThNjF
         4W4fpNOPN2LQPMXdSOiNKcbsqGn9aekl5bXyAcuDm6KflDnjBHcb+LRlDwMM3y91AZC2
         J5qC5SIn8oISIbsj9bmj79wSLIbZB6RfdIkK3EJ1lXwNstK0L8U5x2Zowli9hKZ0LVju
         CaO6XbwYoSo+cH+teIjvjsdIy9AllSsCO2zssHqjNq0a05r/OzGAHuxGwMNvUSktEOo+
         WpsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985105; x=1798589905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=NMlyqFR8oLqENcnk+o8JuNmEi1HQ413i3sHAaW2nPF5xVtt2RA15RmRnxNcqju5ZYo
         C57wvT+e3IJ2bRJ0TveBWOT+AQHtIKqrcfkCNGvhEBv6yLC4en43nvn/gU0SaggaafER
         WAvYzSN5x2AYrvs8mQ7kwsnrMirbvIUGL6CFob1Um1qZj/fSOdBVO6/wgsOy22jFA48V
         UcPcvGGUuA3mxoc7E2D04AWKd++WzNndO782mz/crat9E/liKxxY2OgdckHzDIfY/bM+
         d8Y64gVC3h9hABRe2EI/U0msoRF3zbZX24jVDuuMhJx4bAagBZGZiTshRqkoalJ3XE63
         s8zQ==
X-Forwarded-Encrypted: i=1; AL+hErFwNhbt1EWkv4H3qFYJ6yiOq+u/0dNJH4kRgC6PuBzqAOQGQnPRuyS/Jjjnw/jjE8WjTmLCoOA4qzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/L8fS86RhsVXHMrL26Qbp4uDbVZqn1TrbkX6Si8AswXG6chXi
	id3NgzWsLe5K45URjkNgmvkmnNVDIyUIm+zDdXjQ1BcRzIG5S3VWmJsZDN8lyolBPpOi04QwLuv
	Ni/0etxpZ5ANqHXHD0c80fBRZwvhmW1kJt3NoN1HjFFc+pDcEJQ8lKeRQuMpkXOs=
X-Gm-Gg: AZFdTZeqqZz8YwD0fCzAK4+Q5ozMyhkzGm9msdMmNEmp7TBhb0xLz8Ztj6KmvQoku1i
	BEl5Z+j2bcY/XrUFFwYZha+WZzzXAKmsKg8NXxOtvTNgfLBLn6r/pBSANHZCY9bCJqALV5SSpUW
	DZFZn6DvIPo4IvBGKGELgz7pSTOorHuQeeQHEpgVDMbuW6UVHSo/KUkTIr03OofCyK0KXcRJwqb
	3pEgDRyd4shwQNH1j9V6uoPt7qXFNtH6InryqMDiS5emYolpV3UGkQG9B32nGL3KhSt57WUKX4z
	4/BjtZeH1ocPmlm5Mq6Cjs7IDXqUsQ4wwJpCZTikhH2rg3hjLxH87G/L31CS0SD4PXWbj5OxUaS
	J9Q6BXq7/To0JoJ54TfUfIjiakcPYkl6EQb0MLNu2YqhbRJCH3dQrtAfsuPG5DOz1p4gay6X11b
	iN/DZfkYfNL5PQWdQkTC+QgD9Oj7Z+sFvQmos0/GYnHLt0Zgz6iW8xKCHO1pFbT8HnsGDBhicz
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516818785a.83.1797985105419;
        Tue, 22 Dec 2026 16:18:25 -0800 (PST)
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516813985a.83.1797985104981;
        Tue, 22 Dec 2026 16:18:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:12 +0200
Subject: [PATCH v3 18/19] clk: qcom: mmcc-msm8974: power cycle the Oxili GX
 GDSC at probe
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-18-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GqwDD/KS3JisOJyGf0Y19YuwHEK2IFbdjSXxXpx407g=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MNsL/p8NXQ+83ltNWNEucjt15Unu2YvM9t3cvYbza
 /Mi9i33OhmNWRgYuRhkxRRZfApapsZsSg77sGNqPcwgViaQKQxcnAIwEbkz7P8L+eKYDCX9cvJa
 ZGIeJRjxLVhw7djSUrEeb6uSIw2ODkdWe35pdpUt9rv0VubTuQ/fI0SOr3Q6oj+PbYm0Gpczl4T
 XfykGJ8HXh34ylkvdcZnmyT5XqJ6/ILt/U7Tj8xnnHx6ZUHVUwNXsDXdU1dbFGc3K0RLqz8Iu6f
 Gv7Zr7kKOO3X1/fo6ztGp0SSrPpFkbCuZIHNXcKWm0ef3Jw5FCeaaFmh7ZzzoUa+oeK4XUiFkc2
 PLFpEJ8nu7bDsVj829qajWxbasX1nwuf1f3XFaKXnXVWllH7QMCql8Z9Jhv7VXpZEzTbXgV/u0T
 7zozx1/Jjy/0RF5U3WI02SBViH3T599Widv5UzwaOH4CAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b1352 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=5sZhapnqkJNf6wfi_7gA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: zD0LoGxsrfY4ylUfLQrXzmQVm4Jwf4k0
X-Proofpoint-ORIG-GUID: zD0LoGxsrfY4ylUfLQrXzmQVm4Jwf4k0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX40VM7ClK7y4f
 0LWxdwyGniAWHhcSOaqqb0695RJ83OzIqxx90D4QhXwZ8Ulz6aIh7Xy/9gz1RX8aXbw1XvuI6Kd
 +zD9+UGOju6KQfhQR4tV9J2474eY+MY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2b0WeWK9Bj3t
 slbnUjH6odeSFCwIRgWS9HVWeF7zKMZUpuksX3LskPXcs/2yVSEUWTJ1Ty/x8l2xxz4U5zEVQ8e
 0F7dg+fGvByGLU/qjlX8temKrujGlkCNhw9aRJdr7Ull7AkkbjM3U4vaQV5qtrcG/NminutK2EM
 KNaCbc7sROkHKhTir+RmvnnpNCDb2s/vWTCB60iZBBEGHDMYdzEIaklpIG5sQPL1Tw4JcCsTASb
 2TMtipNU6b1Q2bK/w9J4zzRlutx070ghEzXbR9wdCWulcS1osqVxh7l4iUiG17CVMnuvCED5Ba2
 SYrMdTg/0tttYa1E+hjxdrQC93oZNF0HeTco1+BEQtk+lVTA84jExmPyFVSvcRpX6pvNRzWiXv8
 vL2crOypnnWCBwR+T6DwA6ULVJPkITvmvAW3MtLpIikP2aJA6DVL1aLhehIOMJdwvdUCUTKPu8u
 BRDbuEIWWszqSXw/uxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

On msm8974 the GPU never initialises: the first hw_init already times
out waiting for the ringbuffer to drain ("rptr/wptr = F8/12") and fails
with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
fail the same way.

The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
off. The core does not run from that state; it needs GX to have been
collapsed once. Downstream gets this as a side effect: KGSL drops both
rails at the end of its one-time init, before the first real start.
Upstream used to get it from genpd powering off unused domains at late
init, but since that was deferred to ->sync_state(), genpd keeps GX on,
and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.

Collapse OXILICX and GX at probe, before the GDSCs are registered, so
that the first GPU power-up starts from a power-collapsed GX. Clear the
hardware control and software override bits on the way, as gdsc_init()
does, and leave GX on if OXILICX fails to collapse, as genpd refuses to
add a powered-on subdomain to a powered-off parent. MSM8226 has no GX
GDSC and is left alone.

The firmware also leaves memory and periphery retention forced on in the
GX core clock (0x4028 reads 0x80006ff0), so the memories keep their
contents over this collapse. That does not matter here, the GPU
initialises after it, and gdsc_init() clears the retention bits right
after, as GX is then off.

Fixes: 0e789b491ba0 ("pmdomain: core: Leave powered-on genpds on until sync_state")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..8dc2d5ab7564 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,28 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_OVERRIDE	BIT(2)
+#define GDSC_HW_CONTROL		BIT(1)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static int mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				      struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr,
+			   GDSC_SW_OVERRIDE | GDSC_HW_CONTROL | GDSC_SW_COLLAPSE,
+			   GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+
+	return ret;
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2785,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		if (!mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc))
+			mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}

-- 
2.47.3

