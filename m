Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833796;
	b=kyed4EBrAlyR90u7dJ8htnPWWkpQjQDLIbTa386xMUX27Nqsr8s1qWdltcjmZ5JQs3ef
	 xtwhhnD9fvWap5oOr8l/8v8t/eyPSja0Mg/RIUEC/g1IiT/L16winl+frbx3/3htiJH7M
	 2SayLrhEhP6zBKT36I3KJuKZKukPhZdEUiWT6+M6nwaWfnwJ7PUy6OnfLXPU/Gk16839A
	 lYnnWrdRvCjE9ywjl86srwF9LF9MKV3ptyP492g3Z6LyNklLNh3D4bXt9jnZKN4fxCKhR
	 vHTQc3ZD+NhRGRLXuYDhckY5uAOMzO6o3iZDt4hMY7yK+D9ZIU/RBqYnF2WdkgNqREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
	b=V93TT5vpaEyrRbicUBFrOvANUamFQQGangElsHirrFT82JqiAzsYzXqoa79ZEPic/9R9
	 IOCcdmadza6SHdVFWE8FjLlkaD2JebuGKXgbDwDJnq7TCbS0hS8CCLeorY+/PTM/Jxa5y
	 BgkPa8sTbVjGCZeiz0+VJal6dQAaqXomFqn18uHSL5kmTfRcQKbdtSElW5L+NFsllOX9+
	 T8q08jA1CQEuWGhtCfhwq22OYkm9EhwvCqklDDI8XJvv4fjIAJDNF1t3bp1uuRIFjo1xb
	 LA94I9ODgoXHlf+cjDqG8rsuS/OwxhVB0ZvOS7QYpPaC80WmjlRZPR0Mex3cLXbo58Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012C6606A338
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012C6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aZJ83666138
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=; b=VcQmSQxCqkd4Z5Kd
	WS7FR/k3DnNxz+6deUqC3OWNJKtlNUkSsxpwLT7mX2Z1oOZwoNi/OMqUVVCa/coq
	kxBBzZ2sXL6XCtGhPPxZu7kCHFH8R8Q7uenINANEJkFMOuf51JYReIH4O0AfITgg
	eQb55kR7ysk9s1bj43p8nkOznEeIplD3EQg5MiJ8u7CK/XQ3xnwqo4AoPVjs33eH
	4GCAJmXpcrc7uFPKAPMwFULt80aIwrpHp0VfAjEv/RAVMG0AGJ0uc2HvSTA55A1K
	apX1AL3QG7wJ444+RzzjocFN8F6e12ULHlmJEIQN+G5laxTwoWH9yMSefVoNLXsM
	mj0TuQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw8p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:34 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso36228965ad.3
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833794; x=1798438594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=H9oU8q08AzKaTScjwjG7so41r+sEVJ9hJ9oyhPE0ECHE59TMVQhs1HavooHri5V087
         h30XBIpoy0AgK7WqxZxnFPBLhf15a/sMxXoUnTS3c2BIdbKr5iIOq9dyBX4znCAYpcet
         M0yFamzWDiv+YX7abto/xrYW0xVf1HPkSCA2N4mhXtEGuotVNumpPQvvXyUdkNLBF4Z9
         DtGM5/CSobpUo3y9l853JmRJWKUt9QwamKhbqEYq5J2z1T4SXctWVFB5zbPGP8gfJPX2
         n7d8Al1HxSdZrhs2WPs4g4jJLQjbce6qOVrnYRkRnB06BSxTxyI6T0n4iR39+7WSOUmC
         7n1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833794; x=1798438594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=FODc1r3g5vv3IPSWiU2zQxvVtCxE+0vgP5V1sq9e441ld7EUGDgr6t/mmINPKpQ7rW
         tfCXDXgJqWHiVbJ0fLlSmCZkWzNPDigaCrl4mDMbMXT/FKHPVduFvdjx6UbN9GFn3EJo
         z+nutSRqhiVPplWkwvZmz9540wZpWvFT0nTMr6SNlmo45wDH7X5nmdRI9vcVs/Aapfrf
         ogBUzXSu6TP9JyoCksZp2cqLgLLLKfmF+FLgUkW/fmOnNnwyBFqVXqNWuL7Qy40UyAVH
         P2+t62WW2sEkBeYk9SKe1hNyD4vLZYVZKuWzjj6A4494aLE+1LrHoJ8SWDiBmSqUlrwH
         OEFA==
X-Forwarded-Encrypted: i=1; AL+hErG+hxyeIz8GsDLh6q3GxB+WGTAY7VqNO4NPvFkgBuinkFFXNYyi/Z1YLqOobMjCvI9BAcwtpbfrpFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5TGYKbfUc0ndLNnbpgkdSD2/nfVSJZnij2BPsyDYIQ3khjG1p
	IBzYgD080gom0tntRzt//gNGSitw4GVWufvO2rZli1JJ66NjWGwk0hydoe7GAsSNE+wiznBmfRQ
	Ps0kPRheWxrQaG43jsTvdEAZiAyqU9hoqGnL1MUi3h62ZFsp2anEIT3oGRRZG77g=
X-Gm-Gg: AZFdTZf5cq1qrX9dEsoq8rgdD6Di7seMdzJRHPnaQD9xd/glCqWvnM/C3cUC8eP5TnD
	kFRf0hfZJtG53kEjW27W3Jqae3IWEXNhRUO96VhyFEdWsnX7sPPEGZO9cjT8n/h+pbDRufT/Kdz
	fTpxln9+ikm9X3wzf5ckNV+vN4cLpRbUSiZq1JtBacauLOOPR0BuITH+g5hueczId2HKTHZ12OC
	ejJWGJQWRESLpodBn/B94vs7nQrsSvZzzl/oftymu+A1F7d99ku8rgG3S/eF3bLOSaUT8RYw1Cr
	8qS435iJsWvd08A1MwgFoDj65LNFELiAjEM1sDq7aBuYfocYBtho8Ql2U4xMywKn0KwtJx1jYep
	826iBtjIPDqqnv3+as6F0jsiCRplz7sgssWzWi6kWj9xtCo2TJVWCzheGsujkuIlw9iYFMD7B7V
	5gokaF3ySP
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082425ad.60.1797833793848;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082095ad.60.1797833793354;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:11 +0530
Subject: [PATCH v4 13/14] arm64: dts: qcom: glymur: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-13-48b583f54dd6@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28c442 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: -GpSsjn4Q6BpHWkSFOJ87Ytn-oLHUWVS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX3Mu9HIQo+eZ3
 sa2jWbYsT8ds8UINTd6HpAOtciG/ssXn5xN7kD8zpjP/J5HqVdtL3bJ6yIv8Z09wG0ASWi1MqTf
 pcoL92flTybko54evhB0KDVM9P331kA34b1pF4phiAMIp2VBNBoMRpjB5o/dGSdr5Ufe7mkzZHG
 wngeGMGnk5nI+kTGmIv0eD58QoaaXjI/zvIoXB+/xVuzOxA9A8LIjFU4AqTOHCWxYoq7EEQM2QY
 25v+KE6C6mmsziAqKJefdSymTf/h2rWTB8vb/LdFrj5m/QkYHsEBY8fOMYVTYUv+Bv8JeTXdcFL
 x3/xBq2x3oTPX/DSXarwXMZvm16HD0DNbhRulPN/VXJqDLwKT3ISoJ+kjOUB9eOm7fkk42Mu8Nx
 niii5iLW7ZINUw7ncF1pV7mUInSFUebL9Gd3mRus8DFofYZylunxfB0Uwknfgu2rrJBJ0dS7cml
 y8JMb9aNKQ21zaWAq5A==
X-Proofpoint-ORIG-GUID: -GpSsjn4Q6BpHWkSFOJ87Ytn-oLHUWVS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/TcwlWbIus2C
 sbCylVHsEBH44G/KX1HI37iJsJfq04Jr43ySe/wmhxZv9y1iMcOPirXaNz4UXsIUacgtG0OMVMt
 BVoRIb7e/kEF71gI2jwb1OMt+SB1p0E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Glymur.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f4326912f89fc24dfb151675aab07e8..bd12b98eb0a7445a33c043adf982da0df882c7e2 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -5077,6 +5077,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,glymur-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		usb_2_hsphy: phy@88e0000 {
 			compatible = "qcom,glymur-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -6418,6 +6432,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
 				bias-pull-up = <2200>;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c13_data_clk: qup-i2c13-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

