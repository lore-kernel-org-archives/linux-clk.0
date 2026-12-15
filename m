Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341600;
	b=KD2NoiLpvsHPWwOATw8e4fpgAuinzAt4uIRCbRyyJAMEjJH4Q3IiuDnnbF9y0N7Y9eEd
	 YytnmU1cEQxv5W95pSLLHWUCBWHNl+eQnmKgDVwpAoeHnYCf2IaTsz2bLyR//CE72A2TS
	 B7/jkFbMCr6O0JLiu6BjVpwMeKLZ8ImA3KwwOtw5DHbh55CBYD5oG5Q6LQ0yOBIV5qqLX
	 fULmtBJHojYOaTjmb81H/5sR+E6jhpzZWqPw40NYu8CVGJM7CHquFHI2+CNEvbrTFyO3g
	 2R3qcXiarv12G2+mbE+s40fp9rGtTaWM6hMPniP7xDZ0dz1FSnV/0nfQEuWzyvhQZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
	b=rOJZES6WphBAfzvmDqbMlneNOacMdSXeOcM18jJuXR8H8VGSTCR8ulkhmIYwr737SAD4
	 ubaQ53Wsegbeqml/rIfVqulikSS7a6/gCG/WpWqxPYw02YlpKBU/mNVaTspv5TFON+DXy
	 g9U2CjgoNafZd0RaN2BKUnhW+uT6PIEfru9MOy12HWkQUDGnJbidGxdNUUpuPqbwCzjLE
	 f++k+QuXL6olsPH4EiHjvcSsBRIez8NnCSc4JMTKPS5jAre8Z2u29T5y4dLmH5ytpIaAR
	 oQ5XN3Q/RVFm8+gh9UWq7zzKfIY1Z+BfXjcNma/N/lKfpWkZIDUN1vBhtA5oorgCOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lr8Y39MT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhC1164X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55701606A698
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55701606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lr8Y39MT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhC1164X
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2dnG2052271
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=; b=Lr8Y39MTLZ9Mdbzr
	c2TFy9zrX8SCDNvnFEYcUqWH2y54o3+4CYyNx26s7/pWtmNHpxpLAer53/CLMKmt
	7JFtL5NwZv6Oblp+rDJRAlqzImwQZITuu7H9qh7ovN64qocb0dv3PCIwqm+ztEgy
	VcRyR4XAtMPsbn0bitXjLkQHK8TIwQ6cCkx+zUQkZZQMFT+SXvLgmr5eLmGt8jq7
	ZizGKZHJK05aCRPZ5im20qzrWgSxNmRJCa8XOAKpKvKXR4Vejraql4LlbhtPK0DV
	tYfcz9o+JTGMSfPq9eYMscAcULiUmBcfLRG6Y6TLjwjmAwI4C7UU05G88BFQ1HZ1
	ySCwSA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtys0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:19 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so718291b3a.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341598; x=1797946398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
        b=QhC1164Xt/0eACLeVrFC6opw7W5KvwKl2iv6o0gb6jV37sxUo80n2QqCwbIDBLbuks
         b0NDU+/jMkrEuCLgrXV4hUtjQfyYMtE0MN5YrshVz110DssJMNa6dvu79cJeGWhM5N2+
         nRcej39NZiX8jjbvf+d+WTQ2zcHHsfsD8OxFX/BgJu0UMtRvAnQ1kHf9qvbYMjLfZEx6
         on9gr//e3zuIrG7tgIuFTQ4XtsLA+n3I2mvZIk/twARzxEoEkm7/Cv8vEEy4lbVvP51d
         d+DBMbIWxCJ3sjzW6BWol2kbZxnZO2Bb90eM21vwPDe9sTSGKuE5FPe5oYayLw25Jww8
         WQVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341598; x=1797946398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
        b=bM+KYtpJGXwSx2O6x54mVQUaYkfSNV5f9Jl3z4RkeUB++2Xk7PTHIxXKf6p6UvszR7
         FhlXWt40FiPESJL/Jb0JPNCChHI77EVj3cRqtbq0ymKQ1RlVb+Kk7Lo4TUySQJt/5oPV
         TrITco101koJbwpUrLgd6jLmYEY06WTPBYVVcEKLFD5aWl2NbZsqsWhP1FFnsp1KJKd/
         3tWz15DZWK5EVWEejLQBFWXIULhOljfHQWD/X1k3wV14poet+Cwj+eUOUqqTYAv5HyTD
         ceQgQpFD7vs0u1wAvg6HYnXTeSp6WeeSYPwcmM2DAzYSScYsRsYPvj9r9gpX3q1m1HEM
         CfEw==
X-Forwarded-Encrypted: i=1; AL+hErHT5BjJ1wqc8Ryp4i7CsNUSx3PSDYZxHK1ZNPm4jP/clYUzBxF1CuCYB9kNIkdh0ruwUnEp+OJQ0uU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeVVZZ8AqWSsymJBP8EP3UwP+uMW/ACp6699dad8/S5vz2Ct2F
	eFMV4xsxvSSytYhPnOk2aTNOW4Rc0dfqA2EiNn3Yo/QSfzuIpDov1B72+LZDGaAw+rCZ4NpNuO4
	JYIRHEY7kzCTN85ZgnX2mxE+1xHW+ADJKz5F+TyKNP0+emFAqjpZU9JibZJVBfXE=
X-Gm-Gg: AZFdTZfz4PHYvUmbVJO/v2QCfpHAbM8zPwf88pXipQhb3WJeyIp0eprAaLGTmFOVohT
	2Udq8J+XE91Cix9rTJgo7QbOX89k6laowGAfMT7yuFHPVkgRXEIwDKWyeqlAqQwLUGoiFHs+fnp
	2GENoD6GxiQjZq26/6Re9pdfIyOjx0Trk5URJ9XHXJ3n07GtD5oubKgSMDdd7r74h6wzaffJuc0
	PArdJzZPJn2CGsQQ/Mx2F8VHbWWKkh1NyXURpeGc+cIpdhb0bR/Sax7EHLIGduVL9jodGWlItEs
	J0kuxXU/Y5WpA6jqu1fBgapnrQBOTkpFjUHndag5SUSN5AM5MScWNInREo5qIM2W/4LHigXantj
	ZcJmaVxXeaTiKwenzAACJEuhpaMdg0Y2AxRQVvrwBsUwBUJAhX6tNPWWRQMYrEHA1uhWdKNuWZQ
	==
X-Received: by 2002:a05:6a00:1782:b0:8e2:aea0:116b with SMTP id d2e1a72fcca58-8e9eb780a51mr7917845b3a.58.1797341598131;
        Tue, 15 Dec 2026 05:33:18 -0800 (PST)
X-Received: by 2002:a05:6a00:1782:b0:8e2:aea0:116b with SMTP id d2e1a72fcca58-8e9eb780a51mr7917777b3a.58.1797341597586;
        Tue, 15 Dec 2026 05:33:17 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:17 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:30 +0530
Subject: [PATCH v2 05/17] drm/msm/a6xx: Clarify RPMH dependency vote
 variable names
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
Message-Id: <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2494;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=LVXR6kiK3zKzVeRRo7F32Q6QRFe+rbeU04EUN3Smws4=;
 b=Kf/iSoewHt4EKqywHBFkliWYxe8birXferlLgRVg53f5HKjnS/FZ0ug8wiGJsH+g6wrp/c3uh
 9fZh6PCLIq4D4JPh/hgOyEwIi9MN06CgW2d7ayq/N2/KZVmf8LDt3Wa
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4g9iNSF3auGI
 qe6QZubB4sHn5Vcz2eAFBOZS7VhnktSVEgySoL3k+FTN0uu2qYUzJfPIoMs942PYP8MxSlnIrcd
 P5Z1gqPStRLeACTZtjhYvjv6Idvj06WWtKcfCiHA/+l7vFcwyHhdBS3VYJf1AJlwe+qxKylqJVY
 u8wjgbTnNk0cCJP8wQTPNmwWeEb5Ea6Px2uepbKLGDcYP+m1QrCO7sqJXZKkNj8U4qj20QH50Gp
 Zp04cFL3ADtVrE17rnbNNYNTe/uVfn0U5w/T1quDPzJuYS+ZqsbGuDrfh8cF3Okbzv03r9VWdfK
 qpV36V6Mlf0D1SPRPgEqTHqI0VdfeqWV6JWBHhhD68E23t93M3vi8n+zLLRm+TR2aqgqr41LiJY
 LjaG+2WjI+xTVVQXrQ9Vokb/Qi1/aONX6/hdb62STD/y7u2xIdFQ1Rr3wvIFQwmMrGXKaPGzl3R
 ENdonGg8fZVXxfWwnPg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b21419f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=a0VKUS6qsCGvuuptfEYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: goYloJU4PWDX-KZZGJmQcyFWw7We-w0H
X-Proofpoint-GUID: goYloJU4PWDX-KZZGJmQcyFWw7We-w0H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+5CFP+4J9R63
 nt1CpEsTsV3VY7yK0vnhfa7bGFYaFg2tBz+B6oDLgr2GxX7wWGDwpzUhBiEQ5vCpJwo+SaNd44e
 eOXqHuZus6Ulinbl1Uuj+gW7qwmFGiQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

Use mx_count, mx_index, gx_index and bx_index to make each rail's table
entry count and corner index explicit when building dependency votes.
This makes the complex dependency vote logic easier to follow.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 868026558112..f620b7d06578 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1832,9 +1832,9 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 		unsigned long *freqs, int freqs_count)
 {
 	const u16 *mx, *gx = NULL, *gbx;
-	size_t count, gx_count = 0, gbx_count = 0;
+	size_t mx_count, gx_count = 0, gbx_count = 0;
 
-	mx = a6xx_gmu_rpmh_read_arc("mx.lvl", &count);
+	mx = a6xx_gmu_rpmh_read_arc("mx.lvl", &mx_count);
 	if (IS_ERR(mx))
 		return PTR_ERR(mx);
 
@@ -1863,31 +1863,31 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	/* Construct a vote for rest of the corners */
 	for (int i = 1; i < freqs_count; i++) {
 		unsigned int level = a6xx_gmu_get_arc_level(dev, freqs[i]);
-		int index = a6xx_gmu_rpmh_arc_index(dev, mx, count, level, true);
-		int bx;
+		int mx_index, gx_index, bx_index;
 
-		if (index < 0)
-			return index;
+		mx_index = a6xx_gmu_rpmh_arc_index(dev, mx, mx_count, level, true);
+		if (mx_index < 0)
+			return mx_index;
 
 		/* Construct the vote */
-		votes[i] = (0x3fff << 14) | (index << 8) | (0xff);
+		votes[i] = (0x3fff << 14) | (mx_index << 8) | (0xff);
 
 		if (!gbx)
 			continue;
 
-		index = a6xx_gmu_rpmh_arc_index(dev, gx, gx_count, level, false);
-		if (index < 0)
-			return index;
+		gx_index = a6xx_gmu_rpmh_arc_index(dev, gx, gx_count, level, false);
+		if (gx_index < 0)
+			return gx_index;
 
 		/*
 		 * Find the BX corner that satisfies that Gx level, falling
 		 * back to the highest BX corner if none is high enough.
 		 */
-		bx = a6xx_gmu_rpmh_arc_index(dev, gbx, gbx_count, gx[index], true);
-		if (bx < 0)
-			return bx;
+		bx_index = a6xx_gmu_rpmh_arc_index(dev, gbx, gbx_count, gx[gx_index], true);
+		if (bx_index < 0)
+			return bx_index;
 
-		FIELD_MODIFY(GMU_BX_MASK, &votes[i], bx);
+		FIELD_MODIFY(GMU_BX_MASK, &votes[i], bx_index);
 	}
 
 	return 0;

-- 
2.55.0

