Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288641;
	b=orO/XVlB7T+93g5di95XQUKRDIq+Ppb3mUGgbb18t6nLLiqpXjPsWRmnmGiLOzAdkfl6
	 rYj/jxWmV0mVDf22fkJKbUZYt2hF+FuqOXlYWWgXfAFXZUir5KoCwTU6YN9XcIzxKyNhW
	 fzK4tMy+mW/If+c7G8YvPL5Nm+w4uncgQPWu2xgn0RY8yZnetOiS13CBxCbIvnAiCbt79
	 boJdL99H0MTkskuxlOYrEEDdBehvyBZv3nTUDs7siMJ/+mVGqX5YTMu/TT6hEZ6GwL13j
	 H6N/4Q4CK4th+rqzR9t4JyLl3APxX3wvu49rE9ncGzsEmgv14M9xFFV7wewntKWi6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
	b=n1cZEFd9b7/ffNP00y8B/KfbQI5uq7fIhNtxALo86mNgDLqBVefnDg22iNglISyYEbKF
	 uDFMM0bAmw+lopywGabERE1zsaCadZEgj7OmI3uNvcYjFAa0CEQy+54BwNoKO4cIWoY3j
	 Jv5TjQEKcHNG2aNg6a3+4uAgQlXd0TOONsf6FMyaTvJw177Q2l1EQ2aOg6uyPLQyRkRQH
	 wtTW86PXkXOVoCggumXJ/aigX48tiWnrMZD+QL0lRoWVYRooK5vKP6MgQYvIBC7wDeIgB
	 RrJw595IPUVNfimLJYmVk6TcQN1RHYUoGroqhyq+XgrTeGF3pk6KWCpE/anHqgBaBDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EtHDuspN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hc29O15P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AC1606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68AC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EtHDuspN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hc29O15P
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k8FF3897306
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 09:04:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DFpeJ1EVY1CzqppHFcLqev
	R3js591D4Y5RmJCIXfIcA=; b=EtHDuspNpky9RMheWdYax7x4YvoHddUR1SrUo9
	PnpayLXnG15J4RsU/9z6J9RZOw9M4P00hXvER1wmL9b4ebqRTLG+FDpxjNGS1f5M
	ylismtjYkuMNNYrvI1hhvsTZwr7ZFJHhSu/euPS4aSjd7oxWFed+pa/QIBNHarRX
	klGvkBNAUhzx1VTVbAc43Cc1z6arKmeU/Tkyugyh95+UmUP/io3YXEHbVrEMk7LM
	0mJytFP+iblsWW0TdTXrSpb/SeCfPlXUk/0ZegB2/gO7/oZmugAFyH8IDUYrK/PL
	twKCt4wga2TqANACIlU0k9oWIf2UtHJa0zpHJtRIqoYl/Heg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr740ck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 09:04:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so1511400285a.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 01:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288640; x=1796893440; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
        b=Hc29O15PIU0gHfDcI5OmAsW5Iqim1LJkb6YjqfmD4I7pyK/VnNjrqktW6giLtll8d6
         UUsO/PqAUJGzCUEH+4WEzaX+v7g4fj/QbxiPhoegWNCLFFsNoqAKSV263yBy5t5W3NdJ
         5m0ZY/syhryoJfDEG2MPtXwFfMODlpxIlx8obRVIMoECjEOEWamTXRFJ2OXIlrRK14kV
         wakNZcYE5V03pNpQsSGwlieIbA32jLdLlhJQWgF+koJPEsQhz2phSfYcgrT87GzryNVA
         8ANiS1Y+WXOS7zId4BjdA5tUQ1Yb4TA+mhrzkbEpI3rQoQvV1PPjOKv3PRyIw3Q+Y0le
         +Ipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288640; x=1796893440;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
        b=FQ53CEo5yK+YCZYDJ/FiKzhOpTQbFeNlYeQCOjkvJSVZD4p24DMBcs8FxqV/VU58Ie
         sVihSd+ZgOkAB6n/wnS75OxbOWWp+194hS0DrVhccMQ6GHKS8N9KokrjV35V6gFaUCZk
         tqbqXnBNDYjRcm1RAKBtaOkrkynxOKaxFJt+WZzfNK9TkR4KMEfmVLNV06+cm9nuBrKQ
         rZ4G3UQ3BWYEBBF3ntG/SEzedi823SS2A74DTgJps8lpmW0Pe5ENuvskF+Yr5UXfNOBQ
         pzXOstwfaocGnlWmeGrR7slrAcc/N9wRutiPQLp8833YlRRlmiDNnK3lopoZ/kBgLIbR
         USlw==
X-Forwarded-Encrypted: i=1; AL+hErGOjNKX9clAZr3maHTcoU4HZR6CGyaAcAJfyb6oAkvHyx7vjU0M71exo4D3n/vwcyT0JLPeaGXgPDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eioH1dwHctdbDaXeCuz+Mr2MCTgFPLacJlZz4vssKK6/ocGaJ
	FyJkTe+D87tYyBADzytjTxOFuI9nY/ixoFwVLsD42qLBPl+Q0ZncTLw0Fn5Spb2+SI7Bb5mglAe
	PCoBSxbdkGu9S43QvZnwiXZpmPUw0WOAgf0J1wHGEcLuY+JXLyJTlCqnqvuJNiNw=
X-Gm-Gg: AZFdTZe0rkuBGoALAqg0MDv2cYSmKDLnmwhHdCOVAkxr0AAGOOmu3KzV6sE7XFhWTsW
	HSmicFpzRhM4Qq6nIwNJVDIeodno35oizk/fy7cpsnxmSPEJrK2874kxyd2U30F0ENr6tnpqOZi
	u5Fn62msjTZB7dlEWfHmJAFeExIUHnjykLgE7o9opjI/WMzBOCposqk1jmkgCVxBeoRmaQYksTO
	htQ5ShRJkIOHcFPWP0mVc+j7vQYHiX4HPgcz/tPtw6sxF+E/PSdYDO01hcBEMaicU75DZnkpjaX
	pE+LGoaZnPRS17OMKwuH0Yeobl7W4zlQnX0sLLzoKrByas8bCrN/VpEXavSPpwRUZSPrtYajIkh
	CqtqWG2uVL5/MU+Cvo/LoOjOauv8VAe5zQkaPHTq43oafjDihx7O2sCeWMRSmjt4KbJPj0LmiJR
	XeqJZcZB55F5fbVGF11etiv4jkm07eJXl5ga1gp9Op5w==
X-Received: by 2002:a05:620a:410c:b0:94a:5241:1e with SMTP id af79cd13be357-94a5241407cmr1876139485a.1.1796288634753;
        Thu, 03 Dec 2026 01:03:54 -0800 (PST)
X-Received: by 2002:a05:620a:410c:b0:94a:5241:1e with SMTP id af79cd13be357-94a5241407cmr1876134885a.1.1796288634119;
        Thu, 03 Dec 2026 01:03:54 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:03:53 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v2 0/4] camcc-sm8750/eliza: Declare interconnect dependency
 for TITAN_TOP_GDSC
Date: Thu, 03 Dec 2026 17:03:34 +0800
Message-Id: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGYwEWsC/22Myw7CIBBFf6WZtTQMfUhd+R+mCwRqSaRUUKJp+
 HfHrt3c5JzcnA2Sjc4mOFUbRJtdcmEhEIcK9KyWm2XOEIPgokdEybTyWrPJvVnXtdIgl5PkCPR
 foyW9ty4j8ezSM8TPns74s/8qGRln4jgY0Q+2aZvrOaRUP17qroP3NQ2MpZQvPR44Z6kAAAA=
X-Change-ID: 20261118-camcc-fix-5548d108f801
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1959;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=Mbhcq5qyzpt1sGNtrKEchg2Q3eDZUIYm1WQ1CcMESbw=;
 b=t1sNvpS84rvwDt8yGCEqpCZ0RlL2I25w+kY9vgCsoQiV5/e32pE4/cqoa4pQY8P9Vq+RePAtw
 eebX1B+kNL4B+qA1LA5z8hIUJxcLxVlC31OQh1a5Sn/fixfAtPyqitl
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX+R32ufsO5ztN
 ZkPPE2ZxjTVcjxml8Oq+f0RV8SCs7D1vP7xud6ZbR4XeRxn0wFHAtKlAMs7BPgxXplJMNGNdNnq
 pkMIeM9G2p6ZsDJX1ARCFu88bUh8kjk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX+vq+CbKdWIi5
 0FAHfBIj8+RibO36oUS6HQGGIOkwJk8tczOVEoH3wOAO7thcasDF0wH2xIBF3j3zE7IJyJIKYUq
 Pf3Yb23q9+opSTmYQdi/GHLjty2yQAHQEYBT7ofaMOIlbkCCiTvshiLM+iv7FyB28jNn0ERVtRW
 SzQgdP63loDN3CJNuUlmKxV+wWW090uE8o1j6drZ7AvCUQt+M5tAVY8M0OgTUPd3ehDfQqnOoDT
 cWLPKhZxO6QCHPsupQxCinST04FWKGQLihRw7oT9LWpw3zSjkxoty+sNIIiHd92KzNu3JWaN6Lb
 QcWj/NR6X/38iqotjHHUQnZsI/G39BD3XKxgUy1I0ZwOEk12IR4uBh+rsuVw68kBA4yBBYTaG1p
 TgvuFr0m8rzd30jlV7NDz/B/x9ONcPikpEn82blxL2tIMxfTnYn7ylW9asCvBY8KIA7MAZiwOJq
 Gebkv9GYgLAD0wiYc1Q==
X-Proofpoint-ORIG-GUID: H22UVud0x-ccOdISq_Mnj91VYQ68vYbC
X-Proofpoint-GUID: H22UVud0x-ccOdISq_Mnj91VYQ68vYbC
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b113080 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=7Pf2AV-a0Mu3ELrywaQA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035

The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left without
any client vote while TITAN_TOP is still on, MMNOC attempts a power
collapse while camnoc may still be active. The collapse then gets stuck,
and so does the MMNOC BCM, so any later bandwidth request through it times
out in RPMh:

  Error sending AMC RPMH requests (-110)

This can happen whenever the last MMNOC vote goes away while TITAN_TOP is
kept on by another user, e.g. when the CAMSS driver runtime suspends while
the GDSC is still held by the device link during probe.

Fix this by declaring the interconnect path on the TITAN_TOP GDSC itself,
so that MMNOC is kept voted for as long as the GDSC is on. This uses the
GDSC interconnect support added for the Milos camera clock controller [1].
On Milos the missing vote prevents the GDSC from being enabled, while on
SM8750 and Eliza it shows up as the MMNOC collapse getting stuck, but the
underlying dependency of TITAN_TOP on MMNOC is the same.

[1] https://lore.kernel.org/all/20260501-milos-camcc-icc-v2-0-bb83c1256cc3@fairphone.com/

---
Changes in v2:
- Keep the SM8750 camcc DT properties sorted.
- Link to v1: https://lore.kernel.org/r/20261118-camcc-fix-v1-0-279d269e343b@oss.qualcomm.com

---
Wenmeng Liu (4):
      clk: qcom: camcc-sm8750: Declare icc path dependency for TITAN_TOP_GDSC
      clk: qcom: camcc-eliza: Declare icc path dependency for TITAN_TOP_GDSC
      arm64: dts: qcom: sm8750: Add interconnects to camcc
      arm64: dts: qcom: eliza: Add interconnects to camcc

 arch/arm64/boot/dts/qcom/eliza.dtsi  | 3 +++
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 4 ++++
 drivers/clk/qcom/camcc-eliza.c       | 6 ++++++
 drivers/clk/qcom/camcc-sm8750.c      | 6 ++++++
 4 files changed, 19 insertions(+)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261118-camcc-fix-5548d108f801

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

