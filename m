Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514550;
	b=3TNgFgnyejKbeRirF62ieBcY9RtG4bFvrKtVfDxXi7zdpdflPWdbo77YOHZB2rvTC5hT
	 6pjHEgCj6YXwkuauIa/3CavDhkKIT4ffsNk/c+lkmxhIm/jUR+hsiW6tRpQbHYqsaRbJ2
	 NoKOpEAFNHcgkweW5KlFWo51EOnRom2K8XMfaefsxZegLMy3zl5T8TXIYp2T/9LWmsi/p
	 H0ZHk+FhMED6Ku0W8haKt2Ra7ObsuwceK+02iDaAUKHYRZCamKaTsCzn9g0cxX6oNfXoi
	 ELG9XTmCZ9RmKJoxUGE1V3SeaERUhhQ3HVX5UCGwM4ixcO43pA4w2eo5NnM6e+DoCoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
	b=UERq6m1hy0lcjRHnTYEryl81ReATdoXDrkVP4yIJu4wJ/HG/w6Bk4ai1P5d/XxsEM/Pe
	 W3LEQW18ZAeIsr3UL/JMcvX1U8GZxE70dETg+0oD3do4U/e4y0aUEMhlzBirOyZM419ea
	 UcowsVIGIXkAmGxtPJGm0eCbMrnxejlgJ/wryjloadyxburLGQWCGwBGJosGISCzKTLLT
	 KXCcujg72ODJHLTpkzGc91+z1FIKpuSX90WPKBE4H5wum4u1bki7dF3WewR0BUciW/Glj
	 sX5DOtahmYsdlQF+/LK2wBsBIkelhK94b4nKRE3q9ubmmYEtLcJFC4F7QKOzwqg/tMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e6S+xoUC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLXrFLIS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60479606A323
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60479606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e6S+xoUC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLXrFLIS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVfa392390
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JoC+h8sZUmI+qgmFTfGl71
	061sLVazHf6cXF3Z44POw=; b=e6S+xoUCfEjYmGVhMTg/G7+jr4d3OFoX/pS7J8
	jf8ZVr3VHktHf+YIbx8dknwYYaqF7HDsqZ8wmnM80+J9SSqE+jChZAvPwzyn0t2Q
	pfIj3oLOj7gc//DsrIpuje8hZpwxHzJKBkbggBRXjQ01oSD3ytBh/CWS8F576BUa
	xkXyHfGcsDRkIEGLJc0yvhIT0E5QJz/SavRvtyu4ADdQjWMbZufnG7uMwCYo2v2s
	35caOlmgc9ffT8VbVSByAlNFiF9LSuayWw4jde8wqGfJ/D/seKSlhpIb5lxCmGAc
	nNTGMby6HAcgQSLhOVzMqE8WZM1GwI7dApy+Bs5k84QkjWxg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrp3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso121268385a.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514547; x=1798119347; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
        b=FLXrFLISGUoVjmw5U+2FBA+fT0aPX6E9hMOoL7sSggbzGiX5Cxevbh7sJhoNR+W7W9
         pK1JDrHUa3ac6b3IJupWLLgCe0MTwQ75qxV6NYR9v9sAnH778cNrxBtcwZfdwc1d4lch
         +1Kpe5GlruOp9MLmnX22b8qSz9pYiBCveN99jTW10gABkD6k4BWbbyiALzX/HRiNfCpj
         bzM2u96K94wb9RzUxxpQxCeocs4jWX7Ziq6Anh5N8T+vDywZVP8H7Kbwl1WcyZgLBxwN
         xmUqz7v2mFGGGAhcdd4zgf1CckWMZkygFs23u5c5gUMdpaFXoOaCp2XvwxW2o/fi9Ume
         HACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514547; x=1798119347;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
        b=BZpNLD33iAOrARPllkKjus4WWMialdiUGd2j8QyHm8d88yhxku0cyoO7s9hw40XhEr
         zo86prthFvnymj9ZH8S4Lg57eiXMWPqlkiQAwu+OSMTovPpi5690ZfHdkpyw5XZx1SFO
         GK+Rr+JIO6x6K3CeJUPyZM84Oc5MKoWoX295Uqy+fJPuo4OZYTVaT1oVXCcwXQh/J4FZ
         DKeVLD1DEuo3HezwJ84An1YDbTx/rcmCF0b7kznbVLlniEqd9O/79FfFv7sjzAPM5qi4
         W47pJekTWToACMiEC7XMuLCmBUxtmNaSntTmVeOiYEVLT5S/HjFQRfFATw9zPFDWRa6M
         /eKw==
X-Forwarded-Encrypted: i=1; AL+hErGdGEsc65+sKJZjzn9++cFACvAV/vOZEuZQVPdgw8jj2WGzeApWoCuOt7/gKQHLzHh0IpgrTk4w5jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt4mNNyCgNvqqGcjVPDnhrLuLSDzKIgakedajTrng1QdkqZVYS
	mb4MwsA9cy00/S5ctisrK0S5Pdr6Msv5B/7b5we4XuzLHwFQkUaswdNSIteUIIj6Yfm67lEwfCT
	drrvRl8lT49mzF1tnJ+AB6Wm7OuvhESj1akAKQ49nwOGEVsG76FnablyUA0lxzFA=
X-Gm-Gg: AZFdTZcW1cKMe89+8NjuYR9HRNvkYF2jzfPDM2L3RvenamN/hNhuH2IDJnUFGo9E2cG
	63SA9TS3S8W/5c9wFGzEoXn9M5i9YxX5ztjmL8fDMjZbQgZ01Av9wiSBu7tCQWsbF3bPpALXsJH
	aKInxcIVS41gBBH2rA+h6ocJMxROP5VXtXrwtu2QuxMz53e7hQNC0siHIxTm/Ma9jyux32miXMv
	ASrgo7j8M10rtpkaSKVq1ujMSiZoZhF3Zzj+gQVb14otuLl1QBot4bY5+l44bSnYIYXhfFprksE
	FXrr2vyMaahBSYwOu9xVRC0oCBmwzES7zsF9MEkGFwk47ZdjIcDCKOgq6YfKc7ONfWdPQck4ebi
	BAAP5GbJApdMMtEuuSxc7409eXhdK17zCOKJceisxjvwTVg0Kkx0QP/ZJP87QgItcya12xkD13T
	K+wQgMXpHzGkAJp/2a8J9LtKTrwSWJ3+m3eLwtsKcRmhTTGjmP70NpCJS4S8t036RcCwlhrkE7
X-Received: by 2002:a05:620a:280d:b0:944:941:c060 with SMTP id af79cd13be357-94f10f57675mr302034985a.15.1797514547281;
        Thu, 17 Dec 2026 05:35:47 -0800 (PST)
X-Received: by 2002:a05:620a:280d:b0:944:941:c060 with SMTP id af79cd13be357-94f10f57675mr302027185a.15.1797514546743;
        Thu, 17 Dec 2026 05:35:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/7] arm64: qcom: msm8996: vote CX for the video codec
Date: Thu, 17 Dec 2026 15:35:21 +0200
Message-Id: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABrlI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3bTMCl0LS0sz3bLUvNJiXeNky6S0VMskg+Q0UyWgpoKiVKAKsIH
 RsRB+cWlSVmpyCcgUpdpaAMhSARRyAAAA
X-Change-ID: 20261217-fix-8996-venus-3c9bfe9b0cf5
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2221;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zK2OJd8tFy+RAdQSozIdf1slXEnoe3axMBXhD4sKX8E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uq72DSOigNqT3KygfAUIWp2S/sbBV15WeSd
 BAjMbH7hqyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlKgAKCRCLPIo+Aiko
 1QogCAChn3fWQuNaS387340Fnsk9+tWTBic/5X6PyVOL5MbIcMJStzOne9qsGj9tUNIjsuVPuNr
 byDkyxictwZi04zzy9X5sBSTlQ4/6iCQfdbOZxZ03MPd0toNwiDE3aOB/L1VFwvX2/3K7yJxkyj
 +9F2tDIqThAiEhkjJ2vOqllxTAvnx66CFIrST6wIatnnVRCDVmCmPoXzqd8ch060nnHJu7CM0NW
 CoQxGMK0qz71LUIryJfercjaYAwHUw3VE986iGC0iZt0gH9FjcnGmYt47hLtcfrdyXe08zNCy+X
 oA1saUwZ+29+JJ/VcEhY95iRcSvRSIy/1mdcBMu4UtBcK1EO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3hl09pT7oGI2
 QcLO7NFsJLi5SCvKOCPAy6vt529r/w2DeD0uKUsZOytHhhwoyTKpXa5dyISKM9qLzmt2TKitZD9
 Rt9z6CLY4R7GKNomXsRvOFLHKIOmcO0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX1xXer77Zv439
 nGjQUEP8aocvTI3G8oVNU54Be+Hcpxq1qQurTPFZWUgOiUHpDgdW5MFyUs7G6aE/ou01fjQKJPA
 vQf9MHCbF8hlm6FPZVB4+o8HZEittOAD645zPL6BpNTZEnqKdcr6ahcsY5v8OsrYp4xI1ZwXPDg
 icxjMLY9OOdSO98/v7q1ATCvXbV8aCeMcd1U61hOHWZYGMAzONBGLws3pWXyz3nb3e3RjaYmPgO
 C0DxdNAJ7EBtuO09W5XBRO+UvNvwaEFi7L56twm1h0JmKUsUlfHMj9DdTZNRk++LDGhAL//lxzL
 DMdnK8wOcgJb3nBLIfK1iLvmOR7i4Vy3kubuYyc7NcbG5ZJUR+EjXWtz0UlT/snuzbVvDXiU3g2
 rDKTDr3sAtVgvMaspUL4g9dL+odcCUMT48YfWi56WAzsFLBy6OosUGvzayhylpBpjlqXLhdzEwV
 4zv++vLDP7wHfq1K5vw==
X-Proofpoint-GUID: BnvaGNzSqtgz2MFQazNsWvHjy62lXmfP
X-Proofpoint-ORIG-GUID: BnvaGNzSqtgz2MFQazNsWvHjy62lXmfP
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23e534 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=r2oJ_kvHqXNe0mP_Cy0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

Nothing on MSM8996 votes a CX voltage corner for the video codec, even
though its core clock goes up to 520 MHz for 4K decoding. The clock does
not actually get there either: the device tree runs MMPLL3 at the rate
of the early v2 silicon, so the top video rate comes out at 490 MHz.

Let the MMSS clock controller use runtime PM and make it a consumer of
CX, so that performance states requested on its GDSCs reach the rail,
give venus an OPP table mapping its core clock rates to CX corners, and
run MMPLL3 at the 1040 MHz that the MMCC frequency table and the OPP
table both assume.

There are no build or runtime dependencies between the patches, so each
can go through its own tree in any order. Without the OPP table in the
device tree the venus driver finds no table and keeps setting the core
clock rate directly, as it does now; without the driver changes the new
device tree properties are not used. The CX corner is only voted once the
venus, mmcc and device tree changes are all in. The device tree change
needs the two dt-bindings patches to pass dtbs_check.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (7):
      media: dt-bindings: qcom,msm8996-venus: allow an OPP table
      media: venus: add a bandwidth table for MSM8996
      media: venus: vote the CX corner from the venus OPP table
      dt-bindings: clock: qcom,mmcc: allow the CX power domain
      clk: qcom: mmcc-msm8996: enable runtime PM
      arm64: dts: qcom: msm8996: add CX voting for the video codec
      arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz

 .../devicetree/bindings/clock/qcom,mmcc.yaml       |  8 ++++++
 .../bindings/media/qcom,msm8996-venus.yaml         |  4 +++
 arch/arm64/boot/dts/qcom/msm8996.dtsi              | 31 +++++++++++++++++++++-
 drivers/clk/qcom/mmcc-msm8996.c                    |  1 +
 drivers/media/platform/qcom/venus/core.c           |  9 +++++++
 drivers/media/platform/qcom/venus/pm_helpers.c     |  4 +++
 6 files changed, 56 insertions(+), 1 deletion(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-fix-8996-venus-3c9bfe9b0cf5

Best regards,
--  
With best wishes
Dmitry

