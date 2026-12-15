Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360710;
	b=IvwG8fiPbPA8FR5e4fnP3tobAdxcNbMVmqxO7XGzO2ep6IjTLZZfw/odI37t5MYtkqBd
	 Vdqia8Mjid7qoypjV3AJwdxR2m6Yb3QCE9eUQf4jBrpeKeHVVeaS65S8vpxOSey7xpZbC
	 kI23QztekNhX3pmoiND8gXpLKXUC3ZzfCY0D/Z/8Gos8+BMBhcnYVJEEChs4FzU840uuj
	 LPmEFn+nW2Bt20j1TXt992/cTuHl7FmrnXIFU9MwqMqt0MuJ9HheIcKqBYBo+YPwawDFA
	 481vDuAQHL9XGnPi2ZZmbfR/dF+6GAQEw0MTLCIVT7J+SqHu0nAaPXfPHoGULZGFOSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
	b=oZhULr+Q2JZAgGfwLq/9zPE+VM42zBckaZno3iDa7lCQRZ9sZ+T8da4VH3thAVuUKOXL
	 Pgxz4hd+xsF9fveEjP0I/UxPEzLzMCwWJD5SHbLRW+JtFW9xDeTrPTQ/t9d0HMrs4T2gN
	 bHY52xwEf+pPuSfReei/BPQJ7ww0tk/eRfZrARZeHx8IK+1ITCSd6NsyWttFHFxEH7pnD
	 m6NYEAgqbXNBF5hXKbvC2JbOTrWJzxwv6/nIvvvOmQlZPQ8KahIfrFi/07G/tMc5fu5Hn
	 slu3HeFlSaOJ56C6Z7KjAZzcNlud2QB/doQbRNEqj9cjMbSMx2IIlhPsSribEQe+oNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AuM/qK3j";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A1E606A339
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A1E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuM/qK3j
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdak3730662
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=; b=KKqyx13JQBxiyq3k
	+ni29G/ZMubruJr9HfsILddBON20ZSYzEwAKM7XRFMVYTNBpwESDrGtr5kK9BtTe
	PIo0+4vSRJKUiQ7vWOHu9yNKWLFk0r0C+cksKNbWg+tT6Im6xBoMqCUhsl+2J/6b
	50ZeW1iIC/c7jyLLGMtx5Wmp3S5qLipGR+eqiBKB6MAoC5MXcS6YvbBfVoulgeKh
	6LIVJtlWaX1YRKkll1Unn2QTIy+jmz/RslL4UNIthh33CEqspBFCuBYzJE/WzGBi
	ybmzOiZasz2xiyTH5C916ie41p2tXexMXDUs/tDBAYttZiuS+v/ItxibFWgwDDM5
	c5HwtQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so20661141cf.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360708; x=1797965508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=AuM/qK3jEAI1BQVbgO4W+xa1rHzQmQdn3GUGyLvTn6BbKnqJ2yExHCyDoW9/6xx27b
         uD7PLnv6hfdPCiXu9WE4SszpdRkOYfI6dg82JAqtaVcSFpx+CjY9iMHMmtqVSkrA6lO7
         icmeEFknq2qFAU24UBN9HQULsEQ+Y9NVQ+9CgEgwUixFuHg30j0JpIIouQ1YlSWObJFQ
         mlgW+JQBkzpXgZspQ0RIF6bB+0YR/9GTMaP6hxsRJoTNm7vQB+R8KP3xKwtN7hobU1JM
         2MXM3CKMZTXqYzoyr3hgiBR1cLlfDHKX+j2VKltEHPtTsZkZnxrurzPBkPNkkDXnmXDa
         yt+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360708; x=1797965508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=rEA48FxyCtiwfYqyLPDoWvGRRAaSOA0DRJ2VM4+2ND9Lbc0qJ3oc06i/KuSf34mI1X
         35sGtQxQrgVwDENIlTk2Xo6zOYaBK/9l7O56fIN+2XRypx4SoQ0Bna8dUzTcv8VXTLKe
         UbsgKbXgejGMVtrpkB0E1kGTzEFMlRzPu7qy65TjcxFSjZ/Fd2IZUXS4fE/WYWixR2yU
         cxVHu/R1p/Rb5jaFNDuto+tMAytGTm5Kt3qknmFH7JXhNzaJQ1Jx6N7JW6FR93OSPDk7
         t+FOpuJ5H7kCxBtPNGneLLBBhzh3dO7eKfMHqMFQjWwy4A6BBCfVxHfRM1ml7kl+IKSQ
         60tQ==
X-Forwarded-Encrypted: i=1; AL+hErEB2L6SwQJr0+0w/d3CkdLixDJVb9WXPb3bpOZLxKzzlweQIJdxbCepeG/2RPKQgKzAM5gs5dJOVOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXRW6m33JDw5SV8ZmPComR/7/j1Mw47Xl0XoaBEHgFs/T79yMZ
	+2xl8JHBeF6lTHu0WMF50doYQ3sD3IanpyPQ1dDl4EkgHru8sJNslriUiQXe7DndYoroenIHS2G
	dY4ujtQrHdqxXS+CkBqsO6UGS3tre0dOhHR7jVt7OgjPMqr+cv4qcdOqERIvRLc4=
X-Gm-Gg: AZFdTZdYYVXLomhvAydUu2oRqtIZLXJwzWMj+uW0Fc4yNqeeoy2kLc2ElAxx/ekM4a6
	tFPNv1X9a+6jwKa8iETsw+FFyboklnoICghJlvepVk3cmuNbkr545ogYjlhJSA2h6HUsBuz7YHU
	4fOb9Xz/QntV38gjBRg2PbP9L++isYGBu60BHcF6ixcRm0aQe7j16NgR4nxI7Kyn4G/EhHhMvxX
	4LI18pHCA/FhiLQkLr9k2YwK8BqtEywmReBbMVeLOUZq3RXAJf/1pIA0huNDb1zALUKKjaqZaL0
	P3Fx72nCWfry1mzMGjIHt8szumcA80ISIWW6RjSiIThIeRjR0W9pPA89rR9aJQJ4ed8K2OruDab
	/CdNbkNrHfPGYUheci6YblgZHhfzcHrHasL5giIxCNY16Ou9hvD+fFW8SrOcbfOqQo35L7yU3OL
	WOD9zpPDa9T2nzjMY3+77uNMPumbDuQls2A7BQ8bya4ibxt+UEORCihXMjHsX/yVDxgXBFsZ/c
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58702441cf.9.1797360707701;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58701741cf.9.1797360707089;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:38 +0200
Subject: [PATCH v2 1/8] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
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
Message-Id: <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9q8NGWQK6ii0/t9zqZL3aclWNrTWoQOecacK7QQMB1A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw7JYEBF3HzPcWGnXYJfkOjF0ge15tztwoMi
 q5EArQISaWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMOwAKCRCLPIo+Aiko
 1ehTB/43sGn0DyQ5uF4Qh/vU07MAMCq6CKTYUSEGCUAiMtHSCUj5TXDBXVeB81Gf1Z3EuvfX1id
 tdLOlfZJ+ecTu2zX6trHpkgRsPgLix6ypAO3LwaYSlm1cKyK99oe5GaUNBwXM1T0VgndXSLl9an
 02BoqzPTzwC1jFznHUp88tERNfxQG/lQ8UIszq1vg5Zlx0I8sRbvXunj8VxCumy5OeuCeGuocKW
 oUgq6T3bjQw6lmqsGMOETjwnluu6EI+VEirfBtAZIRqjBjJx0rJZ3DaX17nIygN0hX1e/V7nI+M
 qHV5cgM1Iz/umrx8iCz0OjD51teTSUXcfG38cwEtgpYPG96/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0Od46vcY3fVr
 qOt/lmjxhvEqhSCKJImqBYSmCreY4QzyNlXAMbao1urC5qBmxQ825nyejGvdAHf1ivSIKtcpPdU
 K7/eVPrxbDSuNhgYNRxf6ed9Di/eNKc=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c44 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=ajVk9B4GSH7WaVlF-OgA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 8q8k3EvZ6PZVoDruOFWtOn9u9dizyght
X-Proofpoint-GUID: 8q8k3EvZ6PZVoDruOFWtOn9u9dizyght
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX5OCFPRLGuZw4
 sFJoZ2pJj6y3jEbMeEPshzMbclA7KiZD8/PCEUFc6saWdJjcagL0p+M61ZCHDnpM4Fmc9Bc7BYR
 fXgcnbpui67IHagFXUP9DMbhYK0wyqQhW5cukUl3ZWo2iyFVkW4Um2n+3XA3rQZefyxD/kIpPev
 XNRSBq8OLyF9ZDWGuqoC1OBkTp5tSEGxgzhiUgX/MAidzvsrOACIgV/SX8qrYpG6wTpbaxr+XgO
 ggA9aqc0G3/67rrNNmZhEnf0ZsDek3z0vKVZpuBqmKJNkmT4SzBdP3MuiWHOYmxk7jb3tU9TJk7
 N0J5No95AqnxADN3rYLaBMhGAb2Pryn0cQfNCVxmk1Ml8PVrbq9lQxIo4JyMCnPta+I5VB7/wxY
 AH9xLl8892+94l9/pIrLZQSfJKaMO/zEvfeQoC8x6pYQdKVqZpX0llLKyc6V7QU2rKT03VtVWdz
 /faMfjR4frEEjOekkkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml | 1 +
 Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
index a9aff442824c..d9178b265268 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
@@ -161,5 +161,6 @@ examples:
 
         hsic-state {
             pins = "hsic_data", "hsic_strobe";
+            function = "hsic_ctl";
         };
     };
diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
index aec72e8c0621..e10aff02be89 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
@@ -95,7 +95,7 @@ $defs:
           properties:
             pins:
               items:
-                pattern: "^gpio"
+                pattern: "^(gpio|hsic)"
         then:
           required:
             - function

-- 
2.47.3

