Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833802;
	b=IS8NhED6Mr8LMlZ8KAvAd2Ou8WncTQf/z62GTsOIeqeqUaUYJZKihqRuE3MQvSWNZupG
	 Pibs2WN6RqRc08SJVcMZ9hUSMXll2lGUuFGJdamoRGbeWdByf7hnVwvyvVo4S1DaLPwML
	 phY8x91slko0gUmxcu43dDZ3nQctm5cxTSGK5bPnhCWK/q9hV+NBfLMzhoecxnsLSL8x4
	 rSYo3UkUyhY2c7wLzX3XLNcx4njt/DXpXPu5OqNtjA7dXH3CFXaOUbSnb8loThSzR/3D+
	 q+DkcBn/ZJGLWn7Il249FaCMA8TLYCZGavkwykGcIVMbqO+4qXXpf/u1aRhAu8eJYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
	b=Lfk3SHFiekBoRB1VOON5Y4TMHoYBbv8TAMB+/t55QIDj1Todyxk8T5yQwGcBu7hUK/b5
	 sjLbki7YIFamIpNocN6IXdLIQ/mEIQu+oL+PiH3Csq3FP3iBsdZHLCmK9wMUtlUa1qXpz
	 g1mQG8dsI7Qaw/kTjCfmLFrEuyZyI7c+ZvymI5k3o6Gjyan4Kb4pITinfrgsTzPngO2TO
	 HdrCoeSqMiocmLD3YIq96zLZ57887CgyhlI827kVXNohCyZBtxwGM6fL1kGpO79TvLh8F
	 ppcr+W706zPr7grvoa6NbTeNGB4pD5Iik9Pwi4e6RuhyU4yImT0zlckXyM/iBgKbtkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GNl/tlrF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB171606A333
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB171606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GNl/tlrF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afRd1986324
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=; b=GNl/tlrFukqYZBDs
	h8Z/xO/hIGsAq0MvkeOirswTIzcgWdvkeHoscsrLHPHcXR449VN2RAgYG9/T0XZ6
	gHWHoM5DLxLXFY8gIkknfCiT3RZn+Ot/oLZblpzD1Oqm0S+nZcoFZM1x6Oo1569O
	Pamprc8B1RjLqn/ynp2C/FxSdyDZAyO3o1JTg/yYGvYiPy8DIuij/w2BKhbkBxpb
	3Fug2wEWOx6tDPeO/Ib/fUxv0FQFbZBVCB7cPh+WTm+sfbY+q1MXNCJwNcffKxi0
	rLZ3tciCrlvx6ItKgsiYhwlHUn1lMdNjkr+QZmGhIfwQ3deugD+QS5CXrqII+kTa
	CZhnCQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrw3v0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:40 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53522770cso30450085ad.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833800; x=1798438600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=b4ouPFe8jvw0inP5HFsB3/MZOkNbTDfQWr2BnZPI249tIjPGPB/R7Sh9R90Cj28hu4
         cvWL/GaFD5txaMdzMJBZKdEefXxle6NBrFS+CR4VkHnovpEvuAD7tyHjYGbv449ea7tq
         YELWYm0g6qUdQPkD8sxS5jmQdDisQnaqAOow9g/nsMb99W11kb0hKZQm7CskTVOO3+Uy
         Ekgyqbr+VNQBPqI0Y460nFQGrna+J0JydwgwlK/hCvCPo3RzfOnVcl7dnt8482xCQ88f
         UI4qRJeidPpRzMkGF45knwrsg+kB5PVG5k1E6tFnkGoD2fTOPMOiomOwJaZQUwsyIidy
         ktqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833800; x=1798438600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=Q+490ULNOCs63M2xgdhCias/OFJQTh8CSboXS/LkVxzPe7mwFZBfsaEo9pSWOFbFfj
         NAgkyJOwoZHaCGwquIKWtGEfU0QjwjKEBGbtYfUlt0VzzF2g7WeCpkOqOc6MB4tZtqUX
         eNXhe/p0+cRvp8cliCQyiyLrEb473dm1PqYzsrSMzXpPWy7kvMOjWtUidNn7/L3M9yH8
         gvsQsKYUdMpk9odZHm9yVCXCRqolRY+VZLUWfIGtkQYmJw+K2M0ZRNbFY6oUwIVI2qyV
         A6WfAw0BtMXXDrUgKf52cqWmyfm8H4Wb1V5HvD/tLb6O9qLwSs7faj8opWSYc2NOft7F
         Ozkw==
X-Forwarded-Encrypted: i=1; AL+hErFZNXj+8dihJTUVdaMIs3Nj3ir9BlvxCkLKj7eGUBZeCmrBGgmCWB1TUnb0DHNSENvHnDBzTMN/UQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9hCwfqh76qO7zKmIIGD6PFtFT8lqElriC2gJoYy9eF/VNwKN3
	HqQz+Srg5eMbN3kgEyqnDWJCkj4nUMo8sT64Lgp/FIkQ9kyGp4ezOIWpqfWUGN9wh0mnZdBqJvO
	ouNGITxKwKpqgaGBQlzThU9k9XWjpxpFZgua77axTFd+Ihfx+Pa0hMNsAESIv0to=
X-Gm-Gg: AZFdTZeRh5QQqjfN7Ri4oARQ0304kmMbw2x3hGgPiBmNwqSW7m4A6fFtxukv2VEeBLO
	EG+naAZx1gCa0eRc5CZ6JDuQyd1ejs/o+rcAqQrCqrLHqo7sYSfPnJY5uiQn+eHp2I5i5Taeza7
	/WEkB/8+Ng8G/KnFojrCM09ay3H9Q8paIhG2x2x8lU3Hhr79H6Sm9a4lAcbprUa2Glm/wDIy7O8
	4Ph+ws2KcbUzinFN1Y0vI0dnGWZ1LtpMM+vIVLjdjxCkYsJEMagoJAAF1BkHoUnqdGTubbcOg0Q
	YA28qBAFG/rih5Rq0DanApu7Zz4LTt5qbdzjztg85ckmOFMoCJ9ZrtGj2fMMQ7nH55osG4kX0Qx
	Aog+L9k6CDSlcc9ylu35ZXZsUl1COJgiYH8O1zZqF8Bz0jOQMdZV9jwqBSIAsGl3hn+eaIcNzmh
	O4Z5XCVGqN
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980935ad.9.1797833800308;
        Sun, 20 Dec 2026 22:16:40 -0800 (PST)
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980715ad.9.1797833799842;
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:12 +0530
Subject: [PATCH v4 14/14] arm64: dts: qcom: hamoa: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-14-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+a8r+7L9dder
 hHAyltgvpxjlSO4iyqGkwL+saoKPoJZBZgFnIcpakGNGgtXSB3o99EV/hTSMtWokOT4PRoMLFmt
 u77t00oG09gsKxNOw4Fol1RoTtnez4fZ/bqCDTMd+zGnO79WkKMQ6Dm1HfBDtjntOsLmC+1cfV4
 K2d/SHildzYOT8ygwKnJFs/zbCQkes165i9/W3dL4lAXUWkqYT8Ecra93yJAfLFvV765uwyMFUt
 NkOAphGsRmFeHdmfM6/PEulcQbinP9/3DfALgYlVhjSpwGr4Dtm4+3JPCb/iiLyeASYWbI1/Ko9
 bGVQkW977+2RW2hnkG3lYWTKkicyNJSRwta4kY88LoX+J6dzTIT+x+AvykgsJDIgQyJETm7tQQc
 Xgwy0ooWcyhuqUMjyn3toYLnVjgVFrr/IXjV6a14n9ZwBWFn2fcJi7/xz35V83iYgf29t0Zh2BX
 MoNH6eDsP5Kj7nplGfA==
X-Proofpoint-GUID: 10PYkk8i1z40M5829Z68Zsb7J5PFbfHY
X-Proofpoint-ORIG-GUID: 10PYkk8i1z40M5829Z68Zsb7J5PFbfHY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1IHEdJD+RLoU
 +qAiELZq2qEVnsSUPrng2PYHo03PMEZklkVhfJBVqzhBUlN1BKollsidsDVpnPZ8/Jsbxk0xzUW
 ObLapFQaTGhGsfcRqDAL9yY0Z15LWeE=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28c448 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=DO2NJgmpt7y3e2KGL1IA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hamoa.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..012f8960f433a900384b2d4c0fa374fe7f051326 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -5126,6 +5126,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,x1e80100-gp-mnd", "qcom,sc7280-gp-mnd";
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
 			compatible = "qcom,x1e80100-snps-eusb2-phy",
 				     "qcom,sm8550-snps-eusb2-phy";
@@ -6452,6 +6466,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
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

