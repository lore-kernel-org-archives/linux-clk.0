Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562792;
	b=PGoFmxzoZbF3g/dSJXWiBuAbhvKkCscNNJbN58Vfg/U3n7EJlMpIieQ4VhJMKNvyRQBQ
	 BDx+HbgOMq99kveyjQE9ByY4xuumawVFVvvHyjPImuOLj+CtF0hYC0Sm7wH55STnNZk/H
	 l9pYkk9T4qqdjQkKQkt20FXDGq29hENp1GMO4w2oRLU9HXAOVPi9pzFbwOkY+3qpQOAGp
	 gQ0nfT9gTxNtIL7BimeJr6OUazQpADy21StwkhNryjotnZndaqLiKd98Hs5UmzhD2ISie
	 0MiCd0AVREdVWQQandzTuRFq1ScApGlvFVgX2odhW5XCObmAjWVMGyIVFEahc35XZPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hlWW5HqsPoQOD2EEquC78yZL3yvDtR/w2gtlA8jK8qE=;
	b=ICJmIs/LJczMAK/efc6mWzjMCvSBu/8Q7EKlSvSLQiugIzLknsagIhTiVkHQB6DXK39q
	 yknweXWnvz5e5j2aSpOBWF9rfJ6nFXckYGaWolpBecvwr0+8aPa1Bm76dr2kyuaewGk55
	 P0bdmvDEcYXGconyj6ZvDTAYAs0eb9UWmlVlSCbj1z350KcR9NyLUVKMNBT3dXiVFM+He
	 lohmX0LUrKOuV3uAEvf+QrX+5gcFYYqaBfRbBdLLz7OdoOCtqSFnFl+UkkGs3nKYFESkl
	 89rekuHLAOnrz9/N6cq0wCzAvNC+UlszsebugzaFIdlqKtBBYBeWYxcB350aNRW1FpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=niFUKW+B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="B2AReIZ/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E632A606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E632A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=niFUKW+B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2AReIZ/
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNuNms3035915
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hlWW5HqsPoQOD2EEquC78yZL3yvDtR/w2gtlA8jK8qE=; b=niFUKW+BfEvas/p4
	ffT8of1NBSWumOCaQoJxEJB09n3hu2Owoyh8RMMGgFCOT6lE8sHKKo0D6Ob5ZWPX
	kzY1YUAsAjaDS6b5M85JYVgUjWcPP5Pr01ipRNrca51NxRaWrtl5Bbgx0KxL8s+w
	UqEA+YawUZN5pLc711FrPkqprctAcUSSlrE7Ufq7Rl2X37znBTyuyMNX0W7i2Nte
	TJ3F84tkDKDU7ObE4ANCf33Idp5yfdTTf6RmPhu1Qti/GZeKMgfEWQ2I5tQB/zoA
	pZA1blW8zaHk91uoefIxx6Ep3AKA0NXFhPVPed7C/8KEQmUyk0clc9/TI0fRONc9
	An6xzA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvem2q4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639f5so271671285a.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562790; x=1798167590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hlWW5HqsPoQOD2EEquC78yZL3yvDtR/w2gtlA8jK8qE=;
        b=B2AReIZ/OHSzGC4IdWBxWX+ZAofGWLU84o+ouRQgGoeYYf84FJeVj+pDQAYLlszLl/
         iq1v3XXoZ0mY4rHK/1WPUSR8blttlZw1PWMZU4Oi23it4OpQdyietrBMkMnhiJuNJuxP
         yKpokL3rhnRax4o9RyM2wat+rPS4t3gPfi/xyQgDZDmOF+6kKkDtgTD2b4q1ftTDYRqE
         g78xpCIaBzZ84gV/4QMAVeW3m7PrJht+40F87BUFnFoS9A/ilfhM9WE+Ojq4JRsf8QfL
         7Buyky5tgTTAvsk+kubrlw//yzB8pftO3XVVopr9LiY1jevC3yg/1urw7IdQULMjZHRh
         RbSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562790; x=1798167590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlWW5HqsPoQOD2EEquC78yZL3yvDtR/w2gtlA8jK8qE=;
        b=DLTh0Y5W5xMK8cZhxkIRNDiFIJg126n+SxaQO0S16ziyGm7jokRHyFfdFpZpY3vWW+
         Z+ZwLxq08Imq/ZwNdYk54XqW/VPYQCPk5YIQ6zU7/NUEQwyCC/m/iNESL2bClniDsGL3
         D2J4k8ZTjgUYkWwfo7oy7mq+fP7TkHslYlfKD1mGtCRo0yujyIieLjS3oPqIuLAFU3BA
         r0UyHnwwu5XHhLxe1VVs7mou6ibrRwgywkrfCCOKjr5IIfXfmFJNWDBikmgTgMe8XtXU
         OmF1P8Irv+fo7SAMwg/1XhsPln3PCrz3FweZWtm/MVJ39FECLyZn94+ytmuiR2EX9IVd
         Yrbg==
X-Forwarded-Encrypted: i=1; AL+hErFFWta2ZosfqnUMn4OWrH7jsdjS7AjEoIRtCRENoCGOQ3fKj34OABBZIEwbN4Fb6+AW3Qy7eg9YF6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCwxtDfInWb2vWoiwqQFMqPgDXuia8P3qruCh8CuHfYn1IhwHU
	4JPb6vEvvov24xO9uiiH2KyfqauEc3kapR1Pg3g5+uv3Xnlac4Ja0QZSVjfSKU5w9x6H6ggESsr
	Im7OVmlBGGvR4PPuXePbm6I0boJTncV3ZpgHCcDsk1X21GFTsf9oI5bwia6EE1jE=
X-Gm-Gg: AZFdTZdr1YSRG6tAV9ph09XpL8XyyR0oArU4zR+2OUUA+2wbKqAXUGd6TSn2NUwDnq5
	7mMVqx5ZhnI4cJAy3+vUFBn52NmHIn3p+OSMF+isUlheo9VBe5teupBDDv9qTLokKkZr1kZxnYe
	Tr9kTJKddLlEyjXERPgIOVMLQOFohiHDQPl5303fNf4KH618tPptuTEjiNzm/NjYuab6Iq0A1SK
	Gp/1xlJ8Aw5dXEluZ1tNbQhwbmvHBR2yLyxku1Pb7eteOC80gr63It+mmsU/Ak6p1/SUybxKdrC
	7/h8LDmMfKPSRPU8SdaAFD6DVCnpQj41mm3WVS8/VxcD//c+e4CiaNrAGwVVUSTPQAvP8S5VV6w
	23LTT9mDAlHYIjQ9iFN0o6ckuh1z/LLnegXjyFxllnW6IBtEkyCS9O6qB38i0VD93JZzdo3AVfn
	3YwTGVPqef0GjPFvfJpzYyBNJBvJIrN20RWFYos8Dc+rXgE7gVy/eG9Sj/WZDfbtxvH+IfI3oX
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr549131685a.71.1797562789963;
        Thu, 17 Dec 2026 18:59:49 -0800 (PST)
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr549128785a.71.1797562789357;
        Thu, 17 Dec 2026 18:59:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad58csm488508e87.38.2026.12.17.18.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:59:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 04:59:36 +0200
Subject: [PATCH 1/2] clk: qcom: gcc-msm8916: fix the 3.072 MHz I2S clock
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
Message-Id: <20261218-fix-msm8916-i2s-v1-1-7bdff80d3d1a@oss.qualcomm.com>
References: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
In-Reply-To: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1166;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3XyR1Qziq9hqBLCG+FbSEczXGQeruFzbLu4/r3PuiC8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJKGdACQHrqudnhxUMmlOS9S0RT9mJpuLY7vqK
 DTm0lTNtuqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayShnQAKCRCLPIo+Aiko
 1TjqB/4l+zJn4oKoAYnKB7JmsIH4F7ijxlaL/39oHrDmgPVCAmtUvSAZZYndu6pNcrz7HGIE3j5
 e+9vw1Xfeb8GTeRj9+6LUD7Iu9MAeJPQ3tWjfRKvXMZYURu58DtwURWur+zbviaOYHsEd2jHXaM
 p16PUf9abafh1QvWuDb9cHlLjogY2iZnINugCSpWgGb4oOhWF8NWW/N3Pu/YPEefrNHBV92DK61
 sWI/rd8/qsMuFXLUKIS8snvslrHDDGSbdIOy97eBFEyVzKPID43HJCX3dq1H5tB6yyZPbkBwKlE
 6lpQzri4G2k3A2rlljrUTXdac+GNc9otlto2rsRZhesOhyLI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfXxUnMleFHYbTL
 p3KPY09FFezxrRNuILCrGfIMUTiAQ4YXb+VkmlxxHPglijl324AsdKg6Ze1t60fvZxqU3KMWj0V
 pan0qf/OOA3eM59gu6s1EIxUP5bFn+g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfXxbQg8/mv6ybp
 cWyFawoYFQ5Lsfr0+B3mT+JKvAk3nhVN6f4fupFq1ApakZzGETxjfUxJa9+xO3dd2mRounG2mBJ
 H0UV5ldzSZrmpfaLhk7gebWJlnQfUgs4hoOJ9iTxDOz2S869PuoP0U95ngjC919JyyDucTbveEf
 RyfCRA6urS0dPscwISfKNLe4zd28BrlH36mwV4N9RqyWI7EoIECwbH2vnOkhS4V+ZZwPqF1lzXt
 9nTHnFCg4DbrN45I98jJoIXO/7CYT38GJDxfyjzPtZwyB3lYcUqHXj+gYNvHqNCJ8tZVAdfMdhn
 LtoYyz0xSj6lSjoziYdMMoDRQIHdiBdaQy0q8V5DWrug5gGjeihlXPJUo4LLJF5qSBUCXGpdQHU
 XKHLTXNeq206qt9W+mnaW9jSbMBgaWYUsttX8fpyOlFDfT3f8xnybygoryp2UcxIn0jOv5nU5W2
 mZOFcls/JAWGjgtTejg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24a1a7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=ympXCexwDZBpjxN8P8UA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: N-PMVp5qFZl_aUbEmcWtNLXyABXkZq8Y
X-Proofpoint-ORIG-GUID: N-PMVp5qFZl_aUbEmcWtNLXyABXkZq8Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

DB410c plays and records 32-bit streams at 36 kHz instead of 48 kHz, and
plays 96 kHz streams over HDMI at 72 kHz.

Both need a bit clock of 3.072 MHz, for which the table has M/N = 4/5.
That is too close to 1 for the MND counter: there is no suitable D, and
the clock runs at 2.304 MHz.

Use M/N = 4/25 without the pre-divider, which gives the same rate.

Fixes: 66d76e92d34c ("clk: qcom: msm8916: Fix i2s clk rates required for mclk")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-msm8916.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8916.c b/drivers/clk/qcom/gcc-msm8916.c
index e91406e6f527..5b3a14db8c43 100644
--- a/drivers/clk/qcom/gcc-msm8916.c
+++ b/drivers/clk/qcom/gcc-msm8916.c
@@ -1321,7 +1321,7 @@ static const struct freq_tbl ftbl_gcc_ultaudio_lpaif_i2s_clk[] = {
 	F(2304000, P_XO, 5, 3, 5),
 	F(2400000, P_XO, 8, 0, 0),
 	F(2822400, P_GPLL1, 16, 1, 20),
-	F(3072000, P_XO, 5, 4, 5),
+	F(3072000, P_XO, 1, 4, 25),
 	F(4096000, P_GPLL1, 9, 2, 49),
 	F(4800000, P_XO, 4, 0, 0),
 	F(5644800, P_GPLL1, 16, 1, 10),

-- 
2.47.3

