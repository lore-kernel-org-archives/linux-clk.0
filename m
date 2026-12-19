Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680968;
	b=QljTI8MnDY+aGyw6DRyFVY0bI5GjPGuEjWGOpgVZ96Eu6eZS/mduHlh+EZ2xZJVShS+X
	 RnoumgJyZ8QkxKQNPizFQQu+B333nVws6QIho0sTInyI0QUXaf6AylhOjELDQwvLw0o72
	 K2uGkJ9zWhHORzYc0CGUpb6wClkwuTe+wR4IYUiWk4i3ciH6Iv5dz4iIpmsbHuaPunLMN
	 3dKXG2kKmDo2oMDt1oJPkdTKUw8qi11fNlBHxqBh3VWiMIq9+OUFGIK92tm4i7Y9Cc5tq
	 57K5kYK1QPd4YaoJGU7jlarC2O9usGp1/Atf9EQL+qtZ/SdTR/vkkdgrM2W83FJTzAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
	b=g+FJYizUSWW02kVgVIhVdjHAkqsbuFTzJ8HZdNOrN5mQeRlLDzm8z4Km2M4DzxA1HFwB
	 LI5k4ro5aslJhQeClTIJuEIoCjZ9ePAHET27mdcqSbXCHR7nZrBeTr2DzRfM2Hpl3/FsO
	 fcHMOTlBIHQjP+NdGXGZwUieJdnQvL9SfqVQG4TJx/u6H/DfZW7S4zRjlAl3dja/elVcJ
	 hcdWcB7LV9kX3BjilKRI9rrZPd0WhpepnpUWDhEL0n7ZfpteBjGSWMoMbFSRU2Of7jRP+
	 2wguiy0vGqIHlOlpejcsaZnTdk86CW//byNxvMdONpmp2nUXQyS/W89Ui3B6Cc9HqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNVL0J5P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E5B606A333
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E5B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNVL0J5P
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uBjI772527
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=; b=F9SUpRfxwsbQKdVd
	zANyrQMnWjzi312+3HMPIG27xIjZYcK36NTs/5cSB8LatcT+VeFi2RGI/GOPnTgc
	8Ao7uuZtrh266iDUgR3NhffW/hSde1HbV2j4G7y1iAyHJGvGwYTEGofSkD4+NMQb
	qlBz2FtXTioAD8clpFdnNdomaVu+4jrwKC9Ocl/363fUJxw8TYA8xjJGaqvon/y1
	WD2NAVdu3bWSqBAsOz0n8aBktP++QTUDrqFscstNqHNP7U7qE2Xy4ybQnIzSGc3m
	CJKHz+np9aXxRCObJ9ZZxHRISvQMWtUX3eyxMJiFScYEMsLuogGAutPrQG8Kuahv
	mg9wVA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6ss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b03c45677so571212285a.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680967; x=1798285767; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=BNVL0J5PazQIzCPY3bbyh5Q8q3aiRviXWVmsCvXGp0MEiiOkkdSjl1vKcnOIGsrGDU
         vcoc6hnOZeyK1k/EiKdd04g+zs1kT/99CSwaLlVGuc+5rq5lyT3gCZBJARJu9j1j3teR
         DmBJxcxJdhv9HDhH1JZXA8ajBG7o/YSmbmswdTy/ch+v/QQggfgEOfTtZLUKIbzL0w2L
         9+8bmQSQ4WBK8aITW19Rf0ez53mFZXqcM+seOrpzV+N5exfEEOxMpk1xr1VZfL6D+FXH
         o1DpiwfULz5nSESB+pwE6q5a3Nby1Nxx/KYYw+u5Gfcb1HUB2FY54tiNwKEMc0XXRcDc
         h8mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680967; x=1798285767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=2YoicN2eXNIsMKsFqEuJN/JoOjpFBKZWtwu2CHr/FOPlf2Es2IInu0HwIyJsgB3aN6
         FyDVg0EAf6f4qEVMEI89bVSWs5rCrOnQmeL1yV2IMWg1rUSnfjobuYpGGdQIVu60sHv5
         mlX8o0/iGrcKea9GHEQsdijQ2xwrZgJxLAXzgnFGENk2KaKc0dh5PW/Nd6nh68JHPZDj
         p++I0t0kQLFEb4Jsnt+NIugid5rt4ec5WUjoJ1TeFmb1FVySFqCeeyYG0X8KGWIdEywd
         XBkkPDCV84wAcLMC1Dted/knEEezaVp8AYx5JpLdZG9C04RdSbdzOOll7uaRvu/Xz5tB
         I1Zg==
X-Forwarded-Encrypted: i=1; AL+hErF1OdRLmY6OVCYu+WvFFoAEGz0NUypARz8ps/dWQZosDAlyFlEhAEFtmy4jxpDeV/m3x6e+tMj+su8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfrj6iueSyO/pR3vqFkPYgzAkD6FZk2GIv6XzQCKgqltfMQEwh
	C1YujspZ59uXuFLBcyq4u96kRTLz208KRh8kPkD26mqZJ7zmHq2fEIKgyRfmE39e3wVGkmZMAQF
	55RLQMIB2z6t5T8L4/14RtwwCy1AZcBmin+1f8GBkgCR9UUIDi1jxqtsEDCFHyAs=
X-Gm-Gg: AZFdTZe/ugHkYREUa+OAjBIOWt8V2mItx3QHFC5gwbew7ud7WbuaOiD/VDd0Z/b85gx
	v6ZuYSbRY6WsKH228WhMTbEv537SMoBeml1LKAsjTSt5pLToU4RSjJZn5WgHyTxSQsz8lMXQgM4
	9rEdREY4qM1lrU+IPBzxUm+FEToeyeaqLOhC6rjeKaFLC+2xHWfxp37Rw4GpUfBgWfoSfhQxy8y
	UhqJ9K076cw7gZU4iJ2bMJXdMCiRblnjhk9nh8F3Rs1vNICDhZhOqnuFRZH2q4JzJGUySMOFiHx
	Cxz1IIdHkkdcdCxyZ8u0rkzdxm+kc23Bqa2xDLHbTCBuDGja/HtSFyG64wRwP5wu9LtOjteZULJ
	fbWLdt94B6OEQzZ9QWdwecYnHZZlpJAPedG0HWvxbZj7byb+C8VCxxproS7xe3dNem76HH3/n1Q
	wzCMmg5dFgOhBGxB9gTSm+EIHTkHkaIlIqt4CbUpAh3kScJiGLEPgmTmyGFOzrRWm74AH2b0Sh
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247145985a.3.1797680966763;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247143685a.3.1797680966408;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:56 +0200
Subject: [PATCH v2 09/18] iommu/qcom: allow disabling the access flag check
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-9-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bHohydVGqKJ03ku8hHiI9hkF7Ylv2nqH6FPTpvcriTI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8rP7rX0ylpxUsyZTfduFqNW63ubxu7Vm4pG
 FcXdIKM6a2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKwAKCRCLPIo+Aiko
 1W9jB/9QIMFe/6JzkKFAlfQRNNyBIHIxApAMOMi91T57ch6rxyBxDq4dS7xrEDRbnmhgOivrEUj
 s1k3lNGimeoRRHmDiqzxfX9Hq29u2XLKSDUk53Va98m8IkCzznkQyjEGykVtAwIQAXkCrBaJVfu
 SwqjAs4U5J8Oo381jA6ao/4XO7b14Kf3VhQaDCtD6ckUO1SQ8/rgb9iC21lztkcBo0yXD6s+Bcc
 IFACLKcvMQBYV9hfqRx9zN3e+uV/dBRv6FGVe7MGKWoitmuhvD1amDNLXnNr8q2pfqFypPPnGo4
 cOcvWlu8phz3lAXGyOWIwuf2oravc2hUyKhOSUMmBpQkBQCl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: KgCTewB6b0hIwvqKUMnZbZamWFG0Lzpy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX8mpwmRkyVI6m
 t+kkc4Qt3GFztrsBaw5LhPOtn96U0+vvRNuRJ8w/ysETkfdCwJb/0rww3HG8s8k88tkqm+jPi44
 mvp+XfPf6XZSJfMnQh1HdS47JCFUoc5mLLSAAKNigErDu2tYDDDCIGxzOgaVTw/WjgrmHfj+f09
 aKX80vCojlzpvhfMrBbffKRn75GjEZQdXwue5C1ZcsOCrMQKzwyhHvzboT2+XbEr3QGwNkuJrVY
 T+L8vymtChh5GaTY8BmMc9mak0jC8+qjGeoHfIf+zMVW8YdLLe1FgF0bdeV1PQ9NfBo7SkDsd8I
 d1J4oKfTBaoEBYLh8kQP0KRjEoFF88gi2HteTmvA4fvs3I3K+DO8ySMCbLtqhJJnL6DNWRQgSSs
 qehVZgXIG1GvI+EamCHMk/JZlCb9EiPc/qiTHw+102n+Xfcc4pOZYbXXyrXZyOXD49W042oUWUs
 j5e6QUZbrc9NRXV1nGA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f47 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=N8QGO60PzOrCKgfNF1IA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: KgCTewB6b0hIwvqKUMnZbZamWFG0Lzpy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX4BJ/RTcj+O2X
 EdZHjZeNCDpmztiuV/yq9rY6vCcR7BoraqbpSfJTNhes8hF2IfV7ozUX9c/p36XTBRNQxv/xj29
 7aFLSckVPLco/PvtK7q7mVm5ayM97MA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. With
the short-descriptor format the check can be turned off: clearing
SCTLR.AFE makes AP[0] a permission bit and removes the access flag.
With AFE set, both the display and the GPU instances fault on their
first fetch (FSR 0x4) on the APQ8074 DragonBoard.

Add a per-instance no_afe flag that keeps SCTLR.AFE clear, as the
downstream driver always does. Permission checks still work: with AFE
clear the full access permission model applies, and a write to a
read-only mapping still raises a permission fault.

No instance sets the flag yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 799a2c712d9d..38a4f493d290 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -47,6 +47,8 @@ struct qcom_iommu_ctx;
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
+	/* the walker faults on the AF bit despite it being set */
+	bool				 no_afe;
 };
 
 struct qcom_iommu_dev {
@@ -354,6 +356,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
+			reg &= ~ARM_SMMU_SCTLR_AFE;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

