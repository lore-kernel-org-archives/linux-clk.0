Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680972;
	b=HWw5L/V4Y/HSUSr1WEU7zL5B5f2aHOinUuTe/pZaQJrgDvw68fI01RC0t5Zh8tvSoPz+
	 JFiWD+9KDYK1rnZVq0f6YmvpAdPK6uZfkqdXoEQ0vykLQ7hxqkg+jMAtDVv8NSwxFQ0Eo
	 xLzMeXZ+ksDgoJyg8nmYVorcaC67ZBbCXi6dLMFExpS5dz61aJueCGiloC7wFRVO1THO7
	 rMRiUQ3K6jIJJAJR3gGmS/4mRr5ApjzvhAb1ZwbSK4MpvNgSpwGgEM0Wx/aYRMG5XuH4C
	 9JoQjhrLlfCo+GKKcGbknhdTJoaoJsfTtFBmHtgIVZrylL7iya60h5eJFrQ3irEIGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=;
	b=uZllsGY7Yn+S0z0Su87qYPmfJjlZoKCc23LwVTgGzgQizol6rWQx+6Bhi08Qqrr+pk1D
	 /EbR9PViI8BiPunIvHU3bMKucYvjSt0ci64yL622TpPtCTbnqplnKQq0ktvO2q1V5xH3K
	 6N+9PkywHGkrkZqx2PaS4YDYCndNxluZKHJf2yPVdn1CbY58+Ov4JlGhqTC8wQJDEHppX
	 iNXi4nYEvntFed643lh+7bT3O4jJq53PFey/uu5/RBSj8UM49oGloEwWnl3M1S7F5MqCr
	 eU1WBYnpnnr8tGI5EIKosCgRT2yoXH5TkUPuaKcy3bvRY1+dvwScHRvy40iemAx2XVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jicOvzhK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QruOai8C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C156B606A33E
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C156B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jicOvzhK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QruOai8C
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uKgK774455
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=; b=jicOvzhK0gpkxFFG
	vv83OGHhQbHQgIHGuKHHuEm6CEwM3+FJ8Y49+/mjjMPD+XrK6cCjDq9zK32++5nW
	3ZtVoenjfqnSVuHF1AOWbW0YbU2+XXsjogGp67WsUQf5P8FKUDbPxyD4Mm5rfBuv
	iS7InFGhcTTIncrRRoyjAYHjWzk9nzck8c67NmRVulYmS1IUoycSaHaeMH+RSiyz
	XK28ialkACGkWLJ8nuBZfP7uidswNkNcwF1NqQJaSsvm3W4u8B1IWTW/2+08R40R
	eF6RWTb2OhCyC/l0UMutl2DtxNDl08b6B+TyFiRV7qwf8MhMSGPlEtoZMnPIkdfC
	7PLbzg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6t0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so634682685a.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680970; x=1798285770; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=;
        b=QruOai8ChTTuWd0n+jvI9398L0DK4PNI1o8o1uYBhtnnOdAm54vYXS1z6VuCjF6c9g
         AAN450B2PzbGbhAsFiFJe5tWB/NQGXJHS2mt3vDmNCjybCMJnA19qANHa9kQ9QXuoAyO
         1h5ZaguRsBDzQ8LRz7ZhwQQJ6k6OWPy4yxx7fIUaBJslxvXXrwdq2WfeeQwq6hztcNOJ
         6VxJ4dpMXl1V9oEHvDB+WDTFs3jg+mRrSfUx4nw9RU5oghtR3XQ42FmADTSZ5yFo6RXO
         ZQkPEo0WUWlGxTVMkxi+lReSmhAyBH9aMB2/DTghv2ruG0gJJj3TeFu286qZ61L42vfR
         y5XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680970; x=1798285770;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=;
        b=Zp/M7nVdF1Z9EIZXlpyGfZdSgmMNDIkp366ROXMlEJ03XCLDMqa/MqQw6GQGnP1211
         XzQY0SiXJUuRe7UcD28h0mBcgCdnywaBWaMFdSu5957I6trkgDDHRIcCmASORjYZCF0/
         wnrhGAHDw30G78/ORr2AH7PP4ECvhefoudBinov0W/vvV+N1lzqeb++mm0KkLWyBNAoU
         YiByiM6395Bqcpku+ZZ+Wdazl+iacRUyPJ6P/E8v7grvx0UtAsQREx7XcVBP1Sh9oP4w
         b41REP4LU+J4eTnmsYPp/vnjx1w9E/cwyBy9eTDFgk3dl+Lmm7wwjHLHbkk67q8lXtZ7
         NZBw==
X-Forwarded-Encrypted: i=1; AL+hErF3vgPpHpPvc+54yrULb7zonoO76wnTmnLsp+I5MxaTwn5Kc9V8HQDyOy5V2664GHwJcpWTYmZkHQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpxQXL14m+aJX5JALUbyteh4R0r58znxgV1FP2ORqntP5O2zw/
	sE6hRz9sJQQfnkEBWH1AWvbB8GUsVjEEiPB3tPepAaWB9k8rDrLb+wZvEB17x0O/eXw49CyD6/m
	S4ChRsJZwNbIXkGUFckBr3FT6xhzATV2vAfxteUZnYQJ6CLyyivH3f+P7Yg5KCak=
X-Gm-Gg: AZFdTZdq1dMfWRPrKbpCDoKXuaujkZMEQ+m4RXg98CwXFtCO74cdzfYbzOgGEX6cNFj
	gvCGb+qZ6WCFS8SYgtZKVbvSkFbeK0N8K0o0BNLbCsLdn6JqFwg5HIlLtYHW6jynuf0Po/mIych
	nfS8eeWGs3G3kKIw51FrPKJHDQ6BYC/7B6KBZ8KZeDfHih+t1TkX+6BQW4u5WqeVajoISGpZzS7
	/fwZXQEd2ENKIf9TqKOr9vkPSFlEBe20ixo0uEbPLEOjelj8baC3VUuy+x17gDWGcDnoReP6RDn
	VIcAXQlcS/+NmkPIYN7NyP/Qy2QiFewHk4BJuFJeaFGlaRMD3csIFqBtUhxQdHn4cpdQ8rlmNzF
	DeHRsoHM1NiUwH1XoN+C6Kwz2uvV4XnaIC9K6d76c1Wgnlx1nnrKys2FkrWFn7dKxmm9rQJ3W7U
	hTs5yRQeDpEHiYdOJOSnglW/EkD1fWpRzMpys6UjIxj2cOBWYqT9Gzp272hFlIbds6J69DpFI8
X-Received: by 2002:a05:620a:408e:b0:94a:60b0:c36c with SMTP id af79cd13be357-951ded580c2mr250671385a.77.1797680969881;
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
X-Received: by 2002:a05:620a:408e:b0:94a:60b0:c36c with SMTP id af79cd13be357-951ded580c2mr250666285a.77.1797680969356;
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:57 +0200
Subject: [PATCH v2 10/18] iommu/qcom: handle the SMMU global register space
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-10-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4044;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=91Se8dVJx4rt8aAMs7OpVDBJHmBY8lh4kHkfijC/hyo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8sHLjkfsSuaKhJVz6wAfrtKZvG4V5YdnW+E
 wqnZpnbEgqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLAAKCRCLPIo+Aiko
 1b9dB/0Yh2jxCXZq9Nu2sPsWJVEtLsysNGwvH8d2U9sOP0iEhgcbo+HoLr0B4I//R89LF+J44B+
 v4maDwOERUs3kl3OphTBkV9yYGUH+VAhgdAt7e0Cgxh9n2loGIS97BLzvoH64xlQQrjDxh73bYw
 /ZPpTzMlVmzD8N5oFLYVzE9ClggOhfk30QgWhp7VzeJukvnvK07sTzH8MLIR7gx5jiUSzoUIgN4
 iMt3+ijqnOgJcx04jRC/aYo4fRsxqnOloD/OQ2jv+tLcLKsrVIMWObLDNNDe5mVgvJLwv84/yMj
 G6hD0KLOXYm/QGhDInqpIXEweOuy1LnbzUqmC3ViZAsKJvr5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: FfijHCZ3hBgBkclniqBJEWaX5J8u3Iof
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzt5MZhcvRFDw
 AyVLGqeP9XNL09F8DZ/Jkl/L92ThW0vxuJKwmFPpKvVHFc0CdoxdQtmG6Iyll6YkAW+MuHz5BhL
 7Nnp7M4hzkzzXjl4P+/XmuNtKW4Wli6OCpl679+CUfmfgKMYmgrug8Diu1JCeCtfOICD13ln47g
 kheLEwbKAZPnbC+XbDLxIHDES+fDXh9ePMixa2hLeqX3x3VzyddxYRxn+xP6JVaKKBZpEfG+Ls0
 Dk51RRi3ehaf16FSmFQPGfV09etjR1qczpKFg63p///kSeNh/0net5Ze1T8dSirQRp6oP3vjKSg
 rycn198VQYnHpXTS10LwmgywJlWLXxeunwUHc7vjaOUioo8eoUvFxX3RtQFDzxF8GW/I3noS3eA
 scIbr2uOLAF1NzxWTr86uxyAj9NqLkqDDOdysgmPakEJ/LGihheVeYJj/HTAaED0TBiYDft7bgF
 2Rf2i1d/T0FHW0w/2CA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f4b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=sZGz_C5cgmtgAgCna-IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: FfijHCZ3hBgBkclniqBJEWaX5J8u3Iof
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5N9mqlW+2qU+
 7mJ1/YR6Ob9Budq0HIKARTNLPfqI75nboUIg1XUfGJ95TOkEU03z24dIh5py4zV//JI1iLFPSGm
 EikZOMp2tQwDwL7BcijpVE3mY/aSw9E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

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
bus. Skipping the clear is safe and preferable to powering the domain
up for it. Safe, because a collapsed context bank has no active logic:
it can neither latch a fault nor assert its interrupt, so the window
the probe-time clear protects against on msm8916 does not exist while
the domain is off, and the first runtime resume fully reprograms the
context bank - including the FSR - before translation is enabled, so
any fault state the bootloader left behind is wiped before it could
matter. Preferable, because taking a runtime PM reference just for the
clear would be a power cycle with no lasting effect (the cleared state
is lost again when the domain collapses after the put), and the
get/put pair is actively harmful for the MDP instance: at IOMMU probe
time the display is still scanning out from bootloader-configured
state with no kernel driver holding the MDSS GDSC, so the final put
would power the scanout domain off mid-boot. The same treatment
already exists for the TZ-secured contexts, which skip the clear for
banks the OS cannot reach.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 38a4f493d290..61e2695c96a1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -58,6 +58,7 @@ struct qcom_iommu_dev {
 	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
+	void __iomem		*global_base;
 	u32			 sec_id;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
@@ -793,9 +794,10 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 		ctx->secured_ctx = true;
 
 	/* clear IRQs before registering fault handler, just in case the
-	 * boot-loader left us a surprise:
+	 * boot-loader left us a surprise.  Instances with a power domain
+	 * may not be accessible yet; they are reset at first resume.
 	 */
-	if (!ctx->secured_ctx) {
+	if (!ctx->secured_ctx && !qcom_iommu->cfg) {
 		ret = pm_runtime_resume_and_get(dev->parent);
 		if (ret)
 			return ret;
@@ -888,9 +890,18 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 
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

