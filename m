Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216119;
	b=cbYhGsPnysj825IuPPPtyoa1LO89/dH5DIFNUjtSyA6NrAidKjF8ozs9/tg4cBMOAfAH
	 o7oLj2vsRqfDlSAhoqYVVdEc8wdsGXwFdh/aaC11q1ZtihMK626sgIeR4zv0ZZ3APH65C
	 8mU8XIq1TsAYOonfpwwxuSL+lE0Rc+gaw0j5LI6yERFZw6lYv+k+Bh3xAW/eMAWvqThff
	 a/f6u8wMmRY+rbkRCJ4aV4EKxqUmKkWKRsApuQM7lkHKUGuZCR7wh0YgRCp/9CvWDiQrF
	 0Pm3d/0iuDzMJg8ctzMyjQeB4jf4OFMQU3+rrT9l5TJLL5USBdbK8J9oj5ZxCa6BDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
	b=U2lqbPCP4O75kPWc6W6xooXB+HskyYBYHmGL36IOKmgTEsf1UR1pQA9ivikfdaxTe2FG
	 gjpI1B4yFXdKiEDozXzUKMDpKjp7ZyIOLi53OyBLkLXc9LyQKukFFbN79Inbi3Pzbfdjq
	 4gdK22ufWgk1c6EpKXael2U+QsQutSRX1J0GSodZvjwbIo+O1Z4/bgq7c4NxaoxeZY6bn
	 hGi8hngr6PKEkGjU/wZtaqylx/iWt8+6Ic7GcPD73Fq4x6TDutxNXK1LjM4CkJARoyfYW
	 5l+UDwW+4hRcTqDp0/1tphzcU/SJw36zo9/Li1S8kwks7vBzjGG2J6DetYRUnz6evPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntPBMVoG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V163Ea01;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E84606A333
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E84606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntPBMVoG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V163Ea01
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1MEV528233
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=; b=ntPBMVoGQ6/B7fg3
	UCS5OPDxxkdQuOp55BponGZVgTuDKhw6nK0nobsasPk3r1lvvC5m7TTI/3//zVzM
	/OSOdcH2GeitWbMv1npu715qyCkUQ7iT/H0A3TN7ouLjiHidGNR7hZ3iOgZgZjIq
	EmAeKqwC6GpoBGj1MtEj/LVFGFj1RSSTOGiONRoBpPclDKImwWGiItuL4f8Jrip1
	BU8IZN/CcgdvT/rYZgsUmbHMlOGj4uY54bS/qYsgVlI0cg6C27zqdrLPsjLfF+a6
	RbPTTNPzb+FJNVxDPWubxIRRVXT7fjt67EiY6tN7mvItMcD38janoWt8eaTuyuzu
	4EIPwg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wbj3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:35 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso1457688eec.0
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 08:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216115; x=1798820915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
        b=V163Ea01GryIBd6K62c9i3pG9SHvq4ZbqMuFY9wYNVmGRpGsBhZJQuT8tLGaNlyAg9
         RaJjwGbZ03dLfvQT0SQ7f5WAtkBAvO2qZCEU1FiWFGh/Kz8zScm0lhPcB0ZRzLg/vQdR
         zjb5M4HM0MhSt7q577DDqrv37UMA9YGOQmL8MZUgAXXVSlWchkk8hqJrh/kEyhrnN9C3
         BKOCl0IMqyyh8w5jmP4ACKzf6TpXqo2QfKZvhdcwc1vubElHSxQkkn7g3RACzDyvtiPn
         UXQueuIpXPVdQQXDajLW5KFK08qXGMIJ1nWLlP4W1/DXqSP2+zMFlbMt8f/pzQJrBxVl
         0/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216115; x=1798820915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
        b=Re4YrdjrjW4WZhDPJkDoFvSPa1RbvExZ5/RXYO27Lyodigrz7wsB6ipTpITAoGURwV
         lUMN28TB1C/8ee7xqqPdJ7wzLIWVQRN4No6tpvtHQVuLGp3QliKdAquc26ddf9da9z2l
         Jlxdyp9jX6f10wL+o3q69cel5cxVhVxlrEFXgx6EmXPzrGUB5F04Jy7kDKRbKitWgG8d
         kJhjmuPxVIqWPO3tRNYZH19EOsPVP4tEW8UkiPNfb1ywSUmASiG9v/clxjUFlZHcLcMN
         p/ywKknXxQLTVMm//FI748dbcHzzZ4CDdceL3mPCogJqvAhnP6NXZRtjGblIO4lnqNZo
         pTRw==
X-Forwarded-Encrypted: i=1; AL+hErHFzKcVMEFBTIbB4n8HxMf/dCcCL+XUDK+ccoNsGaAC3JQ48zuZ/8nrYo431A52so4Lf9461STG8eI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFttYIosHq9nTL7WY/EGb72oGfAlsw6KdgUebbo+pglpZHnvBro
	KjZoRoCf8GV7WIfnFzrSCBYTGBnEi3IEP3THRcU8IPaEmmRt7d5LL3w9ykOM/++rd10LrewLT5b
	FNA8b2AM8Jc2QG93l1uxgSAf5ify9IkLczqYVe5185U4gwSojYZVNbM8D8pbSEfmwfWO8gBE=
X-Gm-Gg: AZFdTZd+LxJA7UpIn4C5af1S8hlYXGZdxBvXxxwc73j59B9DTz4mH336EGXATMFcr/j
	yhhMDng3vQuaatg5I6IxhqWqI1ccXkDqiNGEwBldk2+EddV437WvfBuhO2cMGBCT7Aau2R9K2P7
	J3zj3xo4c4SwN+vWKrQ4htQjXxjNBV/VUrQW/xDmEeDoFVqrl24P4ULVbD/3RTI/1WhJIvb0hdu
	fXKGl3JzhOvLl7Gtd6UQhGPnL2r1PrUBZ0pvxCz7RcuBBZHhuXv0ijkG1Fr/w/gMvet2M4RDfKH
	vGUq2G1CSihAyjIJjIrg6yDGoBqUI9Vb35OyDHKfer8fWe7L74EvPo5Veko0qTYjVY/ay/LL753
	GPpy1p9oq+2q5TZwoXtGXYV/YLAH1pAt+IrpC2yTly1Jg+gpJR7wuvO7FzJzyujYSP+MrRqu2wm
	J3+rt+NjS+7ra1EUA=
X-Received: by 2002:a05:701b:4660:10b0:1c1:506b:6f60 with SMTP id a92af1059eb24-1c9b94deeccmr10247627c88.28.1798216114564;
        Fri, 25 Dec 2026 08:28:34 -0800 (PST)
X-Received: by 2002:a05:701b:4660:10b0:1c1:506b:6f60 with SMTP id a92af1059eb24-1c9b94deeccmr10247608c88.28.1798216113989;
        Fri, 25 Dec 2026 08:28:33 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:33 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:41 +0530
Subject: [PATCH v2 05/11] clk: qcom: clk-alpha-pll: Add support for CRM
 based PLL ops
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-5-236c24399aea@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 1cZQ9cSGT-ffp1tL6aUJ06o6ls8LrEsl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXyODyj7s2zxDr
 B0k8HOWHDwLe1YRyDJqE83pO32rlV48AzJNEBPRknLHgRg/2tGr5OeXzvFVzGu+L+qdRic3WHkj
 RDw+vbpuCyu7eR8hIp4njoVaq086zFM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXxnw1fRbUtAep
 49F8fsmZEayGsgH0ey21qz5GTfVJT+wQvhp2Zix4Zi6lMuW0/fIQ6ID7Liakmq9Q+Ul/W6M4ai9
 Vhc+j5vDi+rlrvk+fCNYpXkudjN5dYCD/wrkdwtrkJ+icYjQvnqe7qhJFwCPMQBkNGzDXyqieiL
 js3EsaAQMctgDUCGDtQZEZwCOK099CRMSDvu9xJ/UGijgn0rnCFt9SDQ9Hh9TvpOKMkCKbQk6Dl
 brsx+1Fu9ZqU9p8gT1REDNzK6Mky3sH5BRX6ZceJSN2Y4Do/J9okpb3cHqgXZ5nQs/eGqac5HTm
 CqmlKfWSQ5s8zg3mOUgRMHml2lqCzwU8dR2LHg2rA4gwcX9f2e1Spj/vwj9hp310vfPlvH7l3FR
 y5XRl1ru+qQjxno/ziGOp2aPocTyff47pDcqYfcgK7j0tE5+PFTkj+m/Ix6jMY9T59DK14PeC1v
 Etcd7ccPnGIR7UR925Q==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e99b3 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=iwuYTDIbXIfiucFFzfsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 1cZQ9cSGT-ffp1tL6aUJ06o6ls8LrEsl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

Add clock ops for PLLs that are controlled by the CESTA Resource
Manager(CRM). For these PLLs, CRM programs the hardware based on
aggregated votes, so the clock driver does not need to program the
PLL registers directly, but can still model the PLLs and expose
them as parents to RCGs in the common clock framework.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-alpha-pll.c | 7 +++++++
 drivers/clk/qcom/clk-alpha-pll.h | 3 +++
 2 files changed, 10 insertions(+)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 7e8c19218a955660ee88a549d1e05a3e4f65f8af..4843855ca66d7c34b6fa3e7cba8cfc5ee3597cfb 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2,6 +2,7 @@
 /*
  * Copyright (c) 2015, 2018, The Linux Foundation. All rights reserved.
  * Copyright (c) 2021, 2023-2024, Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #include <linux/kernel.h>
@@ -2610,6 +2611,12 @@ const struct clk_ops clk_alpha_pll_reset_lucid_evo_ops = {
 };
 EXPORT_SYMBOL_GPL(clk_alpha_pll_reset_lucid_evo_ops);
 
+const struct clk_ops clk_alpha_pll_crm_ops = {
+	.recalc_rate = alpha_pll_lucid_evo_recalc_rate,
+	.determine_rate = clk_alpha_pll_determine_rate,
+};
+EXPORT_SYMBOL_GPL(clk_alpha_pll_crm_ops);
+
 static int alpha_pll_pongo_elu_prepare(struct clk_hw *hw)
 {
 	struct clk_alpha_pll *pll = to_clk_alpha_pll(hw);
diff --git a/drivers/clk/qcom/clk-alpha-pll.h b/drivers/clk/qcom/clk-alpha-pll.h
index 3be0a708a3add9a31defbacd3427bb14b0f23ad9..8701e992a209e7eac3900c596b8bf1f3b7c25c3c 100644
--- a/drivers/clk/qcom/clk-alpha-pll.h
+++ b/drivers/clk/qcom/clk-alpha-pll.h
@@ -2,6 +2,7 @@
 /*
  * Copyright (c) 2015, 2018, 2021 The Linux Foundation. All rights reserved.
  * Copyright (c) 2023 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 
@@ -227,6 +228,8 @@ extern const struct clk_ops clk_alpha_pll_rivian_evo_ops;
 extern const struct clk_ops clk_alpha_pll_regera_ops;
 extern const struct clk_ops clk_alpha_pll_slew_ops;
 
+extern const struct clk_ops clk_alpha_pll_crm_ops;
+
 void clk_alpha_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,
 			     const struct alpha_pll_config *config);
 void clk_huayra_2290_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,

-- 
2.56.1

