Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635162;
	b=hkcy5AwZG55S4vzvn6mQP81yy5dhEACXNlKF1C+W/75+QoH/5i3TH2DWIEWT6U4/QaR/
	 7PXsuSm2RteMuWb96xUgidlBVWogOh2xzdeADalDaZIZy2wLjvV0mfNR5NtlX0BbDjw4l
	 /v0palMP5iM7zuiVvEjH5CF6GjQ2Sg1RbQNmK/isWnY+lxVYZfGPyxNKvq3tw88mbSSIx
	 ly5lndQkQUGYD+tAO175BUO98QWVUSxKWcE+UdSF143dsDEPOpTKDSYCF4wQUCg2WIAlu
	 Q7alPrdB6TDwmapPsjtscopeQBncGdqyM1lkqDB6EGRdyEEK2ryJ3lOCb1g/n001hOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
	b=BTrNkrsK6O3nA7qodmmGk1ndX+fnh6DxspKt6RVQphOgrA12HBiAcLk/Mn3/nwg/S/VT
	 ZJENeQqcRGMO4/G5b0Ld09LjNxuN56HXSJBjxqxnMW3LeBjgQnEf56MNK0VPcQGt8ysvM
	 aQhXwv+jtyL5OSUVw1TBLjPM8g/tsK7jlV6YvBElmU5nmYS7C8yP1UTkiw7mA+GbXfAEV
	 SM1OGLV5opkP0wopihXV9uOiBqm7zm9npcJ1ipUdM2hP1kWAEfvrOLMtiEa6XapAAyy/M
	 9J4lm0NT5bJsSuTddOjJ+tw++mb0tdHZWwzFGwasczfLfZn3XM2WCg1hhJoKh5HmcEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sf1dsWhh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLsGLWSj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36FE606A685
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E36FE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sf1dsWhh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLsGLWSj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJXLcH3158672
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=; b=Sf1dsWhhw2BKIMkU
	zXqyQqazkJiWyqq0YBkv29BvU/rB3rIX+HoarS5ilJQjF8uFZZohVOsOPb9WNi2X
	R8+HgP8ZnVIvzL1qQLAC9Koaq6ygqZ99RhCr/6EhcO03laU2jA/Jqmx0uqugs04V
	agL1xtzkPspLLGoeEg1CH6sJH/NVdbhI1VmnJ/iv5fvMeq/SDssMPwosEJpw1kSa
	o2/s4sMQDwdB5x2L+YbFkF0OX3+AqSWEu44HAdWluA3xDfH5ltyPExLRD1E/kECC
	9j4fLJJjY5R8H7jAPeV/hm4nesLJW/LHDsW62bmJ0wDO4l8/laPUQlxVejoYNiGF
	hyUA8g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8kws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:01 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a187274d2eso1981196241.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635160; x=1798239960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
        b=CLsGLWSj9x7X7Yrym4wUvbeoTCbA9gTLnMxQI5nlwfdVzJCs2I97GZ5QtTTkTrmXmq
         p7uEig0jj5512sv4WGR7p9rQ78AWGePCs1mWKTjY1UJJTIZlD50IRxkMGtGTcbB8nM56
         nnea8VBJcSUlOz9hnEGsi1lP2KFI4oHHyE6sGpzFiFXYXXFXGJOqEWS82MHI/OW4bVTS
         LXCKh71DZFcgXvgUqxpC9xYWe0UV/7eUKTcmNr4ugtXA1no8qyB7U4SHcVaegcA2LU0s
         jfiigBp815fAAElITQOLj8pVn9gfJFMwQXQ2VlW6ivE6fFl6KshiOYShghMZIyZ9DltM
         MRdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635160; x=1798239960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
        b=PGXIIUbLWzp0LX/iTyS4wgsNUWD9KCbQv6CiEoeWeCfQx6FKPRq+UFRZOHzRhC0+z9
         SjNE7hQPZiw1mc9vALubs1PIUv9s91Ndvvcvz65oxa6ZxEhfsExs42FKqAGn3Mrx9vJW
         7fvXU+/6bHCJmm8QoErLpQUXERUN2d2BHEowltY4PoIuvSHH4KdEC+pR9ShcQ+f6pwfS
         H3UIvctmhbzR2d9dflpxt7U/+POnjQS84CNkgUzd1tEzXQVrbtXuF39Mc9L/VMQ3pKN2
         8LAX8VNIKdyTFCicNqVYtigu4gX9CY/0TRvMc4gFMHNzE28QipNEjQ3TOP4Cp3MoztJp
         bgQg==
X-Forwarded-Encrypted: i=1; AL+hErFALZXiJ6YUKh6pYlGLK/vs9R6LRY8ir7pwhmoFUaOmnh52nMslFriIZBum0DBwTW6ptmvbLsL87Yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxTuTU37lJpdrjRxen/om3igPb/tSaYRKNWsAc8N613SoaLI3g
	OjAyp4C/lthkiz6Gn5QH9VpfCIncFCisSgJtHytRN8PjdhCPZKlAp/G3DGuveIBWHDXFLGPoLOh
	z4cRjhocCHqB4TCSDUW1uzWsTbxMWSmy3vghgjjazASq8l6UoeDmvQabdIiJ+zPw=
X-Gm-Gg: AZFdTZeeSiPkoqqIfz3ob4QEXlICqshxGgSP3S4sC3OKsXFmD/2XcXbbiDkMCu1SAs7
	xIaIgkK8I/A6ANVHKiexqtk3rBtUk8Ou81HIghSYBTdInthPub0GJ8fLpWAz/cRXQvK4nwqO202
	mg4NnEI/oJzYWnj7bK7gxu3KFNZfQU7o6XDgzSFjrFh5cSzC1KqX1Y11KCNBVap5GmnFtWHYbam
	vDyAHdQyODtBDKC8VSLypK9l+JFsrv4jm/DEBWlfRwFjWsPl0xPD+HbVPGQh45zzazEWKHs/q5m
	bqFjqzZ3MT5BfkRF5brO4TqgD9dUywWsEps/wU7rJuElGPQEuKiuN4Bq1pTY/NhDW4n/AHlZMp6
	84K8VjBkEpw1fkcqa/kXjdgOriGX9t62bPSyzXo9uCl48o4pIrQc3lTWI8IH0429SKPtnkzA8UT
	+GjQWT8LL/74KtGJ67gAlujz5URBfn7JB0nhSuzbqdqCOMq/PMuKxQIWpadjO8ita1+Usf+Eeb
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id ada2fe7eead31-7dd908e7529mr58869137.22.1797635160220;
        Fri, 18 Dec 2026 15:06:00 -0800 (PST)
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id ada2fe7eead31-7dd908e7529mr58848137.22.1797635159780;
        Fri, 18 Dec 2026 15:05:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:50 +0200
Subject: [PATCH v16 06/70] regulator: core: don't fail the last step of a
 stepped voltage change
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
Message-Id: <20261219-cpr3-gfx-v16-6-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jXAeor2QIzhk0/cmusOznvjipP/25X4SuVgP1wltsew=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwggVpgSpDNEbUU7erDhqFUGMMt0yK0ZQMkD
 5KxeBysjWeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IAAKCRCLPIo+Aiko
 1VfqB/9EC8Ai24WWnBzymBEZ1DKr//gAHF200cifd+OqotXZWPly6wCxALV9LBul25TXuXY1CsI
 dnc43+95S+OsK14miaXMa0Ucz8YqezLHGTRhMVFCeAYBFv1I8GO29jhrQziVqDt4yA3Mtnw24Up
 Nv1U8MoPCnCahBwLSGmhlbzp4o9mAnFe/rO1dWHc/ntJWZHcFjUJc8cjhjEffT2TuF9KGOJ9qZ5
 zEF1/wU0BFM89ft7NDcr+S9Jj8kxu/QQAljQ129PY3trzIL9/BNbL7cYCyqIU64PKFA/mI+/9CC
 4gQ7/gG7c21ARk5PsWFSKkF3TbtXImoTA3XIO7LLYDxSU67A
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: G3oBq5u64je0yYFpAZUh9m-k-ij1GJqw
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bc59 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=9sDjWJQSyPGzc3SM-MkA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: G3oBq5u64je0yYFpAZUh9m-k-ij1GJqw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5Uk0bGTFl8Sx
 RvCHI5PqbgY1Pd/zcZ6hTl+NWqjNuOVoldabzOl9EtZq9Knv3j+6UOlY5rwWJa/lkullp3wIEDI
 u8g5ycoRf9Yu97aQx7OCZsUc3xlKE24=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXydsc/2ut5m0K
 6yAHc2kODEkfHcMGoBBWKAZUZO1aajRr2NkqAZPhLNCXu0Hh4GHTCt91XNrCM/M+q/5R4isXBIP
 1IluzJt2WvDX8Muzb+Azd+V8ivYH5AJ4KtMFiBGvYuAPIC/Qcy+3FjrTAvuCs/zxLK+TUH8k2po
 MSjnndoIRq+6o6C0Hv9vgjDTG/pViR1gPniI472RhZZyMtE38E6+UyHi9e9/jNedBmf1P2ojPmE
 CrG9+eMIbhJEH2Mt/TVCXzhWcRQp1/MZui5RgZvvxpHrWNqS2gmm9zSTi0zgO1ydob+7KHyyJRs
 6vnRc2qgBCHy3TTb7a+hcoNOknLuU/rt01C985H2/0O6oHZnY7+AWpX9EHgerzGUNQkrujaoXv4
 VHjTBJDa8dLwaHke3JuFi/b9Zxa5JXmXywyZDAVDJtLgyilvtQT9qpnfCOCR6bQZF8jLNymwodA
 PB4JFQi+GfpodHJX1rw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

A voltage change on a regulator with a max_uV_step constraint is done in
steps, and every step after the first has to bring the voltage closer to
min_uV by at least max_uV_step. The last step usually covers what
remains, which is less than max_uV_step, so the check fails right after
the regulator has reached the requested voltage and
regulator_set_voltage() returns -EWOULDBLOCK. On MSM8996 VDD_APCC is
limited to 150 mV steps, and every CPU frequency change that moves the
rail by more than that fails after the voltage has changed, leaving the
consumer with a wrong idea of the rail.

The same happens when the regulator settles above min_uV, because its
selectors cannot hit min_uV or because another consumer holds it
higher: the step towards min_uV falls short and the change fails,
although the voltage is within the requested range.

Keep stepping as long as a step brings the voltage closer to min_uV,
also by less than max_uV_step. Once a step brings no progress, the
regulator has settled: succeed if the voltage is within [min_uV,
max_uV] and return -EWOULDBLOCK otherwise. A decrease to a wide range,
such as (min_uV, INT_MAX), still walks all the way down to min_uV.

Fixes: 10dfd36f0784 ("regulator: core: correct convergence check in regulator_set_voltage()")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index d65b75c48006..4b030aa127d5 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -4222,9 +4222,16 @@ static int regulator_set_voltage_unlocked(struct regulator *regulator,
 
 			new_delta = ret;
 
-			/* check that voltage is converging quickly enough */
-			if (delta - new_delta < rdev->constraints->max_uV_step) {
-				ret = -EWOULDBLOCK;
+			/*
+			 * A step that brings no progress means the regulator
+			 * has settled, possibly above min_uV, held there by its
+			 * selectors or by another consumer.
+			 */
+			if (new_delta >= delta) {
+				ret = regulator_get_voltage_rdev(rdev);
+				if (ret >= 0)
+					ret = ret >= min_uV && ret <= max_uV ?
+					      0 : -EWOULDBLOCK;
 				goto out;
 			}
 

-- 
2.47.3

