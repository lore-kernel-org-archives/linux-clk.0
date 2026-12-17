Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479789;
	b=mxPdWwmPWXcoV5VrXr5lZlP/W5GsxquOLgVjEZq98MaBP4DzMcHBWMBK0TonE25sgG/5
	 WdDOK57e1MDTYT4oSLZ6wOL0JaIwhTo2F7slKqAHVokoblcAeKwAphnfe+maqyChX5zD7
	 TsLt3sU7BT31K6D/eNBpZ+vtSU8gUYecphMI8mwSk83YOBiz6WumAjwkkWQ5RqQFyCR8w
	 P055rAvJUw6wnvAHMqgUQjt5/LYCbtY9B7l2bjemjBkgTfRi/rf2wlxn0NR1QvDoaErGo
	 9Evfd7BSseybRqO11Qkxr57Xim6BF6w+Tivur6hIBBXDwHFQhdjpGhL8juLCUSWKIcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
	b=HlHBwduk3pdKk8NNluhb+WIYHL6BiWRjcl0xKsnGGN7Q8e6/rbZ+YqPqiwYNsi899mT7
	 hZ5EJmXw7Fj+9J4GsOVpxf/yrvv+0jjPKSzCmjDPhcCBNzWTlwKaZGiMO61J0Vfwt45at
	 AMDB3euxGfdHY/ifuw+d7zW84zjXaihuIKZuVL0Ro/quSkCjOnj6DNZ9jIq938iGWZ7a3
	 IFnTlxTPxdgDrr/rp+tKVnA+SNno3i0AE/AZHwXajQFnVzprw6ut3fwtb89+D30nBdOn7
	 vDEnZqzcayL7K+pNj/djBjNNpjSDHqKYFQcf6kkheigNa8T4pp9cg+p77mdTIdnkhxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFMd9BqB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwqmIXjD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2016D606A329
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2016D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFMd9BqB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwqmIXjD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bRdj2402204
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=; b=OFMd9BqBQ4JmDtUi
	yVV+62m4o1o8zqy+9hLBZFYmbTr4k9on24uvWeLg++gcMQcDfO8KboJBrdIlZylS
	ji0SZVWkZc3BPMvtpaKIwPQbmmay2T/onQ+K945ia4qYsiEydKZ8nqeCWbKLhsFw
	A3tfTgHnng6AeRpJU0aBD1I5VDvGz6UbDYoolpltJXeh9FQvWofSqj1TaU4rTBKO
	QrJNaMXmaPacu4nv4mlM1XbryRqI3GOk3M3W3f6KjYkwZzxHqC5848ugE4OE6p28
	X2lAVOxvVrcNfrrnRR8Dk11aICGxAiseI68P8HQGpuOslyMp9d6PtJ2z8+H3xbRj
	cVojbA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgg4yj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:28 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so281654a91.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479787; x=1798084587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
        b=SwqmIXjDVnYC0qIiYM7cNwcVKI8AuJRH8XncETQUxvOcUQ8IUqAWmvDQlBg2TQ/dfW
         BD0YsvEONT71MTTcvNs+3RrrhyodPnysFF5F/6VFv/i/ee5q80wfV4pDFWniAJfKc6de
         2E8ZdIZOzMkjHfMK/0UbDnOeCoRCFgH4D89W8Jzx0gGf/udQbtFrKOle9FJdtMxlPgJa
         I6l30HTjFeCAX9SUNMWInsEjuIKpRtXISuBVzCkP+ma0cQJUjoVcAcWtkGGApgN7xnzT
         zyCRMLAqT85SryagAEbOv6pUnRs6NPB90NPHpu9FVW7W/VQMjF0cFBdMyPJs2jER9lej
         Gi8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479787; x=1798084587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
        b=hjCNr+GPiOYWr73szpkpBhpOU7hB8Pah41QAieZjhP4xu9cqlp+vDn0YLqE22oGEpa
         zfd88BFT+hqGv0R65VxQBdoShErkVIID9ova0BwNJPTVjyLyN/m+lCeZS4jI+spLzErw
         Uktao494uxMH027mKyUKQ6JCB/2PtB+meBtXuHRCbTpSGySc+9F4zGD2rL+peYL/NjsC
         1rL2K22U+XlYhMhdCLbRg82wRjcKfOznlYeeTNl2SPRZ7G4QEc6S5ybhg1jaxd/TXa72
         iT7AKpzmxKkbtotDY9ECixPJDWX8+q9TCpHZKMoBygHmLvR4PCxwofs88WOnOHjb95rE
         YdAw==
X-Forwarded-Encrypted: i=1; AL+hErFsLIhH2RxAtekZQJcJRnKm0rh1XiwYvkQI/scsc5i1T1wjOEZPJgkei3RvVyjE/kjHmGvzQmT8zDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc/2YYQn/j+ARyBBS/MrZgqTRANbPl/wIi4w8CTIZi7v47xLPd
	qgj7eCrx9foe64aYOja7auBVvpdV3M71D6g5jDIBxbdWNTPqaUZjODrax1b0nWTHfoNiGWytp23
	jJXiLnOB9kGXnJWi20+SMOgMJjNcRC2SXzC67GCRAAK7uGGjFcJJv9/jVtaV+Ufw=
X-Gm-Gg: AZFdTZfYH3m1KQORubnUgR17M2xPgUhjXnpGYWNIdlHqlVJL0siHf8pRzqFIeyTW/MD
	F0o7hvVLw8+/KFkvfUK2Av8kWNzelFRHgO6gknnQRG6lg8eyai+62tm6MKZjMovFJEYYR0X2r+e
	857zyiVfPeT9jNfNI2U7GqX5s+lxZgybMEGSbXhMEZPMJwiNqoBoa8/Cr2wu3gBdWDgLSo0meyX
	RwS3BdOyJqbyzMjvSqPkRRWQBPqAIljrmnGMz5kwpjNbDGpseZQmesrgu1jG3B/kPtZhm1oQs6V
	CbT5MfSrCvXjMRoANz1EatSG9YFYyZjDI9ikdj7MZifN92dxyf00k2mADpKVQeOkgq74SHDE9R0
	Abb4arOOrXh9pIXhsl98cwv38sVbu9Pqo+xPq+t2VE59WKpXTNuQ5htdryyzHEOpM2taVFE+FBi
	XQ1fD9/BD8
X-Received: by 2002:a17:90b:1dc8:b0:3b9:6188:405 with SMTP id 98e67ed59e1d1-3b97017819emr364798a91.29.1797479786535;
        Wed, 16 Dec 2026 19:56:26 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b9:6188:405 with SMTP id 98e67ed59e1d1-3b97017819emr364773a91.29.1797479785960;
        Wed, 16 Dec 2026 19:56:25 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:25 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:03 +0530
Subject: [PATCH 01/12] dt-bindings: clock: qcom: nord: Add Seca DPRX
 support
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
Message-Id: <20261217-seca_clocks-v1-1-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: e0kqtiM4KJXLGSGoC4MpC2hh0EkV88xs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX7QL+oTyF2ud/
 ymZD3gnA/855QVtWvbThooZh8DVGO8CCeYPqRdrA52wZs8tqARB4CGVzpC6DV3X9rNpoqKjK5dp
 Bi9jde5MDRmGOo8JsrjJMIDTe1Pz45voJtKZXXUPuI+LEU/8JGv3ZECFFe9B2mGE9aXm8SIxdVZ
 ZtWwH0FU6oDXlV9OkzGQxz29IUe6mTtB+4a8zuSpDnciYf/o4e0IV6DIZuqwyzOJSkau5hP+eV6
 DuAoVNtjDdsKdsJKryz4YflfLjy2v0G2sk04jp8kEBxV182CVzLyZhIFtlw1YEm8YAx6I1QHmDK
 hnlB1sewOietQ1iBeRxSu5UxoBQMtQ84ry1Ktyek6FP36D4lnnX/pZ2pihSvb9q5W7lxukWUMG1
 0fzILg5tR+xMyI7YQ/WS/dPQSpLT/Yvl3Paty71A29oOblK7EhWHYBpZMT+T0ZSfpfA2C4d5ZtY
 M3Qa2WTloQhBVysBOvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX3puOtlLQMrjB
 1bVE4+s41MYwdKfm5gCn3NU8RN02x35Atiz7SHuFtvhYw5QHdSnnFinZnz6VhIwO5VLE3zlGOMI
 J35quh8h4oZDsz7K8ccqypcNckRAJ/8=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b235d6c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=swPLJn819pdep0cUObkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: e0kqtiM4KJXLGSGoC4MpC2hh0EkV88xs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Seca's Display Port Receiver (DPRX) clock controller is the same IP
block as the Qualcomm Nord DPRX: it shares the same register layout, the
same input clocks and power domain, and reuses the Nord DPRX
clock/reset identifier space. Rather than add a separate binding that
duplicates all of this, extend the Nord DPRX binding to also document the
"qcom,seca-dprxcc0" compatible.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
index 1d5d6f89114885aa4faab565dbb8a6dd9b3bbf1a..4f14fab80d7430546de33cc41c61702224d41376 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
@@ -4,14 +4,14 @@
 $id: http://devicetree.org/schemas/clock/qcom,nord-dprxcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm DPRX Clock & Reset Controller on Nord
+title: Qualcomm DPRX Clock & Reset Controller on Nord and Seca SoCs
 
 maintainers:
   - Taniya Das <taniya.das@oss.qualcomm.com>
 
 description: |
   Qualcomm dprx clock control module provides the clocks, and resets
-  domains on Nord.
+  domains on Nord and Seca SoCs.
 
   See also:
     include/dt-bindings/clock/qcom,nord-dprxcc.h
@@ -21,6 +21,7 @@ properties:
     enum:
       - qcom,nord-dprxcc0
       - qcom,nord-dprxcc1
+      - qcom,seca-dprxcc0
 
   clocks:
     items:

-- 
2.34.1

