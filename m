Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730445;
	b=O/hks2gEUHcyxUxYXhO9bVq9qrglkCh+i2DpLEkIP77RHeVt3DMKUAMvGe1gD56NquUx
	 OIi5PZ/WklzTH+RPQArMSXfV/Eqt/UaNQxY/goHB4kJCZi4MVePB3HVU7k67X1bd6aAgu
	 lRsbutAAX+k9qvWuctZZncifpuucfbRRTokjP9NYlHaq685O+noXTF6ilIYi51nDMSz0P
	 iIfSDfNa+1f4lbwFHqqrLqnLHlRKhUlkNWSBCI7z3c3+Bbierrz3ODfuK2/IRuecsP13I
	 m9c9+P4s/o9w+DAwTo3DDwtltPYPXUttPxGDsKHFChthj8Q1fpp/0mDXyXsbyMK2+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
	b=ExSt7u/OmwuCTPlVdKrkuYt+vkfwPQWUXhKU2rbrjinLRdrO7y7OYfKUYyyc3eyZzIc4
	 WihnqXA6KgHq6MOXFYAJznGVklBVuc0iXysplfZzGWL9G3q8DuJPrDnazjwinVjh0DIdQ
	 WEpsDQAmASA0stZwizigSfw+/oZTsSRPfb357DQZQdgpsyW5Di3VG8jTX2Yj6MM1lF7M8
	 J4u/YkQv05jryMklQN5fjpPCtZnIRx5HqGvq0TBTISJzRZ5iCCk5RqYbXYSJvYItuVSFu
	 fPZB734uV6hwD74gOXr06wkgCVBdVQ7nmv9+JSMS4GJaGCl9lvcAk5g+YodPdLHrl8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vp0n+QPM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn+GIsTF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12082606A689
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12082606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vp0n+QPM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn+GIsTF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfqVk3021189
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=; b=Vp0n+QPMAkgrO/JR
	RPNwajg03AqYX4QdCBvB2u/ry1u5TbEbel7X4eBn/zNLISGXkQ2GiugQ5tcyuFB8
	+5ytBlwiCrtOyAFVpzsJatYOqty5lI/fbl+NbHIoZ1rLP0SX3tq7OCCslYx7+J+E
	XYXR/sRDZDBWivECJDirYMbyr8YyKEQPA/yZVYXv7HIq5OvO8UscvaFVtIdjqT4C
	Ww7vyIOebq77KnY2YjL6IRuDVvtzvehoRj9ox8cJ3HLz7ocWcdEYn3ZRYWET1qGT
	2zUavbx7CKaEiURvHDvlNG2uR8Ah81PCloCoPRJnw5ZjSfGCl4cuMrdeiHg17jad
	fszoUQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqstgx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95302c86b9aso1414369685a.1
        for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 07:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730443; x=1799335243; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
        b=Yn+GIsTFuISPkRipL9rpDSdfvwOY5rDTDpqPeKJJAa01KayMaOiZWYLedZ0f8+LkOE
         XfrBGr3kpXKOxNnNU3aNBCwMc7VSv6XTJ7iH+bxEeTP5oKnO8okBjUUfKIM9dsN7piaU
         EpO2+KFmUFAj1yxZdll+ZPKzJFkeGYKVX72M42e9YZQM0T+KyOBkAlframXAbAh7t+ie
         JrRzdsHIsQia2naPUrRFqQkaFN1K56ryb+OxFoo86aLUa5wmLUvEDU+BiBjWVB5VnjZs
         NsiEJ996+bRPmu4AjD8s8PZ8TOIZWo3L/nwD18WNGgudeUvDObvpldnDRnnG8YwdTuoe
         cu0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730443; x=1799335243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
        b=lIGM4xgrGzR8nlVF7mIv23cnhU1YvA4NhgD2g+o+asSa28Ka/M61iD3+e4p7paKFD8
         2QUvXBozam3PQ2T8pr+J5jyg61tCMh3nMTDZ4msGCy9VNnXl+82j/gyUno2tx0ny70Ym
         aDmhqR7dNdjJs0ayv7YSZEGDiGVdvocN3IdLGM0h0J7RcCxmGuT5DT9TC8vSJHeTsWur
         l4gHkjz4l36+N5Tm+rIKtmvYrGlb2CCPx9XA1NAgJ0qiKn7CObhLZgIZnFwzI522cibo
         rdVk4b8iLL85403hLu2qr/A9cA1tyQz6xoQehQfCdRafuAAnXo4fiK8stV7UyjPxIucM
         JNRA==
X-Forwarded-Encrypted: i=1; AL+hErESn2nnf1Bcg2lBMFERDekvm2zZtG5YtRi15efmcsNWuAwUBnvRGu5rXPI1LVT2Svgn1JEd8RlFWuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhH1Fs/aglLPmjJU6YC8Lb0WXAxbOmv+3n2aAp5bTIRkS6k+ek
	nDUYvNpTnfbhOfVMJRbiMdtxwQraDjrHSoW23sSqpQeyYPkiTtinTk6C9R/RF8QlH2RHeearzKy
	AVM2gttaixtpjA5SXQg5W7CB3/ccmYk056D3Hfwql58Xp1g03724ppFjBRLgbTrU=
X-Gm-Gg: AZFdTZebxm9FQOUr9esEUbkxXrF+6yVJwR9jChPhR2optM5d5QduIeHy0EC+AHmHE0M
	uEL3w5X4+Py6Z/KE1XiQVxVlJk9clO8fPsuK5PkbmdJ9E1w1bqozn4p68ZeGIqZjGfZPi682hOa
	0WnP37/mFjVSpvWkHwxs831Dj0E8agxicqt6VjGltHDolpUevbP1XDFj7D5dQR4HNiN6N2HYwZU
	uLDXpIU+p0It++6NzYgmEzSOzhY/aEs8RUdmZJfWGynUjJba/QU5PAGbxRRQMTIzI0ANLqeKPT1
	JVlHlG53aFXD7OHfSZM90cTnxc30N0S9DhNIL5x9l0H06scgFW4/yk5ZldmZhacnTYHHHYT+x+z
	q6EHCPPzrbuIu06+z8CAAv6L459dfDTHLO0SQRv8BayK9203rS9dCPFmy0hTWSsAvVYEmyeBHhB
	6D+Nm/Obn0aV6wfgG3ehNwMqhQlHDTy6Dn/Lj6FAi2f5ur1FUTPM4Q1/OtPLK3I8gTY69pnPNB
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr5343083685a.18.1798730442807;
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr5343075785a.18.1798730441973;
        Thu, 31 Dec 2026 07:20:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:17 +0200
Subject: [PATCH v3 4/7] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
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
Message-Id: <20261231-msm8974-usb-hsic-v3-4-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3025;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=76Wad3evzQ/cpKnofDp+HvrxeO34iWBMIdKASCzVijc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK7Ysf7CpSV6WP3/O2f4G67Nrfnw7x5pJ9Io
 mEBG14o2CCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuwAKCRCLPIo+Aiko
 1TbmB/4kA8rufZunAnA7p3Wn+4d+hpkJbNo7vKYbbljot8+ry9nUCegda2L4ZCIVIAlmo0mqq4Z
 YDEAPzspmKfifNPU1hzlBrZfUTR7tQqLYI5F1KEioYZ2sqht1yirPAQHcsmMjjU4wyg2zBSIJgj
 +eS0Nkxc+6e0pBaIxXHUX3m8RqmoxN6t/3K+UCpA+qPPjANlcczh5u6jKuTM3CFOkkN8s0Pqa9u
 lCgSf4Ebr4ocxh7lpChWTilIG5cMQ+Ko2YKxbBGYNbGtFTQaHaDn/DqjRYs86V0H2VAUw6OYEFY
 VmEjtSjI8swnF4DMt2S6+/7F73Wp+HlYrwd8tKwcD02HylVQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: WidlKXpPHZeIxzUY6Q5OlGscfFFdBuoO
X-Proofpoint-ORIG-GUID: WidlKXpPHZeIxzUY6Q5OlGscfFFdBuoO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX7i5X/pQyRdxl
 UzLXvAFwmPlgHOwpAXyLu6fjDt5DYdq+CTaYrlI+MgAd0LN0dCkzD1oOghuFGv01nwSVZKv+2qh
 6WT4cwtArB9QIxV0aqTB8J8rH+kxMC4=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b3672cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=0xrA-bSJ-g1zX4FYa4YA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX8uoF0QJezO5x
 TfeiXGoZKhhDvPBKtvjmGnk7fSuIjN61r2X4pT3CaofmxeFMSTqNTc5wxV360VJcryD9VsFt82b
 h/6/c5ikrK8xG94DdkXyiq64enAUkpnm15VDMKvOQ09RNAeN2H/1yQ/scaCJAd34XvAEqi8ivrZ
 lS1UlbvTsYZ2BIpLAOGPEw7wC8B/JSMEupJCdZiHKtITJ8loEiKqchSM8ChwPRxXAaZpY6hr8t+
 LkQqowwNqnfzVTHsYP9/FNFiGV0G71bYe3VWu0gIbnrBPNtpLd2JMeBmXXANUnasRpAnOqte3ww
 JhgdYtP9hsJgtojWP8cRh43bp9IF9YmcdQ/rrVFqHold+umhhTFE3w8rIZq08dlQETfMd9anWpf
 EYa3drRPGNYUZAtSjrussLkm46G9oiVjn5gcAnrLADERcdMOqwbntxYRrqVTpk+LnxDuBoQO4mH
 H6pzL6gg6CQ1faqSTqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

The PHY power-on sequence ends by engaging HSIC mode. With chipidea,
power-on runs before the host is started, and the HSIC connect of an
already-present device is latched at the moment HSIC mode is engaged:
performed before the host runs (and before an onboard hub is taken out
of reset), the connect is lost and the device is never seen. This is
why the APQ8074 dragonboard USB4604 hub never enumerated on mainline
while the vendor kernel - which performs the whole PHY sequence after
usb_add_hcd() - sees it on every boot.

Keep the calibration setup and the pad mux in power-on, and move the
HSIC mode enable (and the auto-resume disable) into the calibrate op,
which the chipidea host now invokes after the host is up and the
onboard device reset has been released.

Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 46f3a64f728b..a5bb386b2103 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -63,17 +63,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	}
 
 	ret = pinctrl_select_state(uphy->pctl, pins_default);
-	if (ret)
-		goto err_ulpi;
-
-	 /* Enable HSIC mode in HSIC_CFG register */
-	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
-	if (ret)
-		goto err_ulpi;
-
-	/* Disable auto-resume */
-	ret = ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
-			 ULPI_IFC_CTRL_AUTORESUME);
 	if (ret)
 		goto err_ulpi;
 
@@ -85,6 +74,26 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	return ret;
 }
 
+static int qcom_usb_hsic_phy_calibrate(struct phy *phy)
+{
+	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
+	struct ulpi *ulpi = uphy->ulpi;
+	int ret;
+
+	/*
+	 * Engage HSIC mode only now, with the host running and the
+	 * downstream device out of reset: the connect is latched at this
+	 * point, and a hub that has already booted asserts it right away.
+	 */
+	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
+	if (ret)
+		return ret;
+
+	/* Disable auto-resume */
+	return ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
+			  ULPI_IFC_CTRL_AUTORESUME);
+}
+
 static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
@@ -97,6 +106,7 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 
 static const struct phy_ops qcom_usb_hsic_phy_ops = {
 	.power_on = qcom_usb_hsic_phy_power_on,
+	.calibrate = qcom_usb_hsic_phy_calibrate,
 	.power_off = qcom_usb_hsic_phy_power_off,
 	.owner = THIS_MODULE,
 };

-- 
2.47.3

