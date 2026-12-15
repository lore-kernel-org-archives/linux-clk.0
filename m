Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341609;
	b=KKCx+wUTCBk8RM+AbB5n1j7BHOTNsF4qVhvZ+AOYe5Y6R6XWkzCn3OGJe14Osdvx8lts
	 6nDA5fM82Pa/qeSe+ROzBaJGKbPxgFPxX5CLAQGZprxAn6ZqxHdnwDnVtTPS6y9az0HKr
	 QZsQZi6YILoGsTP/zGEvVbXfy5nuc0MtUOAIt2mU5bkObDaoNa5SGRqchhZA/isgQzu62
	 wI4kQC4hEca3WPVEYOlZhlZpdrUKe6AKXfAo6+sZqT8aomOqKgDpN7QD7PSz9ZHtLFOwq
	 tf3NQCCKgOw+xrcub1O8OaWL6CH7ydSs5kgFP5U/ha5cf066jzw/PmGhdwYzZxtEPRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341609;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=;
	b=ryyvr9QlgezXlNzohdaDNBHWck4UwcoEt/lyBGe2QPE/CJ/mqxvr3UCshHRjHcNC0kX0
	 TkgvGH1OdqjAHYk6ClQ1e0lkNLMgc08JidqNqVE2Qhe1D/zYAMKorcilg8uVyqGgXv3ZH
	 SbOfoRTDlEo2U0RApUD7RTyPN6o8V0KP3aHFmXObzigaWxnvEKy1kGyFLPF9bf3rQ2kZ/
	 Um+/rWbfQR/uZau16h21jthVKP5c4HgKUUWEpOuNEawiUnUZKBQATnuFy2ID9DwUEs4el
	 qMBd2m+IVb3YoddJ4/AwDE+tUqbQmZLKHkKUioxIEw01fsdu236Aq4J18W6sR5OxR0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS0vvR3u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M45/aUns";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F59606A326
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F59606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS0vvR3u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M45/aUns
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZfY867014
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=; b=LS0vvR3uC/PBGm5Q
	tGLSylJnWuCzeIXXFGNWz1EycDNoUyzOEPLqvoV8IUHb/DkAzQPUV3fwxxS5j4Pq
	P5CX8avLnoysdwigUzXrpfINiqyxwvWlqJ7d33cUUkBB7JODcYIvxQYolnXaRq3p
	vKtjfDs1wtXWtJfu9mOvDMhnU5QVMpPIAlbWJzjXtI1mVmxgVBIlXzkjLz/X4L6v
	hQ5PSXuqDix9I4ec8yHpNpZ5ruGWxKwl0dKotBrlMBL5cyqCvdVfyG6rYQ2U1gz9
	Gan4oKP2abocSwlz2fYME37Lym6K7bIZ0LgQPzGRozA4E7fyFf5+/LyBRh3kxdzY
	94C1FA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a2n8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:28 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso1005938b3a.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341608; x=1797946408; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=;
        b=M45/aUnsuSdkFbbP+BDWpVq9/6GPwPV1leM98bP1Dn8IINoDiMr05YCPE6XzzoSV06
         1Zmy/ojaB8MjBs3sDUZnU+nrCHMhOc7sVb4ZYtdFq3lw86qu0UwOOHDlDUSqPuwNfqIw
         3hj4dGaavvsVIqu47Z01U600cJEe9pw5G09k1IPQsubiZrCA2H3X27bzIeZEOlTuln42
         ISDexCPGPXj5ZmO5eXTCX+RxTFOtqb4AyYb3pQ6+eePfuJP6gkN4l+265MkPuWcVeNLx
         9kmw1hMbyE6PLJv4pcqH9foD4y4WV5vXH08Uyqh+vM9jpFYXMX921whmViM3l+DWiTQ8
         uyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341608; x=1797946408;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=;
        b=QTRcQ59MKvtqwCPvHZ+jtpSF/lWh0Jb8aXHKPqgZZichL2PgR6rJeA76asUAaO75kC
         O/gssN4ShckDhDrlS36ZggRsli8IVOMTPouG9CvcKJaOrBMIPbXk7jMO77ab/Hn4GDUW
         OH60BAKCTe/+GVrDenndNAhVyIf5e7TH9mwnGxWP3rGQrDVvDxGJO/5Guw2tZuVEEDr5
         tRGpACo1BzrNv/YV6KBHz4ymfxgdIp9yEg5m3O2RLUl76vrkWin1LTBK/AW45L4/iQPu
         Sq2tv/edqvPD8Ih7hYsG+GRaH5NA3NMRVvi2fEFBtqcitvWqNQAlq5gM07oU8N4z1sU1
         ufIQ==
X-Forwarded-Encrypted: i=1; AL+hErHIel6dxWf3gp9MySxR5TQBIb41QHsOMnZAoIj3bgRzPLL24yHo7SGS5zn6RsB3LJuTkTfYl/ZG4IA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0k6xLxAHxZ3+JyZnNrl5qvaYUin9SLm+rBv3nsqPGBQHd1Ssp
	1xScHrLHLXt2jnZrhJ8zq9n6S9H1wVv0J2ApvD6bSYDIkJN84ygPNk9EOyxobtKgTUNKvgY+ieH
	fQvef3pJdteWniOTnFqY8Ouei9fc80h0/fNxwuQG6tB2MQcLWI2ixTfO0Lbe7Jyk=
X-Gm-Gg: AZFdTZfHzR+7UJ107wmDaPzsUxViJzlYjKvBI+9A2tGVMjWYTGMb7ibMLexSkPfMyQA
	4Z1HTgVwIGRA6o6kG+NH8Jk02tizFOAeQ+BjkPuj8APeGzis7ql0b337Fj7iC4N2u05pfw1ituu
	nviqlJIV0qugsW09DmMJNq2K5eDqp2yJiXV4GipnRSFx1BY879xCrNR0CU2TAdy5ed/daSO7ku1
	BZq5fZoX7Wf3KCHXGNe/PwM96d45O2gfeu3P0fFJKN3eZJV26WqoOhmWCuyzjfs8tW5wRswtAEz
	a5ZVyqTRVSPiNZZYQ9jgEvPJss/vp11l5QhQEgDQRhpfASa4ONJtVS2DinJw7wm1NGjFmc+q99Y
	gfY3qmsaqg//Eblg+Ia+HhIaFTkHS7I9Q69n9NakU5lR8XhCEVj7kO8ZOj3RsJwIEOgOKZm5yuw
	==
X-Received: by 2002:a17:90b:164c:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b9319ae953mr1719912a91.30.1797341607453;
        Tue, 15 Dec 2026 05:33:27 -0800 (PST)
X-Received: by 2002:a17:90b:164c:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b9319ae953mr1719865a91.30.1797341606711;
        Tue, 15 Dec 2026 05:33:26 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:26 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:31 +0530
Subject: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to
 "mxg"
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
Message-Id: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3418;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=owM0hUb+/1OcLLIV306IFnbCF0Wv1kn75Co6spLl4Bc=;
 b=W3d+jATvFdeWaZDRGyv17J6dzTgcY6H11s5yskUYw9kk5goqRky4pkb8CLOv/RvE2Is+JB8+9
 qbovMHqNIY/D4znMrKVVfW8x7iHiAtDP5eyvjbrurDYUD10DfxQTYNY
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4GGVWu2N5lo8
 H7wzkWfUzKi5EXYH5gW1QMNsThOupP0tcS/yLJuQRACMDRlQn3hE2C6OE4M3/DMLmk2H0FNS+Fu
 GihY7dKCW7KSUVnNycmn4byHHGLi3YFPnPrUt12Dqa0ihVKT/uqqgZFzdYcTf8QEofLRct8S1nQ
 djxxwGgaqrVp8d6n9TuWcMXxL5Llk4/0TyrJytgnq33KiAI84xASMVFx+SaUh1CqgdYNvZxM/qL
 WK7LAWJ/OdQnFndW7kSfOClO+TgwqWY8JWhAkD2vivf5tEMLQIA9bnBOwIwhWJPhLIjwq+mnj6c
 I3QGZXOeRKgXVcP/CAnl/Z38czFfPn3O+da+Q9PTi6WI9tTmiPObc2VdFJa3wiI+R7+jjlLL+ur
 xVSDg/jFlvteNxEI7GeCnxhuKXsKTcGESqd2QFgyD6Jz9f1+U97uM+tTSoYNgTh9qcy85LE7WFM
 YdnKsbXhwM7VTA0xbqg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2141a8 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=76fbDDBo68xkG8AuBfwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/4gcgXVwu/rq
 QfYK8A5Y0ZqD9yP52C+4cW14C+4ZgPFDDVISLXNjZ+1gG9QCm8OxE3j9xfZOYcZQLdVuSQ5Ut4x
 D/YN0It7cJ0s+t6+1tyG3a6ogziEf5s=
X-Proofpoint-ORIG-GUID: 33U-HijuRJ0aJUznxaLERTHnpSdioxxT
X-Proofpoint-GUID: 33U-HijuRJ0aJUznxaLERTHnpSdioxxT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
to "mxg". Follow the same on the driver side and also update related
variables to match it.

While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.
Otherwise, device_link_add() creates a managed link and the
device_link_del() in the clean up path of a6xx_gmu_pdev_bind() triggers
an "Unable to drop a managed device link reference" warning.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 31 ++++++++++++++++---------------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h |  2 +-
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index f620b7d06578..dd73d0d0f42c 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2198,8 +2198,8 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 		dev_pm_domain_detach(gmu->gxpd, false);
 	}
 
-	if (!IS_ERR_OR_NULL(gmu->gmu_mxpd))
-		dev_pm_domain_detach(gmu->gmu_mxpd, false);
+	if (!IS_ERR_OR_NULL(gmu->mxg_pd))
+		dev_pm_domain_detach(gmu->mxg_pd, false);
 
 	if (!IS_ERR_OR_NULL(gmu->qmp))
 		qmp_put(gmu->qmp);
@@ -2334,7 +2334,7 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
 	struct msm_gpu *gpu = &adreno_gpu->base;
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
-	struct device_link *gmu_mx_link = NULL;
+	struct device_link *mxg_link = NULL;
 	struct device_link *cx_link;
 	resource_size_t start;
 	struct resource *res;
@@ -2483,17 +2483,18 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	}
 
 	/* Optionally attach the GMU MX power domain */
-	gmu->gmu_mxpd = dev_pm_domain_attach_by_name(gmu->dev, "gmu_mx");
-	if (IS_ERR(gmu->gmu_mxpd)) {
-		ret = PTR_ERR(gmu->gmu_mxpd);
+	gmu->mxg_pd = dev_pm_domain_attach_by_name(gmu->dev, "mxg");
+	if (IS_ERR(gmu->mxg_pd)) {
+		ret = PTR_ERR(gmu->mxg_pd);
 		goto detach_cxpd_link;
 	}
 
-	if (gmu->gmu_mxpd) {
-		gmu_mx_link = device_link_add(gmu->dev, gmu->gmu_mxpd, DL_FLAG_PM_RUNTIME);
-		if (!gmu_mx_link) {
+	if (gmu->mxg_pd) {
+		mxg_link = device_link_add(gmu->dev, gmu->mxg_pd,
+					   DL_FLAG_PM_RUNTIME | DL_FLAG_STATELESS);
+		if (!mxg_link) {
 			ret = -ENODEV;
-			goto detach_gmu_mxpd;
+			goto detach_mxg_pd;
 		}
 	}
 
@@ -2539,12 +2540,12 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	if (!IS_ERR_OR_NULL(gmu->qmp))
 		qmp_put(gmu->qmp);
 
-	if (!IS_ERR_OR_NULL(gmu_mx_link))
-		device_link_del(gmu_mx_link);
+	if (!IS_ERR_OR_NULL(mxg_link))
+		device_link_del(mxg_link);
 
-detach_gmu_mxpd:
-	if (gmu->gmu_mxpd)
-		dev_pm_domain_detach(gmu->gmu_mxpd, false);
+detach_mxg_pd:
+	if (gmu->mxg_pd)
+		dev_pm_domain_detach(gmu->mxg_pd, false);
 
 detach_cxpd_link:
 	device_link_del(cx_link);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
index b9e966e602e2..fc66d8fe37bd 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -77,7 +77,7 @@ struct a6xx_gmu {
 
 	struct device *gxpd;
 	struct device *cxpd;
-	struct device *gmu_mxpd;
+	struct device *mxg_pd;
 
 	int idle_level;
 

-- 
2.55.0

