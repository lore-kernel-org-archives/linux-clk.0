Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653813;
	b=GtjLNdAoseI/9zjegFGrAsIF/k4h0xLh/fMjMxn4ymh91e0of7VDtTapNA3QuACs9uaV
	 hnK2Zo4GY1GcrjWiXae9MlNoD6HslFjb6Dku9QYi4l721A24ixcTNJCxi5hpb1Ksnzqam
	 p/j3+Ue1q9uRHLM7kirY02F9mALNE5FPx4Oni97/RNbHhGQrIuxoKwV2JxXrB12zmppT+
	 GpWuZSfMLzmPYItVfD3PBIjbbP2hy3NAJ5ZVCGy++4YbMQI1rBLz9guXz/jgP9nXcFhNH
	 u7gPyV6MJQVUaXFUnY0etAGNVE/rcbYeUJh0Vvgi0at0BoAy5NSxfcU5/X9UuJQUbgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
	b=GmTodUUhcfpvbnmkvjL32B02Pg+bYo1Rjw6JAJghqhsx1ZKTlYWE6Hc1etooN7XUqmvr
	 PNARv9BonRZ+nd6iamo6t29oX9d+8FLool2DFeb/dZC3Ti1lklZX0UQdUbEywZCvB+sMe
	 A0zon8XQu9mGVoFI3w4/w0ZUy/0ZR3HDvlPDMepIPOjBghQ6pEwUeVhbiZCGXdPgS+lXt
	 6WzcTs0eHeUItLV/MjtmtsegpEc5UV71ifMFx/bFrqk+Y9NdhzpIbN0wT9yQK3RO/Ux/t
	 E5MfYTbPznwzxMS840X/XTvSmMcRtiefhpNAFJ0jHrg4MWbWR+KEHfA+0TxXFeCbWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="epM/H/l9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MehqipYR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E20F606A336
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E20F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=epM/H/l9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MehqipYR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3jfXd3228370
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=; b=epM/H/l9Q9hBbksb
	Z7ljspfq/AYrro1mAM1KB4UJdDed0/U0zmMyAbqmQEeajxq2aXddmjUURj+V6wGQ
	tsynW1ltDO7wq2HUitkQSp3KYvViC/Fs8DdYJdv/ZRnCkbES9e6kAcgB8xWRRLIQ
	Pp2Rjypl1p9JMtt1IflUwiHr53n5fjxIOSVUJG+8b4WGylkFRs2BwzrquM0ihDff
	TpoU8qWMA3VD+syYlnLytUSDY9VwTE37kRhjd5FzbI0A4DA74bThQDoA9atCs4Ar
	RTYFgED6b3GZoz0ltglT03n2NHAAr3BMJZZ3W3zhXTO8yqeBNlV1TeY5qGuGVnnJ
	oLyTfg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g1q4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a66so6217254c88.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 20:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653811; x=1798258611; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=MehqipYR7ZE2SHmV7mncoI/nLLHkbR74yKKK7nT7kz+/trTJSO4BYcVdvq0Ryd3xDF
         LKA4RB18/x0mkRoipvv5UvXj9k3m+6nW7abwAO+iJmORBSIY6cCOaImeCeyA8zFztmGY
         GObEXbbmO7en/MoQsKCktv5fTnlDq2nUfwXXbwwDWpfwAqd9ZGt/AY0oYpr6Z9jGT2rC
         XZ4fH/WsbIeHMryXARtZTa6g7/LfQcwtOFq9vRP3kR2WvMflkHg2Sddfo7m4+BnefqhY
         wTIxKDei2C5Sm0zu3z6u6HFZVbxKbJsiseNxXPB0LwzUYBuVfZABVQBJTYeTSyQ4M2+P
         P9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653811; x=1798258611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=sJ5SweQVL4OLuYO2B7DRcue1rMF2tpsAWuHAvlzMWXVhf1NvrsniZIdshaQctUPlID
         poAgYTM+VLfOgPwiscxk432HtD2A/+FbPN8wtkQyedm1auieM+jJQdjVVi/pPQO8bsAb
         0CmkZDAbk5kAJ/3rUQP4wYUUnJsDT1R5ktRALSTD17ePL8vh0RLlBcqhVU0WZpDLkKiS
         oQitsqGo0Kn90MneeRqk/Kx7+64mneEMfUKtVDfwyXmXg3446s1eSvokHHJUX4FMjieu
         zXeubHDoy/sotBgjHehh8A0/kBr9RD7LqQ45jYw0XQEf3F+Rad9fVGD/PQyNOzsCw2pf
         CaNA==
X-Forwarded-Encrypted: i=1; AL+hErEzdXSyVPdZe1A09xRvhsbRHfin1DrWMTpp/F3ctcUN98dmyc0odaYAP2ccAvvbs7PIcLyf4LDtJhY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWbvjON+wgem4Xikv67ulb4VvCeRHjOepABet6k+YV3ovSsyQi
	7MhgQB1a97AgEBhR9Nk+oDTiOsOHoy8k2Al696CuZjiXp9IpD/URwg1ae+V45YNkGzDtGbAafIO
	xDLblNHqVGR9v0M7znaRIo90IseHx787trkMMJ6MLDvGYmLvKrlkVMgh+jNWw8Sk=
X-Gm-Gg: AZFdTZeI6SXlDJo9DCuQbxoo+uSmlQKK8qouDC++/b/mhDt+ywkcVL+D1NntEIAW2kX
	Tm6EtfvKUs+u80ftmt/jdaZKlLclrdqxS84M94VePfDNYQXcjo5pdgiCXAZAoberXdHli3izg4s
	EnYuMffx9l5+O1Z5RKxTgTj/q5cPV43u7LK5Ys0AF+b5x8BjyhKGZms0iA9xUKgn1BPC1WSITCW
	34zvNJfduQRFA4ffYa6sGOVCSlTHdbANLbXQG1omhawAQSFG9UAX0lEbJaR1yxtCHvlRPGTZjVN
	Y+BkwytMF4hIgt52QMhkaSxNeW/nfJGPPzHhXMkd8GeGzYagr5mrnObCRGLTjo3xy9/TouQ8pLB
	o12ThWJtFGHsAKfjgDgZiJi5T7bbcOkmgADeUUX9vLf07Zz/2XnsmP8nR01JoPAz8HrCv7GoO4b
	eN2WB0vAf7o3iVS7FidledoH4WFc9h+xWRkd5x58dbcn1Eq3apyQE/Sso/9mSzP4GZ2mvsdedFC
	63dKKwU8zGOuDOS3g==
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320122c88.24.1797653811123;
        Fri, 18 Dec 2026 20:16:51 -0800 (PST)
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320069c88.24.1797653810571;
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:33 +0530
Subject: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: RwgAIttvGOXRtEuVGv4YIcBOKXiOcTtW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX/6XWZ1soHsYh
 c07o+XnoHykVcOLjOwfcmJhanDd0WOWcFuGmAifSMNL1c60bGKetNXjPWYJ8NZVr/GHE1Ly/WWe
 +SzbB96tDBICAQUAGxWfXtlr9486C7g=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260534 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: RwgAIttvGOXRtEuVGv4YIcBOKXiOcTtW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX2P09oUXof7OM
 xPRjIg/CjcbDGq5x+XthZO6+D8COK3yxAxceQ7jA3Yann/2SuQ9AiMEIBXa789pOW9JtY4Hpy/m
 2XHTMPOBCWqAF/b1xawq5nQDUBmbhazo68WG21tJs6wVfQQu2oLwM7sLxQNoDu5NBMkXQVpcOc4
 InSrxlwpMqcUkpqHuy5pkuov1FnRhQDRm0KA6PsJu9KTZaSGbuVxhNeYqWXylD5E88L1c60kSZq
 EHmoS1My7D9+oUBAaSR9ikRoV1cNBK2V4EgE142I7ldoV3JDAPIGD6I5/A8gyK0sShZYV9kmrKK
 BTQpBVrJioSlUSWZCKosKGJ6BJiEwdySjaPjRYUCPDuhcw+adVk+EV4fick4qvp1MZDtLb6kwwN
 ChrF9USNIPFpX6sLvIDuL9antNPI/dH5mPQLwl9oAUonr2o0Xhc9rrYeB5ajlgmg6NnYvKAqAKF
 wMi7JzGkK67HncGIHYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

