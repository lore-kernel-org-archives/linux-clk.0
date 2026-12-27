Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361223;
	b=o0o/VvJF7vnSEq8dRyNWPmEEfPV/D1QwhD8pRq5APmCVW+pA+RQLF9rf2ohLTvD661mt
	 NsQg+nt+QLPzJ1/5yYsG7MexrK1/YE5yqZ7dkynIa8C2Rv2CdDIZDnj0U9LxSRIUo8ZaM
	 /bY130TFq/l3Z7bbcICtwv5/2Wv9zQfJPhZkBwpayQr9bSBf0feZaDc/Sa5dbcjDB9nMn
	 1B92nysST4jQ8LetPG2OsP+pvNhpnVb61xL1vdOrl8454TCuKxKuXI4uM7qUDahQDGl32
	 D9bBgsp5m7Af9ELvjTe3G6PSQoXOgP6vXAFC24eIRp66l7INTc/qGTQQdHYCbJ+DULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxS+xRPRKmavvc7EuDPx2ZWhJNafskKfWevKWxwDsmA=;
	b=VsD4vEGBoKL4t7e0TBtHBnRojn2JOOEss7+mJaoCE9AtP6655dJ4A/9WEdgHSXTNMsQR
	 a+aP871VH7d4uP3EaZ1jTpKhMm3we20KnxvLc55aBKtLeu0tSWdBPlpK17w8NW1zUApUl
	 LeOHG+xFtowhR3rZGXTMEiKHA6Aw2A+4+sriXFgDjsoiuF5xZ9E5EvYhTcPT3k897pY8K
	 gcU+yYcaoPI12qPpPpGOqNgUQnmAzJZdfmbbrFj3rjHwRBy0/+LRmT4jPVM0Tst9ss2Iu
	 H2U1Q9Ix9Ld5Q6RkeoDYppJWp4dZTlAmkkmBC3YpDgDKAASB0PZCcT2g4jjy9HueH3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkn3vwA6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AWw78NPd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3DA606A322
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkn3vwA6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AWw78NPd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vRTp722367
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:47:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sxS+xRPRKmavvc7EuDPx2ZWhJNafskKfWevKWxwDsmA=; b=mkn3vwA6WWpf/AjY
	FqP5V9OvExQigbE7fmUQCPveQWeevHEZG5BTFM97mWkdVgCY08vkoa57jXP+lxEP
	fl4ZcPROe4GbTkWv0fIy47GqGZuC7qixMLFXu+ECgnSsI1kwSeJnmRHoPBODq/7j
	xdhVMKaMP/7EHQpNyF/yVVhCL0MjqkeqDwmavSdbnwV/INimLX4yVSrYiyOEkpHn
	6T84dm9DFq1ZbVuiXActoz9uvamFuKtl5ZC5zWibQ0G6erVQ7no/bZoakCBxp7Qm
	+adcj1/nI8MKFLxpr2xs/dt6oJZpAOe1YuUcTC841oWB2kCwMiDJUHgy5BPLUFcJ
	oipHKQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh28ht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:47:01 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9264e1e1959so65766186d6.0
        for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 00:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361221; x=1798966021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxS+xRPRKmavvc7EuDPx2ZWhJNafskKfWevKWxwDsmA=;
        b=AWw78NPdVXCZFgAd4h2fVUj92Fl5JxEys2Fgvl9zUOPPf5C29lE4HPAJVTATX5dy2m
         H7s88yTspS0UTD+R/U21A4yDXJd6S1Vp7hu06LfCs++ALBpGNcwugnJYEt9E8OSVtOwV
         Bg4nLYvNTIPUu778zz9oT7SuswNrrashxxaTShN6qlj7iSm9NxFSFDH+JUF0+nKwoerZ
         ty+by4mA5nVC7zRPEdykW9sLe1prt2iXX+ZAa+B81IrW3Vq3FfgQ+FPmyXCFfsU6N+Lg
         6ypM7iEEYFMwDdND+QaGCdKrmGsMReXIrWNWARC4JFNdFnipOEgL7yOdYdGajHS6vYme
         rK1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361221; x=1798966021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxS+xRPRKmavvc7EuDPx2ZWhJNafskKfWevKWxwDsmA=;
        b=CWAYw+iAZFIS5lA0lF3VVpmLkb5Vfg/Dsui41UVXTl0JnxiaWLArKQ5fSDyX0HMtOS
         l3fYOuR2oNe/pHYpH002qtM1PehEC4ysp2Vr5sLI+5UK1WDeaO5MHgzjf+ty4vV4E0gG
         V5ZIHR1Z7DHA9B3sWm+xcc+rRMllafUboR7tj9MCM/zxLbcjzsvZXL9QLwoHQBnW4Ji9
         t/cgvU6YlOr4n+wXtdLV4EA2euICviTaKfqfs/h6OjTqP7MBELq2Oqeg+3Vhh+dx1MI4
         3GHu8GWsyjFJ6fcK5JUIK90pE4XaX//9RGsBpDKblF0+EVTSwJQJqOLyZnx1WkouxNvv
         cFqg==
X-Forwarded-Encrypted: i=1; AL+hErGYVZpJTwPtUqDL6ZN6p+Ba5mg79cErCAl8A+m+a3cj1x6P8jcqAj5UoXhZoVJcAOzV91fuLMWYwlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6cYLoW8CtZoEXyvJ9RaROqKIEWL/4i6DbKLRQSyJHM8qXfyHH
	IsccLqa8ddn+r7Nn/kNTp9Uyh4gYlLOAVsV5se+my2Kg7CtHi3cV2aGfAK3J95F8VG9i2OgnLmH
	xsjIN0noI3PKj/cKDyRttnVl48cVd4+/lF96s5mG7dGQvGN+GfzGFF6ukh3vaAAo=
X-Gm-Gg: AZFdTZcInb4FupXXFJtJdW/SQWro/N7mi6aW2QIegCnXZ5/dloTX594njD/sXWrxU+y
	t8QiGCuGnFmPQ/qfA8Y8vFEJkFTb0vCuXjNrY6YtQVP3oP+PYXAivC+aUOLfVbyQ0QOI4cfQTLm
	qPHI5T/K0TDgMjDrfQxdbRhxHfQipPRAjpveN0s+YV4F+3ZREgvaHnsSS6uJU7+1+my+5qaL5BI
	HlYOEFteVr2r4vJ6kr0vXNcwU5FaNMlDy9ZZQ1fZromH2iEo/JJYDRUb7rW07OWvAlBRCALt78c
	ku3QR7GhKwY1Ac/8bSkaOC4J7sU/KKLjiXosp/H9Uq00sUX4vI36djk3KN7k9XwgRG9g3yIPRkb
	hWPYtEynjui3sQKcDzUwcxuWCNyvCJhMWA1AG2VKt4I26IgK38s/R6Ekq1DH98/vZI9USphcTWI
	E8w8uLcOXkoNbrPw+Ln7T+s5rl8OZKNADlpPr76Eqn0CRpXGm5H07Mb4WR0fNzavjM67N+Uw3D
X-Received: by 2002:a05:620a:44d1:b0:93c:2c0e:7ac with SMTP id af79cd13be357-9562b365f95mr3309071185a.53.1798361220600;
        Sun, 27 Dec 2026 00:47:00 -0800 (PST)
X-Received: by 2002:a05:620a:44d1:b0:93c:2c0e:7ac with SMTP id af79cd13be357-9562b365f95mr3309069285a.53.1798361220152;
        Sun, 27 Dec 2026 00:47:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:34 +0200
Subject: [PATCH 4/5] arm64: dts: qcom: sdm845-db845c: Feed the IMU CLKIN
 from GP1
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
Message-Id: <20261227-sdm845-imu-clk-v1-4-13d6b5290782@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2670;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dGy0jjwE9ItEpoPgLvwISa6fZZwriv8fMEPjbT9NQQY=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsw0G6g23OdjkL+1bDeVLeneGGOdSkBY236KSuZJVZbUIXiq
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrMNBuAAoJEIs8ij4CKSjVIfcIAIou
 fast9ahN9iVJSGW42Nb0kmPAUR/tfbja/su1jxcfuD7JFPKDt1/yH34qTlkwg38VPoieocaFuyz
 v2Lp/KcGKa+ha0DBS3ND13tHbWpRA8rc6hHPuxgZrEUkbSwzdlBN0AhVEcOWpLV35HjGSOBOlhs
 59KCrjFkqC9yY7/kHyo9Hxw/RjBNGA6VnbLv/UdHv8sEx1fEUKqPFkalpMlXIJ1O5ZFlQsedC7J
 kCMMUjIAgq5J9LV1AH6GzeZa0OmpfFK5adSWXZhx0nIIHgw/7HwvoEEGquRUM5qGCNa1+szwzo9
 0pTK7ZC+IzVEKseAVIr2p6fkA/oN3eJytY3xfDs=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX5HBsJO9T06DJ
 cmOzxLeyuuOapCbpdBZNEOCPSFbkQKa9h665x8hObOaseDU030BN9n+AgffJ9E9Jt8m6MYNddEt
 6sHvUxV0YHPlHTn2/BD0zwtrtGUbM8FbfN6RLU45nyEkpAZZngc9VM8DY0soNEwZELHzEXgiWoF
 CiJ+yC2Wn9O7F+9L64MgrjDBEeF++IdpLOsbVnJZ7VP4/dujSE2nTGcISibvropADzvBkaLm0EQ
 XBkQbh9mAThn6gi89BEBc7mgePpEJFJcJPi0f8klMWejvD/o5XJV16sNYTJZReao7M7mPONOqAF
 jXXLWwZnaF01yzmpSJqkEb3lzIamX3ZjLYPL0IRvQ3hZTn0Lhmw+h5XtBCUXNgmF04S16hUgEOj
 ACQCxa7moRBS9S0zpKwMWC2GHSWcWz5Ei8H/2oVjHLxMibHfQXUsbDgdbsUvXjEENn7PfyQL7XB
 6NA37ZReO8TIbb9+QFQ==
X-Proofpoint-ORIG-GUID: iQgmDvPBEjjxO6rP0pbmzxpD2wPuDM7t
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b30d085 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=yKphVstOWoZ4IPxrfLoA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX6tkLHg71dmmZ
 jmBwb7eJGmILNI1Jkx10LksJlY3B0d03x7ufHTTSCEZRkWmBCaaLp3LC6pt1ydz1ISkWKCMzZ29
 AucCGIk5MgtTxU+8eI9thZG12eQ+MhA=
X-Proofpoint-GUID: iQgmDvPBEjjxO6rP0pbmzxpD2wPuDM7t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The onboard IMU produces no samples: the SLPI firmware always programs
it to run from its CLKIN pin, but nothing drives a clock there.

The IMU pin is shared between INT2 and CLKIN, and switch 6 of the board
DIP switch (IMU_EXT_CLK_TOGGLE) connects it either to GPIO118 (the
default) or to GPIO78, which can carry gcc_gp1. Feed the 32 kHz sleep
clock from gcc_gp1 through the SLPI imu subnode, muxing GPIO78 to
gcc_gp1 only while the SLPI runs. With the switch in the default
position the IMU can't work with this firmware.

With the navigation mezzanine the onboard IMU is disabled through switch
5 (ONBOARD_SENSORS_DISCONNECT). The IMU on the mezzanine is handled by
the Linux driver rather than by the SLPI and doesn't need the clock, so
disable the imu subnode there, leaving GPIO78 unclaimed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   |  6 +++++
 arch/arm64/boot/dts/qcom/sdm845-db845c.dts         | 27 ++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
index 678a17c805f7..ca47ea5d91ed 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
@@ -74,3 +74,9 @@ ov8856_ep: endpoint {
 		};
 	};
 };
+
+&slpi_pas {
+	imu {
+		status = "disabled";
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c.dts b/arch/arm64/boot/dts/qcom/sdm845-db845c.dts
index 02cb29afb246..79c9abc1b691 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c.dts
@@ -806,6 +806,17 @@ &slpi_pas {
 	firmware-name = "qcom/sdm845/Thundercomm/db845c/slpi.mbn";
 
 	status = "okay";
+
+	imu {
+		clocks = <&gcc GCC_GP1_CLK>;
+		assigned-clocks = <&gcc GCC_GP1_CLK_SRC>;
+		assigned-clock-parents = <&sleep_clk>;
+		assigned-clock-rates = <32764>;
+
+		pinctrl-0 = <&imu_clkin_default>;
+		pinctrl-1 = <&imu_clkin_sleep>;
+		pinctrl-names = "default", "sleep";
+	};
 };
 
 &sound {
@@ -969,6 +980,22 @@ dsi_sw_sel: dsi-sw-sel-state {
 		output-high;
 	};
 
+	imu_clkin_default: imu-clkin-default-state {
+		pins = "gpio78";
+		function = "gcc_gp1";
+
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	imu_clkin_sleep: imu-clkin-sleep-state {
+		pins = "gpio78";
+		function = "gpio";
+
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	lt9611_irq_pin: lt9611-irq-state {
 		pins = "gpio84";
 		function = "gpio";

-- 
2.47.3

