Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324432;
	b=ITJ5Zk4patO+IUu9O2HgBlKW2lMno6TnHGYtIgh7x69xn4Iq8//PUvRlglxu2xgBAikJ
	 QwN6w69lYIIC2YW54BY+CO/9s7bOfNTWigrHb4AqYHObYSP3jNUqLOtB7GxtoapRPuQ7J
	 jDk8jCCv0aBChm/rQV6N2z+ZKFPcxa30AHRgI7rnEKjrXDoVWdPJ6dxquEr9eH2xU7niW
	 PuvkCfBRjmdk6HT5g7ZGPyl076YlDM+Jwtq0HC9ljkJ6Ryd6UumdCIitKhskju9k5ENf6
	 zHQUbw5lZxoVbbB1eN+zKDptFSdcAvSE7tjjRum8haUjkC0qVpOKS+rFNJT6N69TOgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2IgoYYAQKFOkC8nS9fIiOWyMt1voncKdz/qnpbpFFi8=;
	b=fn+sf9JfT0IXXLuPc1uYZMaR9MOboekPF5DciS+eXUP1zcCXSSrHoq1IPW066ubYvUex
	 mEfrd5XK6hL2JzL39aHzGa+KCn7crW63pDmbHX4epCkON9zfX+MVXUwRH8lzzSRoyYtLU
	 9OHEnF0fIIuij8GuaKuXCY74movpmTlywQ9oCd8aY7nae31L1dEApR6WfJalVAhBnVlQr
	 H0x4nIVjmUBJ8jeKzHuxGGJY5Zo/ZpKx/MScpcIhIcQbrEP4ngx92Qveidrax8oN4Z5Zv
	 HJsVLnj60pEorhMD731kxdkzO1JGdSctNgGuLXAKPV0xjcojhzrk6z/6ds5VPEpGXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCwktoL7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6eDKnSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05628606A32C
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05628606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCwktoL7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6eDKnSo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GJ9S2763117
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2IgoYYAQKFOkC8nS9fIiOWyMt1voncKdz/qnpbpFFi8=; b=DCwktoL7bh2aLF1l
	MTriAishjF7xDRzQrpmF4+3F7xqDZhLJ6lhSxImzrqGdPtlgjgLvJlwW8WYKy/Y8
	gJH1UAwqX+D9Jbd5MVHhgcO97sTXky5T7BNq156YVuSCyZo4B4EA40oNDXodUoWG
	KfACVmOvKvpe6bfeMnYy8ZT5w9iCN/Ybk/9UN2NweSWmP6shnOW0pDO87zKMpgdi
	O44211en3qAuC0zZnb8gKhOIqlaB0P4rDMIedMJNqk+9J30y+T057BOtu+v4QPk9
	rK6tOgHPArcRbsIirybUJxkpv6M84YHxJHpq18G/AxcnZKCNTFb0dXLjqQgEOiND
	okLEjw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa8xm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8213ca4so4507931cf.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 00:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324430; x=1797929230; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IgoYYAQKFOkC8nS9fIiOWyMt1voncKdz/qnpbpFFi8=;
        b=Z6eDKnSobwfk1fkNxVALE1MBZ+om1KtBBxHy6vT+W0Q/I5nU/IE0U/wdyij2DHHqYx
         N7KeMeoaleL3I9r8W0iBiRh5FVFGHpG9W8vfMw+b8yF9FMpz5hIsu8/A5yObmEPCCWil
         Z+LrTVvidUhOSYzhVJCqu3gDVZWLW4SR+JGa5mQdYDTaBJOE5HpRMEFxe9cCxkmkViY7
         xAdfCQhnK4CZd1hd41k9i1ubFVhLohnzD/kZNaqsDmdPQ8arldCbBOieiCP2yAVdJy3/
         xJo5IVfD7jktJ63vjlilIDf01fFjJSsJt49IntpQx1fLbnon7YVs5e1DCmw0qhzKXjh2
         XK5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324430; x=1797929230;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2IgoYYAQKFOkC8nS9fIiOWyMt1voncKdz/qnpbpFFi8=;
        b=UPGTo/eEqw/Gp+u0lHVYY6f3YLSKTpi+BzyZIQgfswmDTSPy+z+HtGiUwVE9nILhUR
         q5Z6MMqBxyZAhsCExHXk2MsQ4wfL7Hd7ATMHvoygx59K1L4PQNO+zGmJPCZX4v3Evehn
         fzmEbKozNVGtcC/keIdAkfgwqT5AQ8EUqRv5vKbpvjn9oWqNqbm3/tAvdd28NcrVHKWY
         JDeitSa/FfuJwk7ax1QGnAHQ3TRNr02rB7uoxL6Qdc8Tw0TxL/t7J/RJHkjJmM8g94MG
         oY8lhOsghqIEW+Q67p8PaTJrz1HMcDja31Kn27QQ5vv5DlqQum/D1LIv0SZlbkaedfDd
         gtlg==
X-Forwarded-Encrypted: i=1; AL+hErEXjwoC7l7WgmhVugq1q7jGhynro8NjBOaL66Xy7Sv008o76I4o61Lwlm0PI/LfxhDBPgd2JYt7m5c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aO/gbn53VJ641xIqzdHAjujYuatgUhxg8UiKR8J5UsymT4In5
	VIkk78CzKcVvCDIeCEt1RIFSCmOVd295TrkTu2WMK5NvxjQ/N9lEz7T5FfCKyQOJCx4lNf2map8
	vpr3TYRSauX+5+XgP5Cxp0LNGhSR6gZk0EX7iPynplwhauXzTyRPCJtgcLd8T9oyP+RP++Xk=
X-Gm-Gg: AZFdTZf3z1wn0OLPlntFltXQX0hiYuDackxMiLKJ74r6XbsT3Y3NUh3csnRKjrYIVkL
	BQ1y8MZa3NwoXht+MuuMQEtRdx6SqJK6jAmbsSei4hdksVmqXgBmJOhvtPgCr3QR+XZ9NkTR/ng
	inoiCDy3jH/KoE+o43hc/woQVhv//TjaCw/H2p9APpGTDx9sGdXGbBDJ3vRKv59KtH03uiY1Ue3
	8LFSMZHr4ODLSK4vWTRHNf5h/mywBgnowjOhjt4GHVtTq9trK4DNd9LDGvcMpHvUKf3iEQP9Q6d
	09tNxer9iTY+g2lDKln3RC0KKGnyymU0rsnjbjhBpIbZ9YOATCXIfblGsKfrqE0ehWBNUqB7x0Q
	55ycejaKBAZ+Fd0ki+tJwOBBJLGLFQXVivXjgffQ2Mrw3W+rO7bq5Lsbpq/uuQRmYB/yrxmM6jb
	EsiDLWkQcFHTkHpJ4Y7ZSm08YJ3+vBcLILoyAyQJiOGy5+rKBm6Ja8kr/3DCYW2MWx0U8W7fTbi
	A==
X-Received: by 2002:ac8:5a52:0:b0:55e:da8e:db64 with SMTP id d75a77b69052e-55eda8edc4bmr133072411cf.44.1797324430268;
        Tue, 15 Dec 2026 00:47:10 -0800 (PST)
X-Received: by 2002:ac8:5a52:0:b0:55e:da8e:db64 with SMTP id d75a77b69052e-55eda8edc4bmr133072111cf.44.1797324429643;
        Tue, 15 Dec 2026 00:47:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm30824655e9.9.2026.12.15.00.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:46:59 +0100
Subject: [PATCH 1/2] dt-bindings: clock: qcom: rename the Seca TCSR clock
 controller compatible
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
Message-Id: <20261215-seca-tcsrcc-fix-name-v1-1-a2106e51f378@oss.qualcomm.com>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2002;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eKlvDhiTZLMdMT0z1CkU6SN/cLlgS6fyrnOAzJ4e+44=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIP6JS/poECHMKg2hlE0cIVAYWmAFIkAS7kHat
 BHzVaFa7saJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayD+iQAKCRAFnS7L/zaE
 w229EACdAUVQ7yk0QDcel9GVXv3dCEZGdvffx7FDzvrGvS7D5I3mS7VTmt8t7NwKryqjZ9c+bhR
 RAu9Sqw+zdUOhBX5gLan9fKKlV/wfEaljwqv8bsR6qnPhclx5cMFUrGgo30QyoIekOnzy0KFa7G
 G+fwjBuaHvRuLQ2KqTG5yLxdpD9Vw9XVsfaJdCGRIRIOKwo0lRED1Rj29JX7hcrEuKTnejQWbJw
 KLmGf5yzZ2/W1IoGBR3NB1puHhGA9y+/Kj2ssT0qd7XxNs26FceFPg86mrpx/ipEv/NI4iw6+wE
 Vs9K9AkiCXh4C0zrchCgGVz3JZNWhdNNXdNKD7zR86QnC5Gm8GUbkeoK+LVOpaesAP2YB8cPyya
 BQuzNX8JFkIhLmo6G0/WqB6vFUgldZD/eKbbok4rlZXGRukR94rUeJwjLvJ8i30fg7e/5b6XNK6
 jBM3YSLBUFOGQG06niD455xDbotYkK1UufdNe5/XcyzSUIF7durO7l1KFPVzkN8MzvixKZ/D+nn
 1LFwXWPf27H8T3Vfhwy7aoDNh5rlZhuFyEQEvqf2t0upp/P551CVCUYamZJIIYZhIdJ9YtmQscX
 cZRzN34mCKTz59tzf7cSTWpCctAfPGcVEZ72ZR39l2CrklILEGWI1W0uU+ZV19tNSelPXqp8rg+
 V1Z8QdGz8iPD2eA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX2F8HsKenOeF+
 u3JF6PY018zEFbpNOVLa3++h/k1OotiJZl9b86u7EdvZkJf3POfxwEmMip5QRfgFeUATMHiY+Ka
 VW8KjAsaojDP9vNNzpuzPWQK9r8A0ZE=
X-Proofpoint-GUID: 6DPol3TWFtAV3AfvSWohBlDEK8pUFBIG
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20fe8e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=OnZqSJwk0XpSFAYPfr8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 6DPol3TWFtAV3AfvSWohBlDEK8pUFBIG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX/PEwjPG+MRMz
 +BMwxAdkZHfpP/F6T/6YlDCsAxL2Cx3bLSII+cAldPuB4m8D5pZWz5H+BTxPbucizzPYLRy74FO
 lUHPHTuDYb18w8IqxfOfNv6mJujMPO5b98Zd/iN4KVbGmB5GDlJvLvx8Emu3MPcFyvbLqiVf7T7
 N5N+lC2Gdeb4UtX0PDuluNSH+em7A5v8hwVJcXXjVX0WuxFdrc+O16He7zhJztjMGzPaBUGzjZK
 jGqqfmnliOzw+lfJ3uvGwE46G8+1v95qUf5P9umhRbfZ59Do92IYfQctteA3hMFSnLhvJ909nB8
 vqobjo6Hrka29gQdt8yWp2LH/OmxHqSVKNj98wbm10hzCcNZGLASBh40SyfsF3QO+6qXMVDog12
 U0Q325WMDXmV/JuFSTlGBCvV0btOmNhD+sB5T9P8PrP064Y/zpegkt4XO4rmIuY/ogNxUF8XCwo
 1TE2UEhmX0NDxriOXCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

The Seca TCSR clock controller uses the qcom,seca-tcsr compatible, which
on the cousin platform Nord, names the TCSR register block represented
as a syscon. Seca also has that syscon register range.

Rename it to qcom,seca-tcsrcc, the same as qcom,nord-tcsrcc. It has not
been released yet so there are no users to break.

Fixes: 2606a05944a6 ("dt-bindings: clock: qcom: document the Seca TCSR Clock Controller")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
similarity index 90%
rename from Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
rename to Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
index c1ba7827cb83c26fb99a3905c287426cba30a4af..55d3db131bee7acc030fa68343862d1ac599b98b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/clock/qcom,seca-tcsr.yaml#
+$id: http://devicetree.org/schemas/clock/qcom,seca-tcsrcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: Top Control and Status Register Clock Controller on Qualcomm Seca SoC
@@ -17,7 +17,7 @@ description: |
 
 properties:
   compatible:
-    const: qcom,seca-tcsr
+    const: qcom,seca-tcsrcc
 
   reg:
     maxItems: 1
@@ -51,7 +51,7 @@ examples:
     #include <dt-bindings/clock/qcom,rpmh.h>
 
     clock-controller@f1d7000 {
-      compatible = "qcom,seca-tcsr";
+      compatible = "qcom,seca-tcsrcc";
       reg = <0xf1d7000 0xf00c>;
       clocks = <&rpmhcc RPMH_CXO_CLK>;
       #clock-cells = <1>;

-- 
2.47.3

