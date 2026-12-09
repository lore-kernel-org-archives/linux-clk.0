Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824975;
	b=ctRWilAXZi/RBNJKIEaQuXNzsFB9c2IH1X8WLyrTiIoGKfiX3mdUkzTcaR2lgokZ3VfZ
	 95ruvWrOcTIM8rGZtKDnYJ2pTRMiGlPAmN/yeBtMTH00TkCAlBDlBM0wt3MAM+Y3KoJQe
	 NaPeByv+d8EffFqLTDlILBvtKR9A/N9CKvhp3Z9RHoA2tpCsqf41BjigLt3SYQacMRtbb
	 I3PrgxsGzEpbb+PAS0MculMElG9D76J+KyyUH8CJm7DTh5letUySKejgqIf4tdS2UTtJh
	 CMT/cv+blUZJq7nC2uyJ0xHRGg6i0tb1WcJUMdracY3WgLZEGDLG6zOXf09n31zNU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=;
	b=40mLRKVjW3/3VnMrlKJEgHhhw14INIOQHC/yUWenm83g48bneuYaIaRlH67j7VsAjs9A
	 cP62kGW14s6ha5XygAWH23/TVtbKqkO8DO3jQqyB6rAyK7EPw/8mvpkv9f6/SEfVCy0If
	 uBq8xI/cAXBB4fCbmprLeq+2AxKpu6zePhpSVCRitHqPuSQm5m2vsdsNsPSDCh6E3iSVM
	 Xy1i8Hhz4zVLSwWuLY6MsxiGM195lu2alN6VZKsDBkgxJhOEBJG3Y9ae0qOXyityW3Fmh
	 s1D1gS3iOjlmv/al5Prgs8bw+ONIBhy1ySwFcahfWP0BUpaMJQXq1cxjcj9FemW1UxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="gGmIz/Ts";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553E2606A31D
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 14:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gGmIz/Ts
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso18701975e9.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796824973; x=1797429773; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=;
        b=gGmIz/TsnipU7Db7oD305jtjL9bC0utg+4cUjHkTbgD4coD6gDP0L/0TMMEptJZH9P
         WELLGd3n7raEcHvmus/NlPG1b5Dogb14ilkq2xI7Pst0shadSbHI2Is0AcU2JTAXxAdE
         lNGhmFUTxTMz9iCXPsDUn5mBA0M9RYpm4AkrBUVbKk4/vc/UOFj/Gy8nGIXHux+6VKTQ
         6FKTBccDPDZi/VJ4E0lQi5cfGBfL+JaqG6rZNQX6PtPZo5ZEEAzn9etcXS4bjRbYyF1T
         H6LZhj2Zv7upXaRqhppcQZ6P2ObI0wqvJyWDSZbvKzuvQGPdmo5IzG5wMPVUZ3hwKxpu
         7byQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824973; x=1797429773;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=;
        b=fJPh6efVBQM5ptRu04ZFeHllB45MDyAMBb6Za6aAP+4qJD9lSgm4TMsDYSUE/2WhDQ
         d3XQT+ANqhQBy+snp310K+V7pxMPU2RzctyY1VdlZ7NC1aMnKdWWYLgs0tIPKIBzajnp
         yvBsWK3pGF0R6N45tpyg7gUoEB8vcoMcQpIQ/sqZ9vz5LZwQxf+evnQAF59+r0KMKonG
         P/RH2y/VoIPCkHU7ZkY3z1oEqXHm7PTpUCvHPMY7/yRjwtc/LzgyTDuUSaCxghD5gkJZ
         yU2bgYhLnACYA5Vqi7TQE+ZS30rkNSG0Wt8DixrTNz3zO1DNKmNAGyJLhQDnh+RYDbvm
         fC7w==
X-Forwarded-Encrypted: i=1; AL+hErE14o0gNYazYaI53biagn73ILNN4An2qge5rK5qP49O8pNQ5sjAbdcMWJSN5PDSXu+RosfboFioxQY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1qGYAsw9I8nZq/Mf7UImJ9cjw7aBo5UF3sSdOTMC1v18WedDL
	1sTrtMyTwi2GiLPx4JG1UJxIpyU+ZwSXm3imrgo2oed6zkFSwP9aIGsShJw1tkjWkJk=
X-Gm-Gg: AZFdTZe6+Sw3rCrZNRSQ9GqJicEyvpEQf0wMh38x38p4PMfT2b5Pu5pBevl80r5GsER
	b01YUBHPzkmt4Nv8AAnQckwlh+lw4EkwezkI2apyaMhLFY9zzy6obepqxquzKn5y0HtZZyUTJPO
	VfnpN5lk20ppFSnmZwmNprZamNd2hte5bNJFNcd/xQSHEtTFa6tvG4n00C+7lgr8AcPyp7tHX+7
	P6rEk9XSNA4MPq2f0D2LxtOPGMdebtUeRIpUkfQNvVv3yvRHGxAsFD3OGp5YFMjQ5lIunZ5YEpK
	vN8YIKspgXQAcwuK8bd+5PzbQJLgW2FdL81VOclkXJAhHElIrVrFskWAdNS/zdnrh9HJhn8qtKC
	D18zQK4/LOfUSTswNGto15565uBmcHy4lOVehJxKG+LlKoKAzblxXOfevIX59coz0IctKrU3jtN
	KRgPc8NwIyYpW5ew6ouDKNgsNJdlsEplaPk0wZHkIEgQ6zYowV4KgcVmOgcXlMtgczhYJzw6Huy
	hkXWHydjTRKwaaa2MWpVYRW9ot+IPPwldJFWVAMObrUZpjrtcc7XxBAQHxumT13vDyL0vZPc1mP
	TvbVicMo7gwQm0SuEn5Zox+iqX/6C5Nvaw4ZC5erF4aeIfjQmNxjcL7J+t/jO99oiBG6GQ==
X-Received: by 2002:a05:600c:674d:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc0ec6f8f4mr48685785e9.0.1796824972777;
        Wed, 09 Dec 2026 06:02:52 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f16bae3sm37551875e9.2.2026.12.09.06.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:02:52 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <29dbd070-4df7-4a4b-9623-93fb425256f4@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
 <179631186463.3767986.3442138496590879190.b4-review@b4>
 <29dbd070-4df7-4a4b-9623-93fb425256f4@amlogic.com>
Date: Wed, 09 Dec 2026 15:02:43 +0100
Message-Id: <179682496330.3916230.5528377883562741468.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=658; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=2/ZkQ0fZ9BzTsIZFDnSAEUhAd6JZ8Dvthv5yMA3ViPU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS8c1sUx/8XvKKYeVHb0G2iJOLnjz+v+V4puPn7ypn+
 rN/74370lHKwiDGxSArpshSw10t/k5S68us6Tq3YeawMoEMYeDiFICJtE9lZHh58O7W+Z0cH4+d
 79DQbj97PnL15Y/TD5QHFPU6Sri2rlNlZJglNOtcbgrL37PzNmVL/F6n9pj/2KbdvVeV5rzkcfv
 /xpEBAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-07 20:04 +0800, Jian Hu wrote:
> 
> On 12/3/2026 11:31 PM, Jerome Brunet wrote:
> >> The pre-divider is currently described by a dedicated n parameter,
> >> although it is a plain divider between the input clock and the DCO.
> >>
> >> Model it as a regular divider clock and make it the parent of the DCO.
> >>
> >> The GP1 PLL table lists contiguous multipliers, describe it with a
> >> pll_mult_range instead of a table.
> > Fix the description
> 
> 
> Ok, I will fix GP1 to GP0 in v4.
>

Hey, If it is just say that you will do it, please don't send a reply.
Just do it. Reply if you need to discuss soemthing.

-- 
Jerome

