Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360719;
	b=JxvNUtcJv8fE70OTQ/X74BN3DL/qzbq6z5CmHnKcASnQBUQ2IfyAE8RdYbPfd8Jobah0
	 iwL7/4pnFI/OWWPya63zZpWSsbpUPYRbZAJrVJEUX2TYW0FIK8Rj9c90LofJZ9llX7g0X
	 aeTyIlXWQJ894HBTAa/URMOEPS91Rxf0LoawVGjwQmnnxrqvbWe7AKUXeXK3M2sN0hhBZ
	 cD5we89XYozfy0bPQO6q2MG7fRA0pw2YLQFOPD6mQEeGbDmkwv1Itm/jgnaswcXbmhStZ
	 foLkaZZK3W8DqI+9CmAEoq4tKNT2n5x3pizxEGf76mI5kwRG0aq5z28RGWnL/eOrJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
	b=jRXtS2BgcFbd+aL6PCOtzlAS04oWEgnFNdBMlyH6gT7ttZlDY89Lsy9q/D2fiVExDS/M
	 5Dcnn50JIjzCo4JzUNpjJ7FzD8uPUBYvUzrgFQv+IJKLB4kGDFXNyGTi3iulFdxA+ZEEc
	 LQSZVYfo4kAIcG2qigCJSdA3jY7KKpjgjUmI3edckNl84INHDNPphKvraf/8m+Xss2bSX
	 6WUCyyznaQM5lgNfv1bsGTan0g/NVAbWh33exv5vsuyqaqENxm7iSEnFgYeI4CiccGjhE
	 lnBXhxWuGoSuiQ2a9ShJQoLPHHInxNBzPhf+qQrtTxOj0FhWZcDQJ/aBpTHWdmnholg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X0c/UBiQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icKj64mz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ABF606A33A
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87ABF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X0c/UBiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icKj64mz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGx0393110074
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=; b=X0c/UBiQE8nnTlZw
	o95R3oQZgFPP5vjrKmfuCu619Pd99MxwHKV6YEYGmYoRB2Oc5Fnyra8l6Ivxo7cN
	29P9Mz2M5v2pCbohqj9ZD9pLTzTzPl2D1NbESZGk2GL1gPQep+NhUHxPhTCXvn4P
	miWT21LWfbeIFpf5NP0og0oyVXhTRXv0i20y1i5u7N1F6h3OL+m8vheaH+/6ZL6K
	vrrAWCOKz6/b55ofQOv7723XgpELoFMOMYpe5Ggb0pTzwQN0V+JSQIyPF2GwjY5u
	rkZpnmns/WKOOrgmLzUvDgWl1SbGmtAxiLuQ2YkHkcvUFBL12Kxsiq0aR7+u9xg1
	7iyQaw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43h7b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56025714867so14798771cf.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360718; x=1797965518; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=icKj64mzgj2J7Lg77MvCQR6km8bQlEpKuhUq4eTqSXswC2L8JkJyuBrTn99+P2tOAd
         W47r+UuOZNRf5XyYbefMgRZOOk7wUccX/9pUsr0aYafh89Dj4TvC3TDi7erDsFhkPwcn
         1iFToBt5E3xrk0BLNI6Ifu/y0jhW6XqQLntb0dZpsF4ItBPB3LRQesnxl50fyu8QD8pk
         VBx17KSa3/mgNJkCK2cisviYu+l/VAzTAqnWu+r2S5IzIoZdYDj4OZIQnDlNprerYdSr
         d+qHyuzUutiWc4sR1mOU8/XtjXthsot+7lNGZuW2I2wrV5kzN14aNabUAkdMdpd+e/Xp
         MyIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360718; x=1797965518;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=dzjDOQt0JIbiPhwlv/6gcmXwg2PWUCuzA3O0W9oL7m0g8u1FrFYjKryFKOs762b4r3
         p4bh9UxWreaWI95oyW7cVeoLzKUIlIN5+QHQYQsSmlgFYaWNf9smTJfeJ/bfcGxtG5AF
         SvPwTOJjOobK0lssZSyK7grbO2xfqrVyZv7TAG0IcvnchUMf3KN+FlzUmQSBoCz8e9Hi
         6MP/mWWijnGnpiZhoW5Yoqnsb0RzaCnMCFLx70n3jC3xRXfGuyXrfD2FIAKrMabOzeZ/
         qIWUoiH/8jPKfIIo+l959FuaB+m8BUW0zpLz4nUHJvoTVBPxOLSuURW8IXjXjMqoXOIi
         gVLg==
X-Forwarded-Encrypted: i=1; AL+hErHYBBaKj38IVNZLDcAYIUF60Zoz6FOLekWqbu9TmDVkoZbEunJPN9zmgxmIOAZbAVXBzNJXzWa6iaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7wWl2TnfqL5ZOBe7qF78OndTUkOX/re/T5mugSbJgI0nYQxV3
	wmXI81kRtOU1u0CVwvganjG1I21jzXr3qmMh1pbn+Qiy5h6pbiQbOvI/t+oHD1NRmyPEPa2bqk0
	VSFpH8jcznPxTPlJRmgWDwCPJkaL0P7l+mqw1J0Gl01z7dfD6qE7DrvaBCxYNcv8=
X-Gm-Gg: AZFdTZconuLB/OQic+8KEG2ofK43nINsZEjDoxmpCyfJt6950HuFCpxUONw3dG8Wz/z
	b6S31E1NUL0URVt9d9kUwnsWjm4LMQW3n7N4xMEYP2jUJAvmeKwC+OSiu9NOY5lTWtrAYFH05O5
	UZeGeoRBJzImPiBWtGdc7goODQBUloV9qAYrF1/ggEun9C7twem4WdzT4YuYuC96puOxIfL6s7Y
	qF578j2NaF+Wmd9eay2b4wTzKm+60S6G7Js/1hSw6V69PdIOysx/gVbweAl9HfmV5OqeeySrHFB
	fKsSqKQg4aotkrZLVRkdU0yi3F8WQQxUTDhi+O2MPiqwCATyorxD9GUIq4xJL5d+kzoqgJpcvYz
	axMHweIZhKai1qq45lz1Lgd98g0kEQREykAscaF3FBkO4L9OfHI4jktxErG16FcHBdcLkDxsQQS
	G2UkbLtZYa3my4lILj7B0M24VSZGTx+0tSn8fik98nj98gEseNnxxBN320g8jJfKeyWXoKwuZb
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801691cf.61.1797360717567;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801271cf.61.1797360717104;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:43 +0200
Subject: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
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
Message-Id: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1032;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=w2ar7sVX2fplDj3CVG0wRsoFIgwzNUFpbYWyRB/PA5U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+PL6v5zrijEbQGps+0bD9bG/Ojic13XC3H
 B9gR8JSq9uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1Sd9B/4haE1/JkLF0LHNv0EHjHSvd/NGyxwSQ63SjtkUqWgaRR52xlcQmG4argla0+zu7o8AKuK
 f+5Esb4hR+SF+Z/UkWXMgWzKcznW1E/NLOmEUYJqIcMO1h2MQREvzUfwGfp2yPHMXKFwGrWAGGM
 afl6xSgC0iAD/hZz9yDoddtWk5bAbJJCcUogXBoVy/3BgBgio3czD3TyjXGEK7qPas7EFB7btuM
 GYUwIJ/8Pv4r508mLXhjGv9XO5qv6Ivf/b+HPnmdDpXPu7YrL21ugKU5XMfAH3pw0sL9ZisQ49Q
 FXqnSQBP5JEhtpQoBe6Kykie1OPykMlcopJbMGj6CBsWe1uo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b218c4e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: eGLxdE9HrBiprklhWrEuBcJ7cDwexFVW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8RrFTFAEXHFj
 cy2lbQItKVf17VunS4jOP4+2ITCcXhLglpcQPgXl/5WjeU15wTscJ82eWA3db5d+oLYRTlxKSEz
 HXH1jJ85A4GyyaBU17siDHdGhSNL1jzZaDngU/iUwVAtIPW1ZRcA8F1b2bP1yyBiu2vCDkTAmnY
 tiDC/zypQ1roSCmXvRfeYkVqXALLJej0nS7J4u3ciTcds3VCFs/pNzIueWnUPNN90ORANmiXsn8
 bB8s8+L3Hj7ozt1YPwrBBbwiwrgIqUlroYA+nybHpB0cGm9j/nG6oa/5e2jG3TefVfxmj1Mq6mN
 tBKJccLAd89DJOySwFensdpukUqd9N6hceDCqYYHP8KsvldsbF/7KOaomdm16ZxO2Wg14jf21JD
 akSfGpKrTJfxSmXs7HpnvuT7rDXr4TydCdzujXJYz2cRb6XabizxTJPSTo9eQyj39Urf9Mc8FU5
 XsWZLSuzu8VvCWBXtOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX744YWY59WjKu
 EIuitu8Smanonr2BZlLJDNQ4aeZbAPt/mw/wCmDQy3NIsmEkt5ZmBzFLrZ0DHzxykS6MsMUtRTs
 oGv3ZmOeSnjmhUKZxCDcIUtqIUUQC5s=
X-Proofpoint-GUID: eGLxdE9HrBiprklhWrEuBcJ7cDwexFVW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index f427c92eebb0..4c7a46e92d13 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3

