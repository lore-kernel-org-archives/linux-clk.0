Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216125;
	b=SgBzp3detTW7lWss83FOXnmr0S6S1iMa9gt05Q0lGtB63nPD9kMUEQPi0Kr3e9hO7HrI
	 2hKDYXFTKuDc7qY/lUszWdYGMLxpLXTkT3X4ZCmRdOPpROi25GydpAumGMzmbqDt61bEa
	 FxJD3avMuuT+dVI3UIFxX/AGeFFgau3bcJAriBS9Wi2yfOeVvDvEFCxTOZzKFcMm3c92E
	 FdgWvnj5HOrBgcOmHOTAs3OVA6fJne3GzAuYEG+VFsOMilmdaqepCzyalgyce9TJFseBZ
	 +41v2vp4V3t88CmLQPwNCrtsx1Fvcd3RmFWXcPLtahmSo6VwSpQE0vAhN+3b5/xNx6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
	b=MP5wRVIKoOp7ThJwmU6WFtVL14Fmj0CfXpim7HIfPdRC17ToyHVRdBpmawkFpEBWm0yI
	 KF+V0b02bQk1oypZ/uqZ/12xkZ5+NIaIIVbiufpMIvbbfSgIMCUKXh8wmGxRcDpVTYVwa
	 wy0byv0CZKmoglYsA5JPjm+9my5nAHT70CRqhtanA83R32BscMHGQSj0+/UN6wisIcAxN
	 G19bCt6igfm80cm7upPewEM5kZtpVY552n/E2hxhve/h5hYyJQqU+W4b1RYEpZw25Rc5H
	 UJgzSOEN2AGNDVT+svV1uHHhpjliygu2d3qEXaenLmxKSocIe7DpLd23fF4y54cR3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XC5Nidjn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icmIo4n7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BB5606A31F
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XC5Nidjn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icmIo4n7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG205v978986
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=; b=XC5NidjnQM0JF2zn
	fjqDWabPGRN15xv6PkUEheZVC0yb2uwNP4lQzAu2ePyj8h9EisEdopaSZrC7mcLe
	mRY7YRHiycvFtpgpcgWVTLwdZw43V1OnT8HDxmDLaPl7+qr50tJu8p5cLqgLXXZz
	ZuZk7OYw0Ko/jec/VFp4xx4rru47m9lwlikVYwIsgeNcwFAWm9NiWtkEsE+Hov7d
	tNQ2P7KsISfYSY29f5+zTqT9y+1Po47djSXBMlYJ6tC/Z4VFZH6HR8hkfKc1enrP
	4j6a6Xby/WgTJ6mqzmHLorIsLtPPzZa43SnqJ6EoX6t3aQXq1MWIlwZPndAmsGnb
	bQbw+A==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86bagv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1c68ac7feddso9458801c88.0
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 08:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216122; x=1798820922; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
        b=icmIo4n7m9YHzySniAibqKRYUIQRf1tdmGcAgifPVs8lNOJyzrrFAEXE/YXGJ+nWMF
         +3RW5g2PhMKGS5JhnbxXULq1OxQlYgGifoV/g6NlUMzExnlkLxKTvxM91lV9Rafaqg3T
         F3DAbnhPN0Tc1U1ahCrqnSa3ySyo/Y7ydKGSwJm5wmH9TxCTljWVzSdWx9ekgOEsuNKY
         FgP/fKCRBAggGqRxVD/cU5YVFmIga6wQmjpnx5R05gzi16QhqWPzk9WqabWMQGbFwKBR
         VJdV/4/jfFlp+Sm+TMVDAfK4a/WBZpFxnQdVB9FCagooXRfcA+eu3C5Kop52RnyH7j2d
         KFWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216122; x=1798820922;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
        b=Id05JuBhphwDcmqyRYfXOAHofYxqexuz7bLGZeD/3pLYr4t1SAzFlZmEnPIQH+MP5O
         63oI1eiVPkHYwjRaZfeRbqVYj/SoBzqcJk4Rksf+s0NHdqBjywB3/IgMN9Vg6rrXtoMn
         XcmE3+BcAVRzfghenrJ2fyXFo5nx+1Tt+kC+Gc/6zVNFq5Jv+ogq5pOQ8iMQXYDJAqZC
         R4UUCCXt16myig8yutVwadUc75WxO6fjVwEvOdrNjBUjZ207EDYpNrBtleXA+KFNFMbt
         SLqs7Nu0RhsmJu2S0pQWGVqHxyNnyebpZKHcR7tRtkSgJvNZAS/5RYpAnDalujDJTbwc
         B9Ug==
X-Forwarded-Encrypted: i=1; AL+hErHnkBzCAgvr2i0e1oo5Mwz/j5nYObEHn0feEYSXnMNRFfiAA5FPMsWaqtQkd1maWoGakbFYSNnBl+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoPk824Gp/3TuJBWJ1sc0MDIUX07zyK+4GmA6fzPWXXazkvzmB
	7jpoF2kewpeZnHSkrKtqpDIKyJFoXbRpSqUhda91sUMdlNIR2KQoRq8BdjDW8eITX0cGC7XAqrA
	kgi7fhKOfOu2FijQexZugblIyusJJ4FWiUff/EVSb6x5YVNRTkLxZ9snu3p5Gg4o=
X-Gm-Gg: AZFdTZfAEbNI64f7j1WWtXGBoi8yqrP4/+hdR1t1pSFhZGDlyNdX6+p9LoruFokLFO8
	pOsPiqzkBuS4otGIay8VE49d9mhD4QonyEaiTIv5Mbezl794j648IfrFKOXJ2Hvge8weGjCQc8F
	/dXz2NQbNxYDzEsM+G47TvGhHaRmYVlJO72ZzmxJRvUcIwrqTZlwkEn8IiNnhd8U0IJI8CJOcXP
	30zbu/948rguDvqvbMzVVoOkT9TvyNn0fMOMNGZfd7nKSDUCrvEmWkrzGCBApk2t44VBoqteWEC
	9JwW7erU89+QNi+jUwb+LNqQP82SOygQfhpZXMcIM+pK5IBwRYOFJO8lD3KbUfMUfjj5SmZKn0a
	2mytxmImZVWIwarmMQBMJ1AxR1R1DZMFHOdHjIP/PmQPYt3rIv8gYIm6SOUgLDbP8QDt+8noK0Z
	3XTGT5UWx3h/SxOZA=
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr11491771c88.30.1798216121608;
        Fri, 25 Dec 2026 08:28:41 -0800 (PST)
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr11491752c88.30.1798216121076;
        Fri, 25 Dec 2026 08:28:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:40 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:42 +0530
Subject: [PATCH v2 06/11] clk: qcom: clk-alpha-pll: Add support to skip PLL
 configuration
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-6-236c24399aea@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX9gAcXsBx38Lu
 SICEy0BoDsSqVCTInNp/vPulHMmqPAJD7fJ8/WocE77S9VfiOyGj7hWQwUnPBt7aC5PjlrfRCjx
 6qIXmVjF+HbtbD3pdzxfkEAvQOt3gKo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX3wah+mSFKfdp
 L/04iCoTeN7Z64hP0O94xWiT5KpLnDEUxHKsd6rGQpefqPZgNHBhDAUOpp9soUVIcDC2O4FxldS
 sECykr4N8p1t9M0b+DmftzNqPpADIKrLZ8uK9yB27TuZohbiGDu3prW2+upbS0VOxgM0AWMyf5e
 vrtUncKYmv7ZSuFXcSh/SkmcI8mjrMMwSExp+2iDSMo2I+z/B8DlARuPdwsQ5CbXyFa8qHsASvM
 MjCuhBuaguy48pekFo06jYw15duNK4XFADxFsY5r+dDp7NF//iG0rq9SshyLxfHOTq+Jgujy23C
 VGQXluskXzk4m8FPhYGFQQ08UB7TiTcIx4beSu07PGIXMnhSc/8dzq9t/+oLE0te3kY0gHcrql7
 f5J/Jd4atXXywU7R3hbBG5cSKTxf2cBde3ApPAHFN6xNsuMPpUDY3+CJn2nutgCN0ekQ2P2zExu
 uSPiGlBer2K4xhWfcHg==
X-Proofpoint-ORIG-GUID: U0ojC_zkOMY0QRX8bhA2s8cqRUazTnAu
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e99ba cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=0acwFryUwAlR3FHL9NYA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: U0ojC_zkOMY0QRX8bhA2s8cqRUazTnAu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

Some PLLs are already configured as part of CRM(CESTA Resource
manager) initialization. Add support to skip PLL reconfiguration
for such PLLs that are already configured.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-alpha-pll.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 4843855ca66d7c34b6fa3e7cba8cfc5ee3597cfb..0c6896884cdeebd0395a2ffdbe4ea4181dff5b01 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2348,7 +2348,7 @@ EXPORT_SYMBOL_GPL(clk_alpha_pll_zonda_ops);
 void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,
 				 const struct alpha_pll_config *config)
 {
-	u32 lval = config->l;
+	u32 lval = config->l, regval;
 
 	/*
 	 * If the bootloader left the PLL enabled it's likely that there are
@@ -2359,6 +2359,12 @@ void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regmap *regma
 		return;
 	}
 
+	/* Return early if PLL is already configured */
+	regmap_read(regmap, PLL_L_VAL(pll), &regval);
+	regval &= LUCID_EVO_PLL_L_VAL_MASK;
+	if (regval)
+		return;
+
 	if (config->cal_l)
 		lval |= config->cal_l << LUCID_EVO_PLL_CAL_L_VAL_SHIFT;
 	else

-- 
2.56.1

