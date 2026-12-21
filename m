Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835544;
	b=ARBTEw2vVvC5c5cv0EySYRx79bWPi4ND+3PW8CFCzI50TgW+oYH24iu7wAw9/5CHaT64
	 T27w4JUap6m8JzYCXFVo4yGoKj3zxB7b3q7JVIm/f08Jhr49qHU6oBLMezqtZPQH20CHE
	 8IRiRfPpuFqkUfsttppRnQIls132vg5Y1eMWP68n6ElZ0NS1VuYwOnZb8CHEc9qP78r2s
	 p6QymTVQBRhGw8/d/p1aWusgeQ1LolDkp66dRMWmnc30Ix5vjlZduPL/jA+S93AntTBaf
	 S3YsOKpI25l1seHcP7qZwGWTxFVEKDwknQKkbUkD8+YF1E7wvAX2gx5dMmdAA7IEZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
	b=zFjH0IBEKJx78x0pIzLVL/8mghGWIVTuIEKB6IQfWGdm3LyKIx/mJzgeHMg2uC9wuovK
	 ZPEDr3ImHP2aqIa0dtLxQpOxjW60ijfs1/i07mNWbjDzg7d/hFIAbeG8BMcrrw2CQH5e0
	 oIfq02M6OpQP3OsnzoMaZN6Ukr+1euCFgKtQ951M7Yt8rm2qPhAHngU7hBtVTsyoJQ762
	 gEcnkh1NY2kv+4pbNOpeStOTS7zlypFUIj31HaAY50pwh9WzTjyZsRz3N6QTH+TCyT090
	 YHiPU89fjGuMep3HlmskH06zdaJ0H5poxepVk/AC7X1EPRweWsu2L32HKyYi6XGfJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C67606A334
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C67606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aYHp350794
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=NU7FwGqzNOuJBCz05dj2Az
	VsSV7cGQBusW2vdF0svwU=; b=WJcwpvnW67e25F5yjeAPn6L/7wpGwz7uK+atHF
	XVMXQXf0ZsOBBLA4FGZO44Ed/bocT2OWDTUOENZfp1djv1kwCwpeUs8NwV1AstEA
	4MervK/IrjdFt+AAtqAJbqMiC8eAFtDqLMDuwLvQZ4NFfXrOqlUgXuHLZ9KJ2i98
	2EnesFol9JcEG8E4RGT16ByLUYgUPJ0tIYUzb0qQ5zbd8YTbMgs+BZUZShIgqBVO
	w8tZSfj9FKXgkO3moAMIogiDxb9T/0ycJGpRxcel1Bd3JDxdNCaLn2vo9oxjq9SA
	m0+WXvzy5p+SUiMn1CfbDe+jYn3ReqzTO7Nin8Mlw7BDKw8g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vt0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:42 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38abcd4209eso1475454eec.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835542; x=1798440342; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=R0pRXxcVZZ5y6RE2kKsWi4UdifD2NcHV5/b/AEDq/V0xVLbs54EZJdeqOMhtOfCLUr
         5OXtABoKftFZSUxOiryGlysZs8FZCr3xibalfj6tpq03wJF7BuvAwIQprrARiNT723z7
         2BlnP7LGJLGYTHpGRULLSJ6UNcJF1Ma50bnHGvAYarKEnQvTSQXiToUmnJxMGR0FPwX+
         eDCDeYB0rWGEJTD/KVONATsvohVY+GNefEhm+KdsjrChl5CzXmmJ2U0QNdQAYwg541+6
         fmtdCr/o8tiJQjyRwYIn9usZA5dyoKcBawFXX68I4gT5/HAfVy+Ay6XvMk4u6Gx+Hn5C
         iaLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835542; x=1798440342;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=v2tNTjDaeYPNB+AopHAgVHOKIOoqTBaA6ow7Ea447D4ryNxf1dOY1J00CX0F0IHS+z
         O3k9jDYBpIQSY5AyO3YDZHu9IgQi6JiHNkC1ZpgUSXoxdRhS+5wWZzuA5pQFLUpiI/HS
         K9VetA9HvJhzcmRpE1uFedsym5qDnHjyaz3NSr0DL71ANK+abfNyaDPlMgGaSQhZbUaK
         aS/t6jPNDmsngEOdgjzsQKVJFdboelX23tNntpoxwh5KkvwOh0AF5Xoklqn8XTnuMuoG
         HDvUpDF09TlLGvzyYltJxoDz7ubavutq2oRBqNSA3xNKwmqqPtSqMmX3uyvI/AJbP7LG
         rSiw==
X-Forwarded-Encrypted: i=1; AL+hErH94UVpCVdVtsc3c95sp6dw2fP3io5iURd855GznvEoplT8BlllsdchLgEBW85KpreNLb3oWLNplyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE6qBMDnnc1uZoh2yd+422T5W8m33R6E+VhVdEe4SF4hJIB8pM
	fAGjSGwkpDKf1MgX/O8zf1C5XPFIK8L00EywgotSJXzdrpBbfncfGxCjxXo2cheEB56r9uLOuRZ
	gkI/E4SSxslCpR5yKT7aIxu/+ImGt1+OHJq7OUIcxai+jc/SVUBjohHNwqVq7t84=
X-Gm-Gg: AZFdTZd+2NeEj9NPM9StBof5IgFSBoH20RJFD/cvHLxvSSWtuOJ1b1FYuE9PhazJwN8
	i8CNir8O35DFL1wXxLk65ohmbQq7IlIkNa69vCcZ7t/KBxbLjTsmqaxbIvMYqWdawnPc7fhjFSW
	JBrSqPVBr/uuy2JAd1Hj0HYVad6/9IHj20BxYxvICrfCizva84uE3txMdiD74Gh2++Wpc73jb7V
	PAvd+s7KjXaYebZWAo2VLP4/bvxZDYsQaFHQQ6O/DucCXEOaCDOb2e4ngJzicaNKNLrYWA1TW+j
	zPZZdbowxK+i1OZVdc2yuXPkblz74LUzwxTWPiydiYQ9+VLu5rlRn/Hv75+i70Ihku/PFS0Fmb+
	0MWKIzuzIg0dsM84al2iTlJJdtY4QdJK6o3kyFeJEEW9LxkuQ2NAS5d2lBv1CbOZzE6FZU2/DFz
	eY0qpwy4T13QQcCjt6jvun7fLy6w+Nr5cpNfXLtk69uj+kMQb0RhWMrSptbxrMPk5KJDhCL+kv6
	o/T0ZvztvsxGBoX6g==
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776781eec.12.1797835542139;
        Sun, 20 Dec 2026 22:45:42 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776746eec.12.1797835541652;
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v4 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Mon, 21 Dec 2026 12:15:28 +0530
Message-Id: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAjLKGsC/3WQQY7CMAxFr1JlPUFxmmRaVtwDsWhSd7A0tDQpE
 Qhxd9wWwWZmE+lH/z3ZvouEkTCJbXEXETMlGnoO5qsQ4dj0Pyip5Sy00g4UlJJCkMZC3fnKOVe
 1gpvniB1dF8v+wPlIaRribZFmmH8XXlkwC0/n0WpQMoNU0lv1rdrOo3FqN6S0GS/NbxhOpw0/Y
 tZl/Va8R8iaUaid11CjtgH+QcsPys0VLRk1GEzVNc7a2v+BPtatIo4XPsm0riZ8k1DOJZq2RY/
 XSb7EFROPJ4wNuZVMAQAA
X-Change-ID: 20261013-icc-4519fb86668d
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXzOYLql3qBQKj
 PIZ2YG1sZB+kO3SB0TTlfGCAH9pNsKTuhZC7x2T4avijK9f06snY4KnhPgmi1M515H56T6cEAif
 QzWyv9XwEPDWvTL7TOTt2mpmdYgkF3M=
X-Proofpoint-GUID: BYJo2z32A38q7ZHlizvmrnXsGgMIZIOs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXxlrtJwaKP34k
 t4W2Ge+yABQjDDbOOj5K7I+Hgo8U3wXISOMF8yaWsBK4CCCImWFNAPo/3SYyXg72zVbzRzMflja
 tZiSIO+bBfrdzpC0QXqHxyNbMD9VQdM+zqSWB/CpG0cLKqwplS6ParqU7+CrLTVH5jaMZ+MhuzA
 FMVC1RlA8+779ie3MflON22hia4zfxuAVlN1m+ml9LKnhRXKc//LSOj/PPyPjqipTzSp/4/4MCd
 7C9XRKEFaj8b4Pqm1DvwYH5v5QzXTCUvdVe3bhT8O2sq+Ss/3TjPfAlimSlGBUMUnLctOp0Q8jQ
 okpn4CSGzXY2domTyvgGQVDbNZvX6nXuGzTl21Kno9c+wTI81osjH+cV18de4icQH7LV9Ajv8Hm
 IpSWiOC7hTZwSaTDr0HP8K8pE7wH7PLjVbcd4dhIjVpAqwgI+fC6rfF37JvWzFb/AYWhM1Eef/5
 6hBnaFCLSB1DgGuQKwQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28cb16 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: BYJo2z32A38q7ZHlizvmrnXsGgMIZIOs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v4:
- No code changes
- Missed pick tags in the previous version, added them
- Link to v3: https://lore.kernel.org/r/20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com

Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

