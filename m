Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589790;
	b=mZ5G62xFqEJlCCHsw40Lwpz2I6nRs+zCzRmW3tBdgdfjj7J5KX42Hf6f43WcLX2vB1mf
	 8AIsmpfl5LGGT+9umTx2o8jeHusSRc0hkfyyFAb3GfBrJPbIuMVQdxSLAE9kS5swf0WKq
	 qZmd/Sn3URfMlMVxqZ0hU5LFDNVK/5s9Y7GwImUqSVw44nC9LUyltKjV0mUWf8Kcp96bF
	 OravvAOMHNolHkhq9/Itg69q7O9UwvmFiZ+cF8d6DLK945JZ2s8zxoYflq/k4Hlng5k74
	 JwtKO7HPkjYNms9PTwnOlYs/rJCh3CYH4Qjp22kZCWtsfOpmtIYOMyiG9tCf0VE9BWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
	b=d/nS5X+xgkcrnEvVobfcIEz0bBW4P/quCoe9GZAe704RYu+ThF/H90Wu+jH3mpii0LmY
	 SBmMXGP+SP7mqCEr/SzVvpjsdZsR+wZp8DLhCdWpEE/2g6joqmefJu1fqYnlvFGWPI+H4
	 wuoJOxu2hL/wtaxUHkndXLUhQfvoW2EN9KuFAqtG3Ya4mGa4APmKzszEf0IBl0+HBTsaN
	 o7yQ3wiupJiaIrfMgSbkoKfcQQ6U6pbQWbQpL4+5UyS3qPT5F1BuNK1UiR0UWOTEE3Rod
	 mE1BPP+C7wVwqLgc9CM/UoxwBUm+2wo4lakTmEXDKc3hBZPRY9OL1yyozIKOPkNx0tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JPU6obMp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGS7Rl7t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B558B606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B558B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JPU6obMp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGS7Rl7t
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7xi479506
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=; b=JPU6obMpwuN6Yigb
	J+B1Gu0o+/UyMKUT64zGc9yZIk6n81hnkb7DSYiPLDzHF2ZRGWCq8eJlA4tq0Mi2
	nso2+nh76P3UEUSCyeDCfv9WqDWKlKrL/Q0wkpfF1IAORUmgSjfDmUT28vPBRptS
	/tnPW0vT0c2czb5jzcjbbaFb/XMTrFtC1ieCtqZUYCQBb2AiZmoOTqfRmwRN4Amn
	KAtqVjh1FLPBerJynL3oflrhNa3K5fJmLjAgYBdop2sqji9x6lLJDWiVvYBSxnoV
	IW7IAvF4Axhrm7v8ynEK94GNP4YBSrt3WWguJ1s0SvTBLwTL5KPnMYhuosemjaf9
	uHRHcA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb7ga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso446417185a.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589788; x=1798194588; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
        b=hGS7Rl7tbmpLYXAiuXrPZkOhEru+G4vY0NpOpe7r64SQyUJ7lwMtEoGEA7/Sd4+IL/
         YNNg23mn2XCjB86BqFUFGFI4qyqYnj7jZNGiJ4vFbHPgr3ww0uyZLGUBiNS8BbcPQ40r
         yNTVeVfXwz6MfQtXhGhU/WeOtgbxcfC+xB+6oDgue+iK/t3+Ur29ijBHHw5wCnLkfmxu
         k3tOXEIy7eCISAQp4OTv7zBS9jzFU3Ai/Oa3QmDUzFXD7YeyqBTIrfJ4RnY5l/Nde1yC
         4HaNGZWZos8+3ox4VjWcTiBAm7ZsSMb+FQ/ly2nO5hAeNFVmuX9yS4zUG0V+Z0Mz+O8F
         Jf9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589788; x=1798194588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
        b=ziGeOu6RSLoiBPo3jJ4vPxoBOcN3b4iDNd7RaZ8gX2K71cgMy2JfKniq7OyGxQ8Bsv
         VuV8KAMjevvo8Ei08db3c50KqGD1kneG+qbVIkkYKmu62ec5Bit2rVbUNGAd0Oagil4T
         dkTzLpfr7G7ZvCV3dKG51eaBbPyxpxQVDz5j7PUyWUKfn8pQW73gB59Vf611AW8q1uTf
         JVc9g9eO7dS564jN2kJlIGjOl06NefbrFJEvP3N8BndibNPkAD+Goj8fIz55/uR/9b+v
         E7gZtxha2yk9cT5h0K5CEGROE6zbvEQVoWV7b8JGtkp3TeHGklNpe+AuuJa0SLn/i2Mj
         oerw==
X-Forwarded-Encrypted: i=1; AL+hErGtCKlmOrICD0UmX/ig9C4pexZmqUMkgZm0xH+JmmS+Tia+YPtQgNtMZtV0eZW74bRRKQs1Btr9csY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnV7+1FNj2ZYPljgJgYaC9DCljqK8AJo0YYyywwDiUdB+MK6o8
	tCfJOxwK1H28nU/hNLw3nL1as3ZaWqMzHI1Y/jSai1vH+6BMiQpgPfR5l8Q2hNigvWHxIEh8slf
	LcXkXDK9MYP4T1q/jBYx9aL0bjiynHn/4E119do5CM7tOfL6RkIuYAL3PmdK9WoE=
X-Gm-Gg: AZFdTZcgSANoFvwtV6zW2a7lDMXPeR8vZxZ4wUsB6+aeMrxLQCFDcQ+CZFKqUf6zoS4
	PNJbXGbcBF3iLBIm/9XHwOy0et2icuTOajHStm6Q6hP3bkkQTYid02iQ86s2e2bsIdQZ9mVlqiJ
	LvBNY7RfVOiyhSDXRcj9cwIKS3uBrKWdek+WW+8yB8975qtYeOrTrvZxhToOsHIEN5OB7ucGcdX
	kU7QiITbMQPkY+CrlnhbO6YCHhSHymWlzMNcfEZhUnOA5Tg4JqxXSv1OayNsLCERmB2wK/BxCvR
	Irb4sq8CEE6icK1/GUsXveqgpRbe3YJ2Iu71QCn9MXNHQ4bt3skGs0Gm5XR0iCQGVFoVyIp15kc
	/StuRqoi3UlpTJOEYCknrpuHUIAUQKRkBACmz+UTdOA/Nk3uyQj23gA14+KpFmvlYYaXjhB97Bq
	YZl1okc7Z79ujb5xl19/pqXhX/lm7UQjVe6APCJ0xaHzmlLRvc6xj0ynER5ntHgucUex3Q+dE0P
	A==
X-Received: by 2002:a05:620a:1720:b0:93e:f9ba:6902 with SMTP id af79cd13be357-9504b60b62amr365176185a.9.1797589788035;
        Fri, 18 Dec 2026 02:29:48 -0800 (PST)
X-Received: by 2002:a05:620a:1720:b0:93e:f9ba:6902 with SMTP id af79cd13be357-9504b60b62amr365172785a.9.1797589787547;
        Fri, 18 Dec 2026 02:29:47 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:46 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:37 +0100
Subject: [PATCH v2 3/3] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-3-b2c23a755b4d@oss.qualcomm.com>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=908;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=SO4vPC4iAOEalNB9juFzWDiYfoyKbZHu9okxo7RG1DQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsStPItTQvMwdodt/QT6jAzaIowpBQJEAhCw
 72XcdhbXeCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEgAKCRAFnS7L/zaE
 wxH6EACrFCxGTDQUWVi+fvIJqgIskLX54S/iwR3NDfP5qlSNuBRivKI45pDesLwGwsL+nEH/RX4
 15078TZsVWUiAKfVU00S+DuWtafhJcUrpaSQEj4cvzbhM0jO0XaFluSDq6W83whgzLIbI252ugR
 ProKal0nmC8gd8YSt3k8517h6eHx9YCjV6AaqvIR2fGM6KRoJUh1bxcElenXN7BhSwiPSQXx8OU
 /M9tgI82AJfw3iinlqfCV74WOPZ8YPwcKsrBkhD3Fte527JpA2S1VDuCJcw6mJWj5Col/PekrRJ
 h3VGQ/U5XTBBXcX8yDMZcaRCg8xxxhI2SFcwPfRHov0FWj6oC2IXWZ8/t973DkzP7Ml9KKTZIJR
 0pl+aKJ2H5yaW5+guvkCp0XAU3gGyTKp+CVpVJKJ50b6zr+vt+3TVTb4JWEPFP3GDffot9ozWpF
 U93lT/JPQ7+aWsDOV0vp6ERyxnRU/Vj8GoiTKXQjNYFCV6q56DMjiMLXkm2WxxtGKSohfgZHc5h
 oL+M1xjTGwfsDhPrAvSnYc9tno1tDeljqiPeOc0+4A3m7v0s/6pV/4k3dFMOQv/NW6hPDODAL2u
 NG4RM6J/xtuBh36Z5t5pNphN53+vg4k0SQkLAmWL6rQYIMQBUU2yt2QF+89vF9c4wgbGrCdbChK
 KdLhGEm2R9FEj+g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX/n94h/7WjdCg
 +8pNsjScNYzeximPOu3MoAn0KrFejXfYdD7H+KQpoZfSl1s6fPK47vjpM95inCstWHSpVUEhwK/
 FNhd/UP5txqv4Ho4TZpRcp+zj2db9uISWpMt0Vvj6mAe8DYvg7dbQaFtcE9IwZe/TAWeXdydav1
 IN3Vb8qB3zoaHPlgrI37YyHuEwUtVnqS6fK3Sao0rJ//Rldn/75wgJXef6MCKoK4Pv4wvpa2jve
 mXne4GTNW7bnXQlF5Ae7dpO9HqS6Bfkzv/sel1J59DWdk++drK4zvY3yiFtSTq0MxLOYY2JLcn9
 xsyv/Up2zBPQ66wENGPIMUN9gonw1TInyb/Jyj4tluXvUshFjKAGd9CrgA37S+zVUvtCQ8kL1Zz
 tHDgKemhZVaeUlDcm5+jKYWm7tT5QmJQMP/0HD2+WSB9Nqll4wl5NxTnueFsX5KpZjtheMRpDkf
 QHe/2m4QnHHA5THo3qg==
X-Proofpoint-ORIG-GUID: 82l7l68QIeGF-5AUI9XVAGFpaL0Scxt7
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250b1c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=qbvXIeDiz7mJ_XkFemkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX0iJfSQJssI/H
 VDNLnveR07WtHhuEXZk03dAQeyMGRDGx6CzFzhGBRyCEYubuxU/MzJdTKOMWFH9L9c9PHbfk+3K
 BcqaLb5D/rm982TU0Bf2urYGE/SDPic=
X-Proofpoint-GUID: 82l7l68QIeGF-5AUI9XVAGFpaL0Scxt7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

Document the TCSR register block on the Qualcomm Seca SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
index e8a681b5e6ad735e67dae93cb6678730f9ac621e..9bcbeb7a932060166bb48804cfcdb06d634104e5 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,sdx55-tcsr
           - qcom,sdx65-tcsr
           - qcom,sdx75-tcsr
+          - qcom,seca-tcsr
           - qcom,shikra-tcsr
           - qcom,sm4450-tcsr
           - qcom,sm6115-tcsr

-- 
2.47.3

