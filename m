Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128758;
	b=m/8bBbq++IO5bAIOBlLBPiiZ7X9ZVruiO4oBy5rr/mSXYUYm6agkJ9VI6npeL5FB/jOl
	 qLeizb7GMx9GLN/mV6lgEYCSS6Z0SqCqQKm4jcLwkjUvEbZpWc2f9tncERE4b1vYJovpy
	 9WPBAJ/CdRE7FA/vz4qggVId+xybL+r/KHpWVSmxdMVbHkafDKzkKRP39ftCKRinU9BlX
	 0jO8C1lmxm4DCy138bL5xV+w2P8socP8S0NNDTlQPEgpkdYGffDsO/78QwxrHruzIBwmp
	 E5fQAQacStjpskBo9BlW1iHdTuJtAfJ5MyXuoX/SaZoIaVGhycZRIybUd1UDG5reMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=OaAO6l450lqd+nyo5TrYtvWxnPe/E3nIKH5k34ZSEeHkL0eMSgYig4u6xpyqrmaN0UbW
	 EIsgGeplcLQ/lcWy/IgSCDvBC9icIKhoBfildZg6MlEZxv3NJyX9X57cdgR2+Wizan1z5
	 PLjh9FIVCpK+7zQSwK97yt7bM+KoNWQ+6oQpahGjz1xQ5NQ0Xth99dPVAH2JDw39Hi2lm
	 kDbcSbz2spxrxkg/7QGXxFV/C+SY7O8B9gFWqTQ/UDFgmKWT05R55Ej+AugcsCqsHUwap
	 2AnDo9wN9aU/Yk2ZEJFWlQpqvNISCwznM+tvEtQOhmtoXyyEx+vHqTKMimZF/HnnS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YA/6I52X";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CC2606A332
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 12:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CC2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YA/6I52X
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-380c28f9e35so12469151eec.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 04:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128757; x=1796733557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=YA/6I52XVVO5+599DKWqnBs4wHY0k3WNKK5gZ5SzEI0dbxEBgqNa9P5ehMNBKgUmk4
         YU5qcz3OUi2eTP4xsJufRTkQONvTrozAh1GGSObUGAP7T4ZSpQYl5EYKtLnV7PjDNhVd
         KoIFz+ppErDKjuEmlbuZMPF6/A9QAWhZMBWqh6u5bxPMPJa01eMe5+aqNp3czV1IJaCl
         L2t3W90WnNcE/BnJT6rzrK3vRxpRJKf/Pnb5OQPNX1kyHRbFDcs+182152CxSP3osksH
         oVI3djjQxxBGzea8fn94fxMwBBfyKA34aR4Q/b9cRiI/RYcVz92KzMp12fbN1N+jlIaR
         NiDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128757; x=1796733557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=PG6EgNq2HNFYmuGC0bldxPAwz/IlK/zNzWeWHbqLYrQ7e0c3mDWnTQxIB0HlY3rr9g
         ohRS8VGSy617fc6g9481iwtka4KTZgEKDKlA/Yvc3NHU1Pm16ytwCGNgJ9z5nJFEodgP
         FPUIuXpLQ+kbjrSdz+jRgU2UDDh10/ktzhQiMuKQNtr1PS80h8FXtueHvhMj9H+exOGu
         nTJUv5X4t7t+4SkfbAx6XJp9QKvAUzNCdH06NUCZIO6gtwJuQxq5xyE1B/Vfqzlhk0gj
         zIjWQqFBzpnvgr6nQvMdyHUQ/pguG2dMKSA173VVFqOJjP44Kixtg4nfUcp3LSWBqHUp
         0o8g==
X-Forwarded-Encrypted: i=1; AL+hErFMlasf7iryyTxm/ljP0W8fDNEjNeLJg61R7x4cwFtKRlbkJFIUkjagOXCVqXZejF2+RaWbiQUDgp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IRj7+UuQ0KJ5FGMVECJgi3I+Co9XTnJsCHl+0e7qQn+XRvuHK
	spqSA3q7sCtue/szRG5kBUqKD+j/A3GYUSYz7t5WG7SJMiw6cOBrm1RQ
X-Gm-Gg: AZFdTZfvrKW1GM8GxHBopHSP96rC91PoM9EPOAgBVyWi9EmpiJ1bALy2c8hjL2KUO9V
	QKHzNi4KWHkH00yJN5HD8yV1GHXLnqRIKkmEnmiVZFFEHfJHXVtFIK9mE/2/Sx+YfkjIq86lVu6
	yt7jyCF4LrbXhOcMKu0PH6B7ESvlOUcnZFj2oUw0V+/pnV8NxhFszA666Ev2/F3B+e9aDItuLMs
	Un/8BMJSq4uy/LzoE7fWKi4dRbgQOw+8GQmNIGVr3TkxFIWOcsFtLYcHZOQuc5FGM4Bj4obBqep
	ZTML9bEl9VgRRXi8+HwLDI0TUlXI9RKIxOZKq/hGZovzNAmOBLxXkMb0sAjZKFrgoVZWxkuI5T1
	PU/1MGR5bFZgLf011SQQHgZWKaeqEkPifuNvgxR69IKRQq7ubY9ey1M8dJYLQrRDgPbh/s+93Ij
	VUQ7094dTqlJa/LYNUPddipVoE6OHXqMsGg07pt2NqyJcNYfamlMdFR+bt5XGz1ZbQ4m05lmqG8
	QPzYIVXeG7TANQjR2f2q/rKZExbbvXY3jDVxZXhXzPvGWlsSsN7VYtqzzc+T5XK+tLJ+2LkWXWP
	zA2dExb3do4xQbD0SALrrTUgFaIgYrw3zhq05QLVwCq9+2BS6wac5NtQLvoeq1NNOD0IVas5Zrw
	96orawTIFu5r3qXRQCp8+f1r0yp1Ybg==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr51595725eec.5.1796128757410;
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:58 +0000
Subject: [PATCH v16 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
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
Message-Id: <20261201-sm7250-v16-6-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=OdlB+ki3JZh9p8l4+3XYi2gVvHD9/4Or97gxxjXTcSLOtqOKYTJyBlcbPVtpVGjfQ5VPRc9gB
 bHKJpKUD3QlB409FSbAmUGQjL2OmmOJyxQN/7amZOAawvxE0ab8HasS
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

