Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360718;
	b=l2VodLJEAB8gtzK/V3Lcb+HW9FBK37Mpm4UTS1z7+NU34NHfW6lJKAd4kHNCzo784BBm
	 1AYkrPHQE+GvmUFIJunpGuKVzn9fZeX5nXiMgGasLZy7HCznoX94N3tnfTMTWWJ1pSlK0
	 NBFRN0eXLoh3HGzMm3D0XTywLYyIaU7EIfE7Fy5qOAXtowDIkFjTy6iNLMm2WkYSqmPF7
	 jShAO/+wrkDkefb+NST+sgripdBEO/a6rUZdug/00x2W/zoa4N6/dqdjIuZXEDSncyDDV
	 MZTIXNd+XEkw78dNr+aErrKMSxMIugWoYJAZ9hNtroNKGfKXEBShSgCxkFA9r5Zk8tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
	b=uCFyB1Zi7KH3tS7onsPk+mwKiLkQSWOQUaDVU/lu5BkaOuGEVru5NiQvuxr3c2n8xf3B
	 FQyobqq1MxeP7dy9RyYSqoG07Vd9+xXG5txykg+68ZBxVQeRH2KZF+op6MOiR51hPr4Wg
	 IUpqqbN329nOwuuKTp5mCSPRjeXw6Hww7fYrx1mf8pm7gKDfNbSA4vQVjmDNyJO9CCFC4
	 ddq0Uuh6XU1dXCt0xvloHtmBbP+U32fRtqgs2EbYtQeB/5iYSbnSb23UUiL3j3y5oJgjw
	 PW9aIsvcfhoevnVU/k9UAvE1MG6yE9e+rZ1oWIIKWSUKYb17rjB7Sp0172fsuLszWfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMlFHow4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTrJg+Nh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3CD606A337
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B3CD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMlFHow4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTrJg+Nh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxd4N3730654
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=; b=NMlFHow4k6c7OYlE
	uAwaClWIVNfsCvl8Y+AqXGrPZZdeDWdujXz7d6q/lCPjxf3/GdPFBJ84t4omeh7A
	RiVDol34H7eeh2Ju3y71PsXDU1bSfL/6a4CdmcOWGYGIuWX4ZxsKZN2z0Dz1ZMfc
	hHZQGpUiampqnVv0jdyldJzgfTuPCsXHbHL5YM5wJn9HdNmAKmbXhqxdT2bpPRMk
	3wBBbK45LogFRmhIC3v00hIfAV1rYSX6BxBXR1vnnJSn362GTZxXdlrlZ5IYaLsC
	emh5Q3yfNsh3JWe+tDgjBbyqVJcLDv5oFBDDkRL8oV0/TMHDEnRUF+RTDokEUvlX
	Jtehyw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xd4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso15211891cf.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360716; x=1797965516; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
        b=bTrJg+NhCENx0/PIXPCRlAk+9pkCkeUDixgvSvH4JFovqpLgreO3ORBvw/8OKNYx0y
         svAztqRCc4bf/IzcXrFIDx058ZW74Yg3090Cmodd92GQVe0YgEg/yuBeGKoXL5sqSgR0
         erjp3Gku5pztFRLYX02zWP1/RKT9t3fLX4e9t39pLKiGUuekJJf8mKWFnAFR0mYoCfdK
         MBW/Dhj0mS+5dLVMpbyRofsChVwJ1zrG9vDdUH6xNLqduEzSeo41YfoTa/v1Rp9k9oGn
         VqdZegAdu7DeVuAMaZsdbcueKyYeFsoPMK2WCggOrC1dCXBZjh9VriigL4KBi73mFdH6
         qn2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360716; x=1797965516;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
        b=P7a9mN2pNm8ppVl7+tmsEMQ2Vow0T+9BQZ1P2rzoEfKfv/xsV76HM1hvAxTgXpd8Ax
         pLJS/aCZvQAbsGSh/R+z4LS1PQDJxN6cALoZv4uEdMgcovM5/X6KYDH4t+7mMXUD9sSh
         /9jyiHTxw4KlEwPp4FBMXwRDwPrNjuw676oNnyWWaJduVPBWsKyrlZNXqzdJga73p0zL
         E1ntuYEd9trctBGodUrAAI2n4ZiuTVcpDzYnjs6ySi7oDhbfEItkWsJbC5/epymoWpbl
         aiSQpJPhICn/VrTi2M+be7nlzN/6MldceDZ6Go3LTVLZqxzlvaLT+QKdJiDLkmdqEZhb
         Fl8A==
X-Forwarded-Encrypted: i=1; AL+hErEN8uIslsNfQ9l96J/Ti3qGgOX2GRJ+gVivA8BfOUALCAAu7CvUNqfgrLeUrjO+K99dgU2qbxkVrdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uETueQPgq6Ww2S+BU+npOQZUpS74BO9RkLIv7eXFHSTF0mRg0Us
	Y/zo8XP1TlGHD4cTJP4ZeO/pcxwQtOmZOoBLyaw5QOK1pUjydaWhqa1K3uiNpdfPJCepwWvl+Uu
	9boBye/yIgDvF2kvw7di6OCtPhcc8zzBp7znHzWMjaHKW+YckbT4U1Om6FXwC2T8=
X-Gm-Gg: AZFdTZe3G5+nkd1caLqTfzIr7gLSRJJSeYOKUIr8WgWTa2j1I5lnxIdBfgoJn6nOmSb
	4RiBTeS7t/9RqJewhecCnofTu6P1ANAKIy1rzx4hsm1lmUOQd0caA0XWOA89J8A3Lh1Mz5bkGX7
	xJQ3o983MRgvuG5VPiyH4SCr+Pob0PDsHrB7wRGWcaMKf7g2lxZeZuEvivHAdb6/KyThYMEWhL4
	8mw8D+GuZ0yJ0CqUafpoGNJFsPVl/nHdCdqu0Nct3zH3FKjaSyxPEN84ZCFmnYF59+acLaVtivO
	AyPM4aElaUrzhVcCECO9rFSv3eaMN6swcS4jFG1jtkoSnJrux9LpKoAey8jGK4HzwDP8EZFPmxv
	eTNYp3WdSYakEI+e4989kRaBMif1Uy01AeBk+hBB1PByeCqZ8S7LU/ZgZEuxkifOrFz+Z8xgrEm
	CpA1ISkgqqXJC/RutRtLSG6l8M9SEiP6PstkqwJpgK1N82iyTp57Sn3To9TRQsNnbWi1yS0Iiz
X-Received: by 2002:a05:622a:58d:b0:55f:5a25:9efd with SMTP id d75a77b69052e-560300556f9mr55329681cf.33.1797360715762;
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
X-Received: by 2002:a05:622a:58d:b0:55f:5a25:9efd with SMTP id d75a77b69052e-560300556f9mr55329451cf.33.1797360715338;
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:42 +0200
Subject: [PATCH v2 5/8] phy: qcom-usb-hsic: engage HSIC mode from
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
Message-Id: <20261215-msm8974-usb-hsic-v2-5-f0ecf46d43bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2955;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/Ds3uvu3X/CHTOTDZXTDjS1VxjcFEdBO3jNb8dcVQqM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw9h9KwYZ5Vi2G4EqdAmFHkz+NB8DMMcF1dS
 WRwjbHlgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPQAKCRCLPIo+Aiko
 1d2/B/0YWg2L1F14Z5MXZ+w3BKEh5xJKjZNOgKDt9I6vUZnaBbR1osnH9Z4W/yTCmU3N4eNEdX3
 +i+CW4OdbxDcytLFFuTEG60C71u4abFLIsqEUM3VWguEQ1QToqMcECUxK7nTb5fMLtbZ/WGzK4y
 rHTNU93nilsBsMVIG3l4q+wLa2zxoZbvVWCXj1y7tW0p9cb1DlPDVqV7hGIo/npse2RQGT1TQes
 SL1Ef/t7GD67Ms4u7xykof/MAeS9k9o7NiaI/Q37SxLVnBg3WZtCSNBHyqXTi6OjHHjbI8dyCNj
 k0frPxpCCyImZyYpHwWMCfX5573IbU/Y0yhit4+GVFkuQbfI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0nj31TAtwhNp
 2oj7JDUk/TJHrVQHu8t0rYHqtQjXu7Nha9zO4LzCV1KSTAEwnkzH6sy/vKlV3aedGfZH7CIewrr
 bF4wQrHqySK9RDZntlB2CaAkXxVsRR4=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c4d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=0xrA-bSJ-g1zX4FYa4YA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: EWIBMP7i5cft7c209wIWQhV6lG2e2X0k
X-Proofpoint-GUID: EWIBMP7i5cft7c209wIWQhV6lG2e2X0k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXwmuargYbZtiK
 XXx3DTI7iBsuo0sJJvoR6eUpFRITyz79VgYFYjfM13ZLzlIQlgWle7SYrnsD00cVYaJO60GEtsR
 L8wq+PE4NaM10NunjEYAIaEDE8FKSlVG0+Ac5rCUNQQvQMVrLa/KNwmOYqxp3XHF2Mcb6nWBNnn
 D7tOwlp7Fz5e9VaKGHGp6fXn9lU7BNkfY3kqDg3cz3bygtXsRnMsJZfRuiGqDRsyjovchviYcHH
 Hwk7+d1YTdp4ZZVOff1n7kYHgx+g704zbOe4GbBN7wUTxOSQ6FQCsX0laUnN6Z+Awp8ZfbsMEHk
 HpaBY2pWIl96Rm3IUP2mF5FqWM8OZei1oLZvR4HaB/ILoeBZcPi6Uv5EWww2eBAZRybQa1Jirli
 VUwbPd4qOhkviNkTMOBF/S682fQLruGs7wND0V6VRSA8vjDhIV/QgaSjArFnsZlvf25lD51BebD
 DaJ3u6wE8p1Eu8rUZgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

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

