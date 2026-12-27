Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361225;
	b=q8UW5S/fNZQBOR5y8t/0zTW3y22+lIKqeP+p4wpPeBm7E6kU9OXjrII7RSaOOvD835tM
	 VZpKyaxaHlSolDwJSxb4pxbwG86uiNMKL9MFYskdcGNVNojau4rJlebGO256vWJPHE7lu
	 kshYI8JiCJSEZnbIpOapcdVorTULeOmMpi8wdx3Dh++SKnsotiHoIqaqkmX1dgZnL1SJb
	 NeuMjZNiWrs4ODd5n7AO+9YJhHywL8EXo/uyQI8+u2GpS2eRD0mQUNkAGSKo64nKpcWKd
	 bUcr78S5U7s8v5jbA4CaSIGGxZjlZS5nb9h4CbFVe+5H8FfoBQ8W+EqxvvY4M6FaHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
	b=UiAYSlcPd9dNhhPyhyn4bT1ZCWPml3gkABM8ujmAeGaH4m84xRIiQY64x80sMT9T87MF
	 eXL3eYu/9RzUlpA4OoiX+8qxXSJAztI1QHR/rvDDwfR8FoaUrJSjKHlcey5mUBT8CqLsr
	 BPV82xJGqoQRj00h9AFMM6qDpc1H0EBBFgVjzAyafZnOivwflcOy3q4ZKcRf5b1nSdQxK
	 asRZ6NBfpiTp5YfLtUugFcrJgj+/mo/oRuqpIZDtfdmmdAeAkTxueIbW4MUZfW6u6YrBG
	 UyTcK29h7N67lFssV8EhJfBu8x+v+87SeYAe+BQAm0vgALs6rLox6bdriT6fTmDWGaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYcUNdG1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0riJV0x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CA0606A323
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CA0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYcUNdG1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0riJV0x
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7uoxA475234
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:47:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=; b=MYcUNdG1jK5mgb3J
	T/GLr0iGc+CzjRpLPWevcGMstifMNrhaLUKHihIY/tIWEY6hm4igXLnx+f7G74P1
	8+coArabr5ZkKbmvVlBeslDKXmBN4rvHtWdLJGFcwOvBI0dFrmOJwbaLcxFk6Bzn
	AQOHNjSrjsB7kf0Bj94FNCFqJKOgFlqiR2pcct35lMLoA/DghgjEhBXzH47HfRln
	vQlqNIOtxm4+1W4tw41Bcz3YsfUDUn4mSgZOCbzNjQCkCcpbP5YwQsbTrcG4MzCG
	6eIdrwicV5a3kQuXyTMu/EI4FUYv3G7C7/lxUQfZryDxCxj8u5UyG3hlkz2cd/HC
	Ymzhsg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39faagj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:47:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9538d0fc59aso932605285a.1
        for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 00:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361224; x=1798966024; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
        b=D0riJV0xZDLuStZ+bYWZwTog6ixQT2SBxR0s/U4rqZ25qTQTP5NePc1YGmKQW7006K
         3tWZdFa1A1JJwYDoiQYNuP4gaTwOs4qoIPgDujkGBxfTkdfhgEzibJ/LBmpEzCqUEJcf
         REVcYcFnNvS5btYdHCBkdPU5QwZg/f+7aQfsUjIPYG+Vo4vzm8Morz3IyStkMy8de4Yl
         rGbwDaLYcAYOtXNlSnD5y1qScKUXV++CO/5JRw/ZohoXJn7XnL0uLXbJN8uwD06Le+1I
         MKqiYdjQPPwAVm4W/7FMTT/FIVnlNDp5syAJSMF3LJ/Abbnjb30AZFgkFxh8Hj0ZSN+f
         +LEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361224; x=1798966024;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
        b=ANWiZu2tJ9k6Ht0SSJ2yV1LtYawsf8jZIHGu/DhWmri7Xp2QHp8ZH4hp0YnweYCq7M
         yjix87viwts7SWDywiUTh9IWZFLDu6Sm/kUvdtUl6NENqFS9kcveYQGnT9adodDg4TiK
         o8TCRZrHavDU3V+YmEFGE3b7ENt/vZCM/d3EtzAQpBoIlAzbQoiUzcorPn0VIlF+ta6e
         JKngKpUJEwgOaOToALrMYuhCIedmexE+h4nG1CA6mSayl35VJhvXmqVQQ1wDyHFe6z6L
         PzbxWdEtbG6PwhkdpJh7YK0swgL+kBP85jGh6FNTnQ12gaRrB1/NQ0Pil8L9xOvW/zcx
         Svhw==
X-Forwarded-Encrypted: i=1; AL+hErFSRdinQlCLrNr4l5uBy0EbzqiCQyKWlvoYNZy6XOxF+VBgX59e/IUvBjD/xzj9xz4x/QUK5W0epBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHax6gATxsld/UCX2HnTjiQzvAVLL5cSPaJSp7GqdhSrSp1MTcL
	T+VnzDCvk11Ge7JzADg/h+RetCGeQXx0WPOMqLhScAMxO78VS9Gw2fCKGXl/RvrD27lOTIVD9SG
	UMklsmGD6vlAdBI3H9DXwGBUmk2IL0I1fvamg5H8LacAUWzvJAjd0dZQBHIqCm8E=
X-Gm-Gg: AZFdTZfbWdUU7ydm4MKNhrMtYZh1M71NEB1RxehhmmqekdcKGekht3BIjWxXvLQkPWZ
	TcFKLLx5T4I9COzATIuZ1qfYIUfxj5QFJQU+AEmzeq8pbxWBiebe+0Wcqy6qnUZcnuOLJpTht7O
	bGxPQQy+e9yv25IP8Gxhz7uSWwrHB1KR+HlyEczUEUPJTa5MIP2O4e4O4sInb12woxvWFv1KdMC
	la080lgKaBP3L+KHf1ZLz4LGO8giC45YNnFSGeYdFfeCbRAO2tmPKv1qQ/E0tEee73BH4dWLJQa
	G5i1eeQAWtXbSH2F9W9cI+ZJEJcBNuMcFCN0fbCXt8jgCy8rd7ZDBdYtugjJg3CTmCs8BvoooHs
	JvPD8eTwh5lopkPQU/o6bJNq38X1fLrEdaPUx3A5DD5NkL9YTnfmBdnDfuvgqdH9n5Q7cAM7JhB
	5z83Q8UUOtFmVrYqVui1k+/2ljpszgoPAmw4u6w+TlsOYWRhDJ1tsU4Ylt+to4FpwHAvrLrFkM
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2927378785a.58.1798361223481;
        Sun, 27 Dec 2026 00:47:03 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2927377485a.58.1798361223084;
        Sun, 27 Dec 2026 00:47:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:47:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:35 +0200
Subject: [PATCH 5/5] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine:
 Describe the IMU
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
Message-Id: <20261227-sdm845-imu-clk-v1-5-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1525;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t6lX+bIVeaKJflx8MaP2ndH5TmGqbSdsuvFwa8NzaUw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBvTqrkUIVXNCSBkEDL0MQ5xi73sQsllPH+p
 sUhD3LPnxCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQbwAKCRCLPIo+Aiko
 1WWWB/9ecyvGUay6+ZkFP5PE9aaiTyAqmlqLc2N+bFLvKlRs52kPcLkKfScviOhLt+TSPSWUr3Z
 Tpbxf/WbzBzejXMyGX3hd1EglzOQnLMAz/pqp1ApAujoL+zFV31uosD1NJSb6lKqImTQutw3VN0
 XH1FPvvEPtXvER7ayD+o8Fw2jwAZ2WcOxWC9nS6oHrn20d9EwGPcETnyt+NSo7P6Kj8pOSXJ4o8
 ab1jJB2kYikEkG5IzVLAP6EnVWb6lbm6Frb4x38tg+hgwfpFozSGr2ODv4axKWcMhbRWIMlcR8E
 8+vPjApyhMZHfJuaTOAdULNAPdZDRbX1FiNJYnGJulfUyxfT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Og21FuXlfA4o4_MMmEmR1YV7Ubo-1qAP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX89czhmc4qH/O
 1nDSKCemqawqN/A+WYxpX/G1mP7LN+0diDcH7lYHe8zshBaj5TKwyJpz0QW83K8IJktYRIM32ie
 edj7LYDDc8NQ4h6fUlQLGw46lSROkMoOSc5/H10l1HuH/WHtQ1iN3nrzlxd4Jk9ybFXQDAZsVGk
 RGx942hv/60a/3efAtcEd5jy9N75sAVFjM4u46Wynl0Bk5QWGQgpbCxV9xgmdPhDjxa6fdSAY+H
 rJV4owlzLkAhfeCF7JcGNedMcGY6Uc0/pMDRk1rJ+9ZTGrWs6/p/75SlosTy/6soPQHSu1b2BkL
 D0cWDH0oP9jPEWHaXU+OroQLK407u+mb3Hzpe8z4UaSfi6/ejECQGt5ACAY0Klede5qzxM5TuXR
 OLNVguzSS6vTvM1k88dPQBQTFs1wp0ox7eNLKPVcuj9IWpD/20yfKnG+U1YvJU6EmgheOMuvNMl
 q5PBxIargrR6kRFdPJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX4qKsbACMzUIB
 0h007hLhuNW49//SuCctuJ1bmZUawBC61fCNBaPYnw2tCz8TuwnRlGJVTMB5bexk7obyNGl68RS
 1Z1l5lJdGhEgXgw8ripDlwyxLN3Zc20=
X-Proofpoint-ORIG-GUID: Og21FuXlfA4o4_MMmEmR1YV7Ubo-1qAP
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b30d088 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=9CCvu4nUjUr5VqY3dH0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The navigation mezzanine carries an ICM-42688 IMU, which is not
described and so stays unused. It is connected to the low-speed
expansion SPI (QUP SE2, chip select 0), with INT1 wired to GPIO10.

Describe it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
index ca47ea5d91ed..80ecfcaf85c7 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
@@ -8,6 +8,7 @@
 
 #include <dt-bindings/clock/qcom,camcc-sdm845.h>
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 
 &camss {
 	vdda-phy-supply = <&vreg_l1a_0p875>;
@@ -80,3 +81,29 @@ imu {
 		status = "disabled";
 	};
 };
+
+&spi2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	imu@0 {
+		compatible = "invensense,icm42688";
+		reg = <0>;
+		spi-max-frequency = <10000000>;
+
+		interrupts-extended = <&tlmm 10 IRQ_TYPE_EDGE_FALLING>;
+		interrupt-names = "INT1";
+
+		pinctrl-0 = <&imu_int_default>;
+		pinctrl-names = "default";
+	};
+};
+
+&tlmm {
+	imu_int_default: imu-int-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+};

-- 
2.47.3

