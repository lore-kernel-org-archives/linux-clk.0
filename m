Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522771;
	b=VIQcMTYE1059nyEDB0UZh7CjkNOT5gkvNm6p5ZRfVp/H2n1Fijv32Of9bpnsfcC7mFQp
	 6hxNRJjDtaQxAd8/Cdee7qxw0eqq69/bpAjlDqROgi1DFGil8ACjVr4DEdyzKIACOCyxd
	 pWONS6k8KPV5J2XGKGP1YQv/FHKBxsRl81DvS4Q28whBFum3U4V6mSx5e0k3aSeI69YK5
	 IAkfm8vRFHiuBPYbofAjNFFC6hmnzKLfkrEytmB5nRSb01SdbZV44G/k+UIIuD+yu2ZVY
	 4MDuF8gvIoNvw7/GT/YcHIQZYdUem2roKnIIeTgnCbaT6y4Td/uinTNOnc95n9gYE5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x6THwALnngV4LwNESo3q6oPJV8aEBTPkzlpGzOcLODE=;
	b=uNZfk8F2KqJ/cgWB/bqpxTfuqLc/y3kyTUz524hAGYkADV7HnoJcVsAUAO9E8SlQ7ZzC
	 VPXURZyL8wdc1FvD3h5gwpSdhsVY3kQEh7hKxmdDTCvTTAcvqVNzP8yNLCbr5Y59aBRSd
	 Eb9TvZVSwOW8eNyP4Sewblgn7CUmtxun9KkSV/UJvWOkubVl/ZUjmAY2ias0j+Suotu93
	 EUlt9ckPbJSSQpjG04c12rHNty5ZAC4V27ue5kQiidtV0KDakRLp3e4DjcOKeZV77MQ+R
	 VCxKid6DzE/RZdNYleDlp2W/vAAf2jnjiyAuEPzn208wRtgK2zQlqp5JbelphcpL8rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="REQDS0v/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHhrRoc4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2517C606A684
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2517C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=REQDS0v/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHhrRoc4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFch0E4027935
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x6THwALnngV4LwNESo3q6oPJV8aEBTPkzlpGzOcLODE=; b=REQDS0v/RSG8GKnw
	Xpu1Y7Ua8/ML4hMEv4U2dUOD14gCO73og84OR5xvpcEvXVW7/sU0Dyc+ozMG5naZ
	CwHVBlp/F8uMlHgI79iVElBk8nDcGEtym9mFPBBl+1L6AHeH+vNs0JRxEH/6DnkI
	5K3tlxSV6FwS5Nrg24w7pfC58//NxIGGrCa0M0I07D9uu+YA9wrbbmqQIKGRcaIQ
	R9nC5eImRympbe/Yn4xCuZwez6WQF/MnuCCkdAjA6/l1SXfeCU89Zg6YQzVtEueY
	RHjKJ2YrctyJcQLRG5uCiMaxflMUYBwlVMRMU1YwyTbzieoDdCf/h4oFMpA4Rxnw
	KStzAw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjvpp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:49 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a181365765so519746241.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 07:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522769; x=1798127569; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6THwALnngV4LwNESo3q6oPJV8aEBTPkzlpGzOcLODE=;
        b=JHhrRoc4jnrA0YP8EYVQpxkOGO7TP8wNcj4Ygam7bV3n+6XQb8trC7oODRSD0Ekpwb
         00pf8/i0wITTf1yoQhxVhjCmhKdHn0qG+DoElpyJAOTfV2Rrnm4qG/waf2J9XZjQNZgB
         DHithHV2HpXlO5GArJhMze4s4yL62v+t+JbDItaNMS4wY19ZYPLKI2lTPJLFU8tI6z9X
         CkGLW6Ahbd5gPCtu/wDeHHxmGfz6Q0qcAfpCDzD/GZjvW1US4GRfsTG4d/SRoBMriIlm
         CBHwUgUZRHNNgI4mBlw/K+zM+5XKCImCAP7aqX6aWeYIOhFJSBfbdElmnxLzRWaeqCwE
         t1Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522769; x=1798127569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6THwALnngV4LwNESo3q6oPJV8aEBTPkzlpGzOcLODE=;
        b=D6zbVAQrtWNPvhicxTSCrahNkf3IHpuq7j+B05XAMmbpmBnXxROOk9iZV8NRmEHi+0
         H/Odm1CYt4ZhcR8fAdFsMNAvnIL+Fc7vc1AH8Pndw6eAfKLkTqdudanK8qyl9F13aR9f
         IsbC7J+WJ6gi59xUx4D9pyiAWdQhGvz6wClia5ee3VMrw7WRSqX2QZP5KiLfvo58Wg1Q
         1r8HHxLT9DMFueXyeEqIEvfhYdtniiJkbY0rMnv5A25s3oorx9g+cTAXc/0KSfoh5l8+
         BqeIJ5Lrx7PWoh9hepyyLiKCZa6RD/cdszWvIohOnIhpfofn7oMp+TnU6aqPG6I4ZBsO
         fCVg==
X-Forwarded-Encrypted: i=1; AL+hErGLchR1sAoz64esl5kiKGi8P4lBt9OKrXmL9iRQfAfovm604/DJzTFS3HTRxdUFPyLrmLnoOL5EtdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG1IvONQNNr+yzQDemwyMnYI//okov/c3nFME25wOibmJfe3Hl
	3uPm/hYCg1Vv0VlaZEKzz+3C/KlGW/xF4LpDQe7teNzeiwkQKXKyzPBdFOuXjRmgs4Kn38/iFs5
	WcYmFUc/YSN+8mVEKeCYUvScOQOv+KMmmrCdUKVi2f6E+cP51NSqi5xXV0Jc6ZRM=
X-Gm-Gg: AZFdTZdqQ2U/Rm4szm48OyhE1q9pWKgUo50RORYMTiNwa+f2yGoMBzHxemFT7XDvPWb
	ZzCaT/QPnvu+tIbGyUD8q39VhX7ZJ77BLJUDBHwsbAFz24t29e02x9MYdFger5tArMgkjbyc23+
	DrOO4KoevY5tf+SR1nXA0Te8HU8s4cTIFFWwHh60dEoDg4sl5GotrNSBrq0Zz1HN/xED7txEC4Q
	NkEiR5tnDU1P0u/UGnf/kl7WrNiMQSLsFEggCyjD8F+W1faNOtCfieZOrDQJHuTjrdbzjXxzMHd
	389pDCGlTjSo0d8N1rgg6Pm10u0vt1ZOEItR+z+OxVw6/73r6OD6CAsyJBbbxjzezN6BexnIaIo
	7DGrdmuwan39MCnG5u0pPgPAdSEsnnOhBhLuEDuAwtmFhXF0cgvs0G9+qlVQUf+HEuAaTQ1dVmk
	swPzPOCb97Az7P0cWPOSMd5ookODN5s+zIZbKLLJoAkLt7FW5dD8bYcBJXfAGBXQ4WpdAqsL38E
	w==
X-Received: by 2002:a05:6122:6602:b0:5f0:3a4c:dc2b with SMTP id 71dfb90a1353d-5f1bfb4b8f2mr1005627e0c.9.1797522769302;
        Thu, 17 Dec 2026 07:52:49 -0800 (PST)
X-Received: by 2002:a05:6122:6602:b0:5f0:3a4c:dc2b with SMTP id 71dfb90a1353d-5f1bfb4b8f2mr1005591e0c.9.1797522768787;
        Thu, 17 Dec 2026 07:52:48 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:47 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:41 +0100
Subject: [PATCH v2 1/5] dt-bindings: clock: qcom,nord-gcc: describe the CX
 power domain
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
Message-Id: <20261217-seca-gcc-segcc-v2-1-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
In-Reply-To: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1344;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=YEL6RNIKOAkeacUV/4c/TcY3Y5OG3McwU6DFXJyuTWc=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLjJjfz9JRCSIgmNELHTeHsD7QIiSZwfEsR
 lk9aJNHA5iJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w2BCEAC8v+KPuvV6YzMBFGMcHYT/1GOEAoVBfId+DrWI9bmFGgysiG+3OV7nhXT5Vg0MHzTm6nq
 JWii1kGtTgqzPr0oKfm0R8tqS8aRPKz9OUdIn9gPibZ4RVlnvC0oJtpUuY2g0esrE76PdA5/7kx
 f6VJVl/7cs40VMO/lsG9tcMgor8jP813e2oojQGedPgrbHMKQ0mh6UWB4kbYpkUTDik9DOexnU3
 2aYG1iVqNLoF3xG5tNetugjhcX9Tqf7Fkq6/ZtHCSYRRnCTmXZByv5AwwefBJohNjNzfUJvRKdz
 vmdaxpeINI8wN1ZOP42ZmTl6Y6F3UMq2tx6YcorS+/c8lwMDf3IR5HKipXS+oKezK9dtd3x1zO5
 gPr33TWQ39GqWDC6X//GukpjiJ7c29YaIO4+nsVX9BsfFxWuAZCHTGz1SeRedOGu+wKlE0oXKNi
 rfqSuWjakuJAx5/tNyqoOByqMnMwNCh6FOb+pG+wG/FtUQZxHEXW2gb63TDATIL1PNxofEz62eN
 MLrIkHXlGZL1JkvhvkIkCa7oJbU0lup5AyA1XN9Fx3jIEdj35KrfRwH9vDE5mR/yVqkb2IMIm54
 kHGA5lEjy4wbTRDqKd9tcH9p/+dTY5wYatrz0/byT8cxTlqbsUb5W8kvf0Dq1UJzV0jM39iLr6K
 koef+uSYI3p1fNw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: BPyRW1It6uM21_V7pQGp49JEu5RIcsGA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX8yZ8M8wRMlJU
 pmYDxXMzy1U8C38FXgDcA9h3kv3ZLMMHxNttg76G4G99/1JC4Wc1SLisenHduIhWG7THV8rb1Tg
 k4iRkwZHaIGjm1MHfs2/dBT5tRRtKo2z+HPo8jv9e2DmV1IXSylp65Fzq9xWuBM2ExNW2YUwGj3
 7EM87m1h6acPl4P/yd5o4LyunlZ4ajIUX4CXJRQjf9SCXqlBIP8DqXO8abwCi2tzZRxjEvfJx+S
 gIpV2dTARHIZ7GiOz2G12PY4LS9E9OS3whFRdS8pRuEgdxhpr5REyqg/0pZznOTOV5D0oLjjaBg
 JKB1OnRfBdtePZI6H2ENot9vEwxsG31lRUt/n0erPClblA1dzTMv0TVuo3xKBjxhTSjIFcUlkyX
 OXvIYupqTGXlrRZsLR0huI0BMYnhrBPwov9ob3a1Ich34axFTvufheaMaBFFhEHFQp2aAn/A3KI
 MNNn+b/STSB44BoM9rw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX2vA2dmyZkWpc
 ja5Gpe43KRWWO45eCHSrpUy6dFOahTEm9yEhNWWvLB8zC5rohwRpoawdQ5spZ9HClKAilaGr2EK
 hMtitZbHxeN2GOKd0aaX+nHbZyvaE3I=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b240552 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=-oRZ2CnkOpIKdc-HThMA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: BPyRW1It6uM21_V7pQGp49JEu5RIcsGA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170063

The PCIe and NoC GDSCs of the main GCC on Nord and Seca are powered by
CX, but the binding doesn't let the GCC node reference it, so the GDSCs
can't propagate performance votes to it.

Allow the CX power domain to be described. Make it required on Seca but
not on Nord as this would break the ABI.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
index e35136722a931..148bfd6c75a75 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
@@ -28,6 +28,10 @@ properties:
       - description: PCIE C Pipe clock source
       - description: PCIE D Pipe clock source
 
+  power-domains:
+    items:
+      - description: CX power domain
+
 required:
   - compatible
   - clocks
@@ -35,6 +39,14 @@ required:
 
 allOf:
   - $ref: qcom,gcc.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,seca-gcc
+    then:
+      required:
+        - power-domains
 
 unevaluatedProperties: false
 

-- 
2.47.3

