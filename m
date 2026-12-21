Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833769;
	b=5sxVnHqgHptEhxDFD9Kh5IZmG6L7VQBm2JjDBOPVSeLMJdOkM91Z7K1eb8WA/RoYTJLz
	 ceo4dMNsyRzRmjQYAFBZlLAkFLhNRHejRbu/i11RyVDkbCi47aOv7pogNbDLUxpa15TOK
	 EfUlmGPtDcxCzd5PuGdvN5yw5HTby6v9F4FbOW8f9u6jqvHi3qA9c3XvUiQczt/eMg+Ad
	 IA/oZLKzvfzYmD+8XeRzLf46b6xv3GzeD/YHMxxFNWoG0SzbHOKp8Wc7OsYCCP9Gh+ggv
	 oq1Bq8XOC7iSjItvL9l7Lho4sf7InoY2FmA9xd43ytm3/wrgBlBOnm0xh067gdvyulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
	b=qYERBKDHPCth7QMzjqZCLeaIuyZSWnmAM2+wGAom0Q+WcL+EKObvg1LhzBI9z2lEUc8z
	 WfYkO1fv2LNH0L4QzAqviCrzQTb8a/h7JshxxVUEKZy/nwbLQkZ93cjvBQCkJ38YDaP8j
	 dA9lCyzkBnxq82/cDkHB4XX+rOMsCDT0Jy3dIEHhLyxfqw2227/f0E0ENozO7DaCX6S9j
	 BvomhyYbIhk3LTwfB/UC7bC1NQqG1v7tjFrU3U2cAuRIY49QkRs6Rplu1tDwgru6EouO0
	 Y/uodepsDDPsIUteOMMnO8ytlyTD4gNYmkPlOcQPtOW1aux5jGTUZ+hqKyHQ1+S7WzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrGltxQw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAy+AOOY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E52E606A31A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E52E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrGltxQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAy+AOOY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aehj350975
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=; b=KrGltxQwSUdItAuF
	rJHHvUfCbylWBjBRxTMmKX1a+84E/iVA65CsNtOuQ0BQSulKyZ+RDKJmRxT9aFML
	9XD6XLPF2dCOeTD0W72QFNsNiE4yn4FVvump/6wiXNBKFJa3zBND+Q2YW1JwTO8x
	xDN51xvz/VCT6QIRKcjocR0N2oagjmmwkTY6Wz23QvssvUht9+JkfDqOh0VZkIRX
	a+zV9dYLtAy7Ob3XPbRKi+txEFHfOp5V+MFBDWVFHtMJoHH6ctgh39ZqulkVN+RZ
	lFXik7AUwpMPsBqUVLEfpLhXQI4lWMdyeTMhVCSSEZESwDMh4JZSJf8SlVL+IUJv
	jr8pBQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vq3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f731a544d6so7354295ad.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833768; x=1798438568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
        b=CAy+AOOY6BZ2uCScmXO/d2+CmtJpM0GYt8HYbxU93K/XERQB1qWarjcXiShgSVAD3P
         ReD/L3/wmWTBtD/h7QZBMWw+NWQJ64qG1aYwPJt06eKBTTiKxDYH+Pcq5q8x6Zp/6F5A
         pbQM7cyiPrLBnx5oE4qBWoQu9tn9lOOP7b8KsuACntnvneHsB/YOSBDQZ/PugETgLOfE
         7i47QkPnN8scW52E2eR9YhAaTfx+dnBnnxi3imaPe8DtTKwGBzDMZYMis6iaD/WKTEZn
         F0WGmH/9XXZwICllXA0kK0kkOc1Oub44HA9tpBH01n0JBRgaFkimzc2ogK6h8pSSrrAI
         EP0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833768; x=1798438568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
        b=pBJHwlHJWL5v5Oe2O4MsRV6kkGTrSgsitGWF9QV3UBAj1GOAKWkypnCIkVebJ4Wy3v
         x5jJx5zSCa43q0toVBhS8IkiHbd9PY5TvzgUYH5M7rrkgg579qXiu2N0vuGevo7GhZnu
         tCVFmxMd4rx/hrW4ZDBkSg2cW1A3IlO4FTeQHNxtXuL3+7ri/DySNUm5gzwKS4Rd9DYp
         4s+itS41dOQ8n81i5TapgLgwMBq9Gn3X3uwEKRTIXaVVW+BA5XoGYe/H8fXypvn2AOa7
         13+s0rryzJ3KkfW5vHRyOk5fFZMFKf7eSjNn2qsR8pkB3TfTELdMm6R7M94lm9tOamH8
         DbBw==
X-Forwarded-Encrypted: i=1; AL+hErHf3RJ3GJ+LNxXXrH/7k6hplgNlwAilkCvoibVbSydqKDs7of83l+w77Eup6vg57VST2IPoE2CmR4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPTfaJI+0VwcNLeuHfR/7LjVKdGQHIlZOMl430pTaQ4t5+4NvS
	3sR1LKP7wWT80TTNPBLT4gFgP+C0Ayc35Pm5jLB92fsvEEi2aM4BWkQH6Diiq+PNfiRMTX0vNw1
	evxyC03RPFvoXa1Kb/8/oiW6ZLEdtcSlhzT+w9HJch2ACWjGQNRliu5wpHNjhlXE=
X-Gm-Gg: AZFdTZfiMOpTZOZahtpHApTl+OV0lH288txD59ArE2GsQ7kshioXQzsB09OpWeLdcbK
	yn24HzvqrHM9udEWvxh/zd70Ocg6tnESEIhy724ENVCEnjKPW7RHlglbUhKK955CS9sbrx2xQm6
	jIyucOvt5niO53X1DrcwNR7BnnaoRiuDPkcSKcg6LWMpR1XDU40lXAkvu+MjxlP9BwN43wJGykT
	xEAbH7eaOTQhip6CpZnO7ifKGDUtRThvV+DLRiEDPfajj2u8JyuEmCuWzXaPyPE6MZVDjftdzrC
	JQ1/G58Ln+Ez4Q5MubBaDupmhX6VgPir4PBU/d1kcCNHuCvw5zhUMUmTuOv+Co5XBNnngqPBn4i
	cQXOknQJeFuhue8qjzQene50rxhldqxx+hccJw9Morhrn9rIzlmslCTyAJ0csSaDnRvvj/4F4LK
	rqKPI4JWH3
X-Received: by 2002:a17:903:3787:b0:2f7:523e:5fb1 with SMTP id d9443c01a7336-2f7523e6011mr4971535ad.22.1797833768055;
        Sun, 20 Dec 2026 22:16:08 -0800 (PST)
X-Received: by 2002:a17:903:3787:b0:2f7:523e:5fb1 with SMTP id d9443c01a7336-2f7523e6011mr4971225ad.22.1797833767576;
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:07 +0530
Subject: [PATCH v4 09/14] arm64: dts: qcom: sm8750: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-9-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXw46In/xEqoWa
 TxLXhKL98MTqxV4+pgptTm+2BVA58iflY9gsuVhxwdu2lLsL6kyIUNZzq0zjdealD2Pw+dFoeuB
 22da/mjzlvvJwUaYlaoJvNpHnG8td+M=
X-Proofpoint-GUID: gJ1jE2lmKzcZ0Swuidyyg0uq1LyUA1My
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXyBZhd3VmerM/
 4NwsdEatwccEJScxYLtkM9HysjZONb1ovlwdVLyGH3vI0ItEdbxt9RgPSPb7rD+Eg/rh7Nu2TlU
 gpXwGLLHh8DKSGw8Dk9zSCKlYNRrX4OniXJqLlB1953C0nRgwyytE81YpvkmXHnkPqW881jVPaS
 6uSZt6FojZd6R3+SXyH0HYs/QlHkJ4ith5WN/w1jauHlA8t91f5DtfYOTCxiIFR6kYyZNg8oDcf
 T9hIxdGb482s3HzrpZxvYMlEgKR3uGWos7K9VT1f8KGihNaquDxIfgUV9rWJEyGGQrafQCnvqTz
 9/dkIPA0M917FwlBDduNImGrIpNP1V2n+5pndE/hc2SwehO5akeFv4ZTJuuAl2dbLvkF/ZNGfl7
 KilTHI6rcjhV6RUvHtUMKd9SFmfKWmFYHjQ8/4IhohpsdHzsWFurndwNy/CrjbRKq1WFZEeXnso
 ox9nJPOKBjjG8Y6CDbg==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28c428 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=HUH64fiotF6NkaGqlAwA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: gJ1jE2lmKzcZ0Swuidyyg0uq1LyUA1My
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SM8750.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf4ec7e7932e11e4fb823b418c9abc..2745a95b739a23de7a11b04f3cef4a55a5972194 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3268,6 +3268,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sm8750-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		usb_hsphy: phy@88e3000 {
 			compatible = "qcom,sm8750-m31-eusb2-phy";
 			reg = <0x0 0x88e3000 0x0 0x29c>;
@@ -4127,6 +4141,13 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio64", "gpio65";

-- 
2.34.1

