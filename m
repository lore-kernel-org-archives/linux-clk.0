Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216110;
	b=K/nl2rRskveZICY4r/37qN/itydSdwr7SeIyx/l8BhlfvVdn0Dy7QhY8+4j22+/YyHV4
	 KUoDldZ7toT4R3h5OOacXITZVWOHPz5jSRnaCqWlBb25XXtIuO+vytikF/yFTw6/m16AM
	 fEyfEtr776Py7nFQigEDexzEpuc8x7Tv1DQvicUPb8iRhYzBzWRYCywMLSPl685wZ+yHl
	 /gep9fVO2qQ9H3cpcq9oVTj/JVcQT8bWxoab9NdW18hvfAWGJ7GxAF4knxNQlMSL8E9JT
	 /G+vT9rt/7bqUXNTmMXoIzUXoB+v8XhyEgvhdEBKDaSEzteUcQ22CcTZ18RBxdCOOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216110;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BHTZZBqHy6rKLJrAOSLyv48wCntjDYxJniInyEGt8BE=;
	b=ANAY2jUnBx4qj9BbgWFMX42mAJIqk/Wzh/6jgoSwC7LUpXrr0GgMVMTNIQ5AfbaTGB/o
	 GEs1MdYUVEyp17HgxDHWTLliVpfbXrTUnmwDiFPhcBjkWbidWOU9wIvCQzOzyD3PAnFrS
	 GzTYk2C9+CNFEn+D1YdreRHZ5I/JWCGK9GjL9wKC32aH3xpmWArgY+ayw+dYLRPKTMIDx
	 /p+JmwO8qs/r0X1epIQVQBlst6JEz3VAi23kINyymSP8iBIWw2Br0LJ7XFGPr5x0kaqd0
	 JfrA6rmG8vimVb7px6B+clNe8yXzwdIyrqadXr+HgK07Lbdrdj+GJbmDKlCOAMZ46gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5C92dCq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UFN2/9zr";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC37606A327
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC37606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5C92dCq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFN2/9zr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1HMl528052
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BHTZZBqHy6rKLJrAOSLyv48wCntjDYxJniInyEGt8BE=; b=H5C92dCqAUbap0Yy
	DDcIssR0hQ9Y1tvUVJXIhwDxltRQEXfto31dsmU7bKNwhlELTY5SO5WBBxsTGRWl
	kJv7z5hgfF1NwoOr8iWNbS6n5G6DREPlbveC995/a0ZcVk2rAq7g9XeJ/mVjcf9y
	dfyFdnCw5HEcehv5T7kAN76yVw564/JQ5ZSyEpOHIbkxTwbr4ayhWNIrw8sZnyX/
	rY3q08FNSOCRiQdgRSTW9cuAyRJ1sSSogehOxldp26TpfnCwEX2qhu42GL5Rrdta
	FpxtmJu16PLSx4rnyIPleecZWCE1DmlyKIbwW5ZWFP5ak0j8qMiiJ060ZClkRAvR
	z/tTYQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wbj33-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:28 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1d46385cbf3so727398c88.1
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 08:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216108; x=1798820908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHTZZBqHy6rKLJrAOSLyv48wCntjDYxJniInyEGt8BE=;
        b=UFN2/9zr391E7DQz4uKFd1FaiZT9RDJNtN2nOkaX+LZdiZ5BrXPZXmmtMJTj2eN2B7
         nGYi6TLy3xlFZ5E7aIgaVwDnXmZc4ExOzckoTYviRDZtr4IrxWzKJ8SSckNg5nA2zVWW
         VQToPtmMv80mEnjSWNAUHBlh9VKculZIK2SxrQ+vLLH0xllOHrm94Ch8hO+h/26ig45H
         0K/MOgKjnfSF6Htnn/kAo7AVZyg5aB/dmUh5YF0SaHHK+RwQp3b44JarVArptYrXIzww
         baNUY88i1o4D2eZ0jJgkBRjGYgHpNpv2D4v2imMCjYFm/m3HdXVmr6tZtz8xlgZoIXFZ
         8HPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216108; x=1798820908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHTZZBqHy6rKLJrAOSLyv48wCntjDYxJniInyEGt8BE=;
        b=YrMWagHir9UeTo3MfNG2LMmMlJ+ULSKMWl3VhHOkOzHcbwPxuIQ8Zt9KdVikVkps3T
         mkCX3H8STnOgB1jo/zGu7tXFzCuBm4ZdgWaW4xySHOnAKnOBcAfa5Y4BuSOd+iul8jbu
         tl6w+AsIvwExt+DkpifJYv6cZ/rEyf13IHtDBkTfcH9od3LcF5H+EmXdwjHLMybYgxxa
         aP6bctWL7cSJeFyJoNDB6W4m+FHQv2AhOuWalRwrmRSiRGVfhmZooy1r42UjqddFzKjF
         Dfvis8A7RB5uUyIgfV/K7BybsiHavSIyX35d7hKZS9qtFKGsHNgRsK0cEIZtWsphwDzB
         FadQ==
X-Forwarded-Encrypted: i=1; AL+hErFNh3Byvsh4S5aZ20OS1WbMCF+TA52fY9yAUA1k9sH00A6GfMiuNe5fcCvnTze3AaMPW678SR7xeTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQk4FMZUHRQ9lhoaILmQ74DWTyAoVpxF03aQdd5SD6Jo6booj+
	vazmMBuDKAN2l7JBRfcVT5a0bkpKcJVx93olOkXFtEH+541/sE052s7USR7tRGUuRlm9Z/hOzF4
	Z1l6Hgyjkn4f5De9TCGsXszby2eKc8itlDbyAUWXkTkW1/JMYo3fi1Wg9/SO+tsM=
X-Gm-Gg: AZFdTZeZxeAexmxIngYbCBK+K5Vn7NzO+yha039xQKLhBSCaEFoxv2+LT1+9e8BrVI3
	pJZiwZDC3mgMlaX6o6omT5IVs5uDJ9BuqdVCaa4BnpvgvdPa0XmqazXKyPtSU8n+MXiH4KTwXGI
	gY0iSXMB5KBxkMOzhjYrh/onfso0UQ88r8F/Vm+dzasigT/FpHjXUA+JiWQBKFbDUTcWAUHAKev
	sJqlex/i3wEk/wvIz3NDPTRh72e0beZi92Tg2opbCXowtkADjTo51uNx22AlO+dpR2yA62qkSqw
	mmjDhBDgjQ5BQAtFRvv5eGwj8fH+U9EfQ0g9izzRFFrYZBe1qPOcGD35RowhGSu+BArm10suNYI
	yV75GsB5xwESqjzCANJCT791vHQ9SkccNcHhhYwjPmYSb9mdV0gHWP1yUWLhxf1syvP8FnTPT+q
	zdy4qciIDIn1Y0das=
X-Received: by 2002:a05:701a:814c:20b0:1c5:17fa:3e71 with SMTP id a92af1059eb24-1c9b373467fmr11112718c88.1.1798216107471;
        Fri, 25 Dec 2026 08:28:27 -0800 (PST)
X-Received: by 2002:a05:701a:814c:20b0:1c5:17fa:3e71 with SMTP id a92af1059eb24-1c9b373467fmr11112703c88.1.1798216106939;
        Fri, 25 Dec 2026 08:28:26 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:26 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:40 +0530
Subject: [PATCH v2 04/11] clk: qcom: common: Add helpers to control clocks
 using CRM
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-4-236c24399aea@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: hY_1TCUH04ArzlDIyzNhYXULpVDejiwz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX1ubmXpxRKLK5
 CR8YkGWm2/IMvInl3tnGg0KFyiLEUPEwB5TeI/wleX5bHVhBbMirTK4DLFWae4qEea0IohxH2Er
 qaDKUo0z13kp3/Czxxn15vJHBjlRk8U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX0an1i0+mRHTV
 MBJzeopnjN65+4hjrCbLzfH3J5LjxVsGag/5hOYHxK1bpFisOk2y7+aUHUXnKQdmePFEf1qVAgl
 Zcfkz+TXeBziF2DlY82LlLfEgtzRiJMolmoyS6QRuSnjR3n1/lUKkq1Y97r3v9vjg8eej1azoot
 EGtTD6mX5kfnDAUtPNI3J/R3rNVvuuBKsTpEGEyvvb46xuohx0E57UAEQNQnSyEw/NOXGaQjyaW
 Gc+gwj9H/PMsT831+JJuPzZaa4hMLaZWF0UbYE6gHPyuyb2uCec/jwg/ll5ToqQYtOGxi3jB9zt
 kuIc5oszfiVv2b5FN6xEsw70F0MU8bf65bEgL8dqKH1+kkb9dy77xs6Pirff/O5y+wVmYo/4NUX
 abaxapu6LYk3bHhZNHn8pbeALWyvfn2bn+hwUq6sFkTNu4SCAUBMb/h9VrWuIKI/RdOSSaZc8j6
 FA6EnfgkmxOdYDsPf5Q==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e99ac cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XAWGUUl4bhrTOGz7H64A:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: hY_1TCUH04ArzlDIyzNhYXULpVDejiwz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

CESTA Resource Manager (CRM) scales clock frequencies based on
performance operating levels. Introduce qcom_find_crm_freq_index()
to convert a requested clock rate into a CRM LUT performance level.

Additionally add clk_crm struct which can be used to store crm device
struct, the max performance levels supported and the index client driver
should use to communicate with CESTA.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/common.c | 39 +++++++++++++++++++++++++++++++++++++++
 drivers/clk/qcom/common.h | 20 +++++++++++++++++++-
 2 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/common.c b/drivers/clk/qcom/common.c
index c1a76db94ff57675e577f230f6fb22626fc37286..5eb28393bf38fc846038e3105e6b60de7c75626e 100644
--- a/drivers/clk/qcom/common.c
+++ b/drivers/clk/qcom/common.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Copyright (c) 2013-2014, The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #include <linux/export.h>
@@ -84,6 +85,44 @@ const struct freq_tbl *qcom_find_freq_floor(const struct freq_tbl *f,
 }
 EXPORT_SYMBOL_GPL(qcom_find_freq_floor);
 
+/**
+ * qcom_find_crm_freq_index - Map a clock rate to a CRM LUT performance level
+ * @f: pointer to the frequency table
+ * @rate: requested clock rate in Hz
+ *
+ * Convert a requested clock rate into a CRM LUT performance level index.
+ * CRM treats performance level 0 as CLK_OFF, so valid performance levels
+ * start from 1.
+ *
+ * Return: a non-negative performance level index on success, or -EINVAL
+ * if @f is NULL or the frequency table is empty.
+ */
+
+int qcom_find_crm_freq_index(const struct freq_tbl *f, unsigned long rate)
+{
+	int index;
+
+	if (!f || !f->freq)
+		return -EINVAL;
+
+	/* Return 0 for CRM to disable the clocks */
+	if (!rate)
+		return 0;
+
+	/*
+	 * Calculate the perf level for supported frequencies starting
+	 * from 1, since PERF_OL 0 is treated as CLK_OFF by CRM.
+	 */
+	for (index = 1; f->freq; f++, index++) {
+		if (rate <= f->freq)
+			return index;
+	}
+
+	/* Default to highest corner */
+	return index - 1;
+}
+EXPORT_SYMBOL_GPL(qcom_find_crm_freq_index);
+
 int qcom_find_src_index(struct clk_hw *hw, const struct parent_map *map, u8 src)
 {
 	int i, num_parents = clk_hw_get_num_parents(hw);
diff --git a/drivers/clk/qcom/common.h b/drivers/clk/qcom/common.h
index 438fe5be56e1cca3d20db171885d75ad78df1c73..046644f584356845fe34f80513476518141da709 100644
--- a/drivers/clk/qcom/common.h
+++ b/drivers/clk/qcom/common.h
@@ -1,5 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0 */
-/* Copyright (c) 2014, The Linux Foundation. All rights reserved. */
+/*
+ * Copyright (c) 2014, The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
 
 #ifndef __QCOM_CLK_COMMON_H__
 #define __QCOM_CLK_COMMON_H__
@@ -67,6 +70,21 @@ struct parent_map {
 	u8 cfg;
 };
 
+/**
+ * struct clk_crm - Clock CRM used to communicate with CRM
+ *
+ * @crm_dev: Pointer to CRM device structure used to communicate with CESTA
+ * @regs: CRMC (CRM clock) base register addresses and offsets
+ * @max_perf_ol: Maximum number of performance operating levels supported
+ * @client_idx: SW Client Index
+ */
+struct clk_crm {
+	struct device *crm_dev;
+	u8 max_perf_ol;
+	u8 client_idx;
+};
+
+extern int qcom_find_crm_freq_index(const struct freq_tbl *f, unsigned long rate);
 extern const struct freq_tbl *qcom_find_freq(const struct freq_tbl *f,
 					     unsigned long rate);
 extern const struct freq_tbl *qcom_find_freq_floor(const struct freq_tbl *f,

-- 
2.56.1

