Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833783;
	b=5rMyjL1ae8DoCH3GbbFm1Ko/2V/9/zDD9odKLMXDwHVa0qHKqrMCeCxPcR3fkWbJd9+p
	 hXQk2ULqUfhVPUT39QtHpbddFjyUZeZTvfMqqkAsA8qOYGU8YwQsgEJTgVqvP/EGkR67N
	 DhYpcwXxQ+cktWqdEyoL1zrDxFR8BdFNcAMFPHDYt+alwaE7teyW50zw/enJp2oW0kwic
	 lPfWzBWhMOSCcWRJxDHjMb4c25PHfwZK0o7w+/o+5B8Spe1sRtQDxbytsXJ0Bw1j/Doy3
	 cd3u71rJVRXj1L//3MVARXgMVU1N1j4H/3E78UMwu6n2ZQDNzwuVy0vdtLx0sITLJQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
	b=Y1UfCKR5fNN6BFsfO4fgXRSNKAylGdVyZA0rI9Ds6z37bPY25bldk4rGsMpsWdt3r6tI
	 +039ENaTWD8c6rx0MafHe1WX9tISvssKA34K6F6O0HJ/9r3gD/SckBJxsaHAxkQuqQ5JC
	 tjI8VxuHGJf54QC3MYzmRK09GNvA9ZCLxOLO63eimfF3rAfksn7GfRduCfppcoLuO5eXu
	 FpKoclNypoctBkycNpFR95vS79cjou+RZbu8c60JXrRp7OkPQFR6tlMTcttRqd6NroZDI
	 kqBGjFR5lkhLV383EJOCNFixACjFcotXY+BAxn2hO4/b0Qx01DTI3evWg0HemIyDLQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5170E606A334
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5170E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afl13602946
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=; b=UR555cItt2oF/HyJ
	wrxoQleHtaKEsydlHsDbb+Nq6BGT58HfUblb+nYRcARb29hR74Y5tig3l44bkU6O
	N090DFaZhkaiu7IP2+BX9U22kliSRX5yYJryr+nivQ2M2+p2kIVHs/expX2zZyIr
	y5ptm8JKgDRCEJaQmagLSx+IgI9Rdp+5maBmlBzAx3mKLBQWABwFElnJ0dI1hMB1
	tEOC/UKnMiLjZPqWJ/gK73Prs1KQRFRv57VpRxFfFXEwLjZTQRLVgzJX9D1Idlfh
	X4+4uByrb7UonYSabB9DqVKzyKjMM0ekkWe+iV6jWQYFPkru5fm/dnmxbrPGvlca
	PG5h6w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4rwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:21 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71d93650aso8115385ad.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833781; x=1798438581; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=Or4SHI9PrpJto/PimIFjfnz1WlUoCzkE7dV+OGtANAAlVM/JTpbEP5yP/6mku/v4xQ
         Tlzu70/k3LUSm6mg54GaBXUDTpDt8Jyoxokl9ec5qV6cXhs9W5J8RiSGkmvhnKKumGIE
         E9cH9UzUWHDhMf4HvpFPXVXP1E04bZOfmUuEIrLjkCeaZsJO5qaZHnjisT7cvU+4b8zk
         BLm//wNaSiYnfp8a1jJJHFI4/iGCbSPpoyTErAwis3+FkKOSdnrQAh0d+u+FwdtjsBjJ
         5Mkj1Slwy8/h6IfcXdd+To2Jzz6JHbXm1LZzdcUWu2BcyPO/CwtnnWceGDkfziKLmXM4
         df0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833781; x=1798438581;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=M3UuoRT5cxZIt9Ks0U1bQUIDkgXvhg7y1JX4ghn7mW5nJ7VEel2ERNAt1BZKx6sP3/
         r1gj/xcA3wpmL9rVwJ8y0yV+bTmYktknEzUoxZqI/MyMH8PwkT3rlyTc8N2EJdN/0Aer
         uRQ8YHzEtqE6BDyB3PsvQRXNZXy1EwquRLvBGi04xqvNu2yv+f+joA93dXgOzaREIPxb
         crB0mz7dqNBoHNgq9g9yVkxuKpp89DieuNGVUZe6nGIs6/yvWnG6aR5rT2ztK/Vmauqm
         SSU/taAvK5wmy6s+9nMJUKZK+PG/2e2enyoLCgC2U4B9+7O9gQZIbcta1XD1W8MB6V+Z
         DV7A==
X-Forwarded-Encrypted: i=1; AL+hErF1ki8qhaaOQxinQGtllp5R/PV714+dV/w0k7NQ6nUg42yOlMKiulxzmMti6w1LggUfQe84jzlXrcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAU0/o9s4uUwizZ2p8xq0GA8oQDnR1ErFdgznKdNy59yFk4+AG
	v7ADWtnIYURdSqM3RTC9IDTgKOi9vCCzsrGyHi3gmN+XQH29oYbeB0MkjtFlDKu09rlgk2SUhl9
	IHJz/viMaho26PTUYdgHErAKZqPC0VUYa462rR6YnFy5Qh5X3RcIM3zsoTRjFnRQ=
X-Gm-Gg: AZFdTZfiBuikHbTraLTP7ku2BYx7Tb9QlGdGTNhlMzFNvR43AoqnNie/L4YKhloGSqv
	NHfR6Dm5DC5cmBWJLwtqoLbDIvMLe9fQzXjF2KbzxzGfGmApt7KLEiWnLKHK8JsGpIBy33bI/rj
	s1cWaLtnvcfpFVOn4Xi67EhPKCF0U214WJRtsG5MkyNBuldK4cZ4J6JZGEy/wIn1/iq0o+jKf1W
	kxrL2WePWJtkpcl8NrtLgfFKQ6+2D7Wo1aATZWIhuqaj5Z1heFW8Osf6JRJwMoX9QYRdry9v8Zl
	bTZ8Hnne/sNjcgNLmPSh85bl3yN1yAnepNkPOV0eTP22c02pZFfvwQPjUpjLX1aR7JU5pPA933N
	t1s0MQcJbUTVj30bx7wvYUvlhOSPZWqdBUsdEGRQzmdkGkZ4vxaaE01n5LcpY8jR63sEfJbepl7
	qid7dSI0sl
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590645ad.20.1797833780907;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590285ad.20.1797833780459;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:09 +0530
Subject: [PATCH v4 11/14] arm64: dts: qcom: hawi: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-11-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4YbsXX+imlXb
 +23yCzhq5Cp39IlHksc4fxKSkExUvLlaKu55nRq1d7Se+31ywPqRGSKFSmClIamtmt/IDhGCFVZ
 fGlDWZNm3amPTnoVMa0lDM7cXdxt8A0=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c435 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=CcgRtDh0wOWpDZ8DwxYA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 94pvog3ZhoSF8Q7YKa3knT5I-Km5D3_a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6GIN2p0yLK9I
 dyCXSkQSXf5axhmsCPpTQUv46DEnoEbY1ga6hZ0eiJaR8bTK2MSE7n4tY0nEdwSmiHfS2oE78rm
 41L19D5Xxwx1NX7S4gr4E9HnDsvHSvB/+m3OcMzB+VOCxyMXQ5HxL7TbBLiJ3MH0DPyEtx/55Rn
 AuXCS/PvwrYtsmmVctu8Gu4F6DodyGutgrRgWf1ab/fnSEv7ADh7CfzPqJF51+634J/W0RKk8OJ
 l8eGd02SDQEuzIrosKmF1I6bB6cA2Q/TCt1DrtrQFzLLn0jTXeNCzYOz61UU6IdOijUirDykB1g
 6/BA09PUrdtsjS3FthFxrSJloy7kBHZG2DY6UdJnGSU1jJSWPqURiPFO4xfm2JVf4QXP/FbpMTl
 1BwPUtdO2dxO2yBFjLDkci9ag6mI7jYaBLi8BLsI5WWTAEW2QjKqfECQXaAmXSo1rFS0FcA/So2
 CMDqeJkbsF3wppslaIQ==
X-Proofpoint-GUID: 94pvog3ZhoSF8Q7YKa3knT5I-Km5D3_a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hawi.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf74a1471a8cd25102f777aeae32000..b0b739a7cd377eaa2a708d6c64cebd2e62d98161 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -2018,6 +2018,20 @@ cambistmclkcc: clock-controller@1760000 {
 			#reset-cells = <1>;
 		};
 
+		gp_mn: clock-controller@176b000 {
+			compatible = "qcom,hawi-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x0176b000 0x0 0x1000>;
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
 		mmss_noc: interconnect@1780000 {
 			compatible = "qcom,hawi-mmss-noc";
 			reg = <0x0 0x01780000 0x0 0x5f800>;
@@ -4657,6 +4671,13 @@ qup_uart5_cts_rts: qup-uart5-cts-rts-state {
 				bias-pull-down;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_uart5_default: qup-uart5-default-state {
 				/* TX, RX */
 				pins = "gpio54", "gpio55";

-- 
2.34.1

