Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833718;
	b=Nvn7xxKv8acJsR151Uk7m985gJp5G3+cgmG47kBvLa172QRgr45u7w5dZBd7r/T8Eo69
	 1/lWcCISH8tRzHZ5GgAectWnHBRxiVWahOzGlgIPEQDLJNniDnhUVb7P+Mc3m4Vgn+bG7
	 lq360akZrxgzHWCv7SkqM+NdJILaqNN+jHP0q2rSvlFq4s/45FYrSOxJPAJx1+ClG/Qv8
	 LQxrSbDxobLnNMJWT5r0e1uUEHEdErk2nas8hNttlNHbYCCY0pW51/Gqx+QFQ0VXu7uON
	 PZzLqrYWkjCgAzGS/oKcXTK320Z7z5pnqyC0u/9ZsJd1CZK8L3lS22QA/gz3Dus0v3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
	b=wcWKXz9YeZwo3UY8BcSiLUIDAOYSnxQvXxV3A+A3sbQ9Gnf8SRaSuncAUjgMBcgcqYHy
	 7aGp6FJLg7ked9AulG4XqAoXKbosc3Lt+cXW/vLazb5zB4MM7Pt3gMMnDtyYliqKudCzU
	 yeVdcXPuE3ag05+0i0TBd7AV4P7Pqd50yrFLscHv2QzTX9TzyOhl5tkSehJX7IGJwM2x3
	 3ICdmOVYSkdok+LlmE0mym+hpuPtt6KNPWK7lGqeZV2B0dvz86kZjCycZN/2vUOQUPLVn
	 9EH/kAvVAiMNAPxk1aaJgI/M6DDSU4OG/bk6NePqDNvF5cIN/AtQRUhDbojHiFVYexg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0a9c1Hs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewalbqKR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1973606A333
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1973606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0a9c1Hs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewalbqKR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agS12355133
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=; b=F0a9c1Hslh0IEkg2
	m1RLr6mR/UoC+aKY7Chuz4lWUVq5fPHQinrRcGPdO+llvNkbil2lil6ZRsHj8DXx
	+cQWb72gimOTNx2lJ8ZgJs4D5OrqhozK0OgBXFm1jHCC4vnEaIS/LINcBEWLGBfi
	VLwt7/ZCO/FQhIJVksD9bZakSGFRtaa8WY+vB/+Re87906gSNKPkCtfGRgMRfBmF
	IQdMkWvOqhVCBzr/Vlaiv7b5nbQo+mRUaZkI28/healvLAQAzIhM/1H2fO3sZP5b
	Pho+YHfkRSFRxymY8QivjN4PbhuuvLaaVxTlwon8tjx05feZFpSUmdL4OmfGz5Kv
	ZuZr0Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6n0rb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:16 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so36979745ad.3
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833715; x=1798438515; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
        b=ewalbqKRow/s2frpXCWrczOUOBvbaUxqzE4TPOjjM2A6Qhy1AgxlxQeaMPJHIJnQRl
         nIcOhQjTdo7zAyk9mue5N3HMfby9FFSyi0OaVTlW82gv5txlOLLmWTPCiw+FzwGLg1G5
         F2OUb2eB3JinHeKbnXiDJrPOAhQqxyMo0nhtqD/i9G3WkK2WW9Qg6HOtpSWTTjgsYOd/
         z794xbWESwwzLulQvaQ7IXkx2hQIIJYxRdaxbDGO90neaAoa6oN1ZBDB7Kg+6nvwyKUa
         4qJ+nrSeDgxSbGnxLbjCRj7aEb2dOaqWapyUBaenZQoWBKaqlGMoErKfBt+OnRvmCwAt
         wZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833715; x=1798438515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
        b=WsGaMFmmBZjRiKjzQpoD+pp0QSDbHt7YQPW1ltJcU6t4jBaubwoV7cj1QRDx9haKtn
         iuDBwMYmJLAI0mwe+RcO44IwKEG+6YOGa/94yPxWkja0zeosvtj9/JVmGN1ZapcOnCzt
         aEFrloxpkrO266uKw6oFieW0uFjuoIlTYKl6zirxeyrHrwtgi1r5W68iEYUcERhLX2eA
         6Gu5VMu8o2EA8HQKeTq+wuntr+6Po2Cu4J+1LO4G1FD1nGwyWj1h4OXI2j/fQ8KH7mqs
         sFJKOKYxkWm4vMBqcaPij1OztoJDNF9/A0svfhCp+ySjakOmYAmKptoFrCt5W6Rbe+bg
         cJIw==
X-Forwarded-Encrypted: i=1; AL+hErE45g6iU/jnn6dloNiyFXPc0kIRnPtwdC+fkVuftjKv3d43ga9LNy2pGa7kuB84u4PzNu48xoGQ2Gc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2KkSEq9C1NzmbM1k2sE4PV52XUb+LjAXLV3nw/JVVIxaxKKm1
	r+zH1QtuHMIh71v1iDvO1NvFwvSeu+DObR5kE4WvUwGZoLtu8XZ9UzezwuxVYdshf3hxqVGOhrT
	0TmYkXR4F+EZnbO30YShMNnCbiI2PeGEoUCg7lOb9UCYECXxLysY0KJb2joVKh/E=
X-Gm-Gg: AZFdTZehewHCDMOiX3Vb2o5NHSTLzjTXOCloEsja+lXyRuk56vsVyi0S+KLtg+zw7+F
	eNukn3+7tr1t0u+LM9+dOg62139LMRoiecBD8euqYlBAmzhyGnsjJhX6dOVfCB/uyFSKVnOvjXS
	4H1tu99edB1AfrIVZfM4JFa6KUKyjwSegI7s5Bi8GhMHQf/qK745FV9rKVP2P+f1x5zOG+eHGFo
	dBHj897AQTWPWMwL9YC6IyHBMby3H7o2rVgcKNBrwWpApO6PLW49dHpzB2MRXQyOtpLx7xW3mFF
	rOizD2ykyo9nbIJMu33VtSQZ/t5thB4307DVpFUxH10TAwcuSO5I7ySW8ro10uo1E+m/e/9n3o9
	K4NlzdNGCOpE95Ib0FUUdNikmUH3X8XWl4pgQQ0zyaa68zA5FBNcINUSYzavJ2hMeqnnvlhb0IA
	k6XIsttF9P
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr24092875ad.36.1797833715357;
        Sun, 20 Dec 2026 22:15:15 -0800 (PST)
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr24092475ad.36.1797833714841;
        Sun, 20 Dec 2026 22:15:14 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:14 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:44:59 +0530
Subject: [PATCH v4 01/14] dt-bindings: clock: qcom: Add PDM GP_MN clock
 divider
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-1-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/SbSXGBVfFPC
 gMWSi2Nb+MNzDWBSCBkZlqvHyoGpl68tOUxAcJxkhoLwuSVAxKQxPOg+JpSOU7QyhullKYIYdoo
 KY2wSP7iCJ1Ew8p8xdPgWtEbKoboHdpKA/TSGFWluCtpatqN67R7h/6JS/+eLChfGBppHJNjYh+
 1EN1hu5PvXXgp2uh3agQewWk8xGGr0Ff10kF6ZkEZQM8TXZYZ+Oa8X1KMWf6bi+6+1oYv03MazZ
 v+DiykhV/d2HoBgQdMxVkT7f2emZC2eE+WoKJKSXApL4ycsdS+JJmENfwqpL980d7lWL/gb4DNt
 rHCqnjpPtYyWEAM+dTjIJeC/tizU9ZWSfGTyWuEqTGIusSRIZZgEcMc0igilY9f964s7HYoYZ8f
 /9NfSjnIs0jhtwz32Ceh0VNH5Gs4B+XMRgU6Loxsiq0OfUrhxCWxBjfewpnaTNIa/2IPHz7EYqu
 ew8DfpsxaSTVo5d9BjA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28c3f4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=nhq6iwPr6d6TsRTX7tUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: hbIHyYs1l4hi22n4n6PdzRQdG3xSA-Q6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX115mJT0MkTZy
 V6QG7kkLLEP5pg/jI/DQuBM+aM/yjxVzxnbxwEwNwvy3Ll1aGTRbix4bqVjsqa7aZFtQ2zmIlKU
 Rj4xHfbjlK+jQokuRcnu3rfXDV8hdGc=
X-Proofpoint-ORIG-GUID: hbIHyYs1l4hi22n4n6PdzRQdG3xSA-Q6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add device tree bindings for the Qualcomm Peripheral Web's PDM GP_MN
clock divider. The hardware generates a fractional output frequency
from a fixed input clock (typically TCXO4) using the relation
Fout = Fin * (M / N), with duty cycle controlled by a separate D
register. The clock output is routed over a gpio controlled pin.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 .../bindings/clock/qcom,sc7280-gp-mnd.yaml         | 96 ++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..500be1f6609b529ed79c94cdc8c576bedb37dd24
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,sc7280-gp-mnd.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Peripheral Web's PDM GP_MN Clock Divider
+
+maintainers:
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  The Peripheral Web's PDM GP_MN clock divider receives an input clock
+  (TCXO4) with frequency Fin and generates an output clock with
+  frequency Fout = Fin * (M / N) and a duty cycle controlled by D
+  and routed over a gpio pin.
+
+  The divider is configured using three registers:
+
+  - GP_MN_CLK_MDIV: holds the M value.
+  - GP_MN_CLK_NDIV: holds the ones complement of (N - M).
+  - GP_MN_CLK_DUTY: holds the D value.
+
+  For every N input clock cycles the GP_MN produces M output clock
+  cycles. D is the number of native clock cycles in which the GP_MN
+  output is low, counted over 2^13 native clock cycles.
+
+  Hardware constraints:
+
+    M <= 511
+    N <= 8191
+    N > 2 * M
+    M < D < (N - M)
+    M and N must be coprime (no common divisor)
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,sc7280-gp-mnd
+      - items:
+          - enum:
+              - qcom,glymur-gp-mnd
+              - qcom,hawi-gp-mnd
+              - qcom,kaanapali-gp-mnd
+              - qcom,qcs615-gp-mnd
+              - qcom,qcs8300-gp-mnd
+              - qcom,sa8775p-gp-mnd
+              - qcom,shikra-gp-mnd
+              - qcom,sm8750-gp-mnd
+              - qcom,x1e80100-gp-mnd
+          - const: qcom,sc7280-gp-mnd
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: |
+          PDM XO4 source clock. It is derived from the 19.2 MHz TCXO by an
+          integer divider of 1 to 16 programmed on the parent clock (for
+          example via assigned-clock-rates), giving supported input rates
+          from 19200000 Hz (divide by 1) down to 1200000 Hz (divide by 16).
+      - description: PDM AHB bus clock for register access
+
+  clock-names:
+    items:
+      - const: pdm
+      - const: ahb
+
+  '#clock-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    clock-controller@88d3000 {
+        compatible = "qcom,sc7280-gp-mnd";
+        reg = <0x88d3000 0x1000>;
+        clocks = <&gcc GCC_PDM_XO4_CLK>,
+                 <&gcc GCC_PDM_AHB_CLK>;
+        clock-names = "pdm", "ahb";
+        pinctrl-0 = <&gp_mn_pin_active>;
+        pinctrl-names = "default";
+        assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+        assigned-clock-rates = <4800000>;
+        #clock-cells = <0>;
+    };

-- 
2.34.1

