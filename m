Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288678;
	b=OwTSP5jsiJI3o+zFR4Hv57afGyUekN6935qVHa+kQZFcBEp34MRDDtV1IOoR+Er5eyEg
	 YAGiFsvfpwPhcIKL/FvpNEI9L+cMq+NqLwTGZ8Ne2illXd0YYhhP27NaXXkBzg/cLwDrt
	 9mRARJ5XjAQPEVzZTiZ12bis0Q3f572Amic1PY0lqAR83qv5WyfxICPwJSD9xoH2ve2H5
	 1XFNZyRN67DsYx0zxutsQR6VRunC6OW8KBNMrPhRQqfoXi0hPoCrWXp4iUICEuCsbXTEP
	 kk8deVupj9w28T1zWepStvCP7ZfhNsyXgxSSWkAv4Mx/mIBwdSxrLqXOVDkllOxHekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
	b=PhlcplKW944llGV1t1vwwsUNN0p6U1sQehw9ISxSLXj2lGvl290+dlrVT7UQJb3Gxjd2
	 CbChhg/DBCcgFFbdHri1NDpfWkmcKOz3a+sndxwNiOndWfGC8LGtdLgavOjRcKsvvGR71
	 VDw1YGnCGLg9PqEmypnXs+V3ClGF/RYQnVm2/6pGu2Ixw7dnN+fgALqVi/5thyny2oern
	 u4j4E+PNKttzfjVWZ4S7FZgtSEjrgiO1LJINIVrj0QDKA1TlG/ap3jBEXaU3LxYLluWI0
	 NT60ervJ9RZs/Rmdd9wPav56udxdxMxs95IR5FVJCOLSgrB15f5vMf0Hl0OHi5kgR9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JduLis4P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDSokUC1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B548606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 09:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B548606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JduLis4P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDSokUC1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kflo1388751
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 09:04:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=; b=JduLis4PcRDDjUmR
	c2Pxs3GdNCTkSovu+vEngbY4LyzFXxMj21tWZSirEhhFFdauJgKUEDhE3sYiLJ0I
	Ihrampsn+rHT6YID10Gxd+KnrqK9FfM2uMvwgqzVaee/m/0++ko4x6xOWvakHvjw
	cDBlwZNxUJ86ojLWY5EELvZoC14k3cOlB0cr18wpFTqqYANJybWtcVQ2BDr/Zmdx
	WBSwrVdpBDKuPtJIhufQlwFql3IZ/1dYaPqjZkyQDktW3dZTt3ZZrhKbPfBF6/U1
	0n/JQRRxhZ6lG5bLU8DWUVjBcnqC7onwbpq/xNnuS3r3rncQMSZu/VRB5EZpy4ab
	2dfElQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28hmn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 09:04:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so2194304085a.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 01:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288676; x=1796893476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
        b=eDSokUC1hJ5UQu9DitQhHA2c5NRd12bIrWV/RuA13V62Akj6L4fIqTXPpaq2GQhnES
         KjlvGcPLpM7IhvvcEUloZoknIGN+LgL5FwN9CJDZfzeKFgRymqOL0mnfBEVQwSIreMUD
         cZ2x4C6mp9BSzX5X2c8Lo02XjfPIBlKNXIVFMmzcJV4Hut8n/aNqD0+qpxYC4LU09bQB
         +gWH7HvwtMXbS3Awx+rZAw4pbLApn7rujila5R4GdfuU+F7+AhsVvEy4XNm+HeE935hi
         tE5lznFAQ4ot+85CgnzYZzKGhfCJZfU2gedn4nQFm0bK8oOIRkBI1VH/FEUg4XgJw7AX
         0Slg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288676; x=1796893476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
        b=LO5HydgQqbcGpKqJjrth60z2/q8XKb/aMUGCSKE+PTK8jBqil+SQR81Cy8JgOA1++O
         MCPoYYMRk+uXzZjBY/397xWEr1peCwd0qA47C2ZzQ5w0S6Jls5WfopFmUhkr3qHwl2Mo
         SXzSlZlsM4dI5X4+MeoYL35F8S12j2Msg0WQiAOOnLormPDqMXEDGnl1zsXc4n48rfuT
         +EmVV0/G74KDjwa1B6mc71v2cz5/WCPIX/SbXn2qZCY+e/48G87z+0FEC2zKJ9SYnS3z
         fxhMSh+MgwBqLWVMMWXmhtNjq61IP2Y0RaGCRf2iAWiUgmGrvib1yx5wq9Hc3lw57g4U
         6eUw==
X-Forwarded-Encrypted: i=1; AL+hErHBXlqsKiQyaOLqKloQUsPftBlXe847IVtgyaQF+WGYMhgG+r75s5SVcyRKkg66hGh6qrNdT/4Rh7A=@vger.kernel.org
X-Gm-Message-State: APuU4Z90+P9wy4djuaSK2ha2a0vzBgUr9f6CR6T3TeXgE6JqdsBUOWZA
	CWtWKAu0TRfxwTaF0ifW/3Ujul1yCvHrEkbZYIByI+Z+q78B+8i7OdERePMk5cy+0RfCdlvB6NR
	RqEv+bgUyIjzAs5Wm5Y5G7Pbfdj080lqMAsGRvVAZf+ydDAG2lctcGWbErm56pW4=
X-Gm-Gg: AZFdTZeja1AzBsrT/tgC/AHzOxMashr8ukrsrYKlXTZE3XsvqiE8EaKEqdGv+CKCd29
	p3W8pRZ1Fvr+BWinQH/MraMKnXkLvdtke9h5nNOm0g5u11CyyGhUhLmqkBVhPwk2hxHaGsRBR7k
	WSckB4iKDHjMQ+NQr2Gmt/YfvPZAArix8AMwk2fxeIub0SgnOXLPevcZoZcO6nc6PYS3Ki34meQ
	SX3T0glONknbeCkSs0JsMYT1/fDh4yeOQAbP8o2Sr85A0GEH/F8hoSVk/AV9szHmT5aPboZTY4x
	AUVoXIpeTxs8yzxk4IYwUc4PiUmnM9gbk/SEQDR1hBLNaA8dwCiP74xymeXNUJg6t0GL7uaprsi
	kBv1SjBTHlhsV5HaY1Ezk8WV7pMGdgh7hC2hxirrNeqobFXX83AugazwpO+VTiFGohBvbaLzszx
	st7PW9WvZazFePDIgiaT+9mW/yaIGKdjL8e12geNj8QA==
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7925626585a.4.1796288676579;
        Thu, 03 Dec 2026 01:04:36 -0800 (PST)
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7925473185a.4.1796288658503;
        Thu, 03 Dec 2026 01:04:18 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:18 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:38 +0800
Subject: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to camcc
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
Message-Id: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=930;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=hw0zxzf/1xzDeDl5Y3u8agRf1bz2PCqEVVqN89mjp8I=;
 b=v2IYHIMxHg5t5/vz4T+kWLAmEOE55/pTbwaYfvneTyjNeHDYexQr1UvUGxBXqqYbr6dcFEQg+
 6++OQ2FIM9TD0qvBtXrG8seyYdyF4KauFg0fVWu318ZvOER0sHCWLC3
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX90XqZCP7PFq+
 Nn72djXi3Q142M7ZWM5cnojZavWiazAV4MDzTqwkPSXfF6lXRxjesd7lbm5+9//gX3cdZ2yLJVw
 kqmk2T05Tox28njl6B3P9mnKvr3UWHS21ftVvj4O3LEcKOlLg0vIWqusn2Jjk1sgmxUZgU2hEXZ
 /H7EJ9mUNZ1CLCKGy2s7IrGUpwvuUsgfhbWQ9CJJHtUl79H29PgQcUTws/itKPa+CwujoOtrRjN
 nv8WqsvlF0o1I+wkZKEtaBDk1JIOzeHfKYjqZJeQEmJdHaq4AQHBDysU3NYGTNknHgAQ8C1NXS+
 HaxUTKIduXrEl21znU3+f3lnIDNIOiQ/tDn9X6gebMtBabmZiOPXhLSO6gqQTjN3sLzexkf2x1P
 rvQeQ9qlZiT3/EFZVo4uiKJpIv8Mr0tomgVRl+aYri9DWRW5dAB2dWIb0sIVyx2+oTT53Td6+uj
 JfEiIy+JsKFIllfcdbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX56Yk2afSRytJ
 /1W5G3hKwHbzR3g1yAX132RwAJo53Obhbw+HYVv/kuj8938X/nfp638Z8i4Dp11La/lWB7GXLVI
 /XcgFztpPNr0mauuRfZ9DsN2TmKSDFg=
X-Proofpoint-ORIG-GUID: XQrEfGQwZQ3kCDlta8b-1hWNjtUlGWv4
X-Proofpoint-GUID: XQrEfGQwZQ3kCDlta8b-1hWNjtUlGWv4
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1130a5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=uBU3Tko-eBge3TvO44AA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030035

Add the interconnect path for the camera clock controller, which is
needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c025fe6ecdbf4d17a785d1532ba09e..9d0eacadee3fe72283219b630db751f27f61897c 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3456,6 +3456,9 @@ camcc: clock-controller@ade0000 {
 				 <&sleep_clk>,
 				 <&gcc GCC_CAMERA_AHB_CLK>;
 
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
 			power-domains = <&rpmhpd RPMHPD_CX>,
 					<&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>,

-- 
2.34.1

