Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635194;
	b=vRt64V/jfSWkaZ7aSvesRU1Z5cll8aQwGjpcWWnTDy03L0RSS9g1rumRGzyWwm7sBJeg
	 GiUXBpF50fOpx+DqtqlU7FSpZNtEHH0hdRbGpr8tKzb9yD07+TZEFE9DlxQx/s3Tb7+lF
	 pFLHOs9trJjRU49M3a29O28mIzxtPqK44hse28jF9hSxTgPrz4sLD8xhPRydIU/upiWSf
	 QEiMyyj+xXgDQXCOH/hQpnJKR3osWbjh7wKbzNywuKmyZBTBlWlkuZzGIAZ50ZdTNkgfI
	 WW9sZNMRZ8H7U9l0MlMsda4iF+mvP/UBIDI/esIqWiIZ5s2mKKZqzSEVyXuKA3geliw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
	b=MezlB7A4TW7Yyz8lf8Iw2qiezeJmR6AIK4xP4oDnInowhqbQAYxOGKpDZBR53OoFD60J
	 HEIYvP5t+SkV8QKPcjWGLCcKvTbzjXv9tChaj362UC5m6HbLW8KPqQm0h25JljHmGCdfN
	 sEK6tJDQ+r/dDzGt9YfMlBMzzztRhDh44OgSYgdMilx5l4D3KJgu8IKABmOFxLxyEvRkT
	 K+YOJMqqX9yb/lgSiaMdueb4DTZ3JFSjYf6Kv+0mmgJoO/bBIwDGzVBSKichq8M6jRQCg
	 1+mcjZxWuUHbU5l3L7WD4jki60RkMxvA5nUF5gMt45lC+XsK3YQIQMH+DnufPnP0cyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CbrRv/ws";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B583F606A698
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B583F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbrRv/ws
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQaIR2144218
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=; b=nx3HzAw7eHxo4yl1
	PSRjbetpiiNT3y4DGQ2uiz1zDYNrrX2k7D/UssYc7OheY8ZH/m4XomanBrfyNJs0
	UyRAS2+m9mOXGqJGJdAHWm9ORG83o+HhfYGObereVHT7ONfbQ6eo5qD1L6AdmRZI
	3h4qCdNyre8UzH8/99ZuSVJ+sWQj14PC/SCV+Ma73xFA93gnZ++cdj2XzEGriLbI
	WFH5ZRgzh5sgNXcDjypxhTDIBRAi9CcRvGdj3Mhk617BeTg42VM84DSehAwqnHVQ
	0v9yUglyjHee3R9uxhWF1rTXvJqkWZ0fDXplP9hWEdUtvc4S0Ukjc11vC6If49r7
	Pko7AA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1epk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:32 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a1840dc0f2so358722241.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635192; x=1798239992; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=CbrRv/ws+mP0aqTZglFw78iV1GmQOxx76Bgwl2Q3djnH+SLbSdQw5sz6kZNEG9tImi
         eEexy90U2SI3pmnHaQgCUT+Z/OngktMmRnViQGKpRpxX18z0gw2+Jc9b69nPsuLuhAEn
         cw9lf9oRdYp5nkcgaIugti86HcmSPem4n9inVtCOyT7NZEWEbqlXe96WWCm7BW6m0gAl
         NXKYqz/LHKlLRVGdBH+tMYmuCuUbcDuDfUwSNNC1ybUmFuCUC6zprwg7VXV1qX291gso
         3WVXtVHoDVKvKTyQNWRhUjdMjpQEcAIlLgcWxGXdRPfB7NhE9GTO8VPHuMXbgtPeMxAA
         DLNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635192; x=1798239992;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=U745/vlPuROnYDYC4ur+cbfKjwJXbNRUmmQQNWsd+r/Rdi34hYiFFTjDZlbUl5sGVd
         1DzBOfYzppkfZmI/O82GhtenQr2jeYBjh3zRhbvLQIUdescQ1qphTnInSmkOTGWIj6LK
         iHrS8Vg67AqukJ86V7MT7mTeFNIfXlR8wwKxZ6PE9c1LCz3MaYSGsUZKqp5rDz+Wuu8k
         v6flj9lddh3oc0kD3qJCxv/lQT9bs0vrXlg+qE2e6n3Y63yFObduL1EA+xlkv27VZSU8
         7LKi0HIlIC4hTtMAuhKzePZoW4pxcnARsOTXUtdRPLOdyl8TndpOHly/D98tsylG3Vhj
         DGVQ==
X-Forwarded-Encrypted: i=1; AL+hErGMZPkF/bfE1oaLCNY3CEyUqFG90YrMAUvcFJd6w+0xjPtgrXShgD5IL3z3DA+scJD+wTne0d8VF7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhIKc6EuGaMJVe2SXYnxobO3PlAuFEOwKPEMC/FS6VaGvaPgvh
	SkhCQtXhtHMzLA5CdN1tv0ffDc6C5u8RGDaeX4XXcJy+GBzf5cDhy6csZmIRGcd+mJvAYYAj50T
	HU2pd2ZujlAoF6JTpNwG570e/5FyW3Hycc2wzPeZQ2ko9F1Y8ul+gP/xVzL2ZMEs=
X-Gm-Gg: AZFdTZcgB/sZJ5RgwZvCLsLMzN9SlIPMTpiRROO9gbq2xvO1LYou8aVR0CKq88rcbdw
	AZs9xsOM+f+vZwT/n6bV1e7TJulb0d0liI8qUuKiP+lXdyhRQkmjOY7aZ/2uBDGk6Kk4JxHdXgD
	A3IJ/YgEytmDAbiB9GWyEcQoOHFJzuvjFitUe5iAVu481RYTXCzBI3CI/tmh986WwZa4XhasHRo
	qRbilbi9mpnIEHwM0OQaC1kZU5KOG4vwvGpAWfyfiSqz+IKygoMkYiQZAvcc/zyvcc/asuGYg6p
	sEfry4sR1kIWdagzbC3dsXXoh7hPA1Ht8BWzoM3BwjpnBL0YWEPxuUqDsZHRnGYxFAoSQloeUoH
	v84ySbO4oaY5oZDfDfqKLWNdskriQnQRyPjrTVMJukl+HGDGK0Pqgeiz31EwAN52zu+aPrUEVQ5
	Ufp5fCdnG8TY0HF8DPxO4QuunzUJEUEv8FpiGs+kU4tvTERU+ox1qPq/LW//8Knfhm/kuiGSCA
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57947137.22.1797635191784;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57925137.22.1797635191320;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:56 +0200
Subject: [PATCH v16 12/70] dt-bindings: clock: qcom,msm8996-cbf: describe
 the CPR power domain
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
Message-Id: <20261219-cpr3-gfx-v16-12-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1206;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=noFFIJ9QEE8FGik5e+wKffVelwJJRqsXdZFz4EQLsSk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwj3T00csQDrgUg/tzHMo9Vx79sfqFseuz9m
 fl34/DUKkyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1df4CACeEJmLg6aZ3x7WD3GFj9Tbwr7f+jfhQL7mpG45vL36O51tgRkL7XU3JPrg0z8IGcypz+W
 q83lwzHJkWSGKgTS/+UrdT5p7sYWJYDS/DGx7k5ZyEXjXiMymMMTdyalkLAC5cqx+LxIvukmz/U
 P6Pc9KE8uKwcRr+CSg7yJ0fIX60NWpQ3mTwQxPaeAt5DSsfkW19xyzmqXj/TFxGo1zKZTsLbaDP
 JyA3WVSNK8Qi8Ew67m8Iu2bWONCCPAo1++glOkD0tNv9MTVKFPCuGXZ3xw2nHYs/WsnWdMt7EpO
 aUNkJZS/njhk+hvswrAItmaO9XBPgJd1SsLE7CS9oYcPZJNe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc78 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=3c_CfuSFmBJ1uGK0ELwA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: 8eg0N1ajJriLJE1CSP1bxwhtZH-92l-K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwt4M/2OTBuZm
 l5FLSZidyqYK4+XYexOMNd8DbHqwhmQ/cHkMq+ZAIkfDFE2PbGFD0EGkFPCI+IMlhXpv6XQwBe1
 yE2uOgL2D2AOutAL7lIZ20evpZ/+WwGhnIkfLZ8LRTXVBEGYx9pnuI4tmhrAbMmRXGt3TGQlIHA
 nhS6GbGE5XIftzMTP/yUCrlm4szVsRqDuHVupKXJStFjtQYtHWPusNq/A1L8U5oBIgOHGAEn9Px
 TqSlm8z1YDtSLrdGJMxfCQgNtbFtkPG0oc/UO4pdILM6Iz43RdUus18MeBrbwzF6uqH0EbulBN3
 XttwYelAvmPJpuFcIamN32eNPLEyBe0bE8RrfPYpYh3B+i6Qgt9J8rkFDc8BZu/LwDuBJZ03B+V
 +6n+hD4FmCorboaxpdvH01iOg04DVmfJH5M4+5StthmMCQpb1nUuiuQ7E4+uXmRICJqUqbrXXAW
 xbIzoOh2Y5ZIgIaP01A==
X-Proofpoint-ORIG-GUID: 8eg0N1ajJriLJE1CSP1bxwhtZH-92l-K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3waDjmF9YsJg
 cB11YdMwupZtgmE4dsxyLZwmqxRgUmlERxAS5Iv+BWvIomWVaxBPBIPOzIbeU8tX5AMP2vlAS9S
 4FKYn85/YYSFF4yF1WZrIlXgURlXsKU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPU bus fabric runs from the CPU rail, whose level the CPU CPR sets
for the fabric rate.

Allow the CBF to reference its CPR domain, an OPP table mapping the
fabric rates to CPR levels, and the speed bin fuse selecting which of
those rates the part supports.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,msm8996-cbf.yaml         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
index 0dfbd8c4d465..09db7bed59c1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
@@ -33,6 +33,19 @@ properties:
   '#interconnect-cells':
     const: 1
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+    description: CPR domain scaling the CPU rail with the fabric rate
+
+  nvmem-cells:
+    maxItems: 1
+    description: Speed bin fuse selecting the fabric rates of the part
+
 required:
   - compatible
   - reg

-- 
2.47.3

