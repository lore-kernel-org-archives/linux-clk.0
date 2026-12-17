Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479812;
	b=L7TBGNb0NoI2u31a5pRfhwNxE+pmc3K1vFKVpQeVFCCz/FI56wlSUGbi8U4ICLY4pku2
	 bIw72UKTCVON0JupRogeMiWU2BdkjJNqce+bVrjtziFxfjZqI9UeRP5+8Hcz+VqMz+Dsg
	 8Wt//oJbvcEHKjcq00NKgtsrE2XGgta6RvuRTE+xhnwr1yuV81mcLcIDvN09jdMgObSOF
	 MZlPdRSPH4VNdY24Z2gZuMokZzwLSkVOHOSze2NSqWFJEbXO2l3vedzKtOYUkMhBAXJCg
	 kV6bHoCPG3/AKYwI0pmSCVKE9nkhB4WaHi0I0dj7zygnEZdzNVgqgZiKXAo073MUW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
	b=BakFmVzRCzUd5vA8B3wJylMxJFX6oAtl80RHAjYt/oBUOJ7YfmjmvDcwnLGaopEnLQdQ
	 4q+xrfcCWJ1gytgrlwRoMVGJ7AqcpyfR5iObFVmTyTuxNUc4HjMLP6qLOtsnRcWhz+stF
	 vYBsiH/RYVxQH8UWFiWZMEsoId+fzqC2sE3b0YVIYVXTMCNBSJKRLiIj3umoKVkoeX/Ao
	 JImViwTXOxi6OyUT6y5Ad0cFbqwunOTZEDEOdrVtfvHkGQ0rJA/6pQti+AGxD3ubiKPDG
	 92Rlltefo6Xk6owjTvUnG2GkcDrz+reCDT/G6HT0219rQ8NvUgdS3Fa1HgYQrxfOgIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oh3sCzFX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hC9S/ZYX";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63EEA606A329
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63EEA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oh3sCzFX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hC9S/ZYX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b8Dh2229447
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=; b=Oh3sCzFXADBLGt8D
	y9ZjDRkMkPPBxKFSWag3NkfkHrdzCk4r0zGVQAawikdBpoTmTj+H7GtEEDseWL34
	10d9ycj+WCuT1GskS8dN2H3+Zsj6ct6rtocNYWDnUu6sQjpExldy05OrSboJ1smQ
	nl1f9r6IyA856JTDj9VF9sq4RBtslPJ97hcPoBbfWvCCHnBTyfgkKe59NO9ER3H1
	xkSZAYVb4BeZIB9uh9y8gMephSVHopPya4NiJ0YETuTsaOn17UfdrXDraK8Fu6kV
	ZC65iLgJ/u4tVLzWO7qvH/rTAomYdkXycZ3qtYLcbf4lYugWeHNaDdu5NTg22yNa
	OyOstw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e1xhh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:51 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so221717b3a.3
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479810; x=1798084610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
        b=hC9S/ZYXENrTnIRHuxP9ER9Qwl7QanDcVRZo/yNcWok2Krlplimj3mOe7qXykuzwL5
         NeEv+MMfxMR1bbHCGj4Wh+3QoXSoEEMNsmGTtTUdqMjGpovHOKl0yEhu6biPmWoUlpyk
         C8rsOBYrGxY1bXfRFMcXjSu0CEJx2pfnCbVn8pZ5m3zUEqrsheQwTL0n/y5AOi+QbcOK
         lzmamWKj8JydvRIKWwvAiTiYWO7o3dB4rvxLTCu3vUiwCnpxgoyp32NIiaDRok4Tyd++
         mk3wwAMHkingmeY3Jji+692xKz4ICA/zEgGU0DH2K5tqeS1kJ5p8M7X17e4MZdG4vFnh
         XbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479810; x=1798084610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
        b=b5aT6swjPrydAE6oLhDQ2P8E8HLdjg+CmPbPz13VxwIhNmr/m7ZAFDXWbdXMk3i4KA
         kXMKZhBNOoKFxFAivT3tZHSN0g3hPPpUkVxYLCbCw0Lw+CRYkwP9V112rnECeO+nQjys
         sHkKllFJJ7Ki9JevSHVIZkXOkDEqafH/2ZIu5bLLP303y5sP8bd8Eaicx6m/GBXcjahP
         8egaWJ6qvcIfpWE7Dfu4qQJyMlPGx7R2umBE+mYDbE4yhDmMjJ7y3H9jKA9wj9eLPKNA
         EtNVGS01Y43Ehvl/OFhFH+I3vJoCkZGn6mOQ8QQ9C02wUVTar1xKqa11wSDmj4JTRVcZ
         6AeQ==
X-Forwarded-Encrypted: i=1; AL+hErFaemNoEcvmuCorxx/nJyDHyLi6udQgvtdsvbWBn+rb52HhNZCB9vXBnMtkS8BzMrr9H4lTR9OHfcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe8MX9boHDkG0cXXcPiDgHNMHSJBcyA1fS0v6sWrJd341GvZX0
	jPeNxgWa/xwKqFj0l5w8kC+wyFhoHjRkByUx+9S6D+wH1n6BhzsPYeUttgys9iCAXASCZVYXh4h
	b783vL4nf79xwR11BhCEOjEM2/xv4CukUZj4sGwabMWWl/Z+RnhwsVhJnxXubMLM=
X-Gm-Gg: AZFdTZe/fsNGJwbTLXEwQePynR+sYTKenAT+O+UnXHSIeURy5y+JkQmq42yDdLo/t/E
	NkBxAYSA0jrH46Ntf0HMizh8IyztUvRZgB+6wfUt/Zyn6lFlVzYabxZvNS505f4yX0SiMb5MT7X
	0mV91pDBseHwC2C54IxHkNGAAYjeZbFt+GuPQBZuRPLq4faCkBFaC+zSs+f95urJahNClSMsgmP
	zfDZLOhdmkEWxSgW8z7bDDlYn1wqc5eXc19s36446sDla9gvD3nwfGKu81Unj+T1sZXxwgeKzSv
	WkI2dRZEL5nxt7RLUoqFXJ4kVeo1Il6yg6mwgeXGN6rfiqiZhnzf9/5gisqLkV2D4f9wU0M4nEj
	0HellP7lt6JOg8zkszPCk9gwQeDQa+12BUtEQeiHhsikcI0vpxR2H3yQX71MoNql9MclN3hSpAh
	OyLMloLDPJ
X-Received: by 2002:a05:6a00:179b:b0:8e0:71f4:6162 with SMTP id d2e1a72fcca58-8f2112226e9mr366730b3a.53.1797479810289;
        Wed, 16 Dec 2026 19:56:50 -0800 (PST)
X-Received: by 2002:a05:6a00:179b:b0:8e0:71f4:6162 with SMTP id d2e1a72fcca58-8f2112226e9mr366710b3a.53.1797479809789;
        Wed, 16 Dec 2026 19:56:49 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:49 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:07 +0530
Subject: [PATCH 05/12] dt-bindings: clock: qcom: Add Seca graphics clock
 controller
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
Message-Id: <20261217-seca_clocks-v1-5-9ecfc2684fc9@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b235d83 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=3nnXE3CYK_EmFK0bisoA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: aVvfoqTdtYyPW7RTiN9_C4NajdpCKXof
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX5X0icpW9ebbV
 6871OPRIGeUQ35AN+Yiwjlw5r0TFk2ARPNmy63wjOHNf2E8pLXIYtFgbXzHRrOdEbCFzklJrmD8
 yhWn/wCkLEhYsYT1fA8Z8TpF/PZ8SDg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX/Thd5TQILamW
 tkrYSFAdlIIffV1D06V7ajQZd9xgD4pHiIQshmAb6wLoYVltS488gg8FlDMxPOy6M7yyG8kbilo
 moX5JBfZhipxb5m01roTa20t69nh5ngJAILtCUS6qQW7xDnSp5a9J1d2H6Z8Soc3marX/uTVBrX
 bVukvQY31DLDE5xG9i55A8e6GyEWkOhgtRxIcOjE7UDSWaT9Rjzq+dE2Q1wmdyriVubIZek0KDm
 7A6kpDGjOveU3gi5Jr9SkRnIkbmPu7HSv8xwhvPIKv+ZT0muy4UisMQozSh2TqNLm5y2QtWdag6
 QGTWwqt5pwB7BdcEte1SHv6cpQmsvl2MAAXjEOSacERdI7CdbNP6UOqDP9b5PNUTb+VtCsIx4BL
 4t8J1jeETAmiV98udBWJ98Od4+bBWId4iANlJ2mJiJald7ANEzXAJZ2bz7ecAaOLrqlcdbW4qP5
 ae0JU9UWFM/JBJAHECg==
X-Proofpoint-ORIG-GUID: aVvfoqTdtYyPW7RTiN9_C4NajdpCKXof
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the graphics clock controller found on the
Qualcomm Seca SoC. Seca shares the clock topology of the Glymur
graphics clock controller and reuses its clock-ID bindings, differing
only in the PLL type and the RCG frequency plans, so document it under
the shared Qualcomm graphics clock controller binding.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
index e62e6127b06f6b9ce947e9ca08ecdf2acba17db3..7a367fd69769cb329a77b0932c4bc2c06f3e57b0 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
@@ -41,6 +41,7 @@ properties:
       - qcom,nord-gpu2cc
       - qcom,nord-gpucc
       - qcom,sar2130p-gpucc
+      - qcom,seca-gpucc
       - qcom,sm4450-gpucc
       - qcom,sm8450-gpucc
       - qcom,sm8475-gpucc

-- 
2.34.1

