Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534185;
	b=4wQrkMs2XK0QpHnTxw+5bU15x0dI0jFNQ3ylEAj5FKnYTofIx4nuIUE8+wqrtC/2x2eT
	 meC/MLLsQRZsICDw+sEO3fFt0FBf1/LJe78GbuYYOVgaLb5Ho36VrkG7Xv701fxHff0E/
	 xEJKQLrEPw4u0+wMCgUBmcKVDz/pIraQ7im0kfmIx7u7txnxBrJAFaR3XowSouDrX7lXO
	 7OshEOfaPTTc0iEdn/a5bzxqHP2Aa+3d5mS+ba9MIffxSSAOT55AOjIsGX4HWv6NVYbrJ
	 HCB8Re5J0GNbrnvuJ/lOoic40ldJLzFVnUYFA20fLLROd1qypD9E4cQM9K8JZwCWqZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
	b=1Y7bHELn4VQix41FD0AhB0dvZFbEQ5KTbXjBI+FmUSJlLrG/sMp7rPbcMuBEkssFosXY
	 2a4c1jBG7IeUduT5n9PSpKM9L8o3X7gpJA8XZDgH1/OtmqGBAnvHgR6fS9XLPM39295fJ
	 DRtBwDBNbocZ7fvogL7RCJ4cwR3zntYdu/m2lB/cGN7EirNmCuNSyjhety6Al5RF7VnIZ
	 0POofDjMPeIJsQ3OTlcWPYzfpi75K4VtJTweK4a3EKEvzYheBUHAO0VSysowvASrznjGH
	 YMm4lMS4MLyDtgTEIMNQv9scDBLOrGNuL+FBQGYpLRtSz1Hi8+9qWYDM2ha93pBJg2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/zWze+T";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B8B606A31F
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 05:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/zWze+T
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso3311849eec.1
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 21:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534183; x=1797138983; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=t/zWze+T4p59YrPCtaKlGz4NE/pYmNoFNP2g91wLOGq9pi1Z5v5g9CtbPrZRPGGmkq
         uK/NjJLHkctSWmwUq4120gefRPQw9INWq0FCGz6V4hBTyFnGj7pRa85EGTOpnU6tl/6o
         TFv9PdCrgXEQ2tkgiflnW4PloYj2V8AyZQezTdBX6Lxu/1sSQxdguskHdzrbZvacX46l
         JfS1xS4MpJO/YhUco1Azy4wkLi/SrhKnBNwaa4YMMssjvhFhvaG9Fr7umbTVpI9RDV3V
         Si7b/J+OsuoE06uLf3b8YRSYFhb4zM3I2reIfc+ssMz8G5NXWesmmOQA1ah8Hd0hwisJ
         8anw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534183; x=1797138983;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=oX8yORMZIRucvpc8nYanKED3bct7eGRr4d4qJCXYsAPPA7Ksuksv4pUbtYNMCRrBHa
         yAX1yuJSdQh5okonHREBjYL01wOMgMpAx+erqMAM9ZrlNu7PCfF/UqmcEbOpmAmaTBFS
         qNrJsXjS6alSoXrVn7IxZHYb0QuxxWj3Hk2Y3qtyOiO5TugyFJwuOUfudITdOuYQTHdR
         vuFj7M9ztrAMqh5Db3axeteaTdai2JH6SwG3wu8A8IZ6KL+awXPQBjhuilRT/LwGgzb6
         /CrJx+vSo3CsL6N0O7YIHsZGvZ5qPrxERR/SFnIOUKik1Tl5mPXBx6SUpxfHeK/G8o1i
         Ir/g==
X-Forwarded-Encrypted: i=1; AL+hErFV1c+qwuCRwazsM7DGhkPbbSEqjQvjeoX5+7fGXLncXUCi52tLl4kStwk+BkhkbloRuqC64QLrq1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jAKPdXQk8gEstwKD7QMEb9oGe5gkmQK0gKRYsCdHAAi4h7RWh
	ARwsxOJrPDMdeP0Cu66Xu+fPhjiCTNggS5CnbVDfA+lKIki/Iq214BC/
X-Gm-Gg: AZFdTZdh48JdrxA5Jz83Us2VFQmvhHsudSIfawcQI2prIhJ2IPoFoegc06siObCodZP
	Ot5/QtZT/Ke580Y/PrDirHVmHX4zavUNFIzS5cerabDSe09T+OPiU/XRuYao9L+XV7+aRaIBrcN
	d0dYlvWdI5OXm076bGh8bgJI7M5zyOpsY7jo5UgGQzNt38PTiBuFgJCIAkvcpFAlsK+kM+pvdqa
	L1ZBQzvBf4NZ2gWb9wm4QFAMK0y+5VP7msIaafy2qCL6tNuOLhlp12Y4YoefLczPwHRNiCz/aQF
	568pxibygiTd2qmGCNkbLq8KWFrleQEpOde+w022DYR/aLeS0Ik6LJDj5z7nWdGB6W3jhPac+Dr
	DYgBTl1AU42Az7rLIcJ90/2ZnD466Nx4t2ObVeRCw1cmDGR4ugOjbXvjTHyAfShXCKLNghkd0Wx
	T5u9au7ComR/aNOR9XL3ctnjblmBDvrdff0p2SpEYbW/0TVnPDqMHlxDjYG8c2ZWVAaGiZZxhOn
	nGD1yuXRZKpmtAnfLkth3lxnsR/0Cym6NQcebgEYYImIkkhlDEWYxnZTXR+gi03KecRZ7IkK5Me
	LdSOQIugCy7BGgx5jv14mzWL4+gzaWEsXXKLgRpLMZAIrWR7bHfi20ddbCw4Nr6HV7svMDLl4wi
	31p8G+4xCWYqiB00JRigoQGo0Wdfihw==
X-Received: by 2002:a05:7300:d213:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-3875211bd90mr6601042eec.16.1796534183545;
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:17 +0000
Subject: [PATCH v18 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261206-sm7250-v18-6-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=880;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Iek0wPbNgnvA9RR3uq8PWC5Nc8mc9/VH/211tSNi/84=;
 b=p3JT5A6ehAGJTFOBopADuI6ZpQYK8nifBmmlvkkJd6WTnus4kowWyuk4PAIAotjaq1bwlDHEU
 OIFV5zul5O8BQsjMifbjberdJ+iW8J7owkhHZx9F7VtHWeo+QKOdBd0
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

