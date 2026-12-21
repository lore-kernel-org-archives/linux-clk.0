Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833757;
	b=SEqovzgXtCdDIFfuDTcqj/688PeX6cRGLVdF8oLrVUARqtnz9kepflMukFaSyuMUNZqY
	 +rImCtMjXnJ28vsVoy8mGFLdWDOwAiGW0a7efqGGxA/QFdXpTYOaNzZ49DI8EzSheblRp
	 AVmNJI4pzF7Bpg6NXebZOXTPy62lX4Zyt+GCHNYM+iWrUtIUYO8j3AerfCL2C7RTNZcrP
	 S4jnVJc22RNaCkgLIm7mpxoBONcaxNonDFUx29fIWIWL6g1+n2qzzN9aT6EMup819rlO4
	 j/VKN4LlyzzFy0Gg0pvUqKOiy2d1QQg7Utx00F34jCGsREF0v9QO/BOtrn2b+Lq86qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
	b=riCBV39JNODsq57Dm/NZRb9nhI827dTT8+nxKLt3qpKZJDQxwXblSqMiNNpZEfVIdhfp
	 4XecOAiQ7p2Sk5dDO/RdvnNLOHPZ+ybQb9T6eFqa8H5Y2pZ2O4s8x4585SnRpZbOxnPsc
	 dSc9RaA63Sg9j+krHeE2YqgWIKzI0i6EmFWOBSS4rymQNswFB44HbHay9EVqODKghljOb
	 rxvnx6RkbjQ7kdr7yWVeoN7Sph2zgmyZ8QRtFx6bPELVFxoCHOXX5xelSwRpn2r3Q+nfl
	 eaGweXZ9ekKP870wcaOmdI22k5VFHnZYZQmILXHe0YB+CveTh+kasn1PScl7ZA/85ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5D3606A336
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5D3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aSMa1986084
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=; b=GqDM7BPZ6JnH7/UW
	MJ7BGZT3CAhskJjP8EIOv28bM/p17pi7ml8jWzq9+1YY4KxnnA4xdk87Cp6gyhpy
	PceeE5BIRbjGySt6mi4v+LB1OXRFF/JmCDZxAdmbSqdr2GQQBsmU0aS20beV2OeH
	PjE0wX+itfOxT1MWxa7TLbem7zRj2GNbIFaflYxyc+RWDDRk8c+FmxbFzfEoZ9x5
	rSIwTp8LMFaphs4WacmprKPBDyDqAd+EY2y52rrCCq9Mt4GUOSL6ztx97H200iLh
	72esRrxvH6zFkJuSOFFU0zi5KeMuQEjIf+xPVpnDIFNESn0/voJrhxdPVIBc5xTf
	WhptYg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrw3qm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:55 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f586c53ab6so15411885ad.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833755; x=1798438555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=CEioJrMmlBjX09HAO69WrvVxgIFTIhd1CEGjxBkNPzfnYAxmk05Y8UgTiEzDF2K1bP
         4NK06jySm2tPxXhXYmsymIt/x1F0fwErmvt3S5nys7OLy4TzU8vQWZuGHK+VnTv53hw8
         VrgwHkqvH4LV4htf60pnTDRMD4cn8jyvMS8QSF3kEGpbmda6RLYakCb7UF61yTJ+uy6K
         ErcBRq/Q6GBbxV1Bfs0e0+WPKHU46aGoISplEXIuDACUdvHfQuVth/30fDaIUpSFxfoV
         ivPKRXdHdt9h29gVGujZZty7pzbeHGnCqdMGRTZXVhpRRPTWFAQXVK6fA+ZMi4jVYgzt
         9CRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833755; x=1798438555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=aBSq2e1jNq7wa04qZX05RBXp5dyGUfnnIbdr7P1XxyXJuc6RvhM9awleL0NVo7TS5x
         zMbP6/jgYSzQfmL/Raoq+N4Wv6VaDGIoDnnYWPzx/ZeVZzsOLDQvuC9rJ1S1b2Cu4ODb
         XUF7EayN6E42buAdoUslYKioSvl8qbfuiJmFoGZHGqR1RtwdosB5yiVCpNQB+G4lX9+W
         4mKqo0FPaIWGRAzmXHFmtHQElrc/PqUArRe//Ha6UOtKUcp7RpsXPErxJq4gghRPiqJX
         tzRwN3A04Lvz+cHIGcUGse95kMVGq+2+JPUwG2Gz8U+jbyUlGzM7Wss5T9Ln+x+w5Mqx
         wLuQ==
X-Forwarded-Encrypted: i=1; AL+hErGPa9Bu5rhHCVRsuzLEVQEy9+jBnkekSZmSfRIAkJIw7qewbGpheEgbWeNOBlOq+eX/xADUF12WAYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCvs2lIKjg6OCG249ZCWvlE1Sv7xLrOZ+T6cMu+JKFLP36Crth
	a5m4+VgQ3dnOfO7Hffa1yHRAOV0gidxO3STGWS1l7/vP5kOKyIyuBI16nVPVG+RYnYrCUYhEYZL
	DQs4Aa6kkQ6RDWUM9d52MLnVSApqtPCle4vQrCzNQ5QBPR+QA3+nMdDVOj1nKk7w=
X-Gm-Gg: AZFdTZfywd/2/SZcH0K8K8jYsT8IEgjy+mFdbdKFbGDzl7/N/CYxBCVZ/ydga32Vxnm
	o0TaH1fay1yHsM4tOImhBeLgeKnvjOMZlQf4M/Knst/4PFUFPRQlgDVxmV5Ia+KprstWCnoGC4Z
	3ni+NekDCdAbmZmawxpL8TvDoKcY48xdmzauqh2r7/CMvdHauuyoaNcUyMcbctIF08GwUs0adwx
	mK8CpdF/jMa5Z58JTNjCBm9jPYHoxiPbSwrlmASYT10OEoVwshSj89sjBSx1IYT4qap75vAAcIG
	40t5H0JV9/ss7ov01VZ4iBUTMxeQjnHg+WcXKwEl9EaUybrFZ8iTIzyz7ol28oEitCe3iPvecNK
	9pDS4BwOPKPfZaIlxoZ6viCcjWgj3MF5EevBnuitkcZ3i/s6+0uivOjtn56DGs0o1ouHxL6xirj
	Bv6RnPtvYZ
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566335ad.34.1797833755085;
        Sun, 20 Dec 2026 22:15:55 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566095ad.34.1797833754664;
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:05 +0530
Subject: [PATCH v4 07/14] arm64: dts: qcom: sc7280: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-7-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX2KLX9KWKABsS
 yWhZO17JMH5R06Ok0dH1uQCoyAA8f29zQa9nbTDJyOLc8exYpxtsuThG+FZFBfvczitqoUkpS11
 QcShTUguXRW95UEmuAE4/uXD21wObjZmJf0eeyvvzp+Ec8jzV67txsWVxmcoRSagdEan3wpI2Gr
 Gt0Opm7FivBdi+yaXI171TFFNeSD2By873Bq+/n/BQsMzd6z/OFnfP8tIoXbf5EBXDvbWogUo0F
 L8bV4MtmPqtKRs3+sYyGtzI+GUiPE2YV6Rp9jIlxQPytnle3b0GUNacXyQvoOkiIWsPQrn7UX74
 JLzuFT0bCuq+A5a0IpBS6WMgUaXihBw7vzovEEjynS/mdzU0utStgUPTtX9KBvW7r2Tn8JzksLx
 w0gksNr7rA76RjEaBzK+e0vFIJ3Zl0+QT6WzTs1pzSQAiD+hSSk5kuthzj6kTR1N5cfD7X41y7y
 KFRvpkVQzVTrLvY0Uhw==
X-Proofpoint-GUID: l6l1f3upk9_jYeXrGso-JXDFYLFZotJd
X-Proofpoint-ORIG-GUID: l6l1f3upk9_jYeXrGso-JXDFYLFZotJd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX3p8mJLRYqFfZ
 y0fKsMdM0p1XDDTNzqrZlLYcVHSUr0eryWdJ7AkvSYODujMZ5r2iTUqaxM+e6LmohgZSYdre/Tc
 Yk4AW5/ERekb58d5CVYiDRYhH5OnCLw=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28c41b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=55rzOMT110cgr2862UkA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SC7280.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio60.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e8e036f5a57b25deb9555d6a3be32..dfb838a0239f296a73ece2503811a09470229110 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4459,6 +4459,20 @@ usb2_role_switch: endpoint {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88dc000 {
 			compatible = "qcom,sc7280-qspi", "qcom,qspi-v1";
 			reg = <0 0x088dc000 0 0x1000>;
@@ -6689,6 +6703,13 @@ mi2s0_ws: mi2s0-ws-state {
 				function = "mi2s0_ws";
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio60";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			mi2s1_sclk: mi2s1-sclk-state {
 				pins = "gpio106";
 				function = "mi2s1_sck";

-- 
2.34.1

