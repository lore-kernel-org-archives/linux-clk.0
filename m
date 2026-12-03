Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289879;
	b=kunucJZu548wbnLmg/tXM0gP4d05e+mofI2rAnFt69+Dx+FPAMKGbi9ayPxlRLyi7lJ+
	 7ZCYGGNH0EbQ03gV8fAWcFi5NuOsKpOJhQ0NMMbS4XtM8KjxZzsSfgz4ftg61dflru3yW
	 vc4kKn65hAWoYBSHjItPbM6nt7licNAirZ0OnCRrETiBzEAlBdiZuwRawjNka5gVwGG2T
	 gdUTagHKI5RTtAr6Z9MtK/DsNqmnQct/+c6AdnQHUpBNrIa1vkKHXhlzAgHyS7Bt/IYMc
	 t8SNc/iXwrxcWB5f4RJDLzdXJFdQ95calgjlkOn/yTuFZADNZ8j1z+MUkxWi/ibr58Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
	b=CrlnTipbHEEVVFQS62Qi01o0C4JYqaT4UuuL4rEDIah3kDEHcPKHe1zyavrqgdS9Vdq/
	 afMofUNoB6/LaiynbvZN3tq0BVl9Bkp5/4ZjElpu6Lzi7Qm0QPGoP+4UDsQ5KHMwTCxbq
	 UgnxNJJBAiITrgcLP1huq6j4qBiRPrYaKuArOOFiahRcSoIgqQ+AN4d/haErDq6IW0dlz
	 wUraheeKAbRvQBH7R9zwn2ui+D8srdG/f1ClOuWOP+My2ILjyD/NvCS2GC2TYS/RcITh3
	 tqy+hGU3Xr68obf3+AJYxAXIZrbOGtnaOJJT0aT3LuN9nu6pepn1bC7IYlZ98fkPutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGkSorXP;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113E1606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 09:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGkSorXP
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a574bffso1277233666b.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 01:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796289876; x=1796894676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=dGkSorXPDNHzitzd/39xHg2Uhdi21nd4HfPPlFXDk/I4ZyNk6G1z73rugK+WUjQt3D
         ikRc5WzCRoeYfHrYYvmtD0uUh9Mo7kE7WxbowvLWbudeyXS8ivl3yFmAQAaxBDhmvmLt
         XUQk/hxAH2r93o1uQ81FZAkwwX77xxLQ6ilOkyxzNylWWD+CGZygmqarSbvuv5+g5PL1
         I9lvZ3tPyLSwKr9rdkPgVBMGte9sdRKu/6YAMvPivjm/9FaSl4/Nd7RMdGEGPKl/JP3D
         VJXc+PwgpunEjhxG8mM7PPYuKx/6zMAoRJHYD3cIPDDc4gSPHEGlPKd6n72Tsq2xRXIM
         FtKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289876; x=1796894676;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=cnQL+z0V89CtiQaUW/qkVEfHzYXQ8NkL5ZET0RndGQNgKSVISc/R5sLrADVwENnLRP
         9HlqvtUnCaCzbMq1jNB+bGhDU+WGELizDoOdB3dQ/CphRMuOQzr87rNJh6PtQiBMpOQL
         oQqq06e8kBMqbbFAFYRBFc7rGHK39vGLnG1ZUEJEbECza+AAjCeBhPWWLStN44SiJ+O5
         jzkuWXzGhCRxUdSD9S9bQcF2kdVfAwM7LLU+bYjurAx5DuT9mc+jLrcVbmwbZbheJsSM
         STrMppGnqgCxWVoHJwdT1t4Gxvjr5IU1TicNvJdqtTyZiIb7rHjm2PyrKASpnUS9hG+P
         +wug==
X-Forwarded-Encrypted: i=1; AL+hErEDV1HiVU6rGSZHk/2fE6JauJ4hPvBmqWKujglgQvv3vs80Z6iDVhs9yI1ek29YpQO9R9AgikpIaxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F2g4bG6K9o7W9U7F6e3ffGvLOwiHLeDxWWm58GYQlRGXzAq9M
	/XVP28z//tA7ZgLzH5u0vgXvAE5JuomhcWjtXMBEQk/1xt12mAr77Ti1qVNEgnfStPI=
X-Gm-Gg: AZFdTZdcaamHQ/Ksk6BLKh54mCvZHmrmqtmV8e+jCPQpijJ9m7yJyYfYddbvQqlB3UY
	szmI8tkMgZbNE+eFnq59RIGU2PMYKQLsCbN9gBKWiQfnsYTJtE8idGkXSXlSVZ+yCrun4VyA1xg
	hEBdQDAj7ZAK2HiT5r3tEpSouMmFwUmanQ677JNfu+m0QqrcjrUC9/ecyqxbSYriIBEqV7U3MDW
	TA9fgrZ43zXJF0me/+NmzwOxaowZuQQzTI1ZExPs+mYGHlKdThAhglzcrxTrOyhsdfyQHTrAYtZ
	2Q5diCwF7cY9512nGrf7f5liMOLkp1olVFtzzI2+BfKlIzobaZOUQHuUEiK8z8UCqzbgJHqhuUD
	XMbiKsFxoVAHTdWXDwOgOj8r41uIFNaMyAVZeJsZiHqQ5j5WqA1La65s45XLSE4ueS8XR/kn+fi
	m+IXJpiGVwI242zaG4OaGAPmOlS30mT+P0qqj3KBM2+PTHv9EwSRyksKX5a+96Bf3xeqjkT6IJt
	ki+UFOQXWF7CZnmlbX4ZGjublQn0RjnjY7HIsS780A4fMhvoc9/vvCaerAEc8mGNjRFoHO75awF
	I+NTMDGvR5zf+wOuG48Uk3QMf7wNKvcMb/Ji/qb9GSWcVTej
X-Received: by 2002:a17:907:d8f:b0:c52:4f3a:bb15 with SMTP id a640c23a62f3a-c524f3abf8emr60257366b.19.1796289876676;
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5248eebe17sm53033666b.74.2026.12.03.01.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Jiebing Chen <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
Subject: Re: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
Message-Id: <179628987325.3767986.4052177753363299532.b4-ty@b4>
Date: Thu, 03 Dec 2026 10:24:33 +0100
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=303; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=AKNfx16hXc5eXnomkHvLi7OtoqRNCeu7/aeXLmGLoLQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCpsGZVaqTLnDvffFgvT2ralUhB8PCu0+vOZnE3t/WO
 S3/j9H9jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwk243hf4lHdfFdU38Nk9yn
 1zoKNws93sIhWKpucyo0Ja34X0WNNCPD5t9/T3AZfHzClbf1nrAZ97kDV3yqxYyvL9F3exAlXXG
 SHQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-amlogic), thanks!

[1/2] clk: meson: axg_audio: add S4 support
      https://git.kernel.org/clk/linux/c/3b9e50f9b381
[2/2] dt-bindings: clock: meson: Add audio power domain for S4 soc
      https://git.kernel.org/clk/linux/c/1012408f2833

Best regards,
--
Jerome

