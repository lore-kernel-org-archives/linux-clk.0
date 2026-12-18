Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635223;
	b=rIlFpvOQ8IJeyZJV5uNeZlC8bBWTS1+47k97f5mhwwUZB5yGbRk3Vt2aMSh1kOyTtuPw
	 mHk6SCZjpcGymQKvg1FAa3Y+ntsbM8nS1v5WP3IvyFJwkv7/Kb0kbkHKUJ05pMIUl1ApX
	 T6MFZ32Q66wph011LSlj5lHWEE8YLn75YYBnRw7I9mRx+Zy2ZS684iga4+T83yJBg2mEl
	 r8iodSTU81iKdg3VVIGLetv82pUx1DC+LHQHLzRPEJ/xeAZ9JNkOGELeJ6ePoAdhGXBt8
	 Bjnl7mrMVIi4BtT50Ba+spwcMAkmk7egJf/c/1FMO6ZM490ZoiOZQOFTdjkL+9yUGDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lBZ7+8d4oS78QbqShMi2/Fr9zCij88g6Ypx+/dWa5hg=;
	b=oE5cjwhXeltQ+IAmoWiIhhKijrbDuq1IdLDuMs7vjn9BPtEhjusftCbcgIQEfAvyUn7o
	 /za7EP2CRPxyl4aqZNNJP2dzN3IuNjioeOdtNvdWD8+Hm5nJ6rFzu1/aIWY92GWuZ+rrD
	 zTbP0lsXUm14EAlFMvDmv2BewOE+vNkrsM9GESPOPwf0ZtCubcW6W8xp8A+V8stp6Jw9O
	 1bVYX6HESJSJ/QK2lRapQvyBzXw4KSZSrSetS+b8sfSmOQpVIWCxMUjaKK2ZqAo+5lUgp
	 Lon85SWYHpnWXfAIQ4Day7Nm/iv/m/e9f1ayWac6edEbtPRKcn0WGTy47a8pDeuPBJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTFx0J1p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eu9XaXc4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52898606A338
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52898606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTFx0J1p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eu9XaXc4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQZqo331614
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lBZ7+8d4oS78QbqShMi2/Fr9zCij88g6Ypx+/dWa5hg=; b=jTFx0J1p+kKhMz94
	9I2+dqNlFw/G1s3ZmhTI4QTJmxgGMYB6lpn7pABVRmCbM5TFFnAt3Lx3VTib2mcV
	+OeobmvZzD2g4GUBDFAoQuPS96mOVBRQOnrxvIueFXRwpVUSCGkQNEbkmc6DJSaE
	ZKo9a5BeO36vhjTp7+mGJ2xEJWbU4/WUM1iU+SUdKqm2JT/aVbweVtsgmEgwHBZq
	g38JpuUknzr+kg/axEL1prA+pvlqUaJl2ht/IFV/g77Q2Rl8ryoPc83sagOG7dOn
	A2MDrh6JA5glbjVfbEap2aVHq1X66boONWAZC7qMxbQvRXZyGcU+w0vBB9mxmBgf
	SApAIw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:02 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921df40991cso27372976d6.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635222; x=1798240022; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lBZ7+8d4oS78QbqShMi2/Fr9zCij88g6Ypx+/dWa5hg=;
        b=Eu9XaXc4GacnFLajCEgPrzhQYZuWp95Z6CMXJesiHKv7l6dA0t7c9CA8C5Lxv/5o2t
         PlQo1hZWrtt8J7iCwQZwtUqnUdzMCZeH1eLX+mGUQVCL03bgWcthZ0icT/d929leMVLP
         cKdAY1420jilCQFoWp71tqs0J7efjUAPUpKwePuTeIDlnJv+CIHiQVbIyLHBpWAA305x
         RVN04d3pvtfsBfjlRKJQNTeeh/UsyNnsdSFv8lJN2X9ICKnXGwKfKMGz7GVlMW34Khx/
         vTRLos/FZg4P/Suz0F/p28CQKrhWyIDyEAV4hG9nZ68rFKN0hpY7udY5cbxzbBJj4lsY
         zv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635222; x=1798240022;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lBZ7+8d4oS78QbqShMi2/Fr9zCij88g6Ypx+/dWa5hg=;
        b=tU3eA2z3IM46vz3PvnJ3djb39fO6J+W0gP9vwTDg7JQLhAP5/0FNN+f4dQXQ4iZNPz
         5iUo64YXkR3lxblAkoGN8MP22jUNXpskCaarvPR+afu7mEvWVYntgHY3LKiGzXEp7SVs
         AkZYP6a4FCN+he/kOqRj1MmMQPmOn6to5aGEH7FbWvKnjD84fRuxCLpEZ6p4erhvTcM1
         99agfe61EAhRgdykZnZfE2fchyJRK0TvMv58du00Y+clWOs2e8jOTwMTinn/bim8Mv7B
         cphSlR6Zhl9yi8n5Sk4pTPuidnCbsyt4hmziRNcUbR2rP5GlZwvKkMrEYMa8CU1iJuXM
         SITA==
X-Forwarded-Encrypted: i=1; AL+hErFJWcZGdQYQoQuDN/V2Hzm/seksUERU5aazE/FwnTGUc5gT+1FgpC3H6V5W5uHOCHyecP+Hjv7DnzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE22v6ZHpWoladnfl3CaLPVW9OmqrJZMShDi2S5jcccoBksw0bS
	MdzaiN+x3mqQgPwuSMNVjxAWtjEhFnXsG8/XENut1vJpzlCK4UzMIfIJ6taCAwUTgtUsAiY1HM9
	pZAEggwvV7oTphiRzduF/esYG3D7qJse3B60w2kp/lVNz0+MwMvDjZv8Z/2fE3Jc=
X-Gm-Gg: AZFdTZdQrxGMsXu8axzS3Ai9TVSN6TpO6p7wiMUav0hpy9e0HCNx11W55T+Z/al/VVO
	JBs1YsmeYrrSmNQqBXxN2uuuXMy5vS5p1/uNJ79fagPVLvRw5a1hgHuBRI+WvIaqnwr8h1Mz1od
	FLVYb3jwZtPoDI8GixlAGu00wAlOaYLi7ILUnlFC2RnXHZKIJUAalJYoih5eFWVRV1HpIz3mqa7
	3AMAOoh2VP5kzuQjaxRxyjLYGV9w5Y+sjcpKPKQbp7hhImHfRcZ6beOie0UHPzncwzY5ebhoDsA
	JYY+wJSBw9jQO5YqPiN41WO905lgjAV3Z076dhdn+1F8spPbqseOzBUma7X0QHIJ2rDdX+6SRpQ
	mNEHk+HqTnVcWJtk+5sdcbXMHtKwgp2D+1r6UI76Eea8587eu5tjn7HWNH6UZA59MQRGZd5OfLG
	2j2RX9yXx9FMVsD8+Qui3uf1fxZjQTSae5sxjoVU8Mwme0RPiwJfBYOGRf5T0KjJygGCkU/CVD
X-Received: by 2002:a05:620a:40ce:b0:94c:945c:9a10 with SMTP id af79cd13be357-951dd7a27d3mr8879385a.50.1797635221649;
        Fri, 18 Dec 2026 15:07:01 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:94c:945c:9a10 with SMTP id af79cd13be357-951dd7a27d3mr8870485a.50.1797635220925;
        Fri, 18 Dec 2026 15:07:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:06 +0200
Subject: [PATCH v16 22/70] pmdomain: qcom: cpr-common: Add threads support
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
Message-Id: <20261219-cpr3-gfx-v16-22-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5741;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QMwbSnPDRggi4j6B+i8OIzL44dPzPCy9SFR2UxWoy/g=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHs3rDbvvqDiFbry3l+HHZd7XkzL/Hb3Mn5bj/m7P8
 7tHCr7s6GQ0ZmFg5GKQFVNk8SlomRqzKTnsw46p9TCDWJlApjBwcQrARJ5wsv9Ta3TMnt9ZmT1d
 Vra0c237S6OL4b+kGiNTKnWXJCqtnaw2M7u/sV3YaoOxk0veik+fHmkvvv5gRSznwunMHvEaAQm
 OeV+9dYI2VkV2Vh3Z7iVWx7pn7rTesJvt74VEZNnWiLvbvXn9r3fOV8egtujGP/VtU/dy2j3+Nu
 mKdLXzlwDpFvNfSlODPwu6Pg81UZ2cldhvuLd8B/vLw21NgRe86is3bVKd4MQex1Zswx39y6zmk
 srbh/Gfbz9YZiDqfNYkbYlXj+YzrUOTn7sp/Sq+uatpQd+tKeY7rUr4NO51PvRa6bH91KSCkF28
 Bj++R0v4O3ALl4axSGgp1iZE3rdIP3DKyOlKlHGtxoqpAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: RRyXL_IIWkNMbMb7Np4-NAF5OZnu4F2u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4TOvqELB3b5l
 79bPJGtfso1GGUh4sj2CHHG9gZct+JrwZCxAQkMv6YuNOrC/tM7pbsdLpHawFQ4UHkZoKu1V3oM
 LZeefKpaVBZC76HeNMNX8YWA8sQYcgE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/ji0nl46thCk
 cfLMKxJggaSwQ9ng2bVCTMIQckfMC+5KdGJOOx/MtXkoSrCykFOVJXbUl7WYh0aZBhEPSdZG049
 d2gqjP/zVmJu7EWH6ikka1KjHr45sPvJkLzLurgZnHizxB7eTzK7wpGgNgeAIgjc5FrTM0Q5/89
 2pALqe5NM26Ii7d8rlwyVv/c8xNi6FLSfHKNUj6WeeZqwFM7G8wndeqQ8JFL1VHPDzLPdQsDV3E
 OnCiRx485GaPkhpHQIUXHfKVCx6V5rgxhSl3fDtsvvQIFySVY0p+0PdTAUc+S5i/ponyXXzoFk7
 lolNAkvbA0lYbZgRh+mtS6qk2pRVWeKr075Ajtg2xnD9TiQ350e/Ag1OxcvikiiFMqKOT9idZXg
 ppNJquP8TwXoXbXUbspbzmOahUoTqHVNpDajkDiXk0XwcHiKSO6eebgCqfcAVt7BeEAf3glwO/9
 P93vmZBQXct/OdVfDAQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc96 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=tVI0ZWmoAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=1CSOT9yMBypedEq0jGMA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: RRyXL_IIWkNMbMb7Np4-NAF5OZnu4F2u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

Add support for parsing per-CPR-thread data in preparation for introducing
CPR3+ support.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: separate this patch out of a bigger one]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 29 ++++++++++++++++++-----------
 drivers/pmdomain/qcom/cpr-common.h |  8 ++++++--
 drivers/pmdomain/qcom/cpr.c        |  4 ++--
 3 files changed, 26 insertions(+), 15 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 50c27d5e14d0..658c4ab38c51 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -73,35 +73,42 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	return DIV_ROUND_UP(uV, step_volt) * step_volt;
 }
 
-const struct cpr_fuse *cpr_get_fuses(struct device *dev,
+const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
 				     unsigned int num_fuse_corners)
 {
 	struct cpr_fuse *fuses;
-	int i;
+	char cpr_name[11]; /* length of "cpr" + length of UINT_MAX (7) + \0 */
+	unsigned int i;
 
 	fuses = devm_kzalloc_objs(dev, *fuses, num_fuse_corners);
 	if (!fuses)
 		return ERR_PTR(-ENOMEM);
 
+	/* Support legacy bindings */
+	if (tid == UINT_MAX)
+		snprintf(cpr_name, sizeof(cpr_name), "cpr");
+	else
+		snprintf(cpr_name, sizeof(cpr_name), "cpr%d", tid);
+
 	for (i = 0; i < num_fuse_corners; i++) {
-		char tbuf[32];
+		char tbuf[50];
 
-		snprintf(tbuf, 32, "cpr_ring_osc%d", i + 1);
+		snprintf(tbuf, sizeof(tbuf), "%s_ring_osc%d", cpr_name, i + 1);
 		fuses[i].ring_osc = devm_kstrdup(dev, tbuf, GFP_KERNEL);
 		if (!fuses[i].ring_osc)
 			return ERR_PTR(-ENOMEM);
 
-		snprintf(tbuf, 32, "cpr_init_voltage%d", i + 1);
+		snprintf(tbuf, sizeof(tbuf), "%s_init_voltage%d", cpr_name, i + 1);
 		fuses[i].init_voltage = devm_kstrdup(dev, tbuf, GFP_KERNEL);
 		if (!fuses[i].init_voltage)
 			return ERR_PTR(-ENOMEM);
 
-		snprintf(tbuf, 32, "cpr_quotient%d", i + 1);
+		snprintf(tbuf, sizeof(tbuf), "%s_quotient%d", cpr_name, i + 1);
 		fuses[i].quotient = devm_kstrdup(dev, tbuf, GFP_KERNEL);
 		if (!fuses[i].quotient)
 			return ERR_PTR(-ENOMEM);
 
-		snprintf(tbuf, 32, "cpr_quotient_offset%d", i + 1);
+		snprintf(tbuf, sizeof(tbuf), "%s_quotient_offset%d", cpr_name, i + 1);
 		fuses[i].quotient_offset = devm_kstrdup(dev, tbuf, GFP_KERNEL);
 		if (!fuses[i].quotient_offset)
 			return ERR_PTR(-ENOMEM);
@@ -202,15 +209,15 @@ struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 }
 EXPORT_SYMBOL_GPL(cpr_find_initial_corner);
 
-unsigned int cpr_get_fuse_corner(struct dev_pm_opp *opp)
+unsigned int cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid)
 {
 	struct device_node *np;
 	unsigned int fuse_corner = 0;
 
 	np = dev_pm_opp_get_of_node(opp);
-	if (of_property_read_u32(np, "qcom,opp-fuse-level", &fuse_corner))
-		pr_err("%s: missing 'qcom,opp-fuse-level' property\n",
-		       __func__);
+	if (of_property_read_u32_index(np, "qcom,opp-fuse-level", tid, &fuse_corner))
+		pr_err("%s: missing 'qcom,opp-fuse-level[%u]' property\n",
+		       __func__, tid);
 
 	of_node_put(np);
 
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index e52509e99694..6919e7802483 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -22,6 +22,9 @@ struct fuse_corner_data {
 	int ref_uV;
 	int max_uV;
 	int min_uV;
+	int range_uV;
+	/* fuse volt: closed/open loop */
+	int volt_cloop_adjust;
 	int volt_oloop_adjust;
 	int max_volt_scale;
 	int max_quot_scale;
@@ -55,6 +58,7 @@ struct corner {
 	u32 save_ctl;
 	u32 save_irq;
 	u64 freq;
+	bool is_open_loop;
 	struct fuse_corner *fuse_corner;
 };
 
@@ -81,7 +85,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 			      struct fuse_corner *fuse_corner,
 			      const struct cpr_fuse *cpr_fuse,
 			      int num_fuse_corners);
-const struct cpr_fuse *cpr_get_fuses(struct device *dev,
+const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
 				     unsigned int num_fuse_corners);
 int cpr_populate_fuse_common(struct device *dev,
 			     struct fuse_corner_data *fdata,
@@ -91,7 +95,7 @@ int cpr_populate_fuse_common(struct device *dev,
 			     int init_v_step);
 struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
-u32 cpr_get_fuse_corner(struct dev_pm_opp *opp);
+u32 cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid);
 u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index dae9476efc00..d92da79caee8 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -836,7 +836,7 @@ static int cpr_corner_init(struct cpr_drv *drv)
 		opp = dev_pm_opp_find_level_exact(&drv->pd.dev, level);
 		if (IS_ERR(opp))
 			return -EINVAL;
-		fc = cpr_get_fuse_corner(opp);
+		fc = cpr_get_fuse_corner(opp, 0);
 		if (!fc) {
 			dev_pm_opp_put(opp);
 			return -EINVAL;
@@ -1294,7 +1294,7 @@ static int cpr_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	drv->cpr_fuses = cpr_get_fuses(drv->dev, desc->num_fuse_corners);
+	drv->cpr_fuses = cpr_get_fuses(drv->dev, UINT_MAX, desc->num_fuse_corners);
 	if (IS_ERR(drv->cpr_fuses))
 		return PTR_ERR(drv->cpr_fuses);
 

-- 
2.47.3

