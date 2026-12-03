Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288643;
	b=vn7oSt/6cPg5VU3ul4oiO/ol4Nv1GHNd/RsuI3rinqznuW7V8caONJ092iqqoZtw2M+v
	 /8q96Gx475ij9q1yKraKFJN5hJkpvCNJ2Zvu04H/kCCqSUZNKPdwzQOhDtzwiIdB67AMS
	 zlH494OQphZpS126/yqxpfJJgAvgaPIo2X6MDFk/IFv0hmjD/O6VDOIIXvlGUBjwTahBG
	 nNzZJ3a5w13hzwW9pjSplOsMZQuvWBDtFSvC07P8L13SVRj71QxI9BTnhLLiJR/LhMzdX
	 frja0/UdG9KmVv/ZPyVMD4KIh+t8dJc9+zwB1KBljMOkMs4jctr076xEB6XzvF52wKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
	b=lEfK9Ayp8TIoAeDOHZgp8rpG2U5hVgwhtPjAfzZur3G+zpGV5XoxKt0ZFBROvFSwY1Ri
	 nYLzqZ3hU2uT7ELY5MX+qZoGu9ntULOoPnDspWPwP6DG/3KL1IFGZv58KBmkvvY5YojdW
	 xN3HIOxPriwFISuYNVjyrZN1TTgRNfwL33lrCdbgalsoSx3JI3Tti6BU+OYhqdwFq5mna
	 csnH2G3n3oJ9MEVAIbl6lfNZOdS2yyQ970SdKYq0M3QHBRqxUyUCnFEj6vN7hmxMM/bqE
	 abneSWoIenFBo/2cPchoxS+PbODp2DSZD18exz4PBC/zpriqj6SAMrR55L4LTarqEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqv4wONm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcAtnxt3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4DD606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 09:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqv4wONm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcAtnxt3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jvej4058573
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 09:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=; b=oqv4wONmM4jOcgWw
	fO4rMhHizqGs+bYlMpF1yyXTAotO/OxTFd5Vn/vi3CFgQMoFlCHrBIFomUdY8ZZX
	EEdyDP09A3mLaZKHnCu3SPyQMg30PDHkYBs8M9Y3F2nJFTVKwhtStcoFo18PR/LT
	TbukldBjRkqpwnLKspwx8JHC3jfGbSvd7ysw4mOf3OseGAE6at0Yu8AbiN7yEs+Q
	Hi2/OmldoTjiX/e2miPexRYEfqVfeMsIaOl91coFfIGCitRv8q8mpcSfDitWQKXN
	4Nx3uaukzlBbj5280JPpkD3ppKHHG0oyTe7PAFT2RMTU0AHxgaTjQBcqRmsd3K5e
	UsNftQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgqwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 09:04:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso1579448385a.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 01:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288641; x=1796893441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
        b=hcAtnxt3i7yb5FQVHM3b/uwuQ24Fhi4ICSH3u2IOjdMSEHmCs72fnC0QkVLJg6fT2S
         kM2sTi7RTS9Ff3Ch78kS1924FPhazlyueRFnvLykKpFIQkYxzegwRqMIqmNZ2NvjYsE3
         /AhOSaPVsmKfenUj1scLy+8q4XsY4AoHSoJtisxk9UZk7vFv7AeGwq60bxMR7T0c1Cu+
         AGRRbs/l2hSe+aBsD8f+EWUqTyF/Gcxpzc0QiGt9RDhX35bs5Mwbx/tDpT21vf7WSBQO
         A48OIQ1N5hFu3Jtk3VvAOKYFcNz0Alh6FaBXX0P5feVjmO4xcbOzXIC+qP2d7Y0W9E1t
         b08w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288641; x=1796893441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
        b=1ZAZ3193HS4U5N19ya9hRfsLEFWcsGeQz2VpsPh4Aoiipk1/nhirjHGr1FR0YL8pgE
         WI7ESSZdNeLV1JdxnYUvytCT7TpAiDJR43GXpi1WhSmwBbgyKMJHdk5F6ORTRwDyoY5a
         NhbuBOT8bBEaBF1RuxNsWxVGP1h+DgZwTxf1+cw2S6i2gMckjIQFRSgSDdEt4ngNhkSG
         r716e3erDcaOmOLqYIDF6bv3TOUAwd4HDgHxjeMVfRgUBKcpiK9ZsR5xwA4fXF8ILnSn
         5AKFn1n2bU4p4wX2+Uy2BqPYiZ6bZ84I3coEgoOPG3IJHHSmkhrJPd2FfX6Y4OzRhPXh
         JPhw==
X-Forwarded-Encrypted: i=1; AL+hErHDoxZkiRrZwXDD/lQR7EBPxp/7JdIn/kBjr2Y9wYeN7C0cDP+5Z98PU7BorAQgdrkxxhLTd8ecbBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uri+y/HOTf8TO5uPixA2n0YTQbMSdLdQoYPCJvyZUm+90zZIv
	SO+c/elkZA14zmHxWG0IJ9wd6j7bDlmqkxJ5tH6Oc9GwImuBngRWv4bshbkzISBQn1rYrZvE65Y
	TGK9Ye8fpHcEijj+lYbr/6BtWYTYYDNmLMLTDRQvw+1ElDjQZvBxhTcDO1482oU0=
X-Gm-Gg: AZFdTZfBnp0LNX0VRMMICnHdYTknv50/fWt8gQaZmsvLIA1IubMZcKQWRNhUmiCGjk8
	Q54GlHDog6HYaKwksQkazC3z6fGvZ7W06tzs/IHATvOJTi66tRXr9R/DMB+mZd1xPfH3ios+U1Y
	7kS2xovixSfmZMSHvONxl/1HUEZi7VwnlLf+Q4fItuU/4nRssYSAt56fqaq8XT5NkmYhITqAT9y
	oVxCrQcFY1OP98jnfqgNVkSeAMWtPMQMBLEE/eB7fTlXitFHVzWL5MaobV4SzrIt7j10cJhRFgZ
	la8XdF2dHRS7OunOGUqT6lO8S27SxdDLZt34Q9o8ucAKxL0f6enlCwAbejorVEpHEhk6te2gjLc
	Ir909NMoKmFqf/CtkfHC9NucC2QBzPewM3KV2FKsQrWiUuTdc9IbrHMH3gSycCbwVfAv+eqfWef
	HRcVLf+YvEIFIosq23A8WUlJhZlgTejIzfPQ71Vi0vvQ==
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7430140585a.74.1796288641252;
        Thu, 03 Dec 2026 01:04:01 -0800 (PST)
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7430137285a.74.1796288640819;
        Thu, 03 Dec 2026 01:04:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:35 +0800
Subject: [PATCH v2 1/4] clk: qcom: camcc-sm8750: Declare icc path
 dependency for TITAN_TOP_GDSC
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
Message-Id: <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1346;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=PXeGCst5RyNMwAFWu/PoUULPiToq/z/oA7sNlMeM31M=;
 b=3tRT/FrtSuN7pw8JkPpMIndIpvN/CNBJ2E8yL4B76RdSUNSWE6cFoD2Dp5n0WxgpJIUJVJOHo
 GVlZlYnG+/YCZLyzhuaT6FAknMvk6umpvbOq/VSKZPaHeVxnV2n4X3M
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX3aXSNDeZOPj+
 Yq2kQwzKzy2fz8PWZfRAimIzrS5K1QT/IFLDx6PmBIpcgtzCYLDAS9aJMqAjYt59ETTwf32IlPC
 mQMIs9iP8eJVJYew6oOK0L1SOXGlN8ze3OHrNji3johxoiNoHtNMenYiWCzPtbsPaCaoVhCrsXj
 3UkxUcm6HC9cf+uPTAa3FK9HZ5h12edPmp5J3CjMMVPgZbMuMYKCK2LeraR4Oty5JWLQHIrTZ8U
 DhWejgat0RdEnteTY/yrtk9n14w46/MlMbvwaYbxcl3jljOHxhjVDPyXBggmrvzXqEb1muC3jf9
 CrlF57kJG4HQSWrsAYJmX7HbHqAOCVyz0af7w+OitBSRwswXbTyknhIHS3Mg6HGNcgRVYSSFtU6
 5rd6ouyCV54AUwXmUJL6qOYm4Dk5H/rVvuWUy17+bLevQgqBsdk18LVnBtI1bD4eM6F79Kfc1+8
 D7OsDk2lw1KuBW8foXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX68UDFMGKrOAQ
 isgffcO5XcnK4TDBSnLy7JVkZtRxJH/+VlYY+MMEkLJRYTSiduG3caP7hvg1lPRvs/yrRyNh3bF
 /NMp84+CFcCr8+AqGo/8ULaW+bI+em4=
X-Proofpoint-GUID: PjY9MBHvzyRGxT0IkdR88M0q0_yWhdo4
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b113082 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=schgL9W0h6o9fvJNLFgA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: PjY9MBHvzyRGxT0IkdR88M0q0_yWhdo4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035

The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
without any client vote while TITAN_TOP is still on, MMNOC attempts a
power collapse while camnoc may still be active (QACTIVE high). The
power collapse then gets stuck, and so does the MMNOC BCM, so any later
bandwidth request through it times out in RPMh:

  Error sending AMC RPMH requests (-110)

Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
voted for as long as the GDSC is on.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8750.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8750.c b/drivers/clk/qcom/camcc-sm8750.c
index 4dac298f06b188e78a61121bc9452f7246e59c56..96a2a50a02bbfcc3730bf6737df7bf09d7c09fec 100644
--- a/drivers/clk/qcom/camcc-sm8750.c
+++ b/drivers/clk/qcom/camcc-sm8750.c
@@ -25,6 +25,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_BI_TCXO_AO,
@@ -2432,6 +2436,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.34.1

