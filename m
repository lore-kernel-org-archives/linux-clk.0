Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288650;
	b=KVS43sM7/835jPGCUwgE8D8BA2BaefDpWVXopq0T1pmjVKdygdlVrCF+kTDiigmM6icw
	 YibwHTE1IUj7dAURpVjNXx4jM/0X0VyVwwV+KFgI2Axk9doT6YyJSLHIcAIhde08vO/mX
	 FaNOvHDzjAtVjq8NaNjF97+ecHIC2ZLDyIN+bkGNXDPRYYriZDc3SbnbgNShESSebNpAW
	 JTJr7CV0BfLEkO5rLWX1VaViojKXnxlbQ0P3E5lGuHY6BdCKzL1LVA1whlN3gDe131wbc
	 Q28yVsTm/nV0GEnp5+inQnTV0v/vCxncGEfs8nyTwprrc2oJ38xEciBGgAKIK0x/OZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
	b=zhn+5dKHpMjTIYsABfozbZOahN7pB6ok8zKJBA9ycxkTvF4PX/m2iUbOUqzloIL+0x+9
	 6JdrNlqlH78gCEwsPvPdecLgi7DRUnSj56xJWNWp7nsnmiwidiSDhL+zsk19LHUORlcVd
	 rvdrqZnp/6aoh37ygdO1PnlMYR7LRWnxWS+jCzDHAG9aNl5rGJg0ZBoJdFZGVpCGjjI9x
	 dqxFRccYKPI1voBSgRcFvMaYpOPeBRxPSo5JDlTpA/FEKiF6/FIy0IU38XSHMJGGuNxBh
	 dK7Mi36sh3UczPyMPNwIBQJp7qRQODaKJYz5HC5+4cCe4b7aqrwzttlc80X+IUrkqWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bzFPekYU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SH6+xXKq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010CF606A32F
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 09:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bzFPekYU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SH6+xXKq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jx6F2837704
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 09:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=; b=bzFPekYUGDFho0a6
	GVjUfuwJJTo/Zs6pI/WKYSpV5bexeobYcp5wV9vnWjv+L0F4bvLZC9sTKQQAd6ON
	GD4NVeT40Q+ws/GI2bL/29Y41vE6zH4/CTVHM3/zCSHWTTkytEpuWthk6mZ+nwx+
	HJW85Y2+tXjSxKnQ1bvTQxm3+DjGmemXoLK4oAeSt7PYmhiw7VZVlMSJHe0lc5XS
	JdP6GwgGq5d6q2QwYMgrphvmBNlXU+xHe0YHPlD88lyAbs4LPS00oWTDRLU365bQ
	IFKLyzEcGrGC5Yki2O2oByQIntRamj3vWlilFRVwbi2we/nOURytqbEUrnuvyVWl
	KSWmAA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78xtk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 09:04:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a75bc3bf3so51513785a.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 01:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288648; x=1796893448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
        b=SH6+xXKqcus/wDk0lGrYRU3kuj6GW5aZHl9mbJNvI48lSsF1jdrSIsY8pylFk4m0DC
         VFHlVvV1NnbUIxZjP+gK6zH9v1DRBU5aQBK1GDYpy+JhtZuj5Ji/nKQ8g2JvWKcIeniG
         97uFqkPiV1KroM1ZhjMRYbk70ctZkjPxrCnbdAmSNIqXIQ5EskvvtfQGvxk+Apwz9O7k
         s6Y/uuiYL2s5RmSIibNK5BX2yEUteMD40qj2UIQG4iiHPKnzNwu725dSEBBunbAyFNfv
         nxsdHxNmhLdOjPZRYOkN4xgr1q6Hpn4NMeYLLWLMXzT4HfHXZz0s/4Lm1QDCzDgiyLeZ
         BqUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288648; x=1796893448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
        b=gnQ0Yl76Njr/xaBJiSkfAuychSb2+hq3irZKCPIKoG0FnX/qnnfBwbaIuq7ADwyiYi
         Q0i6baYRR8pU0ILEji9mviq39oTWUQUveumuSMiXyZMIAwzcMFAUaL75O2TG1oT2zI6c
         u63cBJ2iQgYBQ+HQdL1sf0DmtQ4xoyHY4rKizrxSxdVkpd/2U8iF5dP9PzUR5S2vcYfD
         kNQZtCtt9IJoy7vv2HnW9jtZLDXb5I9YnYrhup8MAubocI4SStBmWWyxpHY45gchavjJ
         9t9vlTisVtqEaUx8ZN65DMyw+JiLiBmsJexNiczuJzjCU13oYrmwi4qdNlXz9pQ/OuLy
         v6IQ==
X-Forwarded-Encrypted: i=1; AL+hErH2BifXoIalm0EH0BDG3FUQgsFRiyKtm6mW4JQolkxDmzymE8qs1WhW0Ct4aDKtZaMv7xnZwRKMhKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HoFRdrlJQS2utXVd9fnI5f7SfB5TFC3AVHIcdaA4GdG2JNnWC
	JpYGHjcM4/knIUCxfS1tBSh84U+H3xi9m1d9QNAcJCiqDrbHsLBuCbJD552lQK0lCcFQwIlGs9y
	ZcUip2op980VKkIRLhWLGeW516cSLDzlHVDO2t0a4yDE/88f+hjwGZchaw0TafcI=
X-Gm-Gg: AZFdTZdm+Bu/QqmcTtkx4gkVvTS5BcnSxfN9RBR0ewq180NCQo88X3i31uRliM2EB1p
	322YAuv98Qj7gsXVjNAfeKKzHoGRsq6juKVz0SaerI1us5RkxXbmGR2OXVrJAsklNt+0j22+Xuq
	ckhaVFgVJj7EkQh2BV33RA0kgnavObodpr9yhQcb4k4+v+b/HP3j5JlhfSz4FR+SKyPHNhuWZx6
	gaiM0+BArxGtPQxn23Ql+V/L7Y4e1xYRhqzur/GldRi86+ZD+9KnXW8rZL/YBIPLccB0vmozgXP
	oHb0/bqqW1UlEZ21VNv8wPl2/G7USQZGAGiuqlkAU/cJbN2mh+jf5wI3l7YJrW4ynvYRmphTrDP
	Udopc0Ve2Bo4irGyjUF9hHHRrPpLez5qx+/WVJ1OWNbcjRgmw/zmE1kbQIg7GS24wCgBNkfeBkb
	2LPohkRwDnoFQ7Hy9clbmiNJShff4QycsR3RR+O3uamg==
X-Received: by 2002:a05:620a:f04:b0:939:6de6:9518 with SMTP id af79cd13be357-949ba9dcc43mr8163357685a.47.1796288648146;
        Thu, 03 Dec 2026 01:04:08 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:939:6de6:9518 with SMTP id af79cd13be357-949ba9dcc43mr8163353185a.47.1796288647682;
        Thu, 03 Dec 2026 01:04:07 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:36 +0800
Subject: [PATCH v2 2/4] clk: qcom: camcc-eliza: Declare icc path dependency
 for TITAN_TOP_GDSC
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
Message-Id: <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1349;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=fBX0BVvUrTuQB5+wGVCoYOn8ovz/Wko/EuYXZhVuvTE=;
 b=k/42xavLKgkMx91Pu25imaF+AvOlodGaRcGrv5BX1ZVNpH3Lrz5FMEVHPVYzTjdRrg+gC4BAU
 QWWELczAvp0CFpjRIsap4s5/L2/NOeY8cgX1F5oUciVyA1LzIgGgCEB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXzK5WYoMoNvK+
 lZ4Oh4GRzLrWEDGqyrN5sF6Al+/sM+OHW8IxwbmcTHvO/hC0ewV6Vu8f/6LKku6SwNp0KmbIdUF
 GiGxdmveICsMiXralgDsa2GzLI4t9ulCg7WRNcgffc7YOTuVeOsayX7HafPJtGwxmTvtCcU4bRo
 QRKjIA5p+sbgp2wgnM8qB/fYbboa6AKnT0AGwBtk8nibadWO8A4Df2KBs9BcbfsEdgngQl6az7F
 1qjtEv2gexl8ea9b+8RSPHtlOdZzR43zz/5JrUwrBz48G4dfnka9LzG9QbzQk3Ur6l2bUP54CK3
 WZuRYhN6S9RW+qmaWpzCdmMVdJZjH//SO/GxUiLg3vIGTiXW0BBOZT7Q1HUUJuTwE7lD+RpxF0B
 mVN2BgZ07Mb15Vp0LPG+stRYwuslJQOTpvyW/3YHfXoynY24ypVTwCWJFY7af/NLZJcDP3aDEWN
 zx+YTwDcWtJz53BD0Gw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX/nJzeYl+OTsW
 z7Lz7ccD/fXoqexqg7VUOymEpxKGjAAnVfQneL7HsY16onlUfBt7C5rbIQmiTV73IRvfrwaBiNJ
 Ftp1OJPg1u50PHPWpgZDOOTlYO4X2hs=
X-Proofpoint-ORIG-GUID: x5ThBpe1cGUdPI7SwX343ZReuGF-KSKP
X-Proofpoint-GUID: x5ThBpe1cGUdPI7SwX343ZReuGF-KSKP
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b113088 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=schgL9W0h6o9fvJNLFgA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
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
 drivers/clk/qcom/camcc-eliza.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-eliza.c b/drivers/clk/qcom/camcc-eliza.c
index 7348f4dde65aeacc27182a926a8c0e5b88eacd74..389fb580985ea8b667ab8cc41c6675c0d9057a42 100644
--- a/drivers/clk/qcom/camcc-eliza.c
+++ b/drivers/clk/qcom/camcc-eliza.c
@@ -27,6 +27,10 @@ enum {
 	DT_AHB_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2526,6 +2530,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.34.1

