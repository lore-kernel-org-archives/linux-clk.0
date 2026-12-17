Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514560;
	b=NQNDShrsmk+P4CrVoxXX4OHiTKujTtIxRZ8uDgJm5OCoxLvbt/CpqjK9aX3NTyebubPF
	 +nk7B5XTxiByuOvwAjZQH5gQgDGrzUjweamyG0V1VknIcJWk9yhILrX3fTVkeR+fUsFdd
	 t/f9QGDpvMhn64I3Gy+MVk0ZoX5h1gnVr2qNKdk7vUAAYbep848Hmn/ruIBPxW/xuiBZg
	 3wbkctjQcGPYztFaq17FFxaJ4DyncWLixRRiVJvNLXh5TbinQobOGvQOKBvHGajUjV5lU
	 VvyqMyosZzbHrMia1eAi+QfiBtFgT85PeEAl0be0cERKNIKBE6xalhVxriBsHCERmXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
	b=p+ouGEI61Mj6xeOc2Nffxv1XCxdrw3hXaJVUhdCe+fC5jEoNmRC+uH9MUNrqiIx9RdMi
	 pG6tZx0SLb72nkcxms1Hj1F2BkfGfNFUYl4/gKUYou10jcoHoOSr+nwhbnoMM47j6aNWB
	 iJEZf44bkjFZ2zhAJJ2VVi7AYhLec7egLgLEV+sFTiLQOV1H0DejFzoA9pEbjo/k87RJn
	 5UNu7cIcRLy1oYlsKOVhxHyKGtAXKXMlpmZfnnqfpNBerlc0xIgp1IbGwpX17nkuF3lj0
	 UywTIh9M3VnQQIg5DOmF8tStR4SjhTj7sNAnlFDAvVsaznmOMEGzcMmrYuoKDH0u8ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVz6z5Wt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl6pPxQg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAAC606A332
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAAC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVz6z5Wt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl6pPxQg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQq0u1023053
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=; b=EVz6z5Wt29rvLnMC
	d5JQsJAK9RhmyaDiOx8kDe98HUsI3FC3z4DgtUPeDcWCtl+/gJVbOuislz4cxsIf
	s6H+nbDB4j2k+/nU5w42omie4bIfGFOyhvRjMYhdmnVz9piAfRJpYNE7/U0eBbx7
	Ipewt47jKCQaWZYpUCN6lZ0Y+ctFB+s3L1rAF6P354ONSh8lnNy2CeRNBk/Pdw7c
	w+IR9s8B8anvMl9rpTZmuqr1RPCCPGhkLBzxObIqCxOeMDyaQvObOZ7FZxmIA7rh
	P2XRDqJ3IVI6ajc8P8YlCOVOa8M/uxwxkiLbjmJFVC6TXmCH5mv/cd0JbZGELzjy
	bmHdWw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3sdr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso181374585a.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514558; x=1798119358; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
        b=Fl6pPxQg9h0y2sF3nkGzn/IHtpnic+/vSxhkIYbOH0Z5l9rAz1ebpANqy/E1+9gRbp
         KtcSRife/uFReorM1a4zFHLbyOvV1GhVD575oQKykMI+1WDsdon2CDrQTSRVnDTEbX/q
         KuVQSi8HudBiTEKQoMiVOwv5LNqZAp6EU95B1/QLYFWZVaazoBFg1081Vw/N9xGJ4vw8
         GKeiY6JkuYyck7mcxFqogYo1i+BdMLHgTVBD7mSxS724kWa/TuvC/wTbgRft2cAaoK5q
         3XDomQANXVoP0CyZG2v7H6tz96lNqp4WyUE65dR7vvQV+IyOt87JYC2s47sZnhFK+Om4
         tNWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514558; x=1798119358;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
        b=E7js16gkcNf9000ld2Tvmp/a099JWc/YjtHN7I/38nlBmQmZiez+wbYkEBLa1QGB5O
         xm2P+pELDu1b+U/RZhueIxiwnQxWa7yG/qOpI4UIbHJUB8vKUdMeFTK7KqrpXJVw0VnE
         CtITsEMaDPig6f1chotaEzUwyhRAgW28ZRGhH+oeykcIKiNzSBL/hI+0YIqSsnQdZMbt
         xnOF3rLuD1uNSXlo9bRSwOKbieYVLytjLlZ/3HlOupV0EgRcimBqRNWBTBe7jHq20P5G
         T8XdDTmFjigCQVM7efm/M1JccJWe+soVMRnVQ5MH9hF3nSDDduS8o+tf5rxOMRQUIfaP
         0wvw==
X-Forwarded-Encrypted: i=1; AL+hErFQ/F/ESBy2rlZyCQ0H2VZ3bJlQv3lttpeMsGUxFXF+f/o0psxbsn0uzzP3rlseskdYHBw01fBWQQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0/W4gdHKCD0aipMWo4aDAjdAkiTB7QlW9E6ddMFCR7DeRadPr
	r0AmNG+kPVNUYnaXIky3CE8T5b06oHlVnSxcfforTA7KrLujx+d2wW9y+6JZAzDz5s2ScoNBRA1
	JvqNDeETx74HPsB2/rOIcjdLoRj+5WNxWdxdvEM955Z2o0nuayagjCyVcOjGJ/LQ=
X-Gm-Gg: AZFdTZfmSPkbBZr4MvHrPjIiODS3xYapse5LeJiOJ50whlevNG8Q5wKFubmFQlx9Vtw
	N5gbnCWru7Cp8bUiHdLkvLXdWMYTiL/gv8cQQchJg+ExQ6EHKPGtl7nyVPSTrMZ3hdaHjD2H2WR
	qHl1w9k1rCG41R19fcxvlOG5Bsm5oNRkEptJLNWVEIBuEhSKjERgvHY3znSM9KzM6xH2bflBbU7
	QsVew4yaZDRFIsQdxv29TnEsfSMfEjyy5jUSj+OC8sKifhsunCa/Op14niD0na54zbxkAHIARik
	PTh4irqzMigoasRwc6JQy6kx1mqYRcr7qZ9j14dyim/Ax+djxW4t2dj20bmcyExStlhZfoW2+U4
	JVtsMUjnUqb/9eHBp+79XAhXFpPmlPNunbaJ7manNN30zni0lLFRqygVehvZBgQ+2qj0+lWw0+h
	wHPY2LHASxnRuAf4yPxbdXHugsd4tXE9IoliEDPI6mx5P6Jq6ZtH8IY+Hdx/rZfHHV0225wD2W
X-Received: by 2002:a05:620a:ab18:b0:94b:a2e:7d6e with SMTP id af79cd13be357-94f11d0f744mr251843185a.27.1797514558028;
        Thu, 17 Dec 2026 05:35:58 -0800 (PST)
X-Received: by 2002:a05:620a:ab18:b0:94b:a2e:7d6e with SMTP id af79cd13be357-94f11d0f744mr251836685a.27.1797514557391;
        Thu, 17 Dec 2026 05:35:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:26 +0200
Subject: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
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
Message-Id: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1011;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1Xl0Q1h97SYjFiedyz58MJTC0Efux6Q0Us3AZcSxH3w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UvW7U8Xom83WjWoEHD4jULRI8zQLGY5kh82
 gKSOFalJryJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLwAKCRCLPIo+Aiko
 1f/PB/9ICOJsfhDG3bJ+OmlMwaxfxzXvBOKyM/jnU/uIA9ijOQsVpAiiClepobpRU296oYVZnqo
 TFaeq+TyA6ldGrdYixLLNklmTYSY2dNisuENI+5nz/jnnumDQJl6fs4JQ5u/WY/YwJbVKQ/krUf
 /qW3gV/Zqeyp1PVzd7nXolK3VAVDobCeqlsChOkZ75L0wLhcL0Wp0bMqDg0g+9Gon0hOyyTzeRi
 krGHiyKLISTTvC31lQSjp4ywvaL9Ys/QdqzJIp8G3YKe7aps+zY994gjDFXaAf17Z9zX/Gn5hAE
 riMH3ChBj1G3WPjesS21EaJ77Ou7R2qLuU9hUGgTMMt4x+jX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: kZqtUqgHfoegE7Khv1yFZalh6mc2mXH0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX9pzlYEV6WPsy
 GKZ+jaGta0EaEq6Tv8Rcd6CJCc9VvNhIWMHKstCBzfnL6EZxkJ1q2GUFJEOBIENYUqSzRwF61nU
 zvBji/+7T/g0NhfPWMul2PuztxmQBMDuTknnze/MaBypge1HV8QraXD+nI2NSx1R7GBJYFDFAwo
 E1aPmOS8qPko6Ntrgb6rr/T9VdvhaZhOEO4IF1j/afUullVG4im/nSwSMyf9GYyMsyfPfkRwEpU
 exGAmt9hIMR3US3eLVvjmlolLk78EyCwlEd2HpjFNB+NoTIjA28jF4vRCYwOK+ZDbuVAShBpFsH
 PfxhzCJMnGfXOdGi/SfBNroyBUYcggSkXvQ4hGIrh2v68YwHJymzqp1XdnjsxzYw7/X+ZeGRX1h
 otlOjXQvToRT2vClbNKuc1Jzc/ucReuvFwTa7xboJmiSqF/8ONlCHVxW2PzEUPy4GQzwEuu6MzO
 +1rg23Mm8HxX+bA7+qQ==
X-Proofpoint-GUID: kZqtUqgHfoegE7Khv1yFZalh6mc2mXH0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX95Md6AW7MgS7
 92nd5ElJK53elFHMAOyZ8SPYUZbu3I85WSpJro0pi3xYHG0dgmxSSxm61sf40lbMRtlgDCrA2XS
 /+Qe0646HNBXMMBUu8YM5ZcRFczcoHk=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23e53f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=pIabIXUxIEVk_nG1BQEA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

A performance state the video codec asks for travels up from VENUS_GDSC
through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
controller, but the controller does not use runtime PM, so it never
holds that domain itself and the vote does not reach the CX rail.

Enable runtime PM for it, like the newer Qualcomm clock controllers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8996.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/mmcc-msm8996.c b/drivers/clk/qcom/mmcc-msm8996.c
index b8dd374df2e4..518327123515 100644
--- a/drivers/clk/qcom/mmcc-msm8996.c
+++ b/drivers/clk/qcom/mmcc-msm8996.c
@@ -3602,6 +3602,7 @@ static const struct qcom_cc_desc mmcc_msm8996_desc = {
 	.num_gdscs = ARRAY_SIZE(mmcc_msm8996_gdscs),
 	.clk_hws = mmcc_msm8996_hws,
 	.num_clk_hws = ARRAY_SIZE(mmcc_msm8996_hws),
+	.use_rpm = true,
 };
 
 static const struct of_device_id mmcc_msm8996_match_table[] = {

-- 
2.47.3

