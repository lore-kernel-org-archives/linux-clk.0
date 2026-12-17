Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479800;
	b=Lg83rsWWaTrP8se9p/cV6gYPYw4N6qeAoK9RE3MDlSYx5MwRdrQY4NawipPCcP2PgNXy
	 5PUMj3tRATqwTZqY9WT3G8ZwarfeIpr/rQjtINh/f8V4ZcLniVGvm+hkBIq7TIyJJj1tR
	 Ga60qYl1rt96iH4fTjoDWgYr5hez7ZPPLUhTYZbEaYusxjd66YQ6Bh8zrr5+aj6pROZN+
	 9Y7mODg/U/p8UyjqEYkgcFEZMZdFpfpgsFoRRyyJAFfq2/0mXiiwvEQQWdXcqYGIdkBbN
	 6yMcl0cTX67ZCnz5Jp/ps8s8I8KEeZD41QpHgGS/wea5UPBp/1BYnw8RJz7eJt407zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
	b=OSgsAItTTyf8SBy5Zv+0TqOJfHCm1zIt1iF76NRfBc6lCAZY7L7m/qeOgOO2Ftg6bFql
	 tJtKRrRkUcHlTGffUwU7o0A686fvY8z/9ctMTf4njLD5DEZk05yRmVJOa+oQgnUQNiQ0l
	 x9HHQwFtBSIdpyQLyisMOsgIXYy2aTcBbxKTRRq5uKtwtF+EWmjBiW/dpQQZ/nKW733SL
	 VxsWwd57Lb1jIJ7WpP/pgJPGmc0CjeRGMOgQRzTG6K95mA1BhDnVAs67qnVuZSKgXGU5p
	 1JwXzX+Ie7g7wx1qao8DWAxJCpf+Ua94rHO0Q0khmUxHMMd3hfFj9CtOV9bdBwXTEaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=StGZwY9J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlfJcfoI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C8B606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=StGZwY9J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlfJcfoI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bA1R3529026
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=; b=StGZwY9JFoQyUuFm
	5hM+eeUIB7efSXnUntbbA0s12fSw5l0duR0ei6Ka0tMKD4aEZ+A/5UbTUsTUZcLR
	hkyncacnZfGw5hJPPoSK1H5PLVs9TgmOWj1GtCNiP6Ae4Nn8EwvM8upkupa4sQ3O
	8ui32mJd+VTVUEB8YJLWYoCkwis1cM9K2PgGQNWhQOxbJBRu9i8zAsmZeEIdRf3D
	Zpn5AGZdIF2yVuZtpXkcuMPuiEYR2if/A/lV3BtG8U0pNAXxUC4HzWd0Vkjvy+OG
	ak6MFIMRn9hiCgAZMeIan2m8Gh2jx9EXh+zk/KIZcWzi4JjB95stCPTafUlc3W7V
	un1Grg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h32kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso290964a91.3
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479798; x=1798084598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
        b=UlfJcfoItxLOCLnOa9qWkbwd8t5kTtBLnguR4ksHm0PJWhjtv2NYgMuNt5rtthgfU3
         1daKWc63UMNGSaiJ+DWwQ30/h21ue/Cv6WoTu4t/uIKt97+O3i+ECOz/jrJ1gLvvnECF
         y5L6KAPsiNev9A45degFqqnRkt9ar79tqX3LhGclQMStBLCf0GBJ67+EN/mu/uJWRGGE
         tTA1e+LeHLtLOff499Bc56j42Jgi/vK7fWRS4Gv3eLXjAyanhpn1jjQAFQz4dq/c8T0L
         0mCkldC4EBGyLZtbwqMGjWjNUO6UqGTEjst7bXxCzZol++v9A/L05o8lBGnY6AOAIoTD
         RaMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479798; x=1798084598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
        b=WjItYU1gK+oWy4F58AlLXMaPgzp081sQjyt6nAIaWgAJaXiZMrgx+Ku5nCsTvjmmik
         nOUcSBD9YQYmqaMnJC8ehFa9dv9l9WBkhoITftFFTtBdA24yTy1cDmlb8tvVZWMLZRcK
         dusPOOIM3M6ooeKS98kdhqbk0sqx/X+8ctWfSgmcpqU1Nw+eXR5XONcmKPc4bCVgg9Pm
         sHfMDvG/DfG3Ux1SBgobZOPlUZ2Uf3+vl5DXr7HtzjkfNPUoEbKUKvnWtkhvFvU8ZkiE
         b5+HZZMAJa0zfMSu3i9kjprtgFuQ/E1ZgFufayEAw5decYbvBM8wPmo6QZbVTxhdWCcG
         m6jQ==
X-Forwarded-Encrypted: i=1; AL+hErHjP4bzSS7EhPw119VXJt//gRjXWHlNkMQ3a/Jv9d8KFrQE/SMtHEXP4/sJgaQhDL8Bc4T8WUdZn2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJpH0TimZBVox1JuIc9ofLlpx65pN1N64WPudd5t4DkeNiJMtX
	EwhHV0qIi91i8PQalkvJmOuiHWs2ufcwTauZ+lkszD+1VaTpskuksr6RyXRv544a8EwQeQv0sK1
	w4o0Cm6nnnUvdU4nrngtvLTPEHzk+DbcQFfgk/l/EHihfw/CHnINJJl0BjP607vE=
X-Gm-Gg: AZFdTZd8+reKfNdzKmjuMsKKkPemKXyqokq09EsibSjllBKyM/S8Zzp/zDHYP3J7i9V
	Jrs5PrLYiqa3QdIHR3EtwKxjMmbDzCVF63+hculPspUO3IRaM10H9DnEENWGiU02FZv9c66zK2P
	vqjEHZ571E8zQoe9EhhLWzMDhPu2SWaEj8VIvZHu8eGzU7FTRs6Ma2oowHWq9349h965b4IcDvI
	6Ddub4yhfwDcuJPD+EFB+Fw+9uuCul6eTHUl3U4i2wHIxEDNLYuLQpiEMVxsboijHIVbE+fkuRX
	VoLNCku6gNlUbhxER6UdbFPu5JIfaM/5v5eFbUAMKk5/zRhD2mOAKeAe6xRQIj693eQppwOAoJw
	WdO4vxFVA4jjG78GHiWec+2e2T+kBJy0PTA1xFGmLiT0YmzMOQHmNKPnVadQMS/v4LzTrVl7pqh
	zphNZvDTDt
X-Received: by 2002:a17:90b:1b0e:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b97021653dmr353257a91.67.1797479798409;
        Wed, 16 Dec 2026 19:56:38 -0800 (PST)
X-Received: by 2002:a17:90b:1b0e:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b97021653dmr353224a91.67.1797479797917;
        Wed, 16 Dec 2026 19:56:37 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:37 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:05 +0530
Subject: [PATCH 03/12] dt-bindings: clock: qcom: Add Seca display clock
 controllers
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
Message-Id: <20261217-seca_clocks-v1-3-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX2hfZPcv4RR39
 LOvgilxTWviLfxS8pENIK99T6k0sJ+tOP8LurSyyU8aHP7P8Q1XRjCmGxPvc1GBuVfSyVPQ5Sws
 ODIUg/4dtbnryvZItXzQLMtFCTrnt0KdsbrFR/tERZYXbo6p/umqUVap0cqg0MQvxAm7D/iOfId
 WjVU+D3/g6aP712ZXHB5KttuC+60Zg8RuLegqLQ7dSTxDA3adkKam7kQHAtbn8BgMHSUi4wgi3P
 XyUovzkNXuHilTbV31c2wnkyQXvAaxSdgWwbOaOu7oY2n4jETn3CmVCrScuqCSr7V3Wp9S2nWQU
 YnCduG3ZDpbJmQ7ovS7Ugv82bp1jGiaZ1HRt+hlZOs5IqYWJ7n+GZ9dAQGaV/XLYyAFctzAcJby
 WCMDIb52pXohTkWR0Q8s4TkvD0x8m1ArQeqqFQ9ELNdjrrylhKrzoKqaSjHbMYfMi0KvJQ3OMN4
 6YYr3z7/5Nhp3JYLnYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX96kSD/0jUt2F
 OnPZWH/F7m36d5RVkpy443vJfpU059jVfArwLbK+HYBwS5hvyj0PYHA7ERHAsZae8QE9YHURQAJ
 UDiGJVRyIkOZi/7Uc6zH13jt6Bc7Q98=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b235d77 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=cCJowmsVNp1gUWugTFIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: yzS2U8vEg9mtiwEE17Y2qi96VBuit6Tk
X-Proofpoint-GUID: yzS2U8vEg9mtiwEE17Y2qi96VBuit6Tk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Seca display clock controllers are identical in register layout and
clock topology to the two display clock controllers already documented for
Qualcomm Nord. Add the two Seca compatibles so the same binding and
clock-ID header describe both the Nord and Seca display clock
controllers.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
index 61f58fbd5bd21c7f36081e7ae066176fd19a5811..b9a3514bc599fcce6d764ad80598d2baa95cf5f2 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
@@ -29,6 +29,8 @@ properties:
       - qcom,nord-dispcc0
       - qcom,nord-dispcc1
       - qcom,sar2130p-dispcc
+      - qcom,seca-dispcc0
+      - qcom,seca-dispcc1
       - qcom,sm8550-dispcc
       - qcom,sm8650-dispcc
       - qcom,sm8750-dispcc

-- 
2.34.1

