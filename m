Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360716;
	b=JA16bityPUcGPJVyy6cAO03tMXq7wj98uSVbMXckJEHqd31gZireCfQmvoH/WE+bquNn
	 H01Gh/Nioa1YX9dzCdX9lHkJN+8AAcuj/XNFAAHu9Z+Nt4xUqL/EwT8WFoLR/sJKyncsd
	 rsgjqtuuUlCj6YLGPjg8NXiGDknprsvFKEc5kc4Gh+6vrA0iq/gcCoZxiL1aaPnTlvj1D
	 COvS2w48y7WoQE/u4Z+ViieVm/ZMTEwOE+okiJdEMti8441u+jDnKDYzx5TB4qOHRxUWt
	 Zu7ePjZoyFJDzW/BERodkhQlcnYLp6r23/YYntWskjxT7zBkGCzhPUAXszYwFwwEtrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
	b=lz9DmX1Fw69+JI0YojsL4BjTEVMU7AETEBPya9K0iS0d2J2CfN4EB9OkbUdqKBGlQCRM
	 z62IyUPaqQx6Zl7il9Dzo6aCItxfjexOaH1P7We8hWmUumrnTgSuwdhVBGJdJU9B2vMyp
	 V6rzuBS4lZVoFJqqk3275/Zaq8mfkln0sf7Tnni1WQKj6NwfJaWeq5crB4HP6Dhl/5net
	 1ZCQ3u23/SY46VZnr1WHGOdZR+tD60iew2IwRkfMXUNuhSCh+oQjTQnSOpR+Pjv2o/g3/
	 7nkgYHGaFyneLn5D9C9LkYFvSoCbWyAs3FElrJNkiH0J3TVwpuGj0EDlABLnk0qnuDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mwoAo77G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgzbd2Z1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA066606A336
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA066606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mwoAo77G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgzbd2Z1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdap3730662
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=; b=mwoAo77G24+Ll1Rr
	PxaLhg6k4H790zmv9z63Gzj0Q9oCPgMKgCr+aSyN9PIO6riKpj9j5qhgmAZ/0Dyq
	E5eGlv+y/NKMmLnMO+guUspK1szhfzILLDl76VA1fnAjv1jf+QeX44+9VyVPhF7c
	P0YetYLOwkQvwUb8ZncRpVEBYq196Z5HT936xXVFgmNgcPGzClbh7djadGIL0fed
	SZaaDOevg5bCTKC0sNdrWCGqlbKOklAQVhVXWCZXjpaJY/RTfKuDYf8n+hiUw9yh
	Te5mIgUkQeo0/k3Fat0XWx8oRYz+TTnJo8SBTD5wSA1bJtddxhBvFvYFO2/kBacc
	We33ww==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d7544d113so21752081cf.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360714; x=1797965514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
        b=bgzbd2Z1RKB5JccDJrqux9QJzQw9mmPdrAClscvLgmVpB2Mxmx9+KFJFmSaRL/R2Dc
         Naj1ubrGJaN4XrRKmUKC4YrJTSFXSxGwnmC+fzyim0ELbzgLIfWmUrAp3trn0kjPnFv7
         d21mMuElJKkPLurnHBzi7g+U/Q9ZNN1w3eEdAqio0uLeDQY8XNlh0COWwKFgYt8cVu51
         0l3pYUmtUsySZMOlUsCtaWJ83mTpjuqepXdDWiq0Mz7RTqmMaRVUJXJurzXEwu8JelcM
         HvzYXVwVDDqKTDKr6GBGAngXHUJm/ORw2ssHDcoDHAlQHD93aD72zfF8jYukneCOm7IW
         TCNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360714; x=1797965514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
        b=jMGgCJFn9KO8c8JeSwfMb6o1tJ6hRwBUUGHjWnfUPBzTJLNWcX9BmMSn6b/Nzg//kS
         xjJweESyzB0l2CLASjwjJqHJZG9Hh86/HFxnd6d4RkLen3lHVS1D0KsuYAvkjl1O6fIi
         MHkPMSmQOT0UBcaekv7fQajAV0ybRai0p55QWAn5D/+cYTSlI2bgzhxy/MwgJ5bNcyLt
         iaZLq3w3ZiQ0MTqtmc69ePhHKVgB7fgeIHbGrBzXswFvjmnTv+SM+S22aO83qmWZC9DT
         bz5mQqUG6Q62K/Vu7gXwF69RtvNInj0DpIMGmYfEfiptcBvocnU7mjaQipOG+JNbJefb
         JNnw==
X-Forwarded-Encrypted: i=1; AL+hErEQJBoDpyk84bVX3bp8VXFzn/i89X7eqHDzvoH235kwwmdIfB7n2PhHmYV8zgbfM7/wnnqxctM1Lvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVTe8UkgdGtaywtI+mLYJPQQKBIYDjqT31nsMApujtRfRqKRtb
	fSXu7iFf8y9Ph4XwewYKU/YGhYV6FOphuoo2yR+Hub4lXWdVOuCntL3/qvcFAPP5NZyLxOSRLk6
	wVYA3hmtpXxY+jHt3qMiQbClo04tQ2lQHI9wncHrfL+wTIu3Hp1pHqb/yXAOsRUY=
X-Gm-Gg: AZFdTZeNVfnYRZYplM6YphlJf+NPCMAlIzMK5C1ZOg03/HPVCUUiMHcyhxbIVZNlS8h
	52F4haugH/6jd9SewQHSm5o13EjC1I3x8qgaC/U5Q5xV3rQtWAIKlShuqM3tq9KifJRbie4+fmG
	YMn4xIxnDDjE+HrlZb0ui+CViV5MavuVEi4dcDxGZ65778j+qMb72J9Kr7mMwrGsl4tj/6NS3qB
	I3LlAZRLRgeR2bnC2DOdP6jnS+s3g54/OMhGEwOk93gnl1bPmHDx1Vpi1s5/E4btQoqCjqQT4aL
	bDt/LEI6hCOzV3BRGEhNuvipoxKgtc2ezstx5GyW/x6BE6NceRSeZM2awbiGbzk/1axtRGxH7QM
	qzvnvDRs/3ix3ShZvJDSd5k/B07CWeZqLIlrJvL7aULkPKGl0maX6qFSibn1XMKttw2ZcNxvm8G
	ejfNziPH3eIDPVNu5jQ/2KTxU9O+8KvYs2Ow1jiJ0XjMmUPilQ6IV1mDD59PJ6bSxL00jHztdu
X-Received: by 2002:a05:622a:30c:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-5603da94f5amr6379471cf.4.1797360713906;
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
X-Received: by 2002:a05:622a:30c:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-5603da94f5amr6378951cf.4.1797360713264;
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:41 +0200
Subject: [PATCH v2 4/8] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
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
Message-Id: <20261215-msm8974-usb-hsic-v2-4-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3103;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TwP9ecNru2zXPsHMK6o2mjAltAxVedPWG2VC0+hd1Jk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw9VP9cpKIJnACXP9gqEVfRkYteWo8kz3zzA
 6huSDwVNJ2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPQAKCRCLPIo+Aiko
 1ZzoB/9v5g5uZNYmbEF4QK120u/2CGY8VZcGR4KrMrZPdR6VzFczEg1Yk00FTsMBp6+nmgfiEl+
 w+7NgNBkmrkE4zZbxXthIrNIxA9GokplAxHlvh3TxOBqN1ugJ031YmYKNWNF9qPEpu8z3Kkqf77
 6aE2TwZSGG+/136Rm6iQUom4INYdUviTMMoFoUV/qxU2vLKP4uYBnvP/6/78CNzF5uPMXBsAtgm
 VSR6DzhTPzpDPjv0FMRRo19CB2cBwuPLm6X624lImeCin/g2G8TSzAciZCJw/UqMOC4kLaz+4x8
 7QQZrVujf2t+ch0jarFbVcCQSQQ7Vxf12awM0V9+vWbBRGA9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX1CW1Ty1A2JuO
 roOHuXsI+WdFSVliHu1gEs3U/ZTAO6IhaZXeRP2afgAdR0qCa/vzgnPq1RXE48XnWSKc2QVDudK
 bSZoV1+oIu1cSNAMOjGQIp1gqzSQJjA=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c4b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=sLAUd6rJZ43N6hTgV8wA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: s6YvcmvCxPsDViR8L2_KZxHYKWZffsQN
X-Proofpoint-GUID: s6YvcmvCxPsDViR8L2_KZxHYKWZffsQN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX+7swW53b50/b
 yB1TpqTFA2DTms8mYttUZmMbCbJEi4OXC0n0+ZXsSQJARP9+OIxUT2vqJo/Xm2Xplq7tF8vFuHB
 a0q8sMBqxK4a5UAmjD8YslosN0JHF6Hc5G2ZrZjS1/eDef1UPY0f18YmoAEBtZhglHHGR3XVr2z
 /htmrzjzWwO4umHUehjxIy96sA32BwtMDRYYcf8qwZiGduryQCj5cqsUNXQG1OYh2jAhsqoeKTB
 a/w+yiyEtklhnqPlYPFKUxsi2OiYr+F9EeFdH0m6dBWy6snEu7uabwM7mg65rRghZB4Cy0OQwz2
 1n9hOeyWtcqm9o61kaLfqcOLSmwuE1AgVJZy78/5B9yoW4j/p3rozj50NVWrORLYMmBMP0689AX
 olbbDFYzEcMe4WzmvxCD+olwu3OPE9gi+LLEFt32pA2vHuplbjOIyzLiXTD5eCHo2pNb8iiVkx7
 bmr2eVXzRJdf3nkKmsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

With the cal_sleep (32 kHz IO calibration sleep) clock running, the
HSIC PHY engages its sleep calibration: the strobe/data pad
calibration converges to different values than with the active
calibration alone, HSIC_CFG reports the sleep calibration state, and
the port no longer detects a device connect - an onboard HSIC hub
signalling its attach after reset is never seen (observed on the
APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
register state against the vendor kernel, which never enables this
clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
working vendor configuration).

Stop requesting and enabling the cal_sleep clock.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 492559c5aa01..46f3a64f728b 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -20,7 +20,6 @@ struct qcom_usb_hsic_phy {
 	struct pinctrl *pctl;
 	struct clk *phy_clk;
 	struct clk *cal_clk;
-	struct clk *cal_sleep_clk;
 };
 
 static int qcom_usb_hsic_phy_power_on(struct phy *phy)
@@ -38,9 +37,13 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	if (ret)
 		goto err_cal;
 
-	ret = clk_prepare_enable(uphy->cal_sleep_clk);
-	if (ret)
-		goto err_sleep;
+	/*
+	 * The sleep calibration clock must not run: with it enabled the PHY
+	 * engages sleep calibration (the strobe/data pad calibration
+	 * converges to different values and HSIC_CFG reports the sleep
+	 * calibration state), and the port does not detect a device connect.
+	 * The vendor driver never enables this clock.
+	 */
 
 	/* Set periodic calibration interval to ~2.048sec in HSIC_IO_CAL_REG */
 	ret = ulpi_write(ulpi, ULPI_HSIC_IO_CAL, 0xff);
@@ -76,8 +79,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 
 	return ret;
 err_ulpi:
-	clk_disable_unprepare(uphy->cal_sleep_clk);
-err_sleep:
 	clk_disable_unprepare(uphy->cal_clk);
 err_cal:
 	clk_disable_unprepare(uphy->phy_clk);
@@ -88,7 +89,6 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(uphy->cal_sleep_clk);
 	clk_disable_unprepare(uphy->cal_clk);
 	clk_disable_unprepare(uphy->phy_clk);
 
@@ -125,10 +125,6 @@ static int qcom_usb_hsic_phy_probe(struct ulpi *ulpi)
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 
-	uphy->cal_sleep_clk = clk = devm_clk_get(&ulpi->dev, "cal_sleep");
-	if (IS_ERR(clk))
-		return PTR_ERR(clk);
-
 	uphy->phy = devm_phy_create(&ulpi->dev, ulpi->dev.of_node,
 				    &qcom_usb_hsic_phy_ops);
 	if (IS_ERR(uphy->phy))

-- 
2.47.3

