Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635219;
	b=NUKy+P9cOln0ALBCNdyMHjOw/JP/7o68phN7J2yqpNGaixtZVljEyxhr8DMsMem9IdPP
	 DvapsYMo47c+ItTz+BPdrvKtUs3IkuYhcYmluj77fNLWpSM6w5F4cHG72fr7+HIL1LgqR
	 vJ4MMibHG4ETORMWqLTMvzJiV2kuGe9Kn6xWf0GWaj+SYwajCUpUKUYVJp/PCN7Twzqpi
	 N5FY993MW6B/zLZaZC8Fe7MYQAflzVnJ5wuR6kY23TvcQ7CRf0BM0EdKsjaQJ8O8Pg02E
	 Lyns5gkimZHStrClY1LIwajc1yvucVJaTUp04lNWFUOK2roLM+8jboquzJC3cMF30TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
	b=Xdhs/BKcK90cUSzIFIN7jK0p/KhMwTn/Ywnu7+7fIpniGMv2lehd4wyDYWqvNjUn6L5M
	 4TBea9Q4LcyMfpFnsJm72dJTlKfiamQLun29fx0m1kcQhxhrzVPxcS39ouyU19P11Va/C
	 TtKz1ZZR3Onxi2aGkr3jYsyF0o1cHEDM7FbsM/o6ZgD0n0DkN6WuY7NHA8FzIvrZcdkrz
	 LrSKGY+o9Ke/9MvZ3EqC1plgDh3gAY1DFyQoR9Vo2CPuLFvqS0LwFkbuV/hllor3ToVUO
	 NbIwd5cjO6/93LqFeve1E2La1rRvrJVQeahGybipOxpgHoAAnQGoqGPic3ncM66BS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahJeFkaY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F55606A686
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F55606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahJeFkaY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQZqn331614
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=; b=XeXtxLIDwX5TpohL
	E+KfdbzoExwgekyjMO4tFudfw1DBSaPMhe3FB0sRGv+o4If9Im4lnnBBC/9GZKXL
	jKdzCPU2o6Nxwfcf+zf4HOAK7XHerVoDkgzy5wO9OX1eUIWD8WNwEro+HTDhUPid
	PXQK6WKt2GQDOOwHdhxoAgd2tcIq4kSFNACV4Yz4G9BPZCI9KIMJaTshC9rMU8lC
	SLkcWBFiUjRQtgSQN17M4w/VRW3kV2K7nHSEtGc3NNYcUZHfMjZ0JcaJsGOL0qsl
	1qDRwmj1yvaJYmNAwSMWS7lHycbYc6TNBgdHsSoLTFsQx3dm899prK0Qr7QftU+w
	4BojjQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrqt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95041ca2e02so310172885a.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635217; x=1798240017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=ahJeFkaYnOSXoYMNJc3h8kzIOOhHVv0rZgK2vds3sMhVbMxqP3SXBLsnteZAt0NymG
         3vQQzhFkQzn517EZdYrakJhqOxnY33oY/aGziN8MJWmKIHAoCe4r4k4kuYbhswD8K7Pc
         bsWkQuDwA/HKDbUQ5temis+lVWxJrIUzYdFSfS/YfiFO9XAeWu1lCIf1PyVi2z7AzGdq
         KxH1aNhzb+Xd0XjA4HEhvxxxIoCsfnpuDPyMUGm9pp66o+p5BxJEWXaDDDf2FD/rheX4
         uv/qCcORjpZBIr59/d9FQcno93dhWqFdVsYZSzfeXvQ1tQ1xB5lieuIxbwi7U5v2h+qD
         s7rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635217; x=1798240017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=y7o6GCdbI0kImda/S1zVSRL2JBw7OCRO2njkFI2E6arrilR6TeZ3H1CTcUJe1c2g1N
         EnsgaQSxKvveDGPMifa5LRTcSz1fg3XBbOYSU7uozSVm4mnE95nFXDd+xbLE5Fwpika/
         5ibsQ1fUq6ySgJdKTsuMWC050avEFYPSRFUmWlslCI3rOveP65hsISjVbZahHoVIKfQM
         60MMO7VkO3y53F5TbxiAvQCVIgxlMKYEoKz3aVj8m7AIz32zN7fyKSPgt2W7q3p24lLW
         z+SV2gL3W3YS0Bx4MesYtPTRhMciluLeSukYTHnJHZ+SKewYYj8wkSUMvNmjUr8jyMHO
         RvSg==
X-Forwarded-Encrypted: i=1; AL+hErGbAv5+2BJlF7clEULOf7S5Y8Fp9JAywegdDUp0VE2TMufPsyCJvReCUsrn34LYoUo5XSUFlesNthw=@vger.kernel.org
X-Gm-Message-State: AB4q+uExmshGZzGuRee5ffYD7I2Rk7zFIkRmw9EdY9T3hvQ63TcvDDPX
	hjWIuGXIPOJSK4JCgI0tDmWBZTH2NklPuBME4S55bq1tHVEv5i/Y/FcADelJuTxJionyj/5Zpkz
	jhfPYHlg0BQV32m74LugbUROrskaoihTiou8wA0b36zkfWALn5DfsYoOTpjRUxDo=
X-Gm-Gg: AZFdTZf17UASxGn/AgIOVsyE9hmJSNqR7idjaVlfOBYserbECrj3HLhWfyJppw7DBWs
	8qyQ95A9Nres9FifAROKmK9KK1iOHUiS1PH7qNnC6oCVthDrhXUOwYqFbZ0Rve7YDf1xntAnwyL
	5NAqec03jRroJfpG0tj9IG+hrb0cUf7CR/VMOOyXbBdqhqURWsYHXi67ZbDpyGd0s+4pgUN8q3M
	qQkZIz9OmlrHZsgTs03I7gL3xbJ+3nnaLzr2kdrDdkNxy8AyOW7YMaGsb03YZgrAFmTEf+pomJ7
	/H57XLMQxvWrZHdy1LrD24MyY8dtb3SR+mqng3Jd9NGCBvZvvtFftI+LqrhYS6KAXWTVLYK6a0X
	8DvttVsFvDyuCbMKo5jlFATFIDBWgQjmGa9omL3xoAj/NiKAszc0XfngFKntNGw0oPEJsPontND
	HijhCpOXbVrOHIyhKC4ygch3iFmHbAUsPM/qukkPLfivzRQI5SzuiceWuYtCTwRP7xgojVH3+F
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6788285a.60.1797635216869;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6779485a.60.1797635216305;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:04 +0200
Subject: [PATCH v16 20/70] pmdomain: qcom: cpr-common: Add support for flat
 fuse adjustment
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
Message-Id: <20261219-cpr3-gfx-v16-20-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MX4wbn2s+2EqLGIgkylKNo/6xsB5BRCbG5oVQWdsAgg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwomrQBbPdoJF8f6CJNeMXHV1Qo1lJjdG3mB
 GTH/jJfY1eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KAAKCRCLPIo+Aiko
 1eNSCACiGNAV4eVkbtoty1biKys5op/1ojhc6ScJaX5mGiuUcfZCpkH3wSEc6lqW+unMTJYbLMG
 PEJlkqqlaShrwTxPni1JxoQokXtFBIoraFZcKkM23P1NSELDu+c3v4+FLLq0Tpwq+PgvPNbapec
 46TGCcMsCnkC7zokOdTL7riFwnR7r6gjJwMYpYhFCzb8h+GW2IfXq+zOAPVo3b/RbREfhxxSOsX
 C/5r59G8jNHbLyD8CYBILR+nEGPsN6+bpFbhiyKoviEppcIbjr0N1WKWYIQjk9IHvmxyfaG242n
 F8TIf8koIfmGTNoS/Mp9RE30fy008BlPFcgYCMWP9tlQjG1E
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: z8vhXgtNWxza87lcMmVrEUuyd5bO3FR3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+J8NYdxmJGEZ
 30NLzr9p6rtodT80uHKknkxgkVL9jQOloRXzjJNMXBwQprwG8jlTksvX4NP3apYG3J6SJ0hfaVr
 MK/oLHpocHwQ1rXa8h90kW/33cfA9K0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4VblYJBu8u/D
 KKvyBZIp0AGyWuBZ7TQqLWrcaI5aUtfT/VQg3AYYq6X2uaC9F98wbwi9RJ9Ij6fzIR1bm50jCU6
 1mo5/jphFN7BOgIYym07bBH8xDXeOf4qUiHRgLKXVRj5dnBPcAguEinLz356zj/dfKDoEwWbXCS
 NGBROynppqR5lW+2mYGT7O9+5O3ldgjpzjqMe7dpHqZKqw4JiuuuRqVcfsE+xRE7l5saow5haJH
 /Xaw/WCPJMc39ChxVqfP5MPxKsEder+2E1Ja5gAo7y9WH9UrGdrFfC0N2JO716DhuGflLydU20L
 ggLtIkRkeCsapxMFb2BBrKwl6NB9nmM2fHZ+cDqJEkAJ5F0XiGSniOhXID0hBhVmcqYt68aR96Y
 zvTVj3xxchfLFO/NvDW+qoR+2dLD3f+/0L3+e9sVweJ4uNn0pxD5fQFl7Ku7crEOwaH6ZWh4jAd
 f0vlQAnGawjvBLmrvpg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc91 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=tVI0ZWmoAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=XbtVAuadWsDt54RRKHMA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: z8vhXgtNWxza87lcMmVrEUuyd5bO3FR3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

CPR3 makes use of post-calculation flat value adjustments. Add the
necessary bits to the common functions to support it.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: separate this patch out of a bigger one]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 9 ++++++---
 drivers/pmdomain/qcom/cpr-common.h | 1 +
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index d10cfc8cf56f..f388263bfb55 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int step_volt, const char *init_v_efuse,
+			    int adj, int step_volt, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -67,6 +67,9 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 
 	uV = ref_uV + steps * step_size_uV;
 
+	/* Apply open-loop fixed adjustments to fused values */
+	uV += adj;
+
 	return DIV_ROUND_UP(uV, step_volt) * step_volt;
 }
 
@@ -119,8 +122,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
-			      fdata->ref_uV, step_volt,
-			      cpr_fuse->init_voltage, dev);
+			      fdata->ref_uV, fdata->volt_oloop_adjust,
+			      step_volt, cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 5cdfc6e80336..f3a297860c2c 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -22,6 +22,7 @@ struct fuse_corner_data {
 	int ref_uV;
 	int max_uV;
 	int min_uV;
+	int volt_oloop_adjust;
 	int max_volt_scale;
 	int max_quot_scale;
 	/* fuse quot */

-- 
2.47.3

