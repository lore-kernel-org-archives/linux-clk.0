Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635213;
	b=YXqJgSeN7HdSYAZcubyp5T/oITrr40O/OYAKO6ovcxr8/k2vlmxV2dLA0e0GtPbA15pX
	 3ht22Knv9p8yXQ2bdVO8Zb1O0qmjKo7VOAtN8fypHZjcAqc4m75x2aGU2qlrg84RbY+Uu
	 9VI5us3uaEusx6/pCb3wINmxQ8cRVHZj/ACM4IHksvC/hn8shagB8STTGXilIGVnBgk/w
	 quEzZXc7UkZ+WspxM7/UScOPPJpUeKLfHFUa62HB2WbaeUrzFFmyYiQR9C9B6KEn4aB8e
	 e3wF2yptX1QTmuM0ZH2rD495IpEMaUlXerHxlHqDWVh1Lf98r0pCW2/8IUOovpcUzHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
	b=C2Ro6nKMnAUla5rwIcBXVlQRmfKuUasAgMH83HuXuRfmqv6sAM91yf9wuG+th6576MjJ
	 HPW95SRK75Q8MjIEsgFreQ7+A3gFYX29GJG9oaLeaO6zbmYv1dh8b5+pztsYBv7LnGyDX
	 kiuJbplxAZvNNDgInNigHKXEQS392D1zh4OMQbRZrk7F6x8VgjeZZxZlXxMaIht46rEpk
	 xTTQVaFkx1qp1lcc7xS2Z4JJML0p8BkZt4ANTrL4yrKd63ahRg/3TUJdvlOlb2kc681kz
	 by0P605vEECpNNtJFVFVJ/YtcYow11HdU0X64ckBsNqvGMF+2pAX7P3t5wvR1fpwtbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RhWg2NMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnhcsMJK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D092606A689
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D092606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RhWg2NMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnhcsMJK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJamF03542608
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=; b=RhWg2NMTLYtBB4RU
	lRgQhvWC66OidDjV0AK7RLB+OHEcucyODVIANWxirBHSoSwxX45eCztmeLnWM91T
	Qx8R5jkP64uvCkkZqzkYa2WC8XND9LJXk7mYKXh4D7U2idkiAKSYP9+z5/MNytYh
	ikDamqYAM5SaCBxttyk6DtMZ5Xh91d+hXkdBp6fwSbZ4dRw1FDhva1Ye6b0Xwkoy
	APHXRlJfSfeuUgy17+zfK1DHbjPiXGYVCDCaGra/qJyHdA+6ypFJJk4+ofS3HkLU
	NQ8w6Lkwt88B5HwCWmvhA5CHP4agV+QH5o7hfqHgH1GH0I1qS00L7dwL3LxttD93
	7/IJCg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rrk6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c92342b0dso350235985a.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635210; x=1798240010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
        b=dnhcsMJKSh4+U3OCVkeBX8vPQn/682DNFRpNStNIbIO5iA7GCz8VekeXSz5tFrgar8
         CEKwwN9OtdDOzAV6Fr2cV5i69REl23mErW5aXqEPd3mxXHEOxE9MqQgMzThfrQmbbOqP
         9YBTbm5B1PXeR6nly7N+kfTnfQEuHqE3Vf/IBnUy+sZPxLJvc7FcYWfnQBz/Eu4NVbYb
         hh1l6rZdeMLRIfMBUEeEhpJOa8hgxmTpjYvPl7IYAfJzk4LPjMRxtJOdInOpkBVn0Jk2
         G6wvto8aSmgomAcP7iQn1MRk48QWOiTovYSGycVBmnG88cbYFXUyxTTzLuHzAWYe/mEy
         pTUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635210; x=1798240010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
        b=uj0FrbpiPzTm+3v6PjOa2CRPCGyO0424QmyOdwo9VfuQEgugNB8GEktwhj5poWYoh2
         BGj5eVrwAlr37W9GN5tQndlzh6/Co07e/UVozOYRmVlFeDM2KOPPB4jj/DN2yqcJ0iKk
         YmGQpmzIfmb7UEzS0WT4C6sA/a7UHXwH4UPJ7m2lf10kGfwEEe0+0itmHIZW4wSBd+k0
         0490keANAj9rnfS7Y9cxs+aD4m8I4y512dS6XO3eDyAwP4NNCGH3NxVVUe4iYNUa0dfr
         TfaHpu2DlHS3UG2dS5gAnbRvCGrORqVQ3Q3IUakefp3j0KKSIUoGjZ3cxWV9hg887opX
         LsZw==
X-Forwarded-Encrypted: i=1; AL+hErGXewf7ihdp2H6eUuA0ISeAyZRTd8+nrljKKQEbmbtF4oATHiyNwTb3DgR9Iv+vmY3/B+YTBCB6+xI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVO9DQEoGVU2z65V+XwGoRLYXZlkE3m8c8wGmB2tz+UG752mSW
	WqlPQKRCxYxJbRWVDTMjuuPFi516I0MqUetkKRw/JtvfbNM6imJP5KdBXRTCqm+AW/+i9XOGAmV
	pF3I3sGrHaNJzACWg06LzOy5nH17LpsxFmoATvyGKNSzNpGLBI3iOSHBzBCW5tLQ=
X-Gm-Gg: AZFdTZd/mQaRl+xaS8Mna6B5SjJrh58OCVOY46mT+X1xykR+ipemYJGEZKdgVlhBVZC
	lJTEzrUgUUfbpgK9cMftgmNz7JR1aPlzApO4tvhMieIgjOdwXPpwPNfMRQ+xnwJPRuDMhlWeYNk
	kd5VS0NTlMj9gaZ1kTL3wIkgDBoxqyNMBUEjnDwbRguIYRZ7DGxn4kPCaC+vE9tYuEuy+m+1U5o
	H4p7eXm9DiCMpbcrPN+p02PAKstAdY8SFKln1VFpwhkN6un+76Q7jGBAqYS2cIjbXSvVlzslatl
	NEAT3eA8ErvOnmAAZ5Vws445ccV1m/NfMdjl3lw6W7JpSmwze95CR3doS5qiUnwEuB1Npgs+lxg
	j+80X/1Dlw2hcO/5yXmL+YoTmxl3Tk/RwNhSiS9iY1lC+I9fojGI9h/Gs5COZRqN0Q25E7bdL7W
	LzVGFvrPZzHmqC9dnxLQX+bFeMnoqEM8qSMf0nIciZW5iQI49gz7rHPVvitVWn7WKixeXowoib
X-Received: by 2002:a05:620a:1995:b0:94c:96de:9e64 with SMTP id af79cd13be357-951dc634259mr11934185a.22.1797635210309;
        Fri, 18 Dec 2026 15:06:50 -0800 (PST)
X-Received: by 2002:a05:620a:1995:b0:94c:96de:9e64 with SMTP id af79cd13be357-951dc634259mr11927685a.22.1797635209796;
        Fri, 18 Dec 2026 15:06:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:01 +0200
Subject: [PATCH v16 17/70] dt-bindings: soc: qcom: cpr3: add the MSM8996
 CPU CPR3 controller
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
Message-Id: <20261219-cpr3-gfx-v16-17-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8217;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jvZ+yQ4ZAOKRwoi7kztlSzBAK9MMP93IeLrgMc7hiao=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwmK5Q/aHSIVYVMmy8SngkL6MnMEWT1Ycd5j
 BggmILmDQaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JgAKCRCLPIo+Aiko
 1ezTCACNeiwgjdsDsr4AgqFpP5jZRemMOHHKJuEY80HBPMpju8MPKZadL1eFLvdWpQNlXMwr3Ef
 ZaQYUaRvGj8Y1udHf8CJkNNmtAsRreiIIeIVWAHWJ0jPFMaZ5B/evAB4y6uHsN6qzYV79NwId/c
 3KQeHZdevpJmb3BsRh//mn6NPQs56q8KqhIL81BD17ME2QgeZeQSWVDimKf3K5Y76ay3XsZ1oUn
 cwjoXtIx4N842bHazXFzUTUEEYefD1e0xJ0ebN43lq8gFNysWsXnW878W634+nko0OaW1IRAZ78
 BBkUQmfa5hWrfFHbjL7hJaULRab9lRdSCDQ8SxIOmnYTgmDx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 79C-f16Kpa3h5kOLiZSsxHe-e3-FO_ul
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8DCHzkwAVjL9
 j+sVcogGg9S19pdG5HTHYn32zwSYp6CWEFamg2OVC1O0SC5QCevdu/j9dDxsY0HyDnD2bFb+OGG
 Pe6BOcFIcxPlJVccpVpAl3m09AjaspOKvkVtQTLG1dNVe8ShyRxmSXtf1MUHsc8I99RSolswscV
 z4xWDB6sUDZ8WqxsOb2c391iaBvbbeQQiIrWAUjnWgoLjFAqXdvC1U+hsFkRt/yGvpJbWAW5eXL
 UWLf3VHvuMo9IhonKXDZty6CUfKagiWxrfcQB1s09FWuWQKlLkYyBp6afiX8ufT9IWxAq7jdfn2
 7Hy/OUFncWEGG8LgzoW1y6YtZ6kcj5ELdwGP8LgkFLk5WCUHLzqSvMyCPq0IaJlOC1I8KM342aa
 dkqEJX26Xy6tOi9nvtNdULsh7HnInko3vOcdVwimjpccAOZz7F38X2qwC5CwT8VvDGAclhlpyQ/
 DljMU9ejGAE1xJNYBcw==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25bc8b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=nQaLDQB76sZDYK3c7YUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 79C-f16Kpa3h5kOLiZSsxHe-e3-FO_ul
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8OlkeS5CITO/
 YYLT4pFHHzrL97418XUaMH/VFYFC3nGReImhCIFgjNei8I40bw8Cnic5RmGt/Y3zULkznzPngu6
 pnaWu3FeWM96prfJ89yYxsrFluPPYW0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

On MSM8996 a two-thread CPR3 controller measures both CPU clusters and
the CPU bus fabric, which share one rail, VDD_APCC, in a software closed
loop. It switches the array power mux and the memory accelerator in the
APCC global block, and each cluster can run from its own LDO instead of
from the rail. Each thread fuses the ring oscillators, initial voltages,
target quotients and quotient offsets of five fuse corners, which some
parts carry at a redundant location, and the initial difference of the
aging sensor is fused too.

MSM8996Pro has the same controller with its own corner tables, and also
fuses voltage offsets for the CPU bus fabric, split over several fuse
rows, so it gets its own compatible and more cells.

Describe both. The LDO supplies are optional, as a cluster can always
stay on the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 166 ++++++++++++++++++++-
 1 file changed, 164 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
index 0c5462898a12..d678c3f6a313 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -23,6 +23,8 @@ properties:
       - enum:
           - qcom,msm8996-cpr3-gfx
           - qcom,msm8996pro-cpr3-gfx
+          - qcom,msm8996-cpr3-cpu
+          - qcom,msm8996pro-cpr3-cpu
           - qcom,msm8998-cpr4-gfx
           - qcom,sdm630-cpr4-gfx
           - qcom,msm8998-cprh
@@ -59,14 +61,21 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: phandle to syscon for writing ACC settings
 
+  pwrcl-ldo-supply:
+    description: LDO which can supply the power CPU cluster from the CPU rail
+
+  perfcl-ldo-supply:
+    description:
+      LDO which can supply the performance CPU cluster from the CPU rail
+
   nvmem-cells:
     description: Cells containing the fuse corners and revision data
     minItems: 6
-    maxItems: 40
+    maxItems: 88
 
   nvmem-cell-names:
     minItems: 6
-    maxItems: 40
+    maxItems: 88
 
   operating-points-v2: true
 
@@ -106,6 +115,18 @@ allOf:
       properties:
         '#power-domain-cells':
           const: 1
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,msm8996-cpr3-cpu
+                - qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        pwrcl-ldo-supply: false
+        perfcl-ldo-supply: false
   - if:
       properties:
         compatible:
@@ -113,6 +134,8 @@ allOf:
             enum:
               - qcom,msm8996-cpr3-gfx
               - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8996-cpr3-cpu
+              - qcom,msm8996pro-cpr3-cpu
               - qcom,msm8998-cpr4-gfx
               - qcom,sdm630-cpr4-gfx
     then:
@@ -161,6 +184,145 @@ allOf:
         - interrupts
         - vdd-supply
         - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-cpu
+              - qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        acc-syscon:
+          description:
+            the APCC global block holding the memory accelerator and the
+            array power mux selectors
+        nvmem-cell-names:
+          minItems: 78
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_partial_binning
+            - const: cpr_redundant
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient5
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_quotient_offset5
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_init_voltage5
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr0_ring_osc5
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient4
+            - const: cpr1_quotient5
+            - const: cpr1_quotient_offset3
+            - const: cpr1_quotient_offset4
+            - const: cpr1_quotient_offset5
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_init_voltage4
+            - const: cpr1_init_voltage5
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+            - const: cpr1_ring_osc4
+            - const: cpr1_ring_osc5
+            - const: cpr0_quotient1_redun
+            - const: cpr0_quotient2_redun
+            - const: cpr0_quotient3_redun
+            - const: cpr0_quotient4_redun
+            - const: cpr0_quotient5_redun
+            - const: cpr0_quotient_offset3_redun
+            - const: cpr0_quotient_offset4_redun
+            - const: cpr0_quotient_offset5_redun
+            - const: cpr0_init_voltage1_redun
+            - const: cpr0_init_voltage2_redun
+            - const: cpr0_init_voltage3_redun
+            - const: cpr0_init_voltage4_redun
+            - const: cpr0_init_voltage5_redun
+            - const: cpr0_ring_osc1_redun
+            - const: cpr0_ring_osc2_redun
+            - const: cpr0_ring_osc3_redun
+            - const: cpr0_ring_osc4_redun
+            - const: cpr0_ring_osc5_redun
+            - const: cpr1_quotient1_redun
+            - const: cpr1_quotient2_redun
+            - const: cpr1_quotient3_redun
+            - const: cpr1_quotient4_redun
+            - const: cpr1_quotient5_redun
+            - const: cpr1_quotient_offset3_redun
+            - const: cpr1_quotient_offset4_redun
+            - const: cpr1_quotient_offset5_redun
+            - const: cpr1_init_voltage1_redun
+            - const: cpr1_init_voltage2_redun
+            - const: cpr1_init_voltage3_redun
+            - const: cpr1_init_voltage4_redun
+            - const: cpr1_init_voltage5_redun
+            - const: cpr1_ring_osc1_redun
+            - const: cpr1_ring_osc2_redun
+            - const: cpr1_ring_osc3_redun
+            - const: cpr1_ring_osc4_redun
+            - const: cpr1_ring_osc5_redun
+            - const: cpr_aging_quot_diff
+            - const: cpr_voltage_offset1_0
+            - const: cpr_voltage_offset1_1
+            - const: cpr_voltage_offset2_0
+            - const: cpr_voltage_offset2_1
+            - const: cpr_voltage_offset2_2
+            - const: cpr_voltage_offset3_0
+            - const: cpr_voltage_offset3_1
+            - const: cpr_voltage_offset4_0
+            - const: cpr_voltage_offset4_1
+            - const: cpr_voltage_offset5_0
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8996-cpr3-cpu
+    then:
+      properties:
+        nvmem-cells:
+          maxItems: 78
+        nvmem-cell-names:
+          maxItems: 78
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        nvmem-cells:
+          minItems: 88
+        nvmem-cell-names:
+          minItems: 88
+
   - if:
       properties:
         compatible:

-- 
2.47.3

