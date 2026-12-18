Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635193;
	b=t8Z4t/S/Xl/Tz9RFpdMBAmrUF+SIkGcmk0k33L9bZn3jV9g63jcQAIOph18iNAZ1pltz
	 /3ojSn3UfKBlfzeNJttBLqXx5Y87nISVQpdTRGuaHBbSWUR8nqE+U3faB+A/YCC+NFVJl
	 LYVZtVfdkcqfZ+pFiC123vbfDE/1bS/SULmBojoKpLfsg8xw5IssOydovRsmYp/6iS842
	 X22pWp7NIwRY2B3qlv4pHJXXPMIpHtquLvLwT3GiXhZChXh4D7vY2DANOgirs7eCq6IU4
	 jbnpJR/fPCcGVV9MbO4goVRF4eWrUpXrr9KoHMdoHtxlIOJdS8b8So9Y9KCcRPGtPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
	b=D4LlDwEWGbmYXckDVYaI/tB2497MuixHFQrtsU5zRU/J7wpxbR30GDzji9o7uWx4eHOi
	 qBQnlBJj+xKh1bgUIw3nVnPp/nwEdGIY7KIvx80nIJ8so93dGdguZjSgFaDW0G1dB3/p4
	 WijimVPV7Y3r6GEEzOQlxRKCGcVx/ubhpGzgAltIXPgn1YXZ73ZzotLyG4sXlgAl3uDzg
	 QPb1CMvGn0w4jjSQwkrsi2+UFbYuSwZWy5GHu/vg82CRNSOSm3xMY+GOLeOb6y+SNkY+7
	 W936a6JLeKa6TCLzOOUoKoFvp36u5v31m2Ntru8tZatOY5uNFmNiGki+KlPHtIqr/7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="N/IiOqvH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D23606A686
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D23606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/IiOqvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQwEA2144992
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=; b=N/IiOqvHfDvD/NUx
	U6A2X7C0bLY0Pj+Xr/VhdlDdzFG/FRbvubHj1/a/ksaGO+QvyAHBP1kYx1zXCC5C
	/v1E1a82kU9GMMMEenXTf7OZ7pZsvmwl00fgJujC2fKO+KZyX6x4wCVyal0hLwys
	3xCfx2886r+gL/WdXZqQqC6kybNCWeL0vxkTLDNY7AvlO7XoPPFqHs8UbdLkCrp/
	FCuLmtll88ei0zPuGsFv958IJaLfoIlIxOaPwzepN25pcHZ9xUvJKvS5UcyS+K04
	V1jsnGc+W56KNyGDBZBnEEiQ68CBYCb60SIclCDLwR7P06Gl3ALJAVwrIjnnPF6C
	sKlYTQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1enx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a18b54d56bso396975241.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635187; x=1798239987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=B1xGwQkg24KIRwFVJIH3DXBHgbLOpMzhQBlGSkS3Pi97y5+1BQWgDPRmtwN33526NL
         JmqBQAUyq0VqtRVPf3ayMxHX+XC90LmF9O51ssue40Yz3GE02HMKVcThXyxn9Mjzhuvx
         nF0iPfvY6UJIGoLO7Sk0SH6YiHym62CHTI4DzfHl5bUZyj+nDbfr4ZouAFshETf8C7uB
         rRCpeSs0h9uVSfLkT1CvkN6XljkoksOT7uwluRCdSAtA5Evb45/UiPQJXq5q0n5ffUEf
         mkJBGDoviagzblIYqBEbJ87PM6snBwMQJjoRAjbwo+KOgupvSzxsXubT+YtwtLdiTIe8
         +fnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635187; x=1798239987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=HNWGuxYPf+gKSRXoa/kN1GKRAphWIDMDR+1Rs5Ts9NwnJEjRIZxE/KLf67b0LRp5Sz
         A3Bi+ra04VnHf1COeb0TAZ69ra/TDgy+1QVOQmlwG0KeXm5AKUni08nmcUkCam2yrbSw
         Gy2IsCMSgdLTsjp0gHn6k4e+do6P1Mg+ePr/QCWXOzaWXRB79ouJG/qibt85ZLcvbijh
         scwZJg63CMJkyliMa/jdknhOorvPY/oup0xrgIAzN7X1KxatEswdm0dVWt2ZEqurglH9
         d61r1AEgXfdWz+U00FYTJkKq2m4EzJEgLHAmJDH3KjxSiEEGMX178GEthxQUUBpOGe9P
         QjmQ==
X-Forwarded-Encrypted: i=1; AL+hErHKp2AHOcG+9vERr/Pc2g95Ol41I7d5bGETkqRBIZDcUGf6ogej2jc8saAUfFSc/EfpcVKlHy0p5kY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/1xdk/dnsFBM/NJZxzTRW6L6KPlyNUEtTMdIvSM9pVyLC3UO+
	/WKQ5pH76bsRpRPtNrspoZTL++Dj6LcvZJu+CLODK2B1z2n6W0AgP70W7YvDzQRR3nH6HZoi0GY
	OqXvbBiGCdx30vDLEiaVX0cEjb23HmcYJQ3tgXZo+R6KnxUDp9yN2vtEh/kcV0pE=
X-Gm-Gg: AZFdTZeuW68l5atrdNVbWbp5yZ/1G9Xf9YJntF0qhqvcv/oZW67Erslk/Fiq/hltBnR
	RsvYjH3tVPNY6QV1qWOyu/uhNll/KRjpTCihzBglTqpKE6ulK1RBfLlh8prlX2BqzT4YdNAcS7e
	ncun/Rf2lZ81noZKwzRFvWdTKJAH5S++LPKKH5N4yDEevJ1mp2iZwLuCaW6lZIChfTY4CP88sy5
	R98Z8cBpt/yNImKyIn3hPXtGB1H/tfNELMxbV6MM9Yl2HqKeUPy3UChXoXDS0SzWYBcjVqOX7cN
	K/1kQJnpIKlmHwXymPGaCS465T70pOl5aTWwI783tp3tSW8nSB3OyUBoormQlnZdJpAbspZ3YTn
	ZijzWiA1I87gTNa+zAINFmiQZB+obeG/eX4MTeqciHwdGeyKV1rOsLaC8fRham/52FRBpqzbBAe
	T2twFkMTqDNwxySTjRdHz+z72bHfS4e8Orz8jMyH9kwIK+eM6eCJmmz7wa3aojVxsb1HFPi54G
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53557137.22.1797635186535;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53513137.22.1797635186020;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:54 +0200
Subject: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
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
Message-Id: <20261219-cpr3-gfx-v16-10-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=983;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qLxAPvJ0EpGqyBLpyvRcbXuuq2tiZ6yUV2qnKHUKSEM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwi48lcDkDUh7l3gx/XT2OW4B2MY3usiFidR
 VXSZTWP9UKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IgAKCRCLPIo+Aiko
 1apJCACX93NeZyhSbFMx6K4LWwuE5Np+DGnE+0ECIGSMOidFoApCwVh9byr85YK5VB6Mp4cFdxB
 lExs49fR3b1PK+QfUBJ3MRnKLlBuLch+1/rOh9ia37E6IylEkRKXKAXpVGQfZI7I1k+BpLmnVKq
 q5mvq1dCbAOS5ZMue57GTL9DOEx8yk2SpMJpBDakxx4D1lyQsX8OMoIGfwfsNbLs3bNASZX6dZ+
 KSZKApbxcLhD/sCPMdRkq0AeBUzK+7cSPlcz8JbYmyZ/aELx+U+m3XHfTur5D4DzRYLgEOFidxi
 SPzNkWdGzvraF7ge6AJPMNW6vCqN3PXyycQB7xuQ48pLlatc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc73 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=6yU68FyUe7NTxhNvBrQA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: KtvOKJyxzkiBkoxYydrd-5vMbru-cNLv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX65kFo1kz50IA
 k2JqJrCh+7jKFxdJTtgkC7WsjR2jj5SYjoVFzVnR1J2tBIvhfCesocVrUx/Gdbqq/oM2pmYb+B5
 SdSZgbajPsz+IAXXWVj/TXXQRAIBAzLEiwBqspQUdUP9jkNywQHlq76fCylgKDWf4ud+OmU0FFP
 QPcqC3zD5y5r7UtwWst6jUzee+AIamhSsHtwxjLDHACbMYoujB+NT6nLVBWTwLi1d57z/Nh0hc+
 uZIJK1Y37WL43A+hT+KV0caUIW/BY4y99NBvSepEvV+iTSvxCM2lC31NauzkUw/5gxV5wbYnnna
 1GlK3gM8WtJpvOSKigh3EcqR65oo8b9ICP3v9UJ1UpY/S3utUnVFz7NE7m49q10gv58mAsEwTrc
 hLMSOUgLLeY3U9SQEUE2Bps7DY9BiYNjDJEIntPPb3INemmgqX0oZZyGQrUEKI3k4nu5u4kR0cW
 NB6DD07GWEOYVSg6Gaw==
X-Proofpoint-ORIG-GUID: KtvOKJyxzkiBkoxYydrd-5vMbru-cNLv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0Rfc6mNmj9FZ
 BpFH+7/ALziX8tjrnkw68Uo/qGqmRvm6C6SZWOBYEmtp51EXWfmO3MkwxtEROtlVRdbaYuerHsU
 5Y/vMm3eTFvUIUAdgwPq3ATp/Pv0qK8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The APCC global block of MSM8996 holds the array power mux and memory
accelerator selectors of the CPU subsystem, which the CPU CPR switches as
the CPU rail crosses their threshold voltages.

Document its compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..4be7edda3ff6 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -115,6 +115,7 @@ properties:
               - qcom,apq8064-mmss-sfpb
               - qcom,apq8064-sps-sic
               - qcom,msm8960-sps-sic
+              - qcom,msm8996-apcc-glb
               - qcom,msm8996-saw3-cbf
               - rockchip,px30-qos
               - rockchip,rk3036-qos

-- 
2.47.3

