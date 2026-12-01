Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128738;
	b=b3Y7ZTSm8K2FbqDmeD7Eo8Y3l4EswcdOyzYlSx56TLNy+yH/FBpWGY7vDH52/5R38xTb
	 yk6o7qgZMh/lvhORZfvy1NtbrHaGgKjphL8NPZOFVZ48OwfSD889IGIEXiFdMsDKT3XO5
	 TgQWPVVO/enGHo2QCFEH6otxCQ2papvd8KRF/dYyJHrAVboW46PoILB+uk9Wl/1K2wnOt
	 wDJ8A2DoH/HtnWqvG97UZnoFAv131X90dd5A8CwiomW6pevvnBkGvNvEZ6z8zn2YpT6jz
	 nlIYYW5us545KZLeOx94VMrQmmI0f0MRE6KDIX7Cvr3kWTZvQRDSdaTgnsjKpz87vqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=ZFvyWx32IvyMcVE/+5k1omJOzEK44W5ecvRn7GfKn0T3tG+LvTG2CIcbmd8NeMzV/rXc
	 j54FntKvAMVVuYpKqcvXsIxAAX6ruTCIttj9/qwbbLXFSLNNH1c5at2MSL692eMVMYjjc
	 T7fzSxzvXxgeDwtqGabbxwOEZV2eyOQX9zEJ+M6XSTyJ1UILErA+OnWosptUN1uhto5fA
	 sMUGbJnwFjEXr8xmYRceRTdjSD0zsoEUZcosWsDnCZEIF7baGO5ukkdKotQ+/kj2rhrmK
	 PZ0V3O5usQjaL/wCSdyVmOas1Ha3uv+Jy+gBYLx2l8+OuQ0u2DsXdvjcSB4Pp7ofDjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BA7606A33F
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 12:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BA7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so9087916eec.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 04:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128736; x=1796733536; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=H35hgXoxoqCyT9zyIXZ2U3ghxSKyWDNFxR48TAbNY3gtu+JxJS4Ow41yjhPvM4PE8V
         Ia81MGGW5tJ7MWueU5mGgHsmkFJqMZZ9l7SlbMrllzCc7Q90TxScjZnmohliMPRtTlVT
         vxLbVJu+crGQQFQl/FM1nvXABGiwt8ENZ3Qnbm3ajIuGGJ1j/JHGK+h/gAvxjpFfWcTM
         ceaH14zuLX+aW2PWqg7ZlSQ3AOnzfoUqmMxKmm0zsW5M9rlGlQA6sI1DL3mVFp59Onia
         JK7Ooe+HLMpE8kUu3yFesKTjaUKyPm2smJpSjepIJMK6wVK+2sz7V3vgxwLnM/r0t4uy
         2nTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128736; x=1796733536;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=XxmA2uzJSYz2Oe0RsvJQvgDQfwBu8USi3qpBRx0P0hRkLXKevoN9zFdq8CDp8E4btV
         /FjKnxDYYfRcfup5/SxMeMkJkoCz+ut+p2huiv1VNEkpj9OJ0yEKyZWWXmMXdI+1sglM
         aUXr7nNhErnw9DRVtZ9giQQsLvAAj8ZewTmTQqbHrB03Qjd13cUK20L6/gkPrtu72X5/
         y96T6I59xdHXRJTXxIq7d39hNGxt6ga2Sd96T0rtOYOHeIy1gQXPcFfOQ2RPuJVALDDg
         oiuEk6mpKAiZtCiDKn3/FjMRxZIXrYIn9L5W9Vx+Qtwk5na0wZGwjmMHboG3lF367/Fa
         5WEQ==
X-Forwarded-Encrypted: i=1; AL+hErFM3h1t6kxrmRsuYJm7+n2GndzCYIwakGhbPGtjQZxNRLE+pnGy1U+qthelYebxMuEV2w9Li8V2bfY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Svi6MgOGgkOCT04O8ADPNum0HtFrgDojdRNxJAoORLgtxzjcf
	BF2e6RZr9LRhCL5TRdo55YU3Zq95OoYSAhYduWvLIL4mFPmDXLa8mNEO
X-Gm-Gg: AZFdTZcACmsalTQNJKoCHkaE9QTPkpysLVFUhJYPWDlQotZ6FozWJVnEWXgV2jFJbO7
	sk+LgRkwAAfmKjA47lEB0UciQidAcZp/ZjmYvSJeutGi26//SQLrFUKyGLF3AQP85tl/woC18Kf
	xUoYkd7JqGShsQcL19E4b8zZrXQjtcTOOPFVtMwUK4kPpswYmzEklrV46WnkJ/YZAwgmUabQXS8
	jASYDjc+RPwctFXCRjQkHpn25wloMd7fuCAIWQKnddL9q+kUQybkCT7Q6XHZrj4AF0AZCL/lQuI
	jKWZXpemQlHZCLyzvpFbfPDXSNcaCAATpNv+sh5alWD3Ofywv/XrwtOhG8OF9wBlFIrMt7p5M4k
	Z7smkCJsNwUhon9pMIC/fOtEzzmbXBRcYGhbh21sZI13AEZYTPXmefoOP5tn0rUrwLCUT55ge+r
	/hQNexJXXJvb11LBnRFDk7tEnmtYq0NHVMMAZ8bTdvgS7Iog5QjX2lOmx8v7kWem+lmqyIzbrMH
	VRgE+UUCaqS7zA4+JuM9f+nuB7v/DhxxFZk/pYOBZ+6DrMRfvyODQO5fnccadrvtlUqZ9UYihh7
	B94vGf1VHJZeG2//Ks2Nigy/dt9FkiZCgeKlbWeKnWoNeY3V8yepCPh8JsR3RCgC5kzJjCiCr1z
	xfzpoQf4=
X-Received: by 2002:a05:7300:d589:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-3869ff18213mr33476035eec.4.1796128736444;
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:56 +0000
Subject: [PATCH v16 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v16-4-ff2a373e16d3@gmail.com>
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
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=iTaxikAA4zrZVKlrv0ckxnUhERlvh8AtEaz767wp+qg1UYRmfqZrK8yaWqgtlzn3S0V6cU0W1
 7O5Zj/b0FkxDba2jNEhL5dlH5B3EVoIMX3JoqoVeGMRenm70JeEyobb
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

