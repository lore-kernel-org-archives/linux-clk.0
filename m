Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653824;
	b=ixCMba6HIC/3+1hncjXxOccByQxGDjRvljX6R7w/xQhOpDOHSIk+TIKVG3AVHdsB83JD
	 qgJlDMLv2wo2dgAxQKL4eqKLG3uSkGrf4cDuS+np/hMT4gIo6pgKsNOkAy31zlaH4PMyM
	 56DmGsse0pz6kdjN7ovJt8IBRI+zj29kIee4y33rbh5w3OOsQs4pW0SnUv/R0i2FiPTg/
	 E5upI1wiWFez2bbiHJgQERSsy7Zs8xx+k+j8VBCRplo+0NQUM767XDO6DwfQoADGkW8Hc
	 8z2Rum206MTqZd4r52O3/0HsWCWGaLBcfLjXEph4wEqsEVHae8IFtXB21u74+fUqpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
	b=FVEPKM8Ev/gEiASf3FEyfKOJEDITY/jrVQoG71X8F0JcJ4MXnOu/RPaXx7qX2hB0AXtU
	 SMaujqlvZQGVHIZIj+aOqlhSi+OAeXQFN+YI9zO5O18WsBIJbjQ3ktrKsTK1+LFsiH7/m
	 OR12dWy3YFpXrGsSzpRoA9kt8g54GjB2zc8WBdcGsLA1J90JC/lieSVzmc0qy15aa9lkK
	 +dJYeGTT+ncp0QeW2EdNUVlQphXI1FCwPAO8tLVG6tmvsj6RuWx6l3QEmDg8xG7SQghmx
	 FUuF5IrhXgqf/lpupBKJl9tpjE9n//gRxzlgTum0hMJzfnrDPZpOgzWpfAk0+/8a1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE66606A338
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE66606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3PjX41377361
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=; b=MaRcdfyyCveqPRpE
	pNiwHkMcP2fNDaQb7F028+e4DSHQZWcxO17g6iZ/R08j7rH4c2IJ/Oi5jJPPXCcj
	TruLqZHF5SCgNVJmX9xGiaw3C5KLYx7HzWAqTvS0afG5yBk2xn9I7WTIqyw7mrfT
	n/HD7mYjaiyQOGMXmCFtrgaoitnq9v7+dMe1iTFj3qx8O/tdcwElkEv4uh8w7Hu2
	prMtsySi6Ho/0BlpxUqEAJjjZdPztz7HFTdN9xlxggbY1ppmRdeACzUi5GhwV26z
	Lrtpg21YW6OgOSp+uz1IYNvoH1sTetKWz3lODXOIRwNvQN2OXiRozQgoXK3AEnFP
	8qjg5w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ug30a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so4341532eec.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 20:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653822; x=1798258622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=J6AQ9dTi/b4GYFkmeFT7Qhpd/xKkj+6VUhRwwAdnLS5WqXBYLSaNlQI3vqL5IYilBB
         swu1vORJ2sI60KuqPu7dUY+qF71CZC9KqqRsicB6y78Jaczb5ibg879ECjNoG4bJ11Oq
         mupKQWtk9ZZkBdfYohJrcdz2661SVT4VaRabSVVK2qLHlpY71nmIlRzTUFQNMfZHbc6j
         40YpVnMDV9Fr/e6wrbebqR70dFo2P6XYyNpfDNCXTdhOHw4QvRyRv2Ukz2Xi7/8xGx8l
         yHZAfSAXHVBN0J0ipNJdOxvqW7MGOgYKL4Nayu+z2slstXzz244tVAQ1wRDQkD18kSA9
         xoKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653822; x=1798258622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=gUATMMW+pSTLv8laEEEYt6lvbJv0ClAc7yixsqMm/7AUySKxhSReWwbBezGklyvs1Y
         EGSqQd4UbYv/FOZqjPaHyJPqJUFKzFnh42kaCW6wSJZZ/p3PEI8BE9+APBvdCOM6HMlD
         vJNNURVXb0CbO5jQICEp4Q0lkwxKuEvC+z/byHsAuIbGxti1rIuk11swDrtmq3mMMdjH
         2C6X9BfthjG/QAYu1cMqyJoZSJuQwTvW4Zau6MDNOvnTdTK0JuZHwTaseUpUbrWdMeXT
         9J1sL6rfN1eyvjuCkS3THIZOcxEzhJUJkQN0ejQBYiGbnZlBnCxtJQmHJOy1mA93nEt6
         C2jQ==
X-Forwarded-Encrypted: i=1; AL+hErG4NCZMSuMsXDWsA4gDoATWqrEAU/JWx/giS1TksIbA0ZhLVtD1y7Fh8irE7jrFoMHoDzkuhEEQQOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7/cWtwkRfKmacZPAY69NB5dfcx7NRnPnOPxGeXQitWmX4yetK
	u0P6M47y8N1Zt1Zo761pNmiuRV//wbaLt+v/Ge1CEAR3/oHr3rgoFF4JtiDtrzC6eY43kyAO2RJ
	h2tzVacmJru2D971HNzeWmq1fyQ2HQisNGWyeb9spjzQQZndUGt1HhybCHPp6W9kMexe5LhA=
X-Gm-Gg: AZFdTZemYfOtPU7/I66JgIX0nUiT8t8mXJwgJM23E7WO93JKb23pv7SzcUHvlgtLTYo
	q/czNyOdfSGU4WEmmke/TGvYybKigLQpUuRaaUB4Ywt0bhi6bnoKICgmHStUeJefRWw3h1Tr5RC
	8UzDBlgAOf8lynYg/8xS+o7S/E63w2N7ExGwrs5AQ9wydxlnOQoHIuiqz9SDkFXYme7G3m7z1JF
	RTgLZJ1XCLRDlt2lUHUEXGppQ32eMuubPFRL8gwBZoiIqZ/eQspF4aPepMdDC5Mco68A63ts5qs
	os1T0yJBP7Xbkb+G93LU8inRYUnsh1R5DDkV4rF/BvqTgHopcH6atH5Y6dvHDSzYa+G3s3RLpZV
	OuchYOZpNcaL1+db82WDReIKqjxb08RWXnbQBdo49KbnQEoVArSP+HoUEqIQeWrYb2k+O54TSzL
	m1dino3rguadRPfwwLMV6er25Sp28vp4mS47nDpY29j7tAIDuipqA2EK8+g+7q7FTKMilxeFj5t
	Fbh/G6Yli8C46vzRw==
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323669c88.6.1797653822452;
        Fri, 18 Dec 2026 20:17:02 -0800 (PST)
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323600c88.6.1797653821790;
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:35 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
 capability to clock controller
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
Message-Id: <20261219-icc-v3-3-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX+S87pVC2Amcw
 0cGUacvZI7sU4DkelZSBSy7SVYDFOJ5gXmwbXFcIWWT/RGLDixDKlTK8rmGs7bC56ZZYpiJRlEh
 7PhmRr0/GLNSJQ0wQbFiAL1VPNpViuK0guO9afLQpNNKZgob65sdWqEjyZbk/yO+19K0GT7Cm7A
 zhHzgAYYXvI9dsIZiHzX405oTP2eEELPfxiQIEWrvtF9d0Z4vHuGsuYX3kzIJ+go1AqxE8J4tyU
 7ms8SzD3opoYEPCx3RuV5htNm3vu8K6CfDkw30rjkGYF/fhfywvexKhw27Fb0D7edCiio/qvNLz
 0T8oqvWhKfZHNkG72RRtyJE+JLfeWCEwTVX/03TXSEIHUNwMihi2PyiSaW6WPBIorqQIZ/qDJzU
 sqLiWs0NjaFa//5ULGbgaxszMyeoGNM/0AJrCsSEjyZiThvPtY6dSVsZhMK5U8UNGxnHh8sKcJI
 OXGahPYb382gX2ijbVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXyXUChVz2dauI
 WRWzWq3hT3BOq3vzepMFjOPl2aqBNPivrRkdLOksm7nXSqBgAUqSyJIxaBx4EmP/Lo+sq59EbPd
 wF/VEfpS/4FvggAutVVblm5JJywN5mg=
X-Proofpoint-ORIG-GUID: KX0JpqUxKAPvHMXRDWnBEJxUifQiQSit
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b26053f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: KX0JpqUxKAPvHMXRDWnBEJxUifQiQSit
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190016

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0bd878629fda..0eb8b9159616 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -177,6 +177,7 @@ gcc: clock-controller@1800000 {
 				 <0>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
+			#interconnect-cells = <1>;
 		};
 
 		tcsr_mutex: hwlock@1905000 {

-- 
2.34.1

