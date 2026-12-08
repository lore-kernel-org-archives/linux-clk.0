Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705345;
	b=I2uEnSbL1nXszX9df10DTfWOEBap44WKXxiqYfDYOqGSUastVB+Klm9z8BxFQpTGuRum
	 oyzV2DWzh1AhsB4i++a+Eu7xWQvbT36xIZAoxccYrPJpwV6otCsicEfrGAPSva0MQ+bPi
	 3XQpxxiMIS8/vUaBnHrqZPXYPVASoiNwG81fZtsKbiLpDqtZTG4lDANBR1GBuWkKgH4yq
	 Z+p2HrcSWXmh2yBTH8MCeUStWpdArE3+1S79PQfrsi18KW1p1huyUOv3GBbrgwgr+r6WZ
	 eKkQAONE5aBEivZh0HlUf/Y7RhkO9RTnPVeStm0HEJrce6ofE4RGmcIB+LlB37sGJyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
	b=VYAn6gnm8idLKunWsxwr4vbsHtdoFCLjls6HmxZnct1kdbtSXW7FTjLDq2oDk96VJV/n
	 FSqS+OUxBOBEi8YsoSVUgCkWy/Y+Ppgc6EVUh9uXX/AsX4c9A9G/wOIyBD23WneF8nXFM
	 XKfk0+4r6bGGp8jy++7KOl5Xb5jLLL6/tXUGxHdX52prObmg1sgWoPisCVAzUKKjOAMMG
	 O1Jker0Jdaga4lF6eU1fHGStJeNDr6lSPNSO0YG87zf0HhgS35fH/cMLmufflFIMPBm77
	 xHiN1nFlfXHiaU01NgRda3pIgHOu1d4wi1m2LpZgAO/hPj2vr6Tvef42SiSHISbpg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBzjaaOC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWYS5HEF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BD5606A31D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 04:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBzjaaOC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWYS5HEF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDKTm1299482
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 04:49:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=; b=YBzjaaOCm6YMhlJF
	GCfQGR2g26HgMkBQ9zEcs+jVZFY4SS2g/AjgSPtI6wWiolz998nH+k2qdJm7T1LQ
	6X3ELi1hpNP6vd3McR25/vyPd9pIOlXGm3vyo0g0gnaGPCUGSXPgK8bDexzXZgdF
	H+ik1R15KueTI5MTDD051M3bO7Ta42BkryiPTw55AvTYV9zYnbDxPJPaPGiGEqED
	KjfkcGlzULeJCP6uERdGCr0V9NT6NbkIOlWkQbfVr/P146f+gFjE/B9JgQzqF/sq
	ztQ+XWXsall8+1xNxqQuylyowqZS1yJdDOYp78CiUp9jrfdQYxmdyQMBg1/MlGCI
	3RElHQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewc2sg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 04:49:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so8056819eec.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 20:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705344; x=1797310144; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
        b=CWYS5HEFHOErhiTXmRfLbxvF3y7BYLJIopAnJiMohOg/LVyRe1maqO6wwIpqLZiiYR
         93vS4qYXFE8yoMPMIJobUCH5C/RNTgzNH8oQOfl3OAuJotxet/gbWpA6N4dUMt0VcW1I
         4gFKJDx2aidPnQ9ZMTQS4d7mlELgo/m6L1L/ZmIjyI/tRwAL0CgjIw/KgpvyTCkmbVoN
         1jLjmotA8ZzeGxAoB+Gsd6JR/gNN28cniif8dehC56Ew5CpGNnAXLmAQX/vhuwVf8XOb
         Ey24jRf6g7dYPMOhSXE0JLgUvo9vkmGVM54tDJLMFSWsk/PaPhVae/9sxnJGxqiQCMql
         peqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705344; x=1797310144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
        b=im7XF0Bh/Zxz5gceDOYZWatF+FvXXAPh+SL2C+9tLAJTA85Oz1tYMQXZ1eOrMJ4zP7
         OUgH3trJc/0QGurU2RzPH4E6R8uVbSPa8oKUeRAZ2IDgOIiilu5qAnSicntYc5NUQJo8
         ucwUDNw/U2f7p7aJpxeAWwD/qCfU/n/gQWjcEKaUh/XEYmJXkTGGZsUV9mJIey8P4JaW
         nZz4VODx/oMRtaye5EMyoBpGspHaLApONEA6n7Xci8glKOULV9uVgglO5wCIGKw/hgf1
         sxVfiw77yLdXz6GOM0qxtdhSyRhcIDMHP8eXKqdlcAkFlOs36b7ziNu+FQrIp6sESfuL
         zPZQ==
X-Forwarded-Encrypted: i=1; AL+hErGqORZjeEnKanj7kQTwqTsnBD9pD9O8tlB+BahhcTgrFFiETqV1lfLRJAd6d11Froa3420wP/MC/Fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6p2WJTcXbNfxHyb8HfuEkLemsAV/Pdneya9a8e7VjRly+t9+0
	KBijk4hYovB1Huk3UwPshQUakQIeN6m27gG02Fi3PfZoFkclTuskvy3E1KlBr7psW0djygoEUsX
	kJHlqdAH1CKtvVhcbs0V/i3B6rT66WFSMynqTyt4fxHHsnQnRFUYLuQbmBkQZlNM=
X-Gm-Gg: AZFdTZdylN7MURL3ALt6L9Zut5Bwr90l8g4tpu/ucZpadNvXabj3Twv2aJQoKFECprE
	85LScAEBackWsoDVejgQ3Rxy340TFqXOGhocRRS5I1kZBDRyPXcnqvLKLgoGEfmu35c20CUg6I+
	r9d/17tsLQ46D78i4GPIUKYKkbrAYloGxzl81iPh/u7b5j7sj5i2kUe1UlM63eCQFPUUGyEM7ip
	gKy17QnoJGFMfg90O84p3pKSmKg59ZZIM6a7kdY+TNNCcKOJ5e+sttauEovo7ufFdIanSLS5txW
	4OfuKkuhjqP+LWcv8/APHXB8insrT8jur13ZatSy42wllnvDcOPVFcjZp5a+a98HQO1d6buRR2I
	9xQilpolG2wLq9LxsaJHmbimLnXyuQMpsqv4o+wRVIjfFmgoF5H+BnzuTNfvkjfKKs+9kGRl0in
	m6X88p1t4epTuGBQgbsLF3o8wtg8D/PdEXXWL/RGMtfmltyriyw2wIa5X8+eErz60IA8Tr1T6Om
	HMutQYiPbpz
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr8002305eec.18.1796705343637;
        Mon, 07 Dec 2026 20:49:03 -0800 (PST)
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr8002258eec.18.1796705342966;
        Mon, 07 Dec 2026 20:49:02 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:02 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:42 +0530
Subject: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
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
Message-Id: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX2eiVSFRA1ZRA
 KN/ZbbOIS2L0tMwNiOSnf7NCIhlyim7t/gfePqvXjWA2v691a048RqbZrg3XkcIA64D2vT8vKcH
 J+CcUXJxr1biPbYSxNB4Lfl8WD6Nkhf0bQPnO6jir8vg3Kg/FmCN5ihgDu2+a8Y1uCgng2U20p6
 AYipY//4RdIRfkskVzERqNOiCcYHp3BpbTUSo+V8CHsvCPdytE2hDhqrLyiJwwTu1049cH/lW7o
 xK0VticnWNWViIWKb2wL2dDT2Bhxv4+ZTWNxloUkI+58Wv0KYpND/1qGX77UQRcS6Hwslq8RyLV
 /RSDn8Pms7CIFNpCkHCtcUy4+wB77/SDqRX5RO3BkdIs4pW/hnPbFSdRuSVlixfGpIvxtuMazUf
 whSUNo+GytkPUve9hfX7gwjfg0KUA6TeY0YbTFWIpK87/jyzmhKQl+TGUZ0Xor+xg/NOscXNxiu
 8AfMfvW12mB7BNj43tg==
X-Proofpoint-ORIG-GUID: PHj7EdP0I5WaRezS-mno9Oaeq9yh3GyP
X-Proofpoint-GUID: PHj7EdP0I5WaRezS-mno9Oaeq9yh3GyP
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b178c40 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=6Pt1XdrthJ013FYkzXMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX9kC2xKNyj4PJ
 pdskxuDl7EJv4012JnAWT4Sng4vGGXK6A1zui3ubWrgN72/DwgvMlSPgr5ePRCCnZb6oJBXUhJd
 45OZtPAB5qKjaqSeatXWU4SH7jwvCZE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080018

Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
These resets are required by the NSS block for proper operation.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index 76adfa8bf2ad..d15bcfff1759 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
 	[GCC_USB_BCR] = { 0x2c000 },
 	[GCC_QDSS_BCR] = { 0x2d000 },
+	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
+	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
+	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
 static const struct of_device_id gcc_ipq5210_match_table[] = {

-- 
2.34.1

