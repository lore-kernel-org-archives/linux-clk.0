Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534194;
	b=vImhIul4GOsoqA7Ay4RWjNLVhTIrjK4zFyNJaN4zgk7bJYaifD5v71E5HD52NaZOeQFW
	 AJj6pi9ky7YDsLxCSQKAlwKWpcdHbYvD/D3sOG78qkEWl7IrwEDlqU03ZKHro3AQFg5RQ
	 D8d6/w5KcRYYSZNumruqTHwj7uApP/XYUCeFP047cpiTGrI3FIX/FA03hG5r4589zGmaL
	 xRQHA+QPrMYH+Y40/IKla/RAXNHKXMiFrqIyIrXV0v8J7V4096gV6dBddeii3wlTIKRu+
	 D9QQfcPU3v7I0d6omKel8rRUcSMm+EjX9UYtfyxDlNZVi1/UHfiIEisnWgkkqUdcfuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
	b=HtMUkJYxB72wgpxSaUwzjFDhSKwvhzQ2BUNSzPN6O1ZeZ9QoLHaA/Mgz/mRBmD7QppQd
	 jR92J4eS/t4MkOGGQhst7sMYHB+/k5P2BYjby/MLHm2ds1VNwvIJeK/uKW1WgHbvOKzC5
	 HqQjtiAzpK86h/Hw/vsABDkNIWx3wql1EAPGAE8XzBAKAEiz+vL0o875lB+oVuyWoqA7e
	 MdqGMv3So4W7CO6LhqEtNuhGieLqB1QHLEbYWIpDakyk3nbvEmx9csXD+cX55deM6genT
	 m/JIfbmIGhOUfUPRwyHSBH/OqEEieiS3iHK+qHyVQ73CAyKjJpKd+GI8NyJQCwyCf0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8747E606A335
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 05:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8747E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so3713109eec.0
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 21:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534193; x=1797138993; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=aa+musZiCCWdfGPZEzH9lJw5wfjlxlw0mJEbCSTjubTgoOMMG8FFwRjKQW5U/nkXaG
         frjtEb5bc3VrWIA1DHNgGoPsOVSHMwfNZ9ORoa8r1t+Z4YSeg1b8ymiLNnEKUR7bltxx
         5tkzDetr/Mrz8AtG7JNVPBnjhY6i/QkLg8C0gIiTrw6TtPyhdyX7lGG6UV2hDlVopeme
         oNtL//XpwKnAypRT3k+3BXwuHzPmFXpeeq3lyuwVh6WgwPkQRu0i2z4bwf6gYXUh4x9F
         3WQZPqLx5nrIBA7wM/XlgO4WZhEj09tlXmljxZNxjf2uxjfcm1EHthbgnARG2KQpMLRo
         /q0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534193; x=1797138993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=p1lz1crRuCuFY0kma8hvyqkh/3Xf2WfBrdp6p1GOSNBbu516UmypDK3qOIxsenEpO6
         WZrgrTDSPOu9c5rHrrYJN41ayLO1Gt6F1DCYSp/nnyshfg4l+gB7CvHcYWC8bg4PDvVZ
         4kZGTEUQDYcz3nt2z5NUx5cM64z83vRMAAG547DKiZK4+WJFP9mASF6NAsfZnwWzkhqr
         dSkqGNbmGgXrOdLrWohhwIKBacxFohf/II6s3axxt09VB1F0tUN2lKuQr3VcGL6RdcH9
         iibcvtM1GZDFaXUdnTEK425suCf2Z+fx197agHqpT5VBDP6tb5vT0CLispJg8SS6zFjA
         RmQg==
X-Forwarded-Encrypted: i=1; AL+hErGnMeL0TwBAMwiBx2WI67rDSB6CQ5TFyUaNVzLBqHljb/v9owovCFsf/tdP3pBUkmi18l3rur79b+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfJNwJxbV6ivCE4Lsf3EJ5iC4ZGaZz9rL8wd5/9/NJOAEdG8tK
	Vc72LiIGYXxPlm883w+hcxZFWk8UtTfZlYss2QN98vNUtuTNuZWQkBYN
X-Gm-Gg: AZFdTZcprwf7i85D5Z/sEQXD/JmcLjZvnhhnKLkaCyBWSJj8HkRrXJo2B3dOezjEW2b
	ae7clyMdGxS0XgQvsMz+GlP6sXU539MZzoLIgUI7FNy+IkVobXo9LiltmZ/8k1s/V4nCxrY4e/1
	qJcvVJfvwIqt/KnSr9q8DzN09ez5kc5QDQ+eHWgE+/5f501QjarOK4f1ecoqa08vATp54EFl8of
	OurYH+9UtUCFu/DinU8hE/okppcRgBYmW0+e3Flz2+EOOsgd57L1k+QyJAk3flr0WSI75FKcXEc
	6gvLSqqoz7SBq6A1gbIezZdcnEr821uVqYLIpH9wCiqySVivW/lyXPE1YynsznNDJ2hMSw7diWb
	mbbi+NqtJvk7aUjGbfiPPaxni/n9C0naFw6JIpqA2os2cuJBQmeMMhV2v0oDmymSc/H+zf/Olnv
	616xTDl0dRoYfitm+Bw2h0ph/4kKtlf6MV4YNZyWtnXHt724/okb7G3h79gEwLcN/7njvEF09UE
	YoOFV8bggFJ0N/TpUhZ4Yr/zQ81+g841gaPtDzySekxkSVjXDM1xAvou9o2CASoI+qj7YJMlkMd
	KbxgAgLbRXhYLAwSwRGlKLUHjfH3eSZf2fHMRh0p9PPIJhybfZtCD7eW9/I/HOALdQhHGEjnFlG
	6ZdR/el0=
X-Received: by 2002:a05:7301:550b:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-387521e7a98mr7430884eec.33.1796534193283;
        Sat, 05 Dec 2026 21:16:33 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:32 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:18 +0000
Subject: [PATCH v18 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261206-sm7250-v18-7-954befb935bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=1196;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=147AtSBGxFF0QYhXl0NHCsAVFha5o1ybZnYo6HBnHx4=;
 b=5Nq+52HCZ5wPrkIRis8wauIv06SnQ5D3KKFiSH6lVwEtcTYrfG7Rw1URpVDLi528lAxAbyfHL
 1lvK3+jSZrhBxeueofp9PqhhTKpaKkMasPX8N0ZgjKypXLlJGH9QF5/
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

