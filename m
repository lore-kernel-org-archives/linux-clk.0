Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341713;
	b=qNdqowPKvfLioG4yvJpkjdTQcATavI3jkulx/narGc9EQmn5U5TXbucV5lR602X5NR0C
	 pwTvpgvd7+QT37qr+ywxm7MwfeM5QfkJ99z6K3cuB4O3vkkvOCsCE8FGkw8EDFzm1b80A
	 SsnCyNu+PNFFsEkluMEc2pes00tnYuP8bcdlkwXKRembPKiS+jImK55f1t9L1fyDic22x
	 mRRQktThNoCwvlNtvyMYApo+4LkpHpiFTtANVGA2aPMdNSkVGmyPoj90tlxJTecw0zDfC
	 bc43jDHPFnKg7fRB6g674dKdn7b+893R3Fe+9TG7LJTXbEeWISxuD32rfFz1sekOw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
	b=x99tSJAfPv5UWVXDE8oPg1sid4WH7nNsTpq4J/QbFP4Cx/l5f168K8kKj/bjxs7+obMY
	 SBRmq2nQB+pRuGBsf6WlfXYHmx5QtHVvNuqx+P+gSyy5zpfP7hpoEMhCOxDkOdqf8KF11
	 Lr0hC9qxmt7pfx76yLoLj+gHVy+xp7Re0IoPRba/KCdBQopuIOizWCau4Wnyrq4MKMXTG
	 YAC/CgVUe8Jjcg5rl0azlzEx73OqH3h+RED3FErrmMACnKkcD9P7kYu/QYP7/lIRWc2nG
	 ge4m1fgX1W+/tTf9WmEoyBmQJ3plP74hbY1rEr/Yvvqg9mL2MnXvj4LTsRvRQPat4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="izD/SSgh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D5C606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D5C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=izD/SSgh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1tZE3493832
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=; b=gVNIUfySpWLJd3Xu
	Daxp3cIsN9kiMzx+XRTf5/bfKqxBXy+0z/bhh0BT0wovIZ/CBw4q6Fcabi8+NT5E
	t17Ylne2ti3cKNiTIWyTIuHBf+sAiTLpA3KR9VGApDrwmF3wzIGu03nXUcbp//8X
	eG4micm9Nl6okO3GgjkTIof+46YmF3yZsIMwxNpRqwZwIi3qiy87NAMHhn27A+tU
	eC+dOtkt0RXvrS18pVt7MWuRbQgD7M5pwXAT3y4rhqFiqt4GtG9O6e91aLKm35TG
	sPX14CNt0ONhMrp9NA+Z99FFvAU/wYAx3lAL9r+knz/cUMepjaCblDrz/f+HyG67
	Tn6q1g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaanbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso620482b3a.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341711; x=1797946511; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
        b=izD/SSghPUcBKzzCkLRuO52UcmSFJfvy7GkaeEJOokAG4dAuOKYcGjJoahpl71i+Ee
         cufrjEloUeM9qjigBCgHwtMaXmMTk7rRAou7hAS62W6aRwfiuhOTvjXkmBhQLtm2yFnA
         n6x17oJPwXG8J1jzvCDt6TAMGpaRZmCyrbownlwUGhjnbH/d1PvgudrytesnZF/QjTWy
         Oc9DeKlzitWVYWaslOkJAyzCWCQhzjc3cwM5WuSPVglfLWCfwJBWC9fsU1sBeOojsFw8
         Ku3LDGuGjKJnLzKOQ7m4sbFbfj7HgbvM1zYgOeX6mScnH5IuKoZCs/oiL6K6nVAjgV32
         lhxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341711; x=1797946511;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
        b=aFRpRndqUtlhFaXMaDGPaHi1J0x6eUaisfrgxgje86mbKM/9vXggNEFqWYJsfI8VON
         qMkHNAz39ZBf10vjSyzPDCAYP4ntwmNUAHk2L/ZlP/dMQzW5IuG3s0/czPdyG9vec04v
         SGgnV7oxVSPpk7P140JjUWXsK+GjQ3RQeK7I1IqnEW1iuqFpWj1wDMnl4Lqql3Z9s8gY
         pZRUfK89+gcryp8fZdrmGNHsnyVpQAqzW16lH5t/9JvKWf6lQRmwxz1pA2svtLv280U2
         s9oEPhRvr/Wq/KnW7x64N8/nv1Wab4R4ByFee9ISbjC2mynQuxD7Rnq2PDB8U3eQyZIF
         bs6g==
X-Forwarded-Encrypted: i=1; AL+hErHLOLyOTgxlst4LvTDt/o1OV6lGWXXfovTualh/5aydA2wsX1gerEvFTPOVHRkuWTguLc2pakBBraw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDvLMdQGkkismUzlFErE/2lqsNV2/iTdkm3gjORx/H7vtVJJAy
	ILQEJ1kH1MoKb5XhKGzGSpUrM/Y9dOOSZJ6g3W1QEIFrEQ+kRTTOBCD5nb0A/WHJil6DfjC/48w
	tQFjF1DQyOFe3CiBJ9HSp6JiwjygomNlVtsBF6uHkAd5q+ZOoGO1l8DNVlUDcf8E=
X-Gm-Gg: AZFdTZfvm9Yf94I2VoQgBMg8q9ixMzRjCtlJVd9W6S2Uvye/5Qn3hhrYOyvOTzRDrYz
	BWnJwuZRYqrpUxv8SgeQvqGkUFMXUepc+7DqMdC0lInHRLZ+N305zBGsN1Ty/rrDyFf54ASPx1p
	3EFrc7BsjYAt22hr6UFxoizZiHwIUechc52y0sXc0lmKo1hRod2Amsd1U/bfJ4tLEYgqaWnmaYV
	Q0POwJ679bfDjV4zjJCsmTgTNJwirSwdnujnaJfswiTNj3UgGrMLFd2R1IeBnotNzvQGTawKtsF
	1Pxaz2iXAhpIuZT+eP6KosRPSRcUQ9jsodAbjTRADWPZ0dr4u9lW7KvuJL9ypa6YE/5a6qFtT92
	7X4+eXtP8zWd64BHn4Lq2s9SRT/+HWPI4ZfE+pRXgYTO/QyfV6gsGlkqbrgAw9RxfTXIQXtvw0w
	==
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8ef4f400175mr1722059b3a.30.1797341711304;
        Tue, 15 Dec 2026 05:35:11 -0800 (PST)
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8ef4f400175mr1722019b3a.30.1797341710829;
        Tue, 15 Dec 2026 05:35:10 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:35:10 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:42 +0530
Subject: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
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
Message-Id: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=755;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=DqoqClNEm1hXXElUAcz3ciRakq0kWX/3CTRWLMvr7c8=;
 b=uIfQ9mTkLpf5Iw2gbOOBdqGk24ZcWlEjm/7fW6LQdf6Mm2M5XoCIYpyaJ39cB3tr6hViSfNUy
 2iMG4+lUOuoBWH+mUsM/LmihnIJFxViqhraj1817Jj0zZgIXG7RXG7R
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+5rd+GmPMsA1
 XwuZhCxDOgGsrpVtpHtX9Ew1Qt65mDnkU3bdBf41Is1xd8n/km9WYGJ5hD9GatuFUfTDAH+lCxO
 lqHp6UjQMP6nbHUR7sK1GXOH68GKGYI=
X-Proofpoint-GUID: adC06K_hBF6q4iiNhi4HbKkN1YjL0NsC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+19awSNg1SMi
 lNjNdNilxtlNzFDLkqr48HJQoGYECGQ8oFak/0rjZmCnyo62ssioURDMlNz5a5SIHC6rEM9UQOP
 1C3TkLSivn8z+yM+swdHDYQQL/rMGp64+rtDvg6ZD67ciA/Pi6+Hfk8RKcPjRLiFwd0ReTqrcEM
 Gcd+FeI55sONpUGb7BxzhhR0Rrsfz+8k6rINQDhFrtODNWYfU7gOqWXb/15/uZdAINUx+7LlDjU
 rygri+gbvWS8Uro3D4raXlyrWfPJsT61GDXf0pgT70vOMohbieGm2ziMwgY7o2lQoRiSE4xyJ5h
 NVvyfb0OrGoRHqJyvwRY5zKhq+qE0EGnjGCOYftCQIfrVZxA9ivI32jeRHs9m3BWSgkZBXCGMsu
 0aLxOBZEJ34RMvi/eQPz8WaHMzdtEw==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b214210 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bOBbJXBpTyr2JeYZIkIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: adC06K_hBF6q4iiNhi4HbKkN1YjL0NsC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Add the secure firmware name property and enable GPU support on
Maili MTP device.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..411873efdb53 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -805,6 +805,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/maili/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

