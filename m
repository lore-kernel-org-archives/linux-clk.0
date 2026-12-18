Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635215;
	b=3zLdIyflMQUXPeeif2snziCIbEVsutuHnadhXztYJjThzAXIq0T2hMiSiew7YC+76a3b
	 8OXH0jxFe3OK6cxTdvGXwqphsRYyne/09gDvlVcjN1iuzheQnRZJEV+bsvX7+CiC/0xAX
	 KUjHxK8nI9w2Iv5zhmg5+X1lge4u5HfFLXeSWAw6LxvRfmEioa7/6DSUL+fR1Xs+Yq1rl
	 GZU7kw+MimkDKGtMD7jDdYs7lYO3vouuU941vId/zmM+/imdFQ+bdaeXRd6N5FqVW4xIG
	 slsYXdiphYqJGtz8ToHLiHbySLJ3qCuD2IgiCzx+rvx2cTRvg8d/kusXyAC7piPtAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
	b=KGHK+3igEtdjQ6U5i44Xb26ABLnvmwWHbdHWeAjV3XoKCF/tmJ1CsnxI61jtqO1At7I8
	 A9+gLl/AVpqs3fKwf2VhyusqQPNq25OLtqUxwKm8ah/hUA/1yMrGAofu9lZzApnmAvs5x
	 fJe/MATTw6KJ1JukAEk8jNb8Jrs9Cx+Etyc7CIPzRF+RRgcGJxKPEYAPmawQz7/KTNONA
	 ZJ3kBnALf2QXWnIFFMosTFXVSNc3mK+pbGLUoP9u1eIHK9bYHcNNKTG3ZRV9fsFzameQE
	 q5s/fJU6kLCTkKFxPWBTsAZEZAxvey5KZsJN3q3D44UgB2fFyOcMxBXb3+q8Uix1DZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etHF5qPT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DA9606A681
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DA9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etHF5qPT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQmNv332314
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=; b=ZGsphQOsMHc6qv0q
	oILnE+M7Vgxco5+oCx0gtEV1KoR/b5Hxf9L0xMssR+6Sy3gSYwIhc61mLPxMKC7i
	SD1I7WtJNMPDD9L5feGfVwfQfI2GdCbPa0tniqt9Q+8xcNunvQD97AQ7dL639tNJ
	sZmSN/pF8s22H3xcwjmBaNf7ANtYkEAm9L7Czgv+SiDU9UoGov4WMP6hTJg8rhcu
	24dkc1AyC7qLAswsji5cVV0kcotZpqR6klMYVQ0YQXnNGoIBBFr1YHCly9S2+DoI
	XoMktLNcaf/UTc6d5qgAPZWXqo+lndYc6dtZ2HXx+PpxazbHbOd2ISmV5yW+xShD
	gsx/9A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:52 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a186e39401so346196241.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635212; x=1798240012; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
        b=etHF5qPTWpL0xIIjsDVxnxnPPBEXG6ip+N6PMCECrhoF7AnrSVauhvUMW7SPgH6xZv
         xsMypmpw26u984YfCmaqAzRLx0mFrCiMQmOJkBGZ7yKibPqJudBWJYTh4d9lQYWRQOz/
         M0/KNDM7CmBiksJysC8W7NBxf0xCP3eTFfuiP49Xk01RPA+ImQXbXVoR96h2mk6m0rxR
         TzNfhmoX5OntDhmJFcnF3D3W0HbJW6vC4Mp9K4umVW9FIaXhfvEHXG3hY1wWPYuqe3jo
         ZXVoLIdqfkJzbLV0jVTc/SbaFEpv5onNw9COtLQN1qzTC9psRETTGE9zIsTXNzXr6Ksf
         HE8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635212; x=1798240012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
        b=ue1MlWz5qg2sYD4dq4sdIPnazbElOwaoVeOLKPNoY1U1EGUjRfpZa9biqPhJnkitmi
         bIdXkEytPbq4jUFDoFTivjtmS4CyanzF8StA1t4M6UT2f8MDF7twcNZzMfg/l5sCPnFD
         JTpwcGxl+Lnp7CQu9rPBmojbmwslv43NCbkpg6VYP8fYhe+glRAXLav1Wi2O1ActYlvS
         4Rob1FsR4llZYp4TB9GcHThXmOw5j0h5lU57aRqT4khz2Fl0FT+96He3sfYYPL34H8X+
         nOftR2Hsy6vrdncMPEcnvQClSSotsNNOTqBxfNOgVGGpQ/64m5YkAuUmVEdFLIWRnssV
         O17A==
X-Forwarded-Encrypted: i=1; AL+hErHONyxJvLlAreT425DvY0CCH6d/r1zn76e0bv1btxtDwdGAfw4tQ4WC6A+5xRYy4jlnjspyhEME/CI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1N+9QtzC9lSSiNdS8MD9CGfExxQJWaTGQBg8Q/APoMvL07w/w
	X2B3RjAz8kluk1/aprlteSK0ZIj0wvyHI/B4xuLxDKKU7NAnmXM6uiFDy+cOy7INKbeMiPL/Yc7
	rnMrrGbgDzxcHyQTfUU0ZG5QQrj6xtjsfLNL/rXvL+KjnYFW8tup2f49x8CVjJMs=
X-Gm-Gg: AZFdTZcqn+22L+AYrIUOtvNYM9tm+O8pt+RuBAJpqi9y9Ibq/1ELt4mOtH7dbHuR5pa
	cVXq5naYlFDB5HtKWwSCn9kEzJq83HK/ulecOwtPuVjfYCuctvXls2resGPlga7zNqYWYfxg0YG
	R8VYvRWEshdIJZL+Y9arPHVy9FD4/Ze/HsCi3dyV3b3TmALt33PoW7/ZmTzztgMRWpllPYqCfzo
	tpao4xcmR0kglrjumgzvFmWVTQ+Qfcrnl3WTjRhWA7CSSUeIZGHfA+VXo9I4N0nc1bJVTAQ1D81
	EJp67dkBaxOQkgtt3cBn7Mzj2lTn2MmVMrbLPP5pXcybK9KD2ZP9VgB1gQdMoZpjvlE11TKBeFR
	aHLYBKV41JClrzHjIULQZDKFKJE8aAIqgpR/Bpo1/fTHq3VREqZMOBX027kls12X7Rv0qa4Pm9F
	G5BrFsM4HAQn5Qz2pMqJbJUDYuD5ie8Zn9oQp4P43zp6kZWr4sHRrpZ/eTt6+SWZGeYT1Ebkxt
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dd90891466mr66821137.14.1797635212049;
        Fri, 18 Dec 2026 15:06:52 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dd90891466mr66783137.14.1797635211574;
        Fri, 18 Dec 2026 15:06:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:02 +0200
Subject: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
Message-Id: <20261219-cpr3-gfx-v16-18-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUt2UEoNEQix6oYFzZtdhejVmuV5kTRhY8/GSO8ziPQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwnVlZ7gUGQzcOzF14NVy33apc56bPgSkLEt
 HOUbJ1eaAqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JwAKCRCLPIo+Aiko
 1aOEB/0SLyr0M+mVObJJ5H8B3k1jwCVXLmLBIkydgyldoRf+iIrx8gkSa0TpDcWphB17jA5zNfh
 BiMz0c2KQH6Ob51jd5wsFX7R/JqyFLN+/9sIgvVBZiBsSV4nQaMxzA3UhMBKFRDC7v4tohCR3CS
 pek3MfcvZWl5THxl0xwz+h0wzANOmfozv4ZTwg3cOwHZc8ycCMHTyIEfQxUfUs8v0D7lnp3Fcbo
 NyQGkfSPqK3QMGwGA/rqlRJ7qzV0ZywtTxgOeyE+Y184kUjgMlF2hJ1OXWeMHLUZPQh3c2yjokp
 FSK/X0B/lWb9xnBMyHZ+pQ3K/wSagclkLp/tlFbdnTmJtyMc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 2aJx02RmPXbgil-CxEYVRaJ49OFTzxkJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0/qyfijfQzsX
 wtiI49Jiuwf0rujAIDXN5MFmNrOUo9TxpAsRHeUQrvE3LuDrMxz51HPxyXcfYHpPR/1SyRZmejB
 O+wh7k0+wxa4ztbJiikYzsHPU5r6SiY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1ix9jwOwSQ5n
 7wxRTLCfhSNgKkPsbKkCs9dqr6GLgcKpSt7IQYN1EW+/NNSIi4v/Ejj98MzbB2u+DEkXRFdge3b
 jFaALW+ACgc5/He79sTfh9XLffClqy/3PxdtC1u0YnBpkuxxyURciHmKsNUK6UgdzQBV3lJCqsr
 BYOFQyNiZVNVCDIpZFJ0FXCyXDAvkqMVEJLDZX1ofW+N3buXXEHWTlCP/qXfraLJfTi93QGIQ4p
 D4v4naeoLogIRVL1T4jUXx7bPEbnUo0IxQxcKOQCVarrkNEM6D3GwaYLL+we+C5LKtetjIkrBDu
 ye1Suxn9LGuAP0vFHqwb8rKeAzP06R2zyWnk7x7lgQnSk391hCVWD3fFt4GMmXzTRenww5Z819j
 ma9/nPT4aBG8/n8It/27RjpfSrzytY1Cy35T4fYCPwbzsVCAQ9uOyjptWcAglSv5KF6cfohu5W+
 /Hq3XIcT9/LRrQOnBVw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc8c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=JQlAjZcjFW7O2yE0KxwA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: 2aJx02RmPXbgil-CxEYVRaJ49OFTzxkJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The ACC settings are static configuration tables that are only ever
passed to regmap_multi_reg_write(); make them const.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 7a2559db2c7b..d49bb286d7c2 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -188,8 +188,8 @@ struct acc_desc {
 	unsigned int	enable_reg;
 	u32		enable_mask;
 
-	struct reg_sequence	*config;
-	struct reg_sequence	*settings;
+	const struct reg_sequence	*config;
+	const struct reg_sequence	*settings;
 	int			num_regs_per_fuse;
 };
 
@@ -1393,7 +1393,7 @@ static const struct cpr_desc qcs404_cpr_desc = {
 };
 
 static const struct acc_desc qcs404_acc_desc = {
-	.settings = (struct reg_sequence[]){
+	.settings = (const struct reg_sequence[]){
 		{ 0xb120, 0x1041040 },
 		{ 0xb124, 0x41 },
 		{ 0xb120, 0x0 },
@@ -1401,7 +1401,7 @@ static const struct acc_desc qcs404_acc_desc = {
 		{ 0xb120, 0x0 },
 		{ 0xb124, 0x0 },
 	},
-	.config = (struct reg_sequence[]){
+	.config = (const struct reg_sequence[]){
 		{ 0xb138, 0xff },
 		{ 0xb130, 0x5555 },
 	},

-- 
2.47.3

