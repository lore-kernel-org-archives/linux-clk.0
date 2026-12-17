Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522774;
	b=kb4+cvYeiVQLcXENt6DR0wSATsPwSUXSIY57rirAQKjwCMfB2YlKWGApzGoU0R/SP/DE
	 t0b4gG6d94cFsipueOZR2Sow8w+hE6WMx0z1R2GqwpLA9lBzrX2XtqX+0ERuBbO883CxO
	 umu0vIayw2aYESl5Gvx4gL4JeVWKBDsiAAyva4EVTY8d/2ZI2XPRxAGVZTBE6dxLlMwy/
	 EP6u8A5HgjXTcblHxWMVzDEZH0i4ZoVsRHfOOan+7lQGZvqaSsgg/ith2K9cd9klOLLnQ
	 7dqSjdZ4pcDCIzyYbyq2kg9hAIN3xeMTgALa+Xdqh81LYz/Ar5RYGWq8yiCDU5Ux5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
	b=C1F43hOFLkUGbnI30mJn9WsyLJ/KDqJU3TjkjpCwoDc1iR94ryTbgDvuZ28hetxSoe0u
	 URy8+Ouj7VsMO93f2dsr+qe1Wb+gV3XLoZm28mYk2IWJhWLv4l8yqvgSlsxR+uTEhSTWb
	 2e/0dSNpBXUXEAeSf8RuNzcWKIebbemoG15h1YxcG00+GaYkKqnD4dJoRTT5v8sYKLODX
	 MvYpzNBi/x5NOgYiaTxezaHykW2ZfWveyJEeElNDWoT+mZh9mb3IQUJKarSmZBQ7W2NRT
	 iR7QoMeUR0rKNo0epgw9wvv7sq89ByxziSao58n9korIavQMGFOV41LfdevXZo1puMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWkvXgvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGEqLqpK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAFA606A332
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DAFA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWkvXgvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGEqLqpK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFccrh2503778
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=; b=XWkvXgvSEJyKi/IR
	06huEvPlr2RfoUBFlomGr3nto76d/+K42VDAqXVCDCaP153BbFA75RBawxftjWoF
	RYRVby4LA1eJwrKZ+HimBTjS8o2yFVw5jvJrSCf3AodvB9Hn+yNzvhN0+o8jK/1A
	iSu7quO3ZuzpZAtSyVs9n3NqCxKuFfhTvn/YgLfT+/KK78h4B944DZs5IHo4h9hQ
	EV/IfJpiN88YiDXnmPDsudBUjkhlDgaVUXSxq0E3NdTm4ypyqXls6GND7q8miaQT
	q0xnOp5OU9t6IBiCRHHPEQ5/ENinOYIiT59P6CZWyijFi1hVb4LYAezjwm/5uc+e
	1Cvd3w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxtd2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:52 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f045c61671so787429e0c.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 07:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522771; x=1798127571; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
        b=PGEqLqpKobfb8ksIC44iRTvMuUoqabNQo86EoGIWPQFqG6PGXgyYKFls0u3vq00IGQ
         sHbiS/qKSrdT1LgKFmGjhT68rt+9FMQoy5kY1ufolS5SglhvvY9sgsDrRUX3dXVgFC3A
         4hONJpnf8RNQX5UP6SOt/UrpfW7OJ3Y+RsYICTABnKBpw1AgtH6Y8zFw3NZUcZGFc8iy
         HTyctRsskiXmKnXeS+BV4kaibFOMnm83369Q9BHB7u9KMylfISpIHfpcjpga+mCkdHKf
         wphaR903v2VOZ3e9hj+atBrmFx2Odk22RlZeoPlHspjdCMSVGZJl0Tg5FyGRp2QSlmlX
         waQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522771; x=1798127571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
        b=rqeB7hpq9RGOBzRm7hDVx8Re4xvJ3sQHxlmSYu6LWLntVWQDms4irKC6lawu8tLM0+
         vt7EDNGOv0z5rzLb/8sDfWDi6T4m7SQTC0tB+Y4cNIFNNkzLfBQJrLsFEh3/Hu/0FFH2
         zmQcrf0z5WL9bktn68F19qDYksuawXubrIo2yDyGwCaL3eLcRMNTEvnwNTPo9LZ/ugMM
         vfNf2F5CjwQRZDp+zInQX+EjMAEeRW+ct+wThwd2oKcN1VU80vC+XG2ZXXgENu429ZRX
         qHPOtyayHaZITIyFtapRKJpATmqeSPVvK4F8QVldxFL/DzSJm+Xl7K1M1mQF5I9NLPGi
         kCqQ==
X-Forwarded-Encrypted: i=1; AL+hErHutoHSHJhXfANh7xTVci9liVV+z1O4j04YCa4jmk4uFigMLn4xP1C6f63wrjgpIPCZOMeuVcCdlbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5cP56qyC15pTAtK2tNlLddA3p4vsrd7N5SuKClbzr/LMluAeT
	puZgtSGOwyYHj0bfQULuPZkhltrgQ7XeDITbVG1+nikrEPO6986MQ07HPzdGQ0PjQ8JY/o+H10+
	Sn10dR0+itv/fgg9m+h3iUzdkklUkxUmv08tHHtjgSK2EMU25fmNm0nGxlsEXFXE=
X-Gm-Gg: AZFdTZehRBno2nn0Yoong0X5bgxuFOwEAJvRoQhAd9FdkascMbnV1V9PD9lkzEoFafC
	T0oeQ7+JY6Zq62fJ/cW5Jx+pIS1AeHjP9vdWyWGlWRGTGCEr1xtAPd7C53kGaRlJdxmqkZpe9n0
	KNgZ0/nQCXC929Y+xfeNOop7VRyvxRKj3M02G5zU+6Mw770GG0xeNHTc9Qg51WHXaULGJvkwRwK
	2w91IchuQe8zy2biFpOc751PDWV1GXc5W+rU5f9Gk8QKGJGNDKjHRVQzVCAqi/pn1SRracPZECn
	hI1MYePoMnp2lOnhVTVFmv+FZukGOYSMBb6LKsq17gwTtmgfoyI86kPHc7ZWV4iTuCAJW0/5Ucg
	suouWLTVfLedMWfgxaByT5jqnUEiclqu2pEepGMVZlCJHYWrIPfn9g7zPC7vdfZr37zKaU+1nTS
	3C8OgHDgFudQWrRxSJPB0IIRbx4psXTNDxhBvMSPApPM9NggTncpN48KICwtDSnKSzEXGG/LrhX
	g==
X-Received: by 2002:a05:6123:a5:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1bfb7c4c1mr1118283e0c.22.1797522771525;
        Thu, 17 Dec 2026 07:52:51 -0800 (PST)
X-Received: by 2002:a05:6123:a5:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1bfb7c4c1mr1118250e0c.22.1797522770963;
        Thu, 17 Dec 2026 07:52:50 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:50 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:42 +0100
Subject: [PATCH v2 2/5] dt-bindings: clock: qcom,nord-gcc: document the
 Seca GCC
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
Message-Id: <20261217-seca-gcc-segcc-v2-2-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
In-Reply-To: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1511;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZlCLci1zQMH9byqHIf9kFDw/oIh8HO6HHj7T9yk5JDg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLdIa8dwyzb5NokHjzM0cVuRSGZjz2G1d4S
 kgwpSLn11iJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w1ASEACcxA4VB1kdDNYEkrVjWIlO9s+ZGiMoO7eJUXsnZ8IyBO8+jywezdcWLFC03crEvtnMFZ0
 xYWnt1e3nh0hIlOE5Ysub/XqReIZqTltLzzYwiqKzjyGlpjAoTDN2FuFXlnKes3bi/kwuC27VWO
 Fw3vLu963mphO5OKXKj5FiN0zGF6O1xFE0wJySUYWk2pzpibj/2usT4MfCWdF7sM5niavCydzL+
 z9dB+O3J9vKAPDKBZUQaxDtDfiZZLMe3zgNi1ZwaRZATb0j3x1t0C13GtKj9ybjNTEBzIDGqazX
 nJ6hSc2rx9Y8MwJF+X4ZkVwy8hs2VhCWvAaaRpqzLANRBv3xlwr/68TVPvu6W9pUEYHRzTOMja3
 GIhqwbReLYzoItbLtP6mARzr1VkZMaQ9AO7gJfxQtIuGu1A143IlUDYSRbMeHDjxaGxksRf+bfu
 91nzXHKw6X2p1x1HTojVxkB9wg0SFjcoyHskiCjHbpaneLYnj/9H0GOEuGr92QiQvGpq6O+YSrT
 L0icImhKT6GSkeHsQrG/E/HPv2kPwX+Q/mH09W7EqYFyoic6iYQL75KoPLYMZL2N9oqLxHuJhwH
 BmPQ9QON0droyKw3qnIws7EgqlzcZbcXxXPcaQiMC/rsrUbOoeqrptnz5E/C7wGkC8s2PdFsrwr
 AXFCPCRpsgIiQLg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b240554 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=kPAh0rT2hG1j-evoSlcA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: k80TlobUS54V0fEwwtyvk7rpk7KvHpIi
X-Proofpoint-GUID: k80TlobUS54V0fEwwtyvk7rpk7KvHpIi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX5je4uaKjBrmN
 ciwTnB6WeaHbBB8/rjHsNTHp5vTtbPk29Xn1qzZ8P2blZJQZe6FDojCAmqiI0ipJlmFK5XS5FZA
 D0UoPIVkYoB6rZKAd4Px7EXaN/HdCHC3BMo6EJ1O75fenveHweq0XU5jTtwTH7AjWIeg4oy+BDA
 KKdzZVVLSfx/FSuVXQr12BcAC076sxB5HuD4Xv9xX9C3SXOkv8zcTmrLVwwUCL1BYYMpUG4oxsb
 xx2ef0NTvdM+ltHp4fYlHSlIn3Tz+e7068WbXf6Mg1cvUEPp4lOE4euHWs+MkbY5BHxAStCWPB3
 8n9wKCR6espD5pnpshZDKNpLnGgI3M63NG7eLrhNGSUQPzwjRqClEUnGQWfC1LwA7mPcVOIBWFW
 YyBob/rp4D6w3v2BeXpu8cISopIKfwUhyGY42ficgMa2DVYhqXzc2IHiTB+x7oNiSJF1wv+6/9V
 V5+OB7wwiSPhDF2betQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX2BPb/OTlqRFy
 oat1SNYNq2/8YOXRMfwWCgYhJjRzsxiqrUlQ8e3viXlBSGZzL88cGFDgmHfJdCtgJcK1TeOujzW
 JHZn3yCHfs1RbR7ujjxfo84R1/OD9pQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170063

The main Global Clock Controller on the Qualcomm Seca SoC is the same as
the one on Nord, except that it lacks the QUPv3 wrapper 3 clocks. Document
it in the Nord binding, the clock inputs are the same.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
index 148bfd6c75a75..1f6b3fd18517d 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
@@ -4,20 +4,23 @@
 $id: http://devicetree.org/schemas/clock/qcom,nord-gcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm Global Clock & Reset Controller on Nord SoC
+title: Qualcomm Global Clock & Reset Controller on Nord and Seca SoCs
 
 maintainers:
   - Taniya Das <taniya.das@oss.qualcomm.com>
+  - Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
 
 description: |
   Qualcomm global clock control module provides the clocks, resets and power
-  domains on Nord SoC.
+  domains on Nord and Seca SoCs.
 
   See also: include/dt-bindings/clock/qcom,nord-gcc.h
 
 properties:
   compatible:
-    const: qcom,nord-gcc
+    enum:
+      - qcom,nord-gcc
+      - qcom,seca-gcc
 
   clocks:
     items:

-- 
2.47.3

