Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678855;
	b=j/tUeIqUbreU/4rC7qmdOIN+GU0hw4mk0RdDM9GdOVK4sPyjY6e0p+34mHBwLfZ1NvfI
	 DjbcGav1htXX78sSUJ7FIDyYoa0yATFgu3O0ByF+GWGjSKFY4wamgEpyMCoQIpRrEFuio
	 C64RZcXVwNfhKfMGQguoUOhOaQVyf1CrujxS2nqF1pkccKy1b2VTNpWjNhJhi5rttKygm
	 oJ43tulp6BgfXc4bStlfEfBfaNxizMrmFDloqe6JlJg7Z75oc1vsnVSr5UG6FzX97h7xh
	 EPeBhnp5CTEGN9cFhuhfKkiJcXcPr4VS/F3VbwYNZVFDtqmlmMD3etII+iC819wgtfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CeLc7Ar7Bj6P1m6iz1BoTYLy1VQC1B2+i6qRcbmopMU=;
	b=E7eEtJ9f5UCwaYi6pJJm8jChGRgXctcUn1X7WuMnaSVp0YM1yXom15xbBXciMwJmeH/G
	 vXbpD0urPHuZm4CwSeF5h1KbkEhn538j/AQKK3eKEhSpwBylOQf45ZDb5l8aIeFwcs6Ht
	 5Y+bOlM5qUSWzul59WNNTmwMUtREAiljaD6EzmFJIsR+uk13zaMLOS9FC2rAOBp4TuHrn
	 0n3f3+KqHZebPKDZdYRqSCTxbYOVGuVzUNK8iQBmqhx/Gq51t/2iDB1mHla5K+o3z+PiG
	 Frj6+slJE+FMbWTuFUV0of0VwxGIHF9XM/UaWzLvxg6sVLeUaIuCHpUqzMLuw40gM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iYi4LqxU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g9K2WGLc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A40F606A332
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A40F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iYi4LqxU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g9K2WGLc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uN6L1808105
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CeLc7Ar7Bj6P1m6iz1BoTYLy1VQC1B2+i6qRcbmopMU=; b=iYi4LqxUc2UaQAOO
	o0Dw7Bxb09/rz+J73Y+/kVOeHoDY1RJxCLd8do7URUr72sorltJYCk53E80VDRnl
	tlPxxFTTcTrXi9nEZ6WSnSmpSqc710iZkT5kqb2dvYTP3qTEYXRb9zTBeZzdMLdq
	f20GNBxLVNi1KpuFEEGLQntsdtXX6ktB4dwULG0C73VQdYuZBb0G3z7ANjvESink
	0QHI4VW5ib+ClJk1owbL11e/keN9EJ1tNMgJ+zhgYMh21IYozLfgtwVH0fbfXxwp
	vYQP0Ysfumg7UBGuf4hExZcPt9mHhR5JQ9oKP03f+qPASzoyMQGP2zuG1aA7VrBP
	YSea3Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugspc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so614799385a.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678853; x=1798283653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CeLc7Ar7Bj6P1m6iz1BoTYLy1VQC1B2+i6qRcbmopMU=;
        b=g9K2WGLczR8HoFkDzG3NMvzEwDxpoKyEF0O3eLiRDSqhlYgPBboJ70H5m4kflmab57
         CwEdhgqQf5hfq6bK/pPnChuDgUCTymtPtyb5YGfdF/XpNuGZuFG7ab7ko6key8A8qQ3h
         iUzZcwDmDIqG0A21unr68KefRALkPP0Zx+7kjYjyQHeK3N4juz8H6acNSSxnYIBTbZN7
         yAFCT4UwQtvmQDW/bI7yO5g8HPQe46nk4GJkoob7RgOksroV80U72lRch4qUw+ZXAnmo
         1vAbU3lR2QKje0ERoP3ubHMlDIHO+p+H2a5Je7K1sDsNnuJk1YJRSVD3M4qikGbuOmNG
         dWeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678853; x=1798283653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CeLc7Ar7Bj6P1m6iz1BoTYLy1VQC1B2+i6qRcbmopMU=;
        b=gBNXk10HVoUCvX0r5NcsZ/bVuHlby6CCEnysp/dd5qAk7aBzowd0LDqGTEUM7GYKXM
         Pz5J/bwtLUFEfrOh19aB5yWJYCwNFN2l6l6pm4rl8yFlEbbtHBcY9c94SBetbVFl3MTV
         Ao7i2CmUUlI18cCFrp+/YHkb13hWjcKLLMeSBwXtT8pHEZBKSFoKhDsjrFn9sjLbmgng
         1DV75NbDe7+u1c1UkYMgy17MlzDLfWym17DRiJuSdF397vZCWDdb/EkNUYA+nFq1S309
         koVpde2cUCp3inepCH7iMKVM0s7sGi5PD8q2yfAsFKdy1ezpMqPyDfk11ndDV+mOdncn
         VDiA==
X-Forwarded-Encrypted: i=1; AL+hErH/+In4+T3/n3/bjSx7PwqlxWgfCyltIYLeRlIEVF52MhTvCd3aKK6RpID/WQ6UZK03Nz16m3ectmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5aMcq5YIKJ7clv/WB2KaKT0Gr1jy84KyXaoU9LWDpXrgdC7sc
	O9lf0CbHY7Tg9l7LK01u1qIvrLnTM8xtS97lc92VEjFG1EmkBdIjnZJkpMRHO/uIHsNFIANZqyK
	ov1YaXBYmLDBGhstF3IQt32IyyDr4p5PSzqaOGgnHxvoARuZdC/G2bMzgujyMVH8=
X-Gm-Gg: AZFdTZcYOISim/ZjryFDKR9oSugzwYRvVQ7NmWaY29wEXk7DX1lbqLKFG5x+XmB5LZy
	5yfUPApBjsaIQ8RH+wx9mJEhKGKAWFB7PkoENB/ySWWF6bbASIrimepZFFWSQEZqT7VXdBr3/FH
	BTHhJEE1zG9qU3BcbP0S2Fe35L/ZGi1VrMRI6syQniSGRUoHheoJOSCX03rq5wnRKedrKU63l1l
	70kOl3ptUmrI7RHXraPAkj8OidUw+Ho3MvBHHjY48WPYamWqahVDWKgmbhj9dYuBQ+i2bDBrsSP
	FqtZOJKP8At0the3szYM799ENzBBErdXLLcCBxdoXPu69lLd9fnCvxUgtBv9RzATDUL61gJsWlj
	EiOnCldl1aUjOV3b9eh0mK4DeK+rFloAtTZi1x8itUZZ92lTTEBGRgFOR5iPv4VuSfc3pNkhjYr
	wFKW5bTFSpGQi04E4Y+yNVOyB/06EkfteH6YLLG8QxUfG8VBri7CPDO6XPM6ekrKcm0EhGOmm5
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr156347985a.35.1797678853000;
        Sat, 19 Dec 2026 03:14:13 -0800 (PST)
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr156345485a.35.1797678852416;
        Sat, 19 Dec 2026 03:14:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:58 +0200
Subject: [PATCH v2 3/9] media: venus: lower the subcore clocks before the
 core clock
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
Message-Id: <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2503;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=6Pl/6of4d9qn8t8tQGWT7unuhxCYm3WbXQ/eFq1hxjI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb2NwyPwooERfmllCRMhxVOFW4LMiGWXrtkH
 75u/Ar3ezeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9gAKCRCLPIo+Aiko
 1X/GB/96qNk1D/9bpxJmSgQ60fHg5v3psAohf0LzpW17D7xPuyBsDABUufuJkw9KrI06uYaF3Lz
 pdpfYzulsXca7c59y2ryaPC2ftEfa9zAapdPjDKLGI+tomms83ol9Mt4aEekCzplsbE3o2fKfKW
 aMGddDrHEfI5rDxsEhcAM2G3PeoF8nPI2Dky3JNdGrSL078Y90bFpAi2N8qIEY3oUlOWptvYuLo
 /zBctwYklGtD34CwAuG4+sqBgDnJXdQnIMZKNDZ4tx/cXVFxE5akYMA/4ry/1gmCd1xA5xNrGIL
 dAP9JVOo2IJEPeYvwrji/N7N4wvibI4xDkBdLkzAJ6+KeZ2v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6p2ZW7MOmDVF
 mKT1FaJdgPDMBLhYyvOvgKsJjdoGrl89ZBp5g7yRsmDmULFEp/O06mDj71NffntD15Xxa9BxziC
 WcNF+kah2ppOUUPiRjsUqslAu6ptKcBzTAihCZ3Kp+/Qr/SKztAu1Y9rtPDY1X7gCGOV7dR6Tii
 N7BjbHvbSeQU8PbR1gqMKqGRQOS+iyOo5NlgxRw1UNtFt07L0LWIuH10cjIPKB8zJ46dd38mnSz
 K42sCfK21MX0qb6mnMkewMAGMJ+tYdA0FNCPEHVZHCoZmQtHZhKzZjKbLCdCh7MsxKlKH6mYnD6
 Gw39leYxWPEBB0LfPHxo7cVIJDT7GwUmQ3XFthNQw3Qyie+TeDs6wZqIL1kwTazVYd6xofZnfjH
 QAr+KZ31ay3ZiLrZXJLtvK5r9j88lfciJJ5ZUecg5BweBjZ05iDLz/0rIsVoqCO7QoaSXWUPMJE
 yllvhY29Zfqn06Dk7aQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5hDD6oLqbQVd
 sJs1PfiezD49X5cXP6pYMYBh/YNG5nkp2BBaOSxmDcdzShOS4gOLcXPfJPAJJ52uOpFtkzbLBpd
 2EK/T7KLWJQzZROKn+OaB280ssikO1E=
X-Proofpoint-ORIG-GUID: mmVK3eIqS65wZlAD6qNuxyE6Ur4qOGCJ
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b266705 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=uXWoGWM9bObQGPtvdGQA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: mmVK3eIqS65wZlAD6qNuxyE6Ur4qOGCJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

On MSM8996 the two video subcore clocks are generated by RCGs of their
own and run at the same rate as the venus core clock. core_clks_set_rate()
sets the core clock through dev_pm_opp_set_rate() first and the subcore
clocks afterwards. Once the core clock rate also selects a CX corner
through the OPP table, scaling down drops the corner before the subcores
are slowed down, leaving them at the old rate on a voltage meant for the
new one until their clk_set_rate() calls complete.

When lowering the rate, set the subcore clocks first and the core clock,
together with its corner, last. When raising it, keep the current order,
so that the corner goes up before any clock speeds up.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 29 ++++++++++++++++----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4f6d..e1a2e8e24428 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -87,34 +87,41 @@ static void core_clks_disable(struct venus_core *core)
 		clk_disable_unprepare(core->clks[i]);
 }
 
-static int core_clks_set_rate(struct venus_core *core, unsigned long freq)
+static int vcodec_clks_set_rate(struct venus_core *core, unsigned long freq)
 {
 	const struct venus_resources *res = core->res;
 	int ret, i;
 
-	ret = dev_pm_opp_set_rate(core->dev, freq);
-	if (ret)
-		return ret;
-
-	if (!res->vcodec_clks_num)
-		goto set_rates;
-
 	for (i = 0; i < res->vcodec_clks_num; i++) {
 		ret = clk_set_rate(core->vcodec_clks[i], freq);
 		if (ret)
 			return ret;
 	}
 
-set_rates:
 	ret = clk_set_rate(core->vcodec0_clks[0], freq);
 	if (ret)
 		return ret;
 
-	ret = clk_set_rate(core->vcodec1_clks[0], freq);
+	return clk_set_rate(core->vcodec1_clks[0], freq);
+}
+
+static int core_clks_set_rate(struct venus_core *core, unsigned long freq)
+{
+	int ret;
+
+	if (freq < clk_get_rate(core->clks[0])) {
+		ret = vcodec_clks_set_rate(core, freq);
+		if (ret)
+			return ret;
+
+		return dev_pm_opp_set_rate(core->dev, freq);
+	}
+
+	ret = dev_pm_opp_set_rate(core->dev, freq);
 	if (ret)
 		return ret;
 
-	return 0;
+	return vcodec_clks_set_rate(core, freq);
 }
 
 static int vcodec_clks_get(struct venus_core *core, struct device *dev,

-- 
2.47.3

