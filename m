Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216088;
	b=eHbwxyyfeQZYa1u1fZzA5Lf529kxf5ABDKhyAn0Ew/HUC2eqNqDR3ybXtBoCclAOvG6l
	 E0uliJfmfMMuPVb1cDkTSysRhB1If7jPecx8WyW5tfn9sAacxa9lfoO/aIwZzuEhyZDN2
	 nH0Zt/4uqA0DpS6o8Jrayu39TvzJ1rieIAnbTOWzXvTGZ1/OCUqh5wvE6GiasPfdz0fyX
	 ASDySY5P0dZFVunILClkSeOcVMBkI1+AYsSfMaGWy/730jI7Lsn7rBEWwhmaoSd6sHXQN
	 1ZwmiwlPurQ8jP5xDYQRENhVYOdJ1Jxpv/bbY3hWw+onL4WZ0B+sSOLc091emXOTyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
	b=STRT+LOAPKxdLOkhhAnLlVefLbdeN4bhUuu7OiwyNgeGNKQEdxKNruBQxhjmsm1bPSej
	 hKVOdnZEAZgW1mZWfQsZpydCEl1o40iewAleli6Z/17L/boXj1o11OZQo0s97jsTreZxj
	 hCv0usN0VDSHBIsABsTEp5RBjbmRY2UE952jT3Kd0Bp8DWSa23eenI0jIAB/Crf+0fAKC
	 r8GTfLuC+Nlea4qUcZcKspiwxhMSbloPqf+kvZwuTjwoIHPJRRQgZZF1JEVOk92oaXuLN
	 zO39rwF5nzyFi6R4HXzc1KO2lNQt7bkd8AuoZ5dG8D1uNCv50IakeyfLyMZRAN8Rbyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVwrN5A8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0Fc1eb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD4D606A323
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD4D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVwrN5A8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0Fc1eb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG12A1776536
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=; b=cVwrN5A8KBdWfyY5
	9s+ZWytDdj66rs9ZAPNuUDACo6UekhPewmgZ23TDWcCCnJw5D5Qpg6t9y+zxNzUe
	JNIcBH9tovklQ6r7plrbcz0pmCq0NwtvksLS6IP5wNEBRomkbMVmRph/2LPT2uTj
	4Z05MX+ELlaLvSHYzq0O94XyR/qr8aJgZizXadADFX6XcntZdum/yaMiMGoLJ6Jp
	d3/KsG4dmT+VHf8d03DpMEKmGXQZylWHo8YberkP6A35vySMhfDzIErYCw17/Qlb
	VbwOi7OsgS1X6iaUwN7aNA78RS00HUpEZM2Ozfr6URSqVnrhDQSg7+640SSowyZS
	STsDXw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v94n0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:05 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a9cf1534eso3524363eec.1
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216085; x=1798820885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
        b=Xm0Fc1ebTCURD1+oLdor6j3o72dJmy1nQrXa/taDVEFrNc6yWY1Ps8c27OUJUygqpl
         qGPduuNKOyTW4z2TlkxfCrgzz9GZ6WOh3b2CN6E62mfiNfjNnjj7hrMXul9Ot1u2iWax
         7apaSWbCbm1y7stjltU3v21sZWyCSvHsPrPg9NZX3lys0y1938TWM2as+xqDjXA9VpAx
         6p1WLAiatxfqAoYexw+lPl3SLYNH8PcBpsALbUfQTk7ppkTWOigOINndncvrlGFj+GMj
         F174U8geKUP6baCombJEjChBYVIn4mU+XlbkF0K91UJPE1yw4mgs4Ss5wqSOtUb6cuOd
         TJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216085; x=1798820885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
        b=kCwcCBB6sia0jsLbKeHbSdv/3STMpM1ri8IHN9cU6sqb3OmjPJpcVQ6rAFdk/L0VT1
         z8tKT4tEMRqxD2oGNUZXJStVGlIdbbUrgqNHo+HUTEcs6RfJypiz/xhaqmnPgWxal/Ug
         G9pqcTr3lz0t1hTLKSCuoU3s8KAfajO013ipvusk96UPUtjomnjPZZ5EvNHjbyDfUxwT
         K9bG10lODJqhdekEEb5gNyaMXNyW4Cmein2+oV1uD2L9a4ycuWcgIN8/6EAH1YcYXJnP
         e0xj1rOjtlOk2cRSOYfBfcgiDx4ERwEq7I0js9YwvyB9YaXrJG/XV19tyc+gWxygiUaw
         +D6A==
X-Forwarded-Encrypted: i=1; AL+hErEhR6bxI+lbOZtf54xc7i1EwGNeVphmYjUQt1FdzjldXfRdWzrtlNzDgv/U4c+AZ68rDxYLvXviaP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI5DhpGTEM0k8112txYFAq0JjmTFkkDOuOFIm6WVER0ugjnpZL
	2goMYXr6+Bv4QeIkFtow+qVkOB7aJ2zQ5jORrWvxiAvbOMDZgtmyx8EhXd3qclZEjwzJB0BsQAv
	4fzrEg1Pf9CsSbAyw9uyKvw9gNCcJAkKjQUhHoRaRPRA9pedsPBKgaPR+TVqHg8A=
X-Gm-Gg: AZFdTZdc6dC8bdsD8EOp3qY3Wrze8+VY7XG81B6AJHS+ZuVetE1un1NtTqcYc5nJ1fE
	PrKIKzqmGK0LBkKEOXYT8L5hAwFcVxvyICHXIu0btfJAIk5Ds9mjvdwvKx763A/MgHU6MPFMnmO
	/YZPSn6HywcCgyWUZerI7AWSGOf7kBvT3/hB673XXtFBbIDjUXBChA+Y8iYpCVLfMdoLOszblHb
	LqsvMES7ML1FqoSyZXwsvvHRfyQIdkmc/+dnjLiqoGOoakf43imbpPawdOgZNIYkj7nregCqlRH
	6KP8xSMsCN0tU80x68xwdlLZ+PgXea50IBZ4qjeKT3ut3tWkKygcI15Z86JSw9TrPm2MXOr31Gw
	fr0FpetxoPe5Ifz7qa/+C2a4gSe3TlRYBODpA9qIbOZskk0NZ+3W8wLjpbj/OoREdrIYBjmhlbN
	dw5ERMi8vGlegpw2k=
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr11150646c88.0.1798216084485;
        Fri, 25 Dec 2026 08:28:04 -0800 (PST)
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr11150618c88.0.1798216083981;
        Fri, 25 Dec 2026 08:28:03 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:03 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:37 +0530
Subject: [PATCH v2 01/11] dt-bindings: soc: qcom: Add CESTA Resource
 Manager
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-1-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX+CP1cEEJF1Dr
 OyIZVS8YpZiSDM6R1JwVrC4DcHcrz/y+wgtFgB+OGD0dgBBJSO8XkvLxLGvghzNtG2V+xOuhYef
 OBdSuybERR1Cx30ukjO71WE7cHztj2E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX8HbBwUoIkSx2
 JAH1CSYuaLbcfsluWccc11uLAO0DCOKvWvwalYpUq1twmB08JJsnnrkvrzzKSuHsgFPk0Y1coqY
 QUbab5dhe+v9RuOr6sYzOFvneUgDz/cYrw697IN0D6kYSEdl3AJK/LxiVWOSM6i9iUj6LYOROmv
 ILUW55ZsBV+SlaQ78b36lC3FOOTeEBNAfR0hx5to5J5wuZFEsQYMgnT085EiNjUo2iA2BVsKwkH
 ldjpL+rcoXw33otMCSmetExKggY3YKGt80Ktm5FwnT/+RqvqwslQMrVVTrmb3ldhF2xejU42IXT
 CN2jBom0MMuJW3np8UWPbvRPrY/Jmr3tIGZmW2l4dr8xcVbYPpfGTlONWp52tJWniiRHwouy119
 nwIoB+g5TSWuy9fmyt1/YOQ5uVtK/F41RElPlcR8ws/cFQMD5FOJL4H/Tq9UxrvihltQsJTDoct
 u+YfbCKlGzPkyuAXrkQ==
X-Proofpoint-GUID: 2LyXeNuuMZB15Zu2T4t9xRh4B7-pnb88
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2e9995 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=OQe1dZl0u8M_dvOpcAwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 2LyXeNuuMZB15Zu2T4t9xRh4B7-pnb88
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

From: Maulik Shah <maulik.shah@oss.qualcomm.com>

Add support for the Qualcomm CESTA (Client State Aggregation) Resource
Manager, which accepts clock performance-level and interconnect bandwidth
requests for the display subsystem. Separate active, sleep and wake votes
allow hardware to apply resource settings as the subsystem changes power
state.

Describe the voter, CRMC lookup table and configuration register regions
in address order, along with six software voter completion interrupts.
Name the interrupts by hardware voter ID so the driver can look up
interrupts for its selected voters. Require a target-specific compatible
followed by qcom,crm.

Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,crm.yaml     | 97 ++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..cb4724a6f0c301031998d5859ca38d4149c239a0
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,crm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm CESTA Resource Manager
+
+maintainers:
+  - Maulik Shah <maulik.shah@oss.qualcomm.com>
+
+description: |
+  The display CESTA (Client State Aggregation) Resource Manager (CRM) accepts
+  clock performance-level and interconnect bandwidth requests for the display
+  subsystem. CESTA aggregates these requests and adjusts the
+  clocks, interconnect bandwidth and associated voltage requirements.
+
+  Software submits requests through memory-mapped Direct Resource Voters
+  (DRVs). Each voter stores separate requests for the active, sleep and wake
+  states, allowing hardware to apply the appropriate resource settings as
+  the subsystem changes power state. Each voter has a completion interrupt.
+
+  The CRM Clock (CRMC) register region contains lookup tables populated by
+  firmware. Each entry describes the root clock generator configuration,
+  PLL settings and voltage votes for a performance level in a Virtual Clock
+  Domain (VCD).
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qcom,sm8750-disp-crm
+      - const: qcom,crm
+
+  reg:
+    items:
+      - description: Resource vote and interrupt registers
+      - description: CRMC clock frequency and voltage lookup tables
+      - description: Hardware version, configuration and enable registers
+
+  reg-names:
+    items:
+      - const: drv
+      - const: crmc
+      - const: cfg
+
+  interrupts:
+    items:
+      - description: Completion interrupt for software voter 0
+      - description: Completion interrupt for software voter 1
+      - description: Completion interrupt for software voter 2
+      - description: Completion interrupt for software voter 3
+      - description: Completion interrupt for software voter 4
+      - description: Completion interrupt for software voter 5
+
+  interrupt-names:
+    items:
+      - const: drv-0
+      - const: drv-1
+      - const: drv-2
+      - const: drv-3
+      - const: drv-4
+      - const: drv-5
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    resource-manager@af21000 {
+        compatible = "qcom,sm8750-disp-crm", "qcom,crm";
+        reg = <0x0af21000 0x6000>,
+              <0x0af27800 0x2000>,
+              <0x0af29f00 0x100>;
+        reg-names = "drv", "crmc", "cfg";
+        interrupts = <GIC_SPI 703 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 708 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 714 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 68 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 96 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 249 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "drv-0", "drv-1", "drv-2", "drv-3", "drv-4", "drv-5";
+        power-domains = <&rpmhpd RPMHPD_MMCX>;
+    };
+...

-- 
2.56.1

