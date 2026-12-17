Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479794;
	b=B2Pz1ZbcqsBHjGVBqqGhBywcxEBCo/CPN3FgpjSn4Yyl/vX8Ja5uggeLf7wiKIseSNof
	 FuwNiuIXKEN5UxGhOYj0sUWYYDmAKijTwdbKKenPswVgmWCrgb2Y1VUUT3rPegL7ih1ZI
	 HxXY6TobNVxsUXY3Hkij4YasmTOXUC2lB34HPk8Kgxxd4dlPKSB7Z4szZi5x/ik3a4NQV
	 Yb5VyfNBJIhEsQgMTx7VVAOJU5Jlc7nfwFSeBxsD4sEgVxIkD29rbCdUpgwMyFszERD4a
	 q1T5v3+mmEDI3LajBozO7OXQL7BUOUYpq6Yy4BA7YiXz+yZklihJdAUpIiXk0qokTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
	b=2XGVkzkGYMicSPHCJQSmlJfg5Wamv6ws7o6pNXBpm9juE1/g5H6C1pyKItwycS+9DtXj
	 bq52Z65+W+O1woh8UlDAfXS78pomlOvhQGJEOJsYSY3IiBDyEW3m7dsKQ+NZzv3CjgQbt
	 fwbqzV/RGL1D7GU92OuTDimUW0wWWJluzgH++Cil76Qyxi1PSpELUnDIXZor9Pul/dY1r
	 XPjaqpaacvBOOKm3E+sSt4WIxyBgCUu1I62KOOoOuDNnmw06VOFvJ6eAYcED3e5Sbt1A3
	 KERyBxtdIvfGf+ev2qhZZRLQXrxvC/Pms/eJYMEnbRx7nz9HBB4vtroItC2x0G7Elmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORrHk2xc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JBABuLNm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B7E606A324
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B7E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORrHk2xc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JBABuLNm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bNbA4158367
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=; b=ORrHk2xcXx/o9Ak3
	rvCUUiRkXQs2dUbOI6ibCeJFEdSt3nVvMjaYa5CusZyRQ5BtvsvqzMJ2bq6Ye8V1
	zzQURlGcAc636ECyobV/yqJCdxDLvUqbfGJN8h7rBGFJdyxg/thqZkbloHqi/0PO
	86RdhSW2XJYRKj9WYCoIXT4K0Y29k33ly7HwQqAzNdJM/xLbdJwjRGBP499IokZE
	4OJ2FE8vR0fqT7XIdkHIqsPsLSwBUlxK7vS1KHy3uHpg0SN9W9HFJM4PWw/S2l6n
	aYkSA/L7d0YTjHhJPs3phjb9j6cGQzCBj7GisG0TWPkDrv7DycN6WJFIAiG3x+Zs
	cDCf7A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1q5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:33 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso315749a91.0
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479793; x=1798084593; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
        b=JBABuLNmZ/wPCLS6nBgvPjE+5fPM3Y5d4/DllijXEeMTTsOZLKdtYLuRksiUEn0N6c
         ap4YVfUXAaKp9QbbOdrxN0ntz6NlEYBn4QyUgmuoeogT+5/sU86lEC5Wx+oNO0OCYeSO
         Lx9EHJ3HV+X4RCxOwBPQEcR4S0Zvb3HMbts8bfDf0z8zSOYDemQLb6wFAV/G8DwGXyJj
         hRrU7WCmJpN4CJurio1AJTzYTIlxLt9be/GPsM9Re2kgNAjvfEOLSv3feTxbGn2EKXGd
         05XnKZWXjKK2GHArOMol7CUJgej82NTiwUqCW6ouFVKQPdg8Jy4THoFvaPzdMB5dbiHd
         aNgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479793; x=1798084593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
        b=0CEQoW5P74S2yhNSpJuniF0b81pQBcXs+EEjj8hR5Qcr4kFRBJGio9Pkce0Z/ACV26
         xw4lz1qWYX60OyvbQCof9QSga8vhsQ36UTlZLXx9P03xpMwMWKvzMLubkakhQLksqYHj
         QGMZN4W4dscc6QrTXch6Z+5MZpEvh00xU0lMpvG1umstHqWUfLGuIWGyhflspgYPy94v
         rAv9YHC+HAUydGnLebEhizR+oTRoeQceiNOHHtLDFKSM823/fjZBk98UaU9S1D84Sc42
         O5w1ecKqSIG9tUaCMxzfaE1eNcmw4NUnzHD5YlEPIx1B6zlzZcMochERxnGYLv/KHNMM
         FpOw==
X-Forwarded-Encrypted: i=1; AL+hErFtscR40Qi5UtONigVQXg2XnRv/qQ8eX5TeSG66MOAIPjTKaxChqqhDUbPsIKbVYo9L45BaZuQpIM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2XFY3IGtu+Fsmtfqq1n1dulMAD6rXosbd1OIozMpOk1S2NPjm
	IETF391LdmeMXorG+e5VxRR8KAdSy3tpJB+UoVMQB2En88zYkS9ZEbUe1r8RRKnozvniXZpKPi4
	Ymy0CqzB1+at/D7/T9Jlvus+bd3mA19FEziQJ7a1RfdpM4raEpFC+Qf5QA5oB0BU=
X-Gm-Gg: AZFdTZfBIKqhZuBCQolWA7Ir1tozoH1fiKgSswNBBqnrEzFdFHKwAqzbMvkcI1shc4v
	tJK6itdLotDbep8gAbyaPx0+TybpjXUdh80ldFRCtEKs84w/v/pC2a/RdfvaOz7A6/joG700Els
	ALR1Y5DO12I73URdjlsFdTiNzzufc9wKl1L13bmVsHQatNJ23Bne+IiWFc46Yb1YDYAXpW9LelE
	Ppe+7YaunQgKp4DgxN14/SSP4qw8Ix+MIKBaeyYGwG3oI1id0YiCUsO3YiZcWAmYrI+2B/uj5/3
	JIWohQaaHhADiw04o+DHeMnTTvRagyGRzZt7FSQchoMkOlbMlPfJFR67hCTVxZ35vfLKeiUW/Z1
	Qs1Ct0NMJgscvT53e/theDhSH4L69nHrG5CxeX2CgIo/l2VS9D13KFBrotqJ5ETLAhNFquOHrQV
	OjtHjrUEYc
X-Received: by 2002:a17:90b:33c2:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b95e5aa541mr1559685a91.30.1797479792514;
        Wed, 16 Dec 2026 19:56:32 -0800 (PST)
X-Received: by 2002:a17:90b:33c2:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b95e5aa541mr1559653a91.30.1797479791957;
        Wed, 16 Dec 2026 19:56:31 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:31 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:04 +0530
Subject: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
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
Message-Id: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: jw5xn3cCiy6IWqhYNrtLKbaVFWw_8qJn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXxINY6DQdSI31
 Dq1L2vglDyv2+EdjBQUrIFeGpnqx1XgLBD+le/SQq1hIPjx2j+abdMjuugvTD7oQkj/wiw/4u/P
 C5o3w2+t5wVqLgsrhaFMWG3tWi3CTch1AcPDCIDijGoP8B8+R184d8X1Llt5h0nV3+OmkS8ldyC
 +QuBHQn/nbNAEu5Z+vpb8A35gVdyp1r6enTd1iLKcBWYlWtmUoCPVWir92lnleQF8PBtNbzAUiX
 cO8snq4mCJZCZS32sG0AMS9BGHFdvCAVLDHKLCbZot+v4FZ4DZv3m2oHHli7YBd5A6Oe77wEfkg
 zadwl18bfpYaDXGEkQ9CaY3Ds67JXtwoFRGW365P1LWUx1MiAp9B/xRTRz+FwiMXpoZw8El0yY6
 LJ7/xiW8lWGF0EtfENU3q+VrvXTu5ZfZ8ESM9PKjInqEdtJTeTXAFH6ij4A8gUL/IAsGxtHR9sp
 +A3BMkzf/ri29oWBAVA==
X-Proofpoint-GUID: jw5xn3cCiy6IWqhYNrtLKbaVFWw_8qJn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXyel1WkS6Ry22
 8Uk3+ZPsAkzDAS5q0kHZ8PVJorVmXj8HyMW1PMSz3DhQQwqlV5AFJMADN4x3JAJY3AIO/ClnLL5
 Wk7hRUEAEs5wJyAKHHwQRIGLXd4OvI4=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b235d71 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=3WfFsWv6bJVX0_G1rO8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Display Port Receiver (DPRX) clock controller on the Qualcomm Seca
SoC is the same IP block as the Qualcomm Nord DPRX, sharing the same
register layout, clocks, resets and power domain.

Rather than add a standalone driver that duplicates all of the identical
clock structures, extend the Nord DPRX driver to also drive the
"qcom,seca-dprxcc0" compatible by adding it to the match table.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig        | 5 +++--
 drivers/clk/qcom/dprxcc0-nord.c | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index d076d28c10a5b8ec410cbacda984ce2fc88371b0..8f1b4cd79530852e40f68d9b787efa88ad1ef055 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -282,11 +282,12 @@ config CLK_NORD_DPRXCC
 	tristate "Nord DPRX Clock Controller"
 	depends on ARM64 || COMPILE_TEST
 	select CLK_NORD_GCC
+	select CLK_SECA_GCC
 	default m if ARCH_QCOM
 	help
 	  Support for the Display Port Receiver (DPRX) clock controller on
-	  Nord devices. The DPRX clock controller provides clocks for the
-	  DPRX core, audio, AHB and video memory paths.
+	  Nord and Seca devices. The DPRX clock controller provides clocks
+	  for the DPRX core, audio, AHB and video memory paths.
 	  Say Y if you want to support DPRX functionality.
 
 config CLK_NORD_GCC
diff --git a/drivers/clk/qcom/dprxcc0-nord.c b/drivers/clk/qcom/dprxcc0-nord.c
index 456666834a4f41eb9b6eaa99f57023b9a3567549..da2c5029bdfce42ebc4bb79b81be0c7bcd140d77 100644
--- a/drivers/clk/qcom/dprxcc0-nord.c
+++ b/drivers/clk/qcom/dprxcc0-nord.c
@@ -418,6 +418,7 @@ static const struct qcom_cc_desc dprx_cc_0_nord_desc = {
 
 static const struct of_device_id dprx_cc_0_nord_match_table[] = {
 	{ .compatible = "qcom,nord-dprxcc0" },
+	{ .compatible = "qcom,seca-dprxcc0" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dprx_cc_0_nord_match_table);

-- 
2.34.1

