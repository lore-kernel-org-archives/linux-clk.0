Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680954;
	b=1kJp4uDxPiI/sYL0hPyjRgIh1BBRXbdDy9hxCT1FL1gDnXOYOExK0CMp3HJhsxmSRLjH
	 AuCXG/9DqMMNMRqFFJYAbGZxtzQ+694BFmnNubHaEiEexzAHyiQWcTM4etBLB0jXmyBpW
	 OunKzMN78pWZpFL10XXp15B/ftPVmj7vhuu+y/rtw/Hqo8s6as7b6BR4kqKBCNqbVscZz
	 VtYAxMExIfi6JuLnsHjMbkdQ8pxWYbDAF5qY/rVNBGyS6+VqTt+PhZHFAqMxuyEgsPinR
	 Fqg/U8RvjAnrbiHj0QN5TdR5UI2xMpIi+5Z/KY5HOPDp8Xstilr+4V3cea4cTiD2zCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=;
	b=e+k3uoYOtq8HIytygay5NX+kylWFFve85t+PI1mvVhqunYqT/cxeyNSBne1yO5ambmTH
	 ROUiptjoDX1Dw0XjTyBRo/di6wqnmeth/vueDsGcweZGLLnIeCJobXn1iXPw5PinYUKnk
	 TeMAvyzvstNaM0Hyz5pHUhQHFKfdCJyJ9GmgFd6EOhqEbCyetztH0V2iFA+GYSECZ2d1b
	 7uxSC/DWrlvcmFs6pxbeXJ4Cn43ExKWzBQdlatFXUkEaQSMNu0DgPDz0zslUaVOh8Lgh+
	 iybU0d+j2VBctk9D6N4kjRaKsk0Z1PzgivGbOe297VHTxJc+Q1C7CgIIPRKkBIgba/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Frws6p+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VFbAv2Fg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD721606A337
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD721606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Frws6p+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VFbAv2Fg
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uVqj4065236
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=; b=Frws6p+mZ8xOOsgx
	fLmmYxIWiVAVYpm+Wb31AIcs+EoZX91bfLcFtdCWCfwHRTNUQucGY8TXg8DHLA+3
	9BjZylP2YgGVjJQQNUAlOaj1Jma6R2EJXcVSQU2+InGUuMCnFN3lbMLCkZzBjIxA
	0o6mQxrpwf3DSCVpPogHW+Bb6MznEFlshAnK2q8kr5Uix7e9XOsf8/UTxFtBk+mP
	16g9ze+701irunAQ9s/FQYlFFzRSE6lUKMY2nPRMe9ZDY77HZJhMNUcJE39D5aaE
	TEhTcXFK0M432ABDAH8/C0IOugqtrRr/f5jq1M+KOYJUOy5y9kLC80GPub+nk4Ty
	7Ye0QQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94d50bd21f9so615081785a.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680952; x=1798285752; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=;
        b=VFbAv2FgX/d+Pg4Cuhp2kkICgL+v6Cd3jr+56AxS77Em99mFTWbScjyQ/Dv3Dyc+6F
         JdmH/mvI1Tn/mLFv8/lNPIAlin4qFGb6ONJxZ3jbGUalfcLCljo3kaswRCthiFfiv5U8
         YOBvFcZmbSE+rh6wByTMtiggXJ6/5eF5tmxB4LfqaGcu8k7chRsIz1QsAec1GXGmpq5R
         5ZEhfIzA7NDJbYOgmrbVKFvyDsQCyhbZkKUkHgnDjQYR0Ze3rPZ8jtoSrX4ASbvmDhOk
         +52p5FWfE/mB/ifdmd1Brk2DdS4SmEBt9bgcbVBN/miQNlscSmrxK2eygclQ+/+QhbER
         IsBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680952; x=1798285752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=;
        b=0qnbtDmWThZwJpEAHUqNCFNJs3iSpjiXwTOh1vqxFLFkKpJNm4Tb6Um6DSQlNEeVqb
         6rzeexRIDm44kGgd5SBlmwXBGOBFx/DmESGInMertlRB/x3Uj7FMlKsg9VslMOxtWbfT
         3Et/vsgdvi/iN7SGphcHkzGg49kauDpWgs8FAkJmrydE5LHinLow3wTP2uiFIHD8OpJT
         CqKMpJAYuEZHo+gs9eaggF89ZqwAy3fhHJlGvB3Og8rCPVJ3AvyqZakca7XiQwcY8kSE
         aQyXR4up9Zp9eSPk/IYKvednTq+jtgfJZeBE3mNKiH7la9ak5BuUWiVop3/eSXBd9Jdc
         p1/g==
X-Forwarded-Encrypted: i=1; AL+hErF/7r/zXJrMkE3m7W4uPG5srjKnbDIYm6IAN9p3zH+KNVrfksB3DOrrodVJh6KRikNABTyh9y1qHLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp85dJLAdl+chJNTGXmqCW5Cs1vpa+2kREeB0a2JMpPjMs49rz
	O91IYxBJiE64z23HFl5p4ekTkRnRREazuHKyF12X48mzlDAjdUw0+uqW6FLBcqejcW3rbOYrQta
	8SskUc6C9h4DmrDGfBrqsza9tjgtAy0tV7c2ZwUYjs2lmvgDETox04Z2YPotSOBk=
X-Gm-Gg: AZFdTZfjxoFZYSrwTNHTSEBH3c5lTidPdbytfn8ykQBEdZmCWNUt1M8jXbu87cHUaJJ
	lRWMLEm9vbbeQijiKQJtwYWPBi6P1Jy4+jXQAQKE27nULptYW9Bbm8YA/d+onjeVG2uF6Ry0cH7
	RfZcZs0NMAZcLh/WqfZXDXCvqeqACZu55Vs2lldPKQNcAQSOvEDPWi9ktI4M2KSkeCOcVtqdL/s
	UH8vhr680MYbHuGei48jrDQWw1iDPiRdq1gJiN7+qLZtCWh6geg/SmSz1dDPJee0CW46bg943zv
	RFDJH8EbR2krjD1Qpv8RJkETgZbz2vfNPNpXMyOMP20HDFZi5y/odLiJHAU7st2c2OCaUN0eHcV
	KOKnyYnSFCP2jimukU/9ED9NnkTPaIUUBdW7xxtnxC/wKxrUZtuhs3Di6GnJiCAkH4bCzAYZakT
	9VZ1CQITq/aUDpLrDYtvevK9e9fJIXVfRCTnPPrtU3SX09hq+Jw4eYhCXEZgaf2eTmwwzePniv
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr259571385a.35.1797680952141;
        Sat, 19 Dec 2026 03:49:12 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr259567785a.35.1797680951671;
        Sat, 19 Dec 2026 03:49:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:49 +0200
Subject: [PATCH v2 02/18] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-2-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2368;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I1YLOBzLdgVonKrta+9aY08vP+zj7umnENANrz7QXJc=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsmbyejwtk00MVindu9eSVdy+upx/Et3VbhaCpcpYhlpMCKR
 YkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJm8nAAoJEIs8ij4CKSjVQ0gIAI3c
 wLwrGsGzI1WNyyBdpV14xWCE5YOCZCnTgDs3u7jkC4v/wniMJJjHaqEaMMXD5E8Lj5KNuMawXz1
 NMTihYkHncK1NY53Ra/me2WrgyBw5AchbUeLaokKxkqJ7QEJmr4GbtPDzP0P/GUsdVfz+4NbqCy
 0aDLqdsu7KmRVG17nUj1m0AmPwNGwJDxr8oRJ/kDIWnFFgQCbqYIIHpHnSAw3BWH4yqQlwo3lz3
 4Wlo2snwbapI6X8WP3yqts0zthAjIHaFlo8/V8HvCZochid7vxxLDgpoRpu6C0QaLsiZxRCnyV6
 V3XUUxRoFc3N70oB25AxP4m1DwObeSCz9o9g7AE=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxuCQaTcPhbgq
 ml96kGT2mOFq6/b0gkP6Sa5nH2JmYp+Ln+awJaEEg3fDPmSztbfoXiFOBPaiwRUpviV2dgGDwM8
 EspPWki1UIIW2iazyCblxPnT2QsLyuw7zTyQaIFnArgZZftZ6BBgisad2Fc4XUttlV88I9mDkZ0
 UkTWTG4Sr3f321X+oL83qPKnNaHCKWrdaN/ULTNRPGxLl083IjoBAD3b1JejgNDI0em16LGOsrV
 kM51XWT7WYnEu+3LGDgJaEEmcRe8vrLTrq4qW2I8CbozScvJ4eFV4k0uhmV+RYpGamYwR3af/2x
 s1h2XVlj+Ch6+GpTUgSALh2wgnUiRXxwBbmBm3oaLSAjRGCSXfTl2/uk3fegO34d3ppOBILBYTj
 GaGiB4GCF+1ugzXIIOErRnB5mF+mcMu550yuD9BT9mlfjLF8QIQDqh6IQ9BcOf80ziNaVWLeMGO
 oErYABqmpCCJGjWbN6A==
X-Proofpoint-ORIG-GUID: -i1ssU2h769ERFKzz92xyw1fUu9pZDB2
X-Proofpoint-GUID: -i1ssU2h769ERFKzz92xyw1fUu9pZDB2
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f39 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=-la5uaanGVsnxGgjJXMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX8arsqFQUj1lk
 P3r71oqSAqeYJQiha4vCMD4MH5/LkEkcD2oEZnBeoVV9+FpCO6AVIpg0Yhz5sQPKGJWKeX4g0Ie
 zY/nYzSoA7HbqEhmm1ZANEDBs4xJNiM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974 GPU SMMU is an SMMU v1 implementation that, unlike the other
MSM8974 IOMMU instances, is not secured by TZ: the OS owns its global
register space, so it can be driven by the generic arm-smmu driver.

Add a compatible for it. The hardware raises context faults on context
interrupt index 1, so the context interrupt list has to cover that
index.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..a746a0c9cc15 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -169,6 +169,10 @@ properties:
       - items:
           - const: arm,mmu-500
           - const: arm,smmu-v2
+      - description: Qcom SoCs implementing "arm,smmu-v1"
+        items:
+          - const: qcom,msm8974-gpu-smmu
+          - const: arm,smmu-v1
       - items:
           - enum:
               - arm,mmu-400
@@ -394,6 +398,37 @@ allOf:
                 - description: bus clock required for downstream bus access
                 - description: bus clock required for the smmu ptw
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8974-gpu-smmu
+    then:
+      properties:
+        clock-names:
+          items:
+            - const: iface
+            - const: bus
+            - const: tbu
+
+        clocks:
+          items:
+            - description: Clock required for SMMU register group access
+            - description: Clock required for underlying bus access
+            - description: Clock required for Translation Buffer Unit access
+
+        interrupts:
+          description:
+            The two non-secure global interrupts, followed by two context
+            interrupts. The hardware signals context faults on context
+            interrupt index 1, so both context entries describe the same
+            interrupt line.
+          minItems: 4
+          maxItems: 4
+
+      required:
+        - power-domains
+
   - if:
       properties:
         compatible:

-- 
2.47.3

