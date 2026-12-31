Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730446;
	b=5dRIvUB9FOlHvZsvywlFMUBfs7+dfPl/TExLgMyIVi7OmBSnK409tyIOi3mhuA+wTFvx
	 75+vXv6o77No6NaCtYFfcvU9K0JngQbfE7tBzpyB3NpHZRy2eDxtdsMhAQ4gQrmOAs3nU
	 Lt5Tre8XpS+6HFvAO0+MiYY5lGBuFfmdiCnU7ohiNjfiWQriRVbTF6TWAnUJvMo2EvvtK
	 pt/LhQh3qpXk+kSgyqee9K86N3BZDwH3rFNpOAJmrIo6S7QZrrVULguW8dHaAQqy8cZwe
	 euv9ZFzfoKASWR3Tx66wj5KB5kVLEmP+LwjTBgweiEkdEn/izqwL0iby/xNwiAtIldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
	b=UFh+MmRJtG6whPRiuPwUFarwZCKI0ih7Al6uAwHrdi/u/z0u/q1yzO88KZjXk815+AMC
	 WmmQDjzjyX11W7vlW/wgRt82tG2+UpTpqSz0qIg0bxvyf9laEDzOim//UksODn+33y9Dt
	 gMxy5oWdug7z+3g8FWPJspH+ZydawBtO9/SCI7O5r2cdoSo4obAT7qdbd4nqre9TFMNJZ
	 5cnoQmbDeaQDpQS4BYez4qZC0BT+Hl4o3L1Zh+mFaMsngkhqKwJlh5KqWMA3pqItTyPQd
	 rHHRXTPjqEUSeAw8Cx311FqgppDa6+qgpg+20+aFqY+dvpmxOqn1Bui2h6ENvdEaFIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btCn3Exh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014CC606A690
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 014CC606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btCn3Exh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfkQs046283
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=; b=hZhGweNidg1LOBCH
	MvsP9BHI56wJG9pW6ZOfE3XE6zUpFrA2/8/6egvO7rP1YkPG/nSjKpCiuoaBGw20
	WRxPJa0Zjieg2rJ/WhmKaDsdf6SvV1mj5CBWH0JJ+K5JaOcf5vhuix+oBkV4CGhq
	phtPx/5TWbxhjjmDP0cEt68KCTgTx/i+GDSWSiIEtr+VMMfx9bYVmYrQjW/4ny4x
	SNVT9yzYqW0+x4XM7GJHs8v6zWE+hluU02jZDmMMeqQkbQuPPOenDiN/v9dv2++h
	0jZHAdQ7/iC0XykydlNamc4P9Brezzf9hjebXfkdlmZBVM3XSB3Ne7c6aghACo8s
	3kazbw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu41p86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso1177109985a.3
        for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 07:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730444; x=1799335244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=btCn3ExhqE+FDxbDUwuPzPcn+qEkgKWOR+/HuelZnckN1IxzSdb0i3xBunXIPMXpl5
         G2km9IRNAFDjJ43pJVhcBj7kSkHojR0LAn5jOO5Qq/Y/h7rpnaI1ILvV1qaBNS9q0fFT
         MSeFZZpYMKD/u4trL6rp/W/Jk9NAF8PLt/1UhlS42CJj4NOfsE1Yyqh4yrSv6h0U9Z0P
         1sLZ/S0Wfd4h/nnZgfZutc5PVmXuAuKhgXZ+HmYriSQekETAd57/3j5XZKy8xjCUCKt6
         HZ/eBC6Ruk1v0+I9w0/SA05J2Oq5awHYZ+ZaRIGIROeFWC6bbFHBdUgNVBLZl/wCmWhi
         F7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730444; x=1799335244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=HWNQKeabHmH17dnaogZlOLycky18KviYH9cbzmutUeJkiUCjwjhh7+/IC3nxXWjVXc
         smSZDo5kt0ZGLRNMNWH1jPP2spJ8X/x5ks89Nlh2skG+ApIVXY6mEhduDHi+HDsGzU4M
         uRDPoZS1g0PRQxGhL1rk2nDg/OB58Tv1OldZ5Tj48BRGd7NLZCJDi9PHtjwmdzNthx85
         U8w57Ot1y/5MQhgqdFwdVhppYR6xZQe6AavPNuotRx7fh2joVeEXdSumw/4zRC2+QfGv
         1KXVIf2ZINQ1pCiPtjT4ZSBNA2mJCfMZrxyFLvXH3HnrIPphQy5smWPAMj+Zn6ZEKgzT
         WurA==
X-Forwarded-Encrypted: i=1; AL+hErG29JXCb4h3BqHlKtGl449dh0MaiaHalakWy8W7pJxBxjHx3V21JStSLwSp8+Xu1bg8U7l7fIaypts=@vger.kernel.org
X-Gm-Message-State: AB4q+uFczZjnTWjS8/e4+K9NAbCku0eOymARoG7ICze6YvBOZdRu+OGA
	DmjNu2n54EnXkbpE6zjx5wAKMbtmCFyFEfsF9sWtCuK3vDDxFY4jqipMksvc+NdJLyHBU09VzKG
	7GUWkLvWFHmLeex+XxiPSNVCgkY5lnGn5gd6sbOs0B3vEdkl9MG+fudx9nZwihhI=
X-Gm-Gg: AZFdTZf4EUPrZOUJc5cQS+KsMmCQF4AF/9MeLqV3QNFKBSpvg98dabAeBzHThVKNLYn
	xfzvIp+MfayQbrwwxT8yD47JDh1DORJrh5CNJutC1IoF7fyK2+bnA/0hCyVxtjPmh0odibZuWmc
	6/6J8/vcA8ylG3bvQtZpLP/SuhsKzS28E2+VJ62YTUb0ySCOzABlV+3PplDZ8yQUTMpgEmFrwL6
	wK7OffR73O+wl4Dia+ReAFbRifdqSICypa9khJAeygwABf1YlWntWD7c7oM6ysTbTM8DTWZg4Ts
	g7k+BE5QckQ3pLBamkdC8b4Rh+AEAA7yNt8KvaL/KnZNpMVB1+oEarY+Rv1+3IxjKyxvw4dGQwo
	Fm03Im3IPSQh/bi8+lXKvECSrrOPrcRgvahreF+1RddUkyMV7qm/Hr8CleJ0htLO8nq7q9NgZNj
	GhycfrM8JNTAVyvgWMctmMtTYwMice3nGajeoxEwRk0WYmdM8H2+eH0q9qQzahD63KewI+3yb3
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664406985a.59.1798730444214;
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664400485a.59.1798730443570;
        Thu, 31 Dec 2026 07:20:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:18 +0200
Subject: [PATCH v3 5/7] ARM: dts: qcom: msm8974: attach the CX power domain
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
Message-Id: <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gq5qJwIu5LefEpH9l1fcEyGbtG4u4S2ksd9vc+owGTM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK86XbFgDvZEKTYxDKCXeQfWyw/KyKQYNZYU
 ai6IygJYyGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvAAKCRCLPIo+Aiko
 1ac1B/9u0dtFM92p/GxYbuxv5GL9LQwZsc3X82a2GuKOmFReNsIG1YJduFuuk2Ej9Gh9zYNcFl/
 82wqJqkxueHikBGLO9dafkCALaPPjKOuB67iOdQcz+ZUIKnsasPewQmijYIs7HPvX5K0zdljUqb
 s3MRIFHwYpngvNPj7ZWnMSaijeIAwgnJLZWs49al6ibTSR9AclOghkxdT8O6GYUj0fnpFXs1Z8w
 UEMFhq80aus75yiTGfhrd9i4aOHJJvVQPi1uRdC2xIddTDVgbraWgoTbycIsBPG7s8bA3VptDT3
 jnKwvyztuW7utm5kubVos7RAgMknfZcuHYSx2SRQoqJsEUZG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX96Us6ADWIN7Y
 TnAgRELFSG/JxsflKTbIZm83ZEsn8aPTvOufqDJVg4Z1vbDyLvFBAdoeaB9JTDiZV+Vb6kT+TaR
 0roscGHEX//fpqymqm7V6OWN8t861Zo=
X-Proofpoint-GUID: 17fqntRRDwijWhToPfxZ0LTC1_gMpqxD
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3672cd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX+5WaSJk4xkAc
 7ieZYJvwKx4OMY9D+G1ZrwRsl5y0B3q/sDV5blNrHH/1J1Nh1lBwkuOXHg31qyVCFXPPlcCUoUC
 2UkWQwYjg7qHhl+WbmjZuSjpArDLbqj6G6vgm+gmMmMXrjx0PVE6COXFHkCuxm6i8sXfu+kcEET
 ruf/fhgHVa5PKjgcOvFltzaoDDOe5lEqSPCul9yldXOz8rvgX/puM3kZa04vJRL5Fb6UpIqMZRz
 TvAJ6944wCaqegCKHYMHDhRQ6hs2VrfD4VYrVEs6MAS+cxxKRSJueuhONYhVxPJpOMCyJbRLSlp
 Wdy4A3+jZUh7lv34dE0jz1flC0u8A2Mjv4Jf/dQvsgVqc4PVLSYc8X68o1fXqluyXnAsWaDSWgd
 YOf/qemAorwuBsEDkiCCCAPDPTUeszVOespTYqT7H49GQsuZItEU9r0FFhCy4A7sWgXDtgeXy7M
 pbpcBvqARVodNvNVOCA==
X-Proofpoint-ORIG-GUID: 17fqntRRDwijWhToPfxZ0LTC1_gMpqxD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310061

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 75ef02f2a675..c7854ae0f2f9 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1201,6 +1201,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3

