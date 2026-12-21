Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833763;
	b=aishIjn+5I4+E9ewIX2nZSVULZzGCD+mPAdxAzWMEH17VKLC3HQNP+ddid/iZorv1Swo
	 6952qbPYXVBUX/mNJSFkz4GmEhmQtDGOAMxMAk8pLjW2G7w0bIuXDGSGkpSaFxgrRWJWV
	 k5vLtd0xSwRTJ54smmpID6KeVKSGLLOvPpLW1ToR4G2KTueVTgnGJNyqLsO71VVH0Gaq/
	 2c9auiDNcJtVROeptnoF6iQcHl4FolZQQAcJKS4roSlEz2d7ZOZ+xwCWouFJajTW/7Usk
	 Se2q4ypZIhmEfhbQrDfQyCpzVdJdv0j1xTdTQZ5POYimLwsvkBMarnk1tq9JBUAjPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
	b=H1dVaSOZ0vSh+l+4asWjDeCx2ctUS4mDlfM6/Lc6ZJYfzUYdFle/xlP/UYi9Isr0eUFV
	 rtjCAnyk8RFje+7iWabus5aBhN81W8WtsyClwTBA6lSMrsyvTH2E7juvII8hROrVcQ77J
	 Qvyg5RN2NtTvdssOQ/gPtRXjZntQUQpQex/xTE2QSliwaDJJlMODpkJsI/ibPZpCkVR6U
	 ntHF/6QWSLQr09tvgkFvCatRn8YRjWQgTVIV3J0hpAr+oc7D3ZJWmtMhP6Mui35AGSZkd
	 5HNVvyiuPJYWp7FdLXeIwHe9VC386n6hRwJdnJajNVYqdr69NO7rtQh71+NwSBjTKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB02EmQp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E8C606A337
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E8C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB02EmQp
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afV6350980
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=; b=TPBrV1BH3vQuBW9o
	lrc9IklS1b48DL03WePkp0bo1jJc2CoEWbW+xdtOjVoUubC/X8gVz8+jcLw0yC43
	d9GYBp3LJdqvax6KcMP3iCiE8md7U7gVswwnE4hX1Xv//73iyu2zV0TeAleA75Xs
	EeWGa5Rq8wSJab/X5kk/d2J0gNe8JWiLrhkYVkmWtj5XRMc9l6/dLM/PzUV2SMQs
	N0lLC9gPKuvow/xE66Qu1XmMxQCAyorrDHhVeCQ5KpXE98rHFtBku3/mEYGvKncX
	ZzX7VC3nvYQSjRkxbYjVYbhPpUddS+Icj+Wv8aw5iHfh+5ctqulV5kA3g78KD/jY
	gRRYCw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vq2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f533b196e9so49398155ad.1
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833761; x=1798438561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=YB02EmQpPuHSndhjMMm6SUwBJJYd/UTt1gRscARCDVh6yqpL29URvxYgA93kNs3qQ5
         ltLkHnIuSdWbxlP2tIEJTVb+gBziDXAGVyeBe6KpqkMjio1rn2ppn4aArY8W6ih6x2eF
         ePt38uV2M5A43BoBgPYAwNu6fZZ4QJTHrXIj3E8If/ExAvwqEnFHjr4AROrtmthPVWkf
         lSt+X2VALzvGFJFsGJz8/klyvtUdk8fiEgh2xG6Wv1kWbfH9SC2fQUiCY0MhASANaIbw
         ZjjXMpEfl43m/H1vQtREw8QXE3o+n3rUSH47YZVlQt8tBWbF7xB+FfmcIlRazrc78h87
         BmGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833761; x=1798438561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=NHtZLJjMdGXBXCyV0wah70gViuNJt1zVvZK4+shOEscylURML/jnvYq9WW3bkkZJ8E
         cFEPgwjvmIt0kxAJ76Jqwie0hg+cbenwNGNu34FztBg+MznJvM9LsXULZyiqyb4okPCW
         2RlhCvMeKdOmxaiFkv/UJZoTkzAK5d0VSUJjkokrW8NLUxO89vPuow+LoH3LDf8U8tqv
         PkbS9GsDUC0CLIf1K71blk0caYnkF/Kea5v/bNPAm1g1mbtUd3cMO9aAzDB2j0rkUWOL
         X1Cch3PmpKCcRt6QwK8jFTeRW0hCALlf3X3Yg1M87JW+7q1a3vM7pxxXWO5uko2iT5v4
         uqHw==
X-Forwarded-Encrypted: i=1; AL+hErEbXi5KOBzw5ffX758ZJqQ2pI4YMSw0BM40zw+rn1WTLvBnPRdcBXG7lFkCEozpmxLgyFT9c5vaaZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFMy/udm+dZR+byrE09pzTGGwMrc38SZ3Z2Vy2orft0uwW6A0r
	/Msi7tEHsceJ+h/gcPOWMQBF88KYqDqFN1ZaDx/6/3w/QHtEYG9EDlyy+w5yMrEcXVpQAHxprUF
	sRNJWLtpVnzyto54czYa+s1zitBF0wWvoCBF9axAHDtV8NdL1JLOCR2cpkopu9+s=
X-Gm-Gg: AZFdTZeV1rcjCn59FvGRxaC/U6UaohE72yhWuAzTTymwPF+HQco937/49Jf1KxiivWx
	1Kv9eFPNBVtq9w874xzivTEP1fMHGPDsT7+M2QFYmmTMJNxR/pb48BSL/A3WWIrziPW3xcS2pqV
	BdhireyXt2ee21YwZ4PfA26vuLJ4EF9NxOwibWIz4H6HBB3GjlkQu7a8x4fGWeEDiPXDOYvBqou
	EO39mxS8Iwe071yv2/I/0r5nnYlJ/PkV7Uat8WPoYDzrb66BkYg+nT7vQwv32xH8LI3jpohbl5b
	1Kg6nrRorIhHkMPA+dmnyfGgPg5oQ7HGpjlQltuBIzLx0cq2luQE9+ouLt0GbByLyP++ntjEfnb
	8YZ74ilVhNeKU6yiaT63TAz5bntf5zd3mjey6BQkeC81d2ypTiVVYJ0Ih4EkDYI32c3lUCdXK/p
	QlZpUiYB/s
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54330005ad.21.1797833761506;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54329945ad.21.1797833761102;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:00 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:06 +0530
Subject: [PATCH v4 08/14] arm64: dts: qcom: qcs615: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-8-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX2VBUQKnEkbbf
 T0O+RNSiOLouaUJGsWM2gS42XZg6HAgntvbY18dgOoQrhqJ2MzIgXsCrraXUMgIW38EhkXhMuBp
 zn7bEQEWD+4i+4yPeOKtv0cuOp3qVZ4=
X-Proofpoint-GUID: Gs-lQRtQkXql1COzQsNzSnrEK8KxLB92
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXx6TVfyCHtFCd
 DLuWf1cAGpfs8YH0sYw6yy0WvKtrnEws0Cv5jnc2BN08JGBQZzUGwNOy8lM4LnwFPkskkZf35ku
 NpU/hjZothGEzjBLqIveH1fNmS/FCbdiKx09CnTJyabaUYsv9Mhxw6XbNU4XTI+CGPlguHwVgU1
 DkGyNpAalThnsRJ3bxfdlE7sTSblHBQT46ZK5TUtQcuMY4JeHETJTQV2Ecj+jQg7GIxXSEHqqyJ
 8aLtWSj1BdhqvYEELC07VWxOkiH1gzdKLirbLiYG7HtYtCtXgY+OgUGoy+vsSHZ8hsq71Y9Iu/x
 dXFEk0hISmGHQnnfqLM59vyq7IQTlUJJMxmPIrO1Qffmt3ehhdFjn3Kmf282cdoNFiACRvrco0p
 4pF/RDKPLKU2JXJRF5H7/ldIxLyfLnNY90gXSK+34bbIHsxd0iaV6WkBpc8BiowKeo0TkEFjElA
 kzLDpn5dsXYpxjmzOJw==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28c422 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: Gs-lQRtQkXql1COzQsNzSnrEK8KxLB92
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS615.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio29.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892e7aa65296850816dc9ebaddbe3af..a6f195509ac2e27a4862e49e82cd9a0fda67d153 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1626,6 +1626,13 @@ cam_mclk3_default: cam-mclk3-default-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio29";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci_i2c0_default: cci-i2c0-default-state {
 				/* SDA, SCL */
 				pins = "gpio32", "gpio33";
@@ -4031,6 +4038,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs615-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		qspi: spi@88df000 {
 			compatible = "qcom,qcs615-qspi",
 				     "qcom,qspi-v1";

-- 
2.34.1

