Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680952;
	b=LmbXMg+92Za7VJsa9d9tD3eY+iqZ58OCcQL4fzomZAVnumj1lmcFCFuwNmayh3wL80zc
	 a2gan7ofEovMYfN6M5R6okkIc0RXgNGJx9fKSIqLXK7oEuza54utFoIVQwX4ibk0WNxAG
	 TeS3wpOf78VcgG8ZxX71jbSEI4PNUJXIWw3pQ/swFiS2h00NBke5zQC1gFEvK2R4aMQv8
	 q04/bY63jSOfUx30gEvBkhZVQog9HxooA3+q3gEJ4Rk78xqZwAN1eg7uOgJ7aKGp5CHL7
	 uLEGcnwfIf6VcJsnP+h2ySx0mz1qPIJ/ocVZ8hEcbzxqnVtEhpDVkN8zFakObSmb+JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
	b=GUSVINrHN981nnq5fRGCedgPz8dhkcdP9T/SM6FkasAAKte8n8f+edSLp9kJga+OJQUD
	 PL1HAjN3GNgLC4nyL7dAJ8QrdXxZy/Nn3IB2loFXqiZ4lLjlV8y0GnRathQy4VxA3dKn5
	 +VexDQUDMlrY945uCyZel8t1TQbzs6BQx0yYuNqC3pPdnXsHx4wZBNglC4/N4PEGb+JwV
	 +NZd/oUHg8bpD/6h1i+azbgmj6QavYLgvCgR/VtTDuIIZIj8VUzwyskxPV5B6Sy6xx9mR
	 HZp9OO0YpK+y3imAK+i3nhpjsFun5U+OsvyHUHrg+yYaD1b0xf/ls1YnnW7+8OyeJ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZSen3I0/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I+DWJ9Gb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF87606A337
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF87606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZSen3I0/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I+DWJ9Gb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tloO3004119
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=; b=ZSen3I0/GqHlh3ii
	Ldo9kFvLlcGM1t2hpuyEYmZnKwAfkv5gxgW31jrcMsMqUQX+H4IiBoKZY0Q40QhJ
	elzT7rgGai8/gY75AFFlpvVigK4XD7PQu2nOCKe6JQJX/JvhKjxNvLk+c1M6BYSq
	2048USy63mFlI2l7RiAqQx4656dHYRgtARQleKibbHS0MAX62gZJbfF7ypux+dwa
	QDqAT6l+MZZr3Us5XhbUCwGOzraEl7WGYRwRRzAPeoXgi+VrD6i5ux55FysLb9ZS
	iEZAjUYsDk+ymDve6+6hrTmJNLKrws9S0fQWURkMjNWYcMM5VaUgFN2cqnHV660Z
	+s7M/g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9524f0b3854so64197385a.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680949; x=1798285749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
        b=I+DWJ9GbzH0VBCz9Y12mmrQL6vV2pVmMtSHLw2HJ1Fb9GOmDMtD7Uv6IBvuXGSwH3c
         7RLdDshwtKzthePGIffpAY4tX1whkRuM4dDYbxos8xtn8v2u47OERzBOeKFsoI58d85K
         TrZGgSS0EgXb73FrGkbgWdRAmxWnB6nBNvUZ+ct40TjFCS8pBTqDqWGg5Cl62BTrDh7+
         QU6zQde0sbt18b/Yp+91ghfKsIQyQat0n7AoFfv0ruESv9H6cFRoNeQclbbotiQrpo9c
         EjdYndF01wQA115QWiJOveWv/4fQtH16vPKj9Ro/hUH5Js+xhweWkTpqj/1OwTPPafji
         dWKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680949; x=1798285749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
        b=ZwF9uPRK9xtV78V/sub+mX7OOtJpi17uHPX5SV9VvNSRZ/AMjscdWPOK9cX5Rv/jfH
         2qnqXK0yqF46urtKX9N9ghO8QA31+Om/77TCdpmJQHiFtpcTHFijKf6Zmo1M4opVqIAx
         jMbMpIxZsMyhqWPFBOpLYIEB+AuCnVt0cyOK8ypXZxGf7oC2TzFbsnrYAE3PyaCcX425
         rABLgqHkqcBecNQ+JJvoXBN+96JbEReK1SA7nz6tMNj72A1cFobEYg6UXeTUvyAyWlac
         LrDjEAh9Ttv3l1HsG2OmdJOnnvRvnpElDekBw8OL5vrImjPRWHoz13IGTzXwQ1X+3ZiS
         Oh5w==
X-Forwarded-Encrypted: i=1; AL+hErGZHgklrWTGEr6Ljq3LfwfXF6D/JAeX3K5JmXOZ/qpm5GkV/kqbAIDVwcp++90s6/X1j0ICTCVLp/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOF7011oTCf7o240YfxdB0fxAwuNb/V8QIMkJgPS4J4mcq33yZ
	Ah8MJse8WmTb9WMHapflaCSok8RuikwA/gFLXbk8gsAAAVYrVW0ucg8ydDa8iAvfzXmj3SfbO9u
	ufi5iWkJVIKIB39YGjMnRT+Uh52lKg+pRLPA+8wiDaU34w+08B9fUeCFHaKuxv4c=
X-Gm-Gg: AZFdTZditf0/guVugJ1iwgt7jSqY+QfZEMXabXIxrcRTDOm65c9u5XtXV/4uFitUQe+
	nTM94fJB3O5BDg9KciV5cP/se+Xv465OXQKFehyaEJfGCmamka556mIG24xvg9tgxuMq2Yuf2om
	vE1tRGl49Py5CRHoZOMJDfKdWfM/G/WS9ft9EotVhmQI9TW03fy0pKCWOSRj4KpHTcCMbq6ijCO
	Hz3mZ9fSb4jr2nUyGbnJhrQ0uee8jnVDfeurvzsqeFooytflEXRPiIEvlrfShrCucRiJ4fleL5e
	GEvTdjKW0A59QdAdAwi7/iILaOm5ssuLg4DHw9Ptul/qye1wFJw+7Trjba9rVnImxmNyYhDUjVt
	tsTMjKe8ZI/YFnfKlC2d+z7vFY2EjVNgduE01XQH1UP5lU/p7dk5dhByzuigfxn4tLdekligUmm
	PCFMR4tigacvUFSGmvwhzlnqlqINobkpYF4aqlDsHhzHJENd/iFwKMHcChnFDyshf17jHr2Ah7
X-Received: by 2002:a05:620a:4692:b0:94b:890:cca6 with SMTP id af79cd13be357-9520537ecc1mr197595685a.0.1797680949532;
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:94b:890:cca6 with SMTP id af79cd13be357-9520537ecc1mr197592085a.0.1797680949062;
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:48 +0200
Subject: [PATCH v2 01/18] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=rSb8yo+X/i0kMXI4st1HhQtnucZPeB4bc3almf1yASI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8mgJy1gtN1Sx9tmZ7CQPsul5t/1p3S6OEzm
 5x/uNVyD7OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvJgAKCRCLPIo+Aiko
 1b2bB/9Ukn1mPuykH26L9OZLdaZ4WnNXemE7evPpp76JGQwgcESzKEAuxceWiRyY3R4pZ70EZeS
 aGN7UMX0MkiDokx54yhNFxu/9JxoA242wGvTjPBFLNsy3CWwSAP92HXOOGyl5yuyjf7bAH06C5S
 v4JXbeONcPBp87asSI7rgD/p8f+TgDUQodl+52I2mYGcQcrIJnyPoSGpqryA8alTMPrshvuwm+c
 jIZv6PnwAluhaZkNguPsx+H2DlH/5BG241bo7N5XW5aw0oM0+oBkUdrrgdI1+trxJIJG6onei8k
 XSe8loKK4FNNuqPv5drc81Vi3T7HsUhKQ3mLb4jR/x+kfZRf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXz9A0lAvFvRzQ
 J5pyupp/Wz6GyD79sSCUFwkz3PnrfK205z2OD9q//EIFCmylSDf2aAvWGkcdde3NQf1vLAez8YK
 jyA6Gqj5SeDpY5MO+7KI+49Q0PNbesA=
X-Proofpoint-GUID: 4gvxMtxY6zunQtorfzhdFrhtfPlnhAY9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzWDgnY/jQS9B
 38aCw/OpBzzNoTecBL3ORLjROpL10oAg9jO75SkKlYrEWR1xy9VqnQuIh6Ja54ylgDDralNgr+C
 afSf1891BBueVPa7D4/aEPyGVE49gTprJMH2hURRdOBfKXKh+yYyaqP/AbVtFP02SWnojfrkYbJ
 wLO7w9rajp7ALjrjolUR8iMiKXOuAwzbCoxOzeh6HpbC5L3uBLYrD9iLS/7JNUO9eG26SUhw8yM
 OUtAUXt+cqxxJVIuZeIWIPG2s8qDpj30s9ReziFb+L3Wqqfcb9rYKxCbOSQlDIAOuOEKgEy8zkm
 3inkO7hOLsYqu6XZ0DuMhZkCXc/cgxZOMxzhG9SaWFNuxeXDDiZAeOkmVJ6DZSMo0p6NWryNqU2
 1jNSRRB3+NOxu8jpPl6ZvRM3CwylphwbGsIgeGNVyVbzkwjWsCgzxY6G0ck4rmHXSfK2SVoYuOo
 PuEDpOmRGj6lfQ/GEqA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f36 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=uH0Z0aBIs3YeuDoxASsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 4gvxMtxY6zunQtorfzhdFrhtfPlnhAY9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
Nevertheless, the combination of implementation-specific registers and
the way TZ and hypervisor protect those instances make them not
compatible with the normal ARM SMMU programming sequences (nor with the
MSM8916 and later programming interfaces).

Add per-instance compatibles for the display and Venus MSM8974 IOMMU
instances. The per-instance (rather than per-SoC) compatibles let the
driver carry the per-instance prefetch tuning tables, which are not
derivable from the hardware. Document the meaning of reg on these
instances.

The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/qcom,iommu.yaml       | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 9952b9da9a6a..e028006aa4e8 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -31,6 +31,9 @@ properties:
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2
+      - enum:
+          - qcom,msm8974-mdp-iommu
+          - qcom,msm8974-venus-iommu
 
   clocks:
     minItems: 2
@@ -51,6 +54,12 @@ properties:
 
   reg:
     maxItems: 1
+    description:
+      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v2,
+      the optional "SMMU local" register region, used for interrupt routing
+      configuration. On instances compatible with one of the MSM8974
+      instance compatibles, the SMMU global register space, used for the
+      implementation-defined halt and prefetch registers.
 
   ranges: true
 
@@ -105,6 +114,18 @@ required:
   - '#size-cells'
   - '#iommu-cells'
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8974-mdp-iommu
+              - qcom,msm8974-venus-iommu
+    then:
+      required:
+        - reg
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

