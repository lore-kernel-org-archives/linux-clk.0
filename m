Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341654;
	b=Aohp4Qri10p8BR/84AZC5dgeDgv4nhpHtQBapIAZ3S+Or8ZyEJLbHo5ha+nyd9Zsbs4r
	 zOzoL8AX5QPnXgQrkEowJeWNY/HckI9EUGPfLnf7BYmB9il6YlrwRHm7ZPGq0juImmgKq
	 6s5hLRfKC0PQqHUf7XWVxuTFIrT5na0roFLs3NosIc6IT5x+VLyMIbqkibKP373k4O42Q
	 BBfg81W55tFGUFGvHcgKf57DiQx6mk8zaDhR3PuZScgBXwBoVziohQKi1eV5RgiIcfFmj
	 cISJ3+HBjz36ixjK77ch5dsr1UsCE52Pwje1L1Gt683/yfy0gPMbq0NM6S0gJRq8qAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
	b=Cou4x3ouQsyrc7kWg3P3aFMAYVjB98kM7DbXSy/+LzOG1qHTQ54DXNJVc7t6KWsnJmQo
	 X/Oe8Nxx+tHkTqPLZOVFWvgd5EmLYDwViUwrNZXxxZ531F2kTB76QI/7kk06M2whjTda7
	 wOC1wGE9vPTKS2Cx28X6cVlmVHNndGu9Sz3APSBksuGoBy4bnsOrhmhg5VlvpUPAk6lqE
	 lflvOBD5efLdTmJQjZm2WP87UiT5JtoE0+0PaV+mJFwJQYJoQVRKwqtzAhTNECxK+m6J0
	 KPw8/4TUGtFKg82UC2IV3aVs7jz1T45Nau4hJjaTzmT6WVFy5NVg/8VTH381WZ+a83Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VHuFH9Th;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjYDgB1d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E563B606A326
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E563B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VHuFH9Th;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjYDgB1d
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1S2d351307
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:34:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=; b=VHuFH9Thh+4KVMf7
	rBzVCHzuzeZ6DZ2hBmY0FruSXnVF/VIrvajymV6iL3F9whMDK8su28OnVN1Ej6On
	ZFHOm4VhYzuEAacWyeBz6AimvpXtYC2KWxUIcog02mnr52THwWLEu95FnDFmIW48
	2/llqNG9SqNCvD6r6tzu3qNZ+VKGpAHe88JMc1J93ToAP+C9GcEWKWxSP2bOW6bW
	uCOSp1ghlFNoIEWea7N4vpj1m14g8haWoXMaQOGvl7D7i1SMuh8byO/Lt7iOG6xu
	1pk7HfNoeOZ/D06xws+K8KXISARa3LMM4h38T8jMU87bCnMNLud2MjCRjZD4eQse
	XEoF2g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gukq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:34:12 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso848464b3a.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341652; x=1797946452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
        b=SjYDgB1dDgXx5qXrMh6A4H+bp2KQaCubJWAWWBfLANPhGsaIvkp4HK4VXVEJSadUKL
         2PZq/AfSB0qH9nJ1+NsAcRkg/wlAoJ3e5wXzG4XfOel4B0cmMJrJps7O+XJzTEsCPpMX
         fLqtgz5+qBFBNxl7JP37wxTOKavTJUaUBmg9QTRVDcxil3BSOIvvZEDSZclegU9h3GfZ
         6m3flgUtPZAkxdvN0caaci6z+Nfa1MPFlhFl2AXkGLpARlS8miOOTbQoNMOM3uru+Mn3
         idAXDJm7lH9XWoRAcLnd1H2ftMs4/2rnm6JoFIMd0Ac2sK3Ugrb1mZXmGxNZuDEFeo7m
         QD8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341652; x=1797946452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
        b=f0rHahnRyt7lbgbhh34EqdY+QhN6aYjJPnblX0swvUU6up2iYzcnzHinfq+EJmMyEy
         SKPky3OU3PmqnXGzrksrYKMR/djnQpsa/hXt0HsEeQw6Tz4fpXnwox2DwHzdyKWqSClb
         0mTm/FfuBmaVSN9kFaetQWwVGv6r2KZiQnmjPKk56hEL24LSZfIS2I4/VZ/PpOz6sR1E
         0jZ8Si3yslk5jfFMUGH5qDo5dMlSATF1pVsEs4tXWXKEKbXiDgEkt3AxEO0MUOHqLfO+
         gnDHkLB4sVgCSDB+2p23JYmb7k0hWtAv4fOwkGFmwdXKfHpz15PKXCUvuro5l7BfprRK
         DGQg==
X-Forwarded-Encrypted: i=1; AL+hErEBdQVe2LyN5Pv3ofre37AbNpQ+KCpIfrwv7fD4HEDkSwEpb9uaj0p6OuimjGEwcaKm5aGRHlM0p8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGptLCHy2xfbYSTpbg5x2Z0aYUd/M9a4nxztFDuLxJYr0+OC+G2
	M1bv3ZuEhiCGyQ6a0/v5n+Dd2uuDzQ2CTPHAsdS/8WzrhWSr8zSZmfLlcxAAA8R4qzJ7gFnQMRl
	Za4OkcBVQZvJhRPb+JlogL79fwMEnFt4cPFnOKddur7O/LlvT1Ljtv0MY/IcxZeI=
X-Gm-Gg: AZFdTZerSgrA0ksj3BpD+1353yAPbLyLRCd0wLM5+yZXYGkCEWTRmYosvvUt+sA5HDr
	1Oyqdypg+fImTYyY5m6kdBk+MEr5x5I4bu+512sU7Uu52q1zcASpmMCUmnIut96VnEQUYcE0BWZ
	3/y6v8gv49k0QnoHgFAxt147TEo/2MxwlVkF+seIv+Pdn9jQbC2L8CRDJsEAc3wrYfxy6dX+wFJ
	S6hMtCbqrFZdFRkftTdPWbwzRUjJlNc7cu1mAsVf4Alo2Gg4bVbZ/GspJvllOH0GpvDDjsbkQZJ
	lhrt6hD+7QMBtek9WtPyOROSHfYmnByB0toua61VK57gHKSK7sidOvUEEFZS0PVN+Hc5uNl7Gls
	M4sCyO5X2vc9ZK8HtWAvHrM4hsPU+vi7CEVvLVMzJIesL6azUebH7Uomn+LfX2ete0bCXu4sF+w
	==
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id d2e1a72fcca58-8e9e9fed0e8mr7971454b3a.9.1797341652246;
        Tue, 15 Dec 2026 05:34:12 -0800 (PST)
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id d2e1a72fcca58-8e9e9fed0e8mr7971390b3a.9.1797341651623;
        Tue, 15 Dec 2026 05:34:11 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:11 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:36 +0530
Subject: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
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
Message-Id: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=987;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=2FkErxXNvLYmbnmG1xzvOM24ZvVQ0EZang6LSoisC1Q=;
 b=tCzeCKAWO9yCG4zHhtjVkIzQFDldbZHdEoLkrAbYSDH+KZleHpejhM9TbpANBAVxditsmAvfj
 GTCptJAbP6ICE07RJ/NsF+ir1+GfiVh7bd+sivvITW2SmDI6/Qr3PBR
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1OzE7mBykkpj
 yvHCiI74fp+Wpx5qT3/JhxHqllMVGIczov+PLkUXEWqNTmhTDwTtsSb3gjVfLK9JBsIv2a43Nzg
 WJZl2ZSR/4IgE/SYmUYTxerrG44sXDs=
X-Proofpoint-ORIG-GUID: Z-cfoLFRgqkFQR9na7wdaP-2JRyNa-Q7
X-Proofpoint-GUID: Z-cfoLFRgqkFQR9na7wdaP-2JRyNa-Q7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwkMoxmefKbae
 vwPrJdFKRUwW34hA9JqzK5en6HDlrULoBfdnmmCfvvRTj28cNJHTBWAxt7B1S5Y99pL3M7+sQsf
 t/T/J92hCSY4v/sL2NgmE1JFOO/5LvDrG0s4njezTdE6KS+s6zjENGx+WaZddRDHJwSsw+0C70w
 cZ9ClicVFcOuyZi7QqLJ9uJ/iuYcTzN81YbvzJ5fddtVUr+vANkZy8Vxc08M+G8a8kWdhCP4UI0
 l6vZ1Q21Tx3LzFBXAc6ovJsj8JXqcniRxvlegEPsPl3l2IJWRzbfh9PBwiFOS/Js/h22nBx4vUI
 Falkzay/1MqPb1rIZ3FXAcIgJVwQEMJClsMQZyw2363C3CluMwf+iAxf8WSFQF0Va9ItssSe7Sy
 3VC6ecZqcmtxoFPgxwgMJMHeFhU4yWZgfVAxKnIjiijVK3cymJ4EC49NyZ15FRWoQ8FQM487bY7
 8XuC8kzVqEoFUAFYYvQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2141d4 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=yzhGY2rg-l12nYeGKzsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
Kaanapali fallback compatible so the node is bound only by the
Hawi-specific driver descriptor.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..8d594920c14b 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3619,8 +3619,7 @@ tcsrcc: clock-controller@3b13040 {
 		};
 
 		gxclkctl: clock-controller@3d64000 {
-			compatible = "qcom,hawi-gxclkctl",
-				     "qcom,kaanapali-gxclkctl";
+			compatible = "qcom,hawi-gxclkctl";
 			reg = <0x0 0x03d64000 0x0 0x6000>;
 
 			power-domains = <&rpmhpd RPMHPD_GFX>,

-- 
2.55.0

