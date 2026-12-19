Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678861;
	b=rqWI2+Z2hM/swGfd3iGn5JTNmnIcz7cnpofawmvALBVEhCRLmaWAYvlu69DEM0oAqPMn
	 z9hOX+LYLNVAsbcrMNh4nk9iYWcV+8WBrWL3ILi5+qcFnaggJ5E3ES3RuATma0LJO5vMS
	 pwM1UG3tcUFBCU7iM+671/cUzZUyGP7HEfZN/BmEq0zMi0FYYBiFH9fkYk5q57ez0QEq0
	 ipJx4pbb1TEh2X/B0OPt+Gk/lgNDg04BXtRAxMIcbvZC627OBJxy54iZnGAQJCqmAeTe3
	 UDshM3tsvtXIKlexAbh0nlCxJr50u1yPhl3taKZ7jYznFc9polQ6N6wirudR+elwO8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
	b=W98jsvO6LPh3XtgRvdQi2xxzG4dunHIyfUTuqf+EbvBzKdQ6brVTkg+PrG9IlgiyrwnB
	 jHP4BJW/aPFcBpU5T6bCVBg0stNz6gODdz6VWmL39WX8zfpn45P3jx9IVFL0OowTfmaOq
	 xWGDFTQeoHpCke7h9ds8G0lDyXZLAGY5cutkTD7hOeBjlEq8msxkku7S7LIc7wUKnvy2N
	 zYINhfuP3wDFijmoJQUmHvMarslyL0vP7FyChPgQUklrDIyxL63VfCN4l7tOkwpENiaFF
	 EBchlo61aIgOORRqG5hvcOLe0N+2J5dHeBJ7ehEXcZiDYfYmDOHyvOSEEN9NEi4EXqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wy6M1fEn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JIqpWrGL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC483606A33A
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC483606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wy6M1fEn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JIqpWrGL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uAFN1805405
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=; b=Wy6M1fEnzO6XQeeI
	UZKotDxEgRVrwR730ydv1ytIM+yK0g1wEDnqrNWMCSnY/FtwOurUatWwoC7Q58Bq
	IxNWxJFM9uJoEfNyGRE4NdZcDaQhFSL41GAGYI/zfhFMsJzJRxeCQ2Uk0/v+ZfKA
	R/ZRFWhrfZPK+sy8eaPooZxMV4aO1tQJl1UqfKf6nMk6ElYow2z0oMTa2M9hxSPx
	ysVZ2nd/21nCcccrjDdaWsV0x4jWEzubc6L0ttATwjn0ObyBe5i1TbcSFq1rnce/
	NpqhL5vkWoWvGTdabkxqYqClB4NgjlAZobmbZ+Zall7CXrsxZrCnl2tuUJXph6a/
	TUm/nA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugsq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cf0da7f56so684220185a.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678859; x=1798283659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
        b=JIqpWrGLgH3tQOHiWA1HiazlcN2+yxVYYdMNGkIK0+tXJvak63B399HwxMuXCqwsNk
         mqqXeQJc9CcsVxBafGOctelJj9NCZ5OiC2h8+BOBBVMO2cOBk1Eq7opigBS/cYDKZFek
         iuPNshhtoW5zvTSCX3Zcmsv8QdcD35CBwVS5OFZkJ28x4RdgDOkwqdiwvYWO3SJUf/t1
         76CAaSJFWzvq4hlqX5jpIzYKhu9jhqgJMXjwYAiWicwCiSrwF75QMNtOIu5LYA3hnBZI
         j2H4JzmOgzkGxJgPbz+DFGKWnzAKeisnpBxs/kyE9bTJ5TTza2iDT5cRLfkIgjRFe1pe
         HRgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678859; x=1798283659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
        b=Cr/VFCkD1t9GgvgZIP6e9gCMYP0Oj8pUy2L6+Y6o2VUN3E82bTCvj3OS+Pa3s+NCUQ
         ePjL4rX3Cs8aOU1vQeNMcaLSeF+BSQ1dR3NYoqvvhX/QBisCrIviswlnnALJj8rGpg3J
         23WKhY4c3MJAjnAUWu/fkdycOHs2HnFt/mvgfw05quWda0zdjv2BsErbsG2bnuNZBje6
         C3NSJzXEJ0AGtj9kixNKd22N8FVUUNkLMFQNzMlqE6DE6NzqUBy/ErYmb3HNJ26OvUC9
         f3DVIgqpkYrbT0EhhUsg/UI2KY8GkpBAIGASQlliPFVoSgwhXVWq49tGqSkNf6XPSBRs
         yNcw==
X-Forwarded-Encrypted: i=1; AL+hErEQptRHfX1AeiMv5I1SMlxfjVAPhcJwy7uVQQKXl7Jk0bEDYDETiIiB8s1R3Cumma8qL6LCj3V7vts=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSvxppuQPq0nuseuNh3U693HriaURbWa0ZN4iqjGzaJ4POZUAk
	xAte+prmswZSw36eiaF4ppCfz/q+1yJuqq56qa1SFn9NnSu0GP5ZfKL30k2a8UZvEDy+Uht2Uqc
	klBvIUJz0KKuPLdnih7sLE7NmCvHr7Z+V1YpXGIOGny8PEsAi+86A1TAt+4LvZg4=
X-Gm-Gg: AZFdTZf2WdUNcWPYTJAXLt1ckvXDukDoSj5zCU2BFkZ/nVaUz1humgBO26yXs0Ac02+
	1RPzkPB8Y9bsYCIHw8xDNz85rdl7DssWz+Qg4F0g3TmlIGNChgOLr0q3Nshd3O/swdWUcvksZMj
	R9/xut6mYeWmhbNEyEAGHnJOD2lg+A1tmcYL+02uey8Sgs2bqixyjVreYdafTWp2nZDABv/wRcR
	AEUtu8TK9QD2tEJovEq8Ux6RASKGVq9L6h4Va4e3xG0dYBW3lOLIP9qspDAkAk1IB1XqdCqWnOn
	w0X+tlqOy8ku+FvN0p5a1deIxOAgFQaJFKi5rhUBU5ZuPjA99HKlqdAgxHLMq1sUwJK5/k8W5rB
	gwqI5InPZNpMhnx+JilLez3rzErUvLjKe6SJSNVtyLlkuppQlkqr6ln/x7HC4KfhsqkCNdgnnHc
	7hokLFjC44UeQQVEuhKgTOUfa72QtxT8GtvSSBuEE1/NzTHQL3n7wixiYR2MUaO6UyGSsSQdAN
X-Received: by 2002:a05:620a:44d1:b0:94b:b2b5:4078 with SMTP id af79cd13be357-951da0ba37cmr227204085a.4.1797678858957;
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
X-Received: by 2002:a05:620a:44d1:b0:94b:b2b5:4078 with SMTP id af79cd13be357-951da0ba37cmr227199885a.4.1797678858513;
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:00 +0200
Subject: [PATCH v2 5/9] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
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
Message-Id: <20261219-fix-8996-venus-v2-5-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1008;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HiuJUJgMTYHjcMJ5cQTAo1xsoxIurNXP6AcmiYWBgSU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb3zDBQieJHRz49EdRsvbt463uOFzC8ib2LE
 SlZiXML4qyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9wAKCRCLPIo+Aiko
 1SfyB/wKW00ApZ4ZbdrkECpwLre4lH6vAZtzuoX/ThDf/9+9jFH84iJ163GNF5BkRpNPZuZeRbe
 uDGXvdVVWvD+SdzMzIMkKmNkrKCtXKkvuorHXIRcfr3TogYt3JDNAKLHbvwcV+WA51xO6jjgYB4
 Vr7bQh+H8PSMdrsXsu6P8jatQnRn4gwYRvjJshk2u+Pr5m0KgjXJlO3NlIKkvYof15yJTuyyMaY
 gBDyaw0eqC5wIKGC/ySNKetIVKh4K3f9Z+UMeEF+IUX57UlZKRRTGygKK1auVdHaKeBCmzqt8ib
 ObPkE5xis5NLJN/ZDJNxQycp9lFjQuSo9GW0D1VAWehK6Z2l
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXyE1T3tXR+QcG
 /iZLFda4a+YPprySJR2w61xkrzy7WATrzX6TK9GRT4HQKP2/H2gZpm4MnH1k+7iJObZphQCDBjx
 wBhAT5W9fuGEGWBJcIONrn1FKEauol8hSMqzVC8jdyoiK0qy9HrMEr2+HU6vxymj/ITDQ1vcLF1
 czL0RHRj30LAF04nnAeT3Huu+9niSglp1h5mA3xkiFSNSJHQbk6Elyz5i8KFlWssl8E0yg1N/1o
 Iseoe65eiUCkE7wkcG+6Ds5GzeZ9mWzUFX0nguWE/x2jTohYbe7wk/NHE1xiApR/epMZIDdusx8
 5goFHZWoPfjYBx1zzuDsj6pHkLGouphfZjYBmFdw0QkeRMDAxJZHjXTllUsojI5rhzCaXJhWRcP
 JQSTEZJzXDLPgnzPp0QyqvP5oMjQpVaeApN1Cjgdrk8dPcYBX2XIjz4eyWBCPEQrZCOjWVJoGHn
 6+7lqZnOh5orYfM7Obg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXy1B2VZvqAuMv
 8oebFK9Jw90tLfO0y5Hehm0rnvW9mVOyj5mNFau2Jsc99ICJ38N6SbHD+AQ9bxHbgNzYUqPKuAu
 Grca402Xrav5T18sUodeOIRjdZdWP1U=
X-Proofpoint-ORIG-GUID: FCiHCMasI6BmD92rJVtxRy9vf3qmHZ0V
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b26670b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ye1-AQZY4pPdSs-6Yr8A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: FCiHCMasI6BmD92rJVtxRy9vf3qmHZ0V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The multimedia clock controllers drive clocks whose rates need a matching
voltage corner on the CX rail. Allow them to reference that rail as their
power domain, so that the GDSCs they provide become subdomains of CX and
the performance states requested by the multimedia devices reach it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,mmcc.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
index 53ceec9673a8..d1d68e2cb6a6 100644
--- a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
@@ -42,6 +42,10 @@ properties:
     description:
       Regulator supply for the GPU_GX GDSC
 
+  power-domains:
+    items:
+      - description: CX power domain
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

