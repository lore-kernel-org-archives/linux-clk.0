Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288656;
	b=NlsS72tipmvNFo2gZGgQoqyWXZotuiiOA0NicPayjqS8a2vNfI0WuZIp1clYPjQ+nxRk
	 4gWPginQ9ziLqD1gTnIUA0jO9VzYZOty6Yta6jx7zHjkNT4paXCAklnPJ6eQuCKNStApa
	 2xnhUJ3kOKVJlu2Js4ueeEFsA+cQK2DJ9qtVvjSMxojp5J8raZcKQt9NU3wZwM7z4xPrI
	 /iXdKS3OZwQu/z1ElMWIWI3zPRJR96U/pCrxBDC4K/8JsjUuHcWhYzR5++5qTCFRw520c
	 ieVaDzywpS4yvuw7OQHI1/Ldmo2OM1HCQt3YfgMGKZ9C4oyGlBnxV+Sx719UOQiptiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
	b=ikHeStVv7lFU/ulIKu/JQ0O4H91c3+dAG1DCExJAjvE4+1vqgtYGpLOOIHV684Jdhw3I
	 Gl67+h4jIQPYEiWoreSo9U3UiFOUwkhfRbWFgJoh54/73BwL7FDzjRrqn52tZneJYTwLZ
	 LzNqWdvv+TsjHLEGfdHsxVH/flYrUHB1pOPMMEXX1zFBt91Kv811g6LIs8WdJVP6MGSmX
	 Ys+eqXkbMuHAh5cKEvctBNyAnCel32uPGf0Lo5soLabUBi8iSTxvOTqaAONeBoU1X21XZ
	 6cY1cOAfeThCP1ovsy5gg1NuIQVhgOGaf5Y3oskBIJpkX1yS85vCHXBZqvTYIL/4psg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ota6asvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5rEuLWP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F12606A32F
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 09:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ota6asvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5rEuLWP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36juaC4058540
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 09:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=; b=ota6asvKHAG8HCoX
	lA0SK5IZcxuOv2Jk7I8/okbmZ4bzTD4GJTaeiHHqxum8vickFpGK/FeCeLtDenXF
	sab3aZWfF5gyaYjUivfwaa3BC0R8j+nUqrIzL0SFaFL+UtqstyaLuX0Ptvdzoa4i
	wQOsFUZqBAng1MAYl1fDkJJKUX9IehbQfIM9zymmNwrVaLrjWzScLyzr94o4ZHvd
	U+75Bi8HPqRroU7rb4vOPf5kDdeWwaAJniyRRT4kPlUEMTGJncYexOujuLwHviW7
	pwOIVW+wYZyWVwEfd0rpO95f8Pznv5qszN2MK+FPI4Zs+yabnAyxc5nNZIWumFdJ
	EItE3w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgqxx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 09:04:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961511b61so2255927485a.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 01:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288654; x=1796893454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
        b=W5rEuLWPJ0iWDPJIrWYeDR8OBgd52F9MfQ7NiJYoSON9D+RsErxd25h/jNVXwE1+R0
         HUCqIQiKrA2KInKqj718SXMI67i+aJMmkw73yI1nHCm2t8bKVwbdi3OQDLAMN76b3xE1
         7karPq21rFzd6vbVMSkuyZkYrFwWwwcDxR1lNYOnGGu5LbyuCpnf+HuLmT6iICImVZy+
         +eJuqi2beApeKeMAtYpJE4w7P2g+z16tIdSrveot3drdD640HTUc6IYk28I/Q/7L0pDn
         LQTlJD2JUCzriPiOpomM8/l438nCWWeWTvzLW5JTLTCOzNg5XIQOIVjJ+MibiT/1xhSb
         rNqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288654; x=1796893454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
        b=FhavO9sp6gx+CSiMiMleg5TRAbee7afJ13eirmvbHkkvr8X3q0mKa8MuWIuBmGazB/
         ygOPhr1ozcXErtvqv4SBiHlAvSy8B4PJRG5K8lAWQ+5d46Ak9L2icl8ws3mhwanX/eZv
         haHV9sS/YIv4BcAAiEVlH9hngqD2bE1Crp2oLoYbmNFL96ZOX2jl4pwNggnvQbNTtvGa
         zNFks8zgVP2kQ6lWr26CAKhHxGl1f30PIW4M9JSLNHLlCglfB5DHKMo6k7IJ0aSpGp6n
         n7sOoijkGycnVju6gX6SrB81gV6AGZ5uW5vSpU96u9IDdhqgggM1uk7TLbmqBia82ezS
         qRkQ==
X-Forwarded-Encrypted: i=1; AL+hErH5RPESp4c1G9rXvlnGkOo3LuCwjH0Em1zQG+QWN0kg/DOD3B7zvHA+yccns0BF3QsceNutBrpueEc=@vger.kernel.org
X-Gm-Message-State: APuU4Z949NQieKx2AldNdoGMlwqKxLsefFFPlQDx+g8CRUvRpJOc2PEr
	l/llYEn6uKkapbWUYlANjE7JPhHUC7ufr476iIpwhjUCsK9X2VV3JHprf7Xb3voXiSxAcYBOm5y
	mkMAEBf8C7h/RckgcWzoNL/x5KLxfBEHMfDdBAik1gwEwtiAxK+iLcozSEb/8rLM=
X-Gm-Gg: AZFdTZepO6nutOHs1ft5aCMtedVULUxxa59oQwaeoFFBaQkEoEYiXZN7W4KMthXmh2V
	15aKKpYRR4p7w8GtXX7e+tspywjsD65Fm2NZavuYkte1vogA61XHihDYNnnSkfqNtbAXYmn+Mjr
	cmDrNxtZHB7qOVpKkzkszJELyrYIdbnjaUl3i71ccWumMLCqQJR97PuF7LhDeDc4pFP5uwq68d4
	7qGfz3paWD6jPNBf/S1Dy2mICRVaHXZOyHcnhjXk/3tvp/QqnYd4tIqFsxExYnc/RqkeJzqhC1s
	x8jyQu2VyGePvypHRvLmy0fnFZQfVjujSMKm8+3yooxw/tuqJQf16h310gDxM7QrmRSxt5QDwp9
	kaEC46xQUBwdD+EiCslDJm8dBIGVgW2UJaNLxhCpto5z0A09tU7pAfdQ2fe6UC9JtU0uua3VLPo
	xeTBA5cWljyjsjIQy2rel9XGefw7RATOYE0m3TngStDQ==
X-Received: by 2002:a05:620a:1a28:b0:93f:1936:b20a with SMTP id af79cd13be357-949bab284f6mr7628066685a.76.1796288654204;
        Thu, 03 Dec 2026 01:04:14 -0800 (PST)
X-Received: by 2002:a05:620a:1a28:b0:93f:1936:b20a with SMTP id af79cd13be357-949bab284f6mr7628062885a.76.1796288653664;
        Thu, 03 Dec 2026 01:04:13 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:13 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:37 +0800
Subject: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
 camcc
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
Message-Id: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=957;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=BvDtpa8vkRfmoxGuGNXh628QKSxV+lqMlkLQEVgXEOY=;
 b=7q4G6bmCL1eXB+hUOY8/dzzF3d63WNgKN8dSsZnyhwS5s7wLEwY4rRzmn2ruW/zbP84dABTGY
 iRNS+EE+pMID8q5RNwl/K6ypnkvx75QR7RiezFSs2Mi5Fh63p37+elh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX8nJmosvdbopv
 lT5sxLvVg7UEwb4MHxf0DO2hJ0kmzMT+nr/0ShMUFF2KDzgGYmBrqgJHlgMi3V2ogKjRyvq+MHR
 MOE9cCyHFvk2aTnVI7w0d/YlL7sHTuLsgWgb2cW4whG+6R/s17VGb6AUnnXzsuIL1zJIJvMKmJL
 XJpkRMyHMojT6MMQ+sBHYDMyZgL+aeVPeXG/lMK+VUMYIozWUywf+APgb8kO6UpmqoaKvkYQ4u9
 e9eIvzoMzxC26r+tBIP28+TuxRj5dp9/ihzhtYVGPywVa9jfZcsJ7FNgz2k6gqtIRenz2yTkhfr
 LJNI8EohwVUmTii9M40L2luDrbNKcdomW4hbpROA1WVxx/l2AHkt5nawOjvJi/m3vBGHgz5/tDr
 AxxAsfiPPu0FC2KwIYJJrDnmDMY59iukc7nA6wiQJoqvI6hEO8gQYUAh1a5qD42emOzmNGmrlK+
 bHmiBMFIsQyuKTZqEnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX1CRIh1gTvQLM
 LSPn24VHj79Gm247fO+kzwhRzJASUU51teaXBe1RoNDjxKhOcco6vBQR8D5qmDPVYenLqIT5Wuc
 4KiqVtrHhGIa/DJzeyCxf1lZU/C/7i4=
X-Proofpoint-GUID: 23GOWB6DZEq8e1F1Q2qBq8q8XQnTJ8Ok
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11308f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=i3USAYRW1F8oA6yQWjEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 23GOWB6DZEq8e1F1Q2qBq8q8XQnTJ8Ok
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035

Add the interconnect path for the camera clock controller, which is
needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index d8a853c31eeb15fb1d0023fb8b5a5a59a9ed763b..7d59d1a2d41e9beae01a4b9561d934b70aecdade 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3791,6 +3791,10 @@ camcc: clock-controller@ade0000 {
 				 <&bi_tcxo_div2>,
 				 <&bi_tcxo_ao_div2>,
 				 <&sleep_clk>;
+
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
 			power-domains = <&rpmhpd RPMHPD_MMCX>,
 					<&rpmhpd RPMHPD_MXC>;
 			required-opps = <&rpmhpd_opp_low_svs>,

-- 
2.34.1

