Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777650;
	b=Xyez8P4AjHkrU6FZe2m5O1bmaFj1H7jRoMqo+ONzUFHGTjU2lUz46hLGrcsAqdtSJWJF
	 Xw79W2XcKraAVt3jENThERTS9chMeAwY/2TXA4cmu+XUxmpzk74Nw6Y+99INY8WXt/7Cr
	 urJu00ca+ZCplMHntEEHSMT0Y7+wMDIPCRhOfAkD1JGLGRo/6Gf1FzkJazedEou9oI4Ru
	 W4kaa5Y0tY89hGWlMNqa6MaW3QlLkKhXRV9zmQDBsx7D3scn7nrVVRNjnPV5UxlL21dey
	 4Q3D2L4+CyapjdNlLsgtO5JkgAnXuj3ywzkBVDX/8EJB3/ivOQtiD/CLGMwSkKsjEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
	b=mW/FRJhTfuP98O60VW1dPYjt9BZhB7zGdKQTxy0qBBlgAGq2BMDg/S35hk7fpBIf9ZPp
	 hjqhyEyPNnBpKC4ZYFezjxGH/7Uu7T/aHyMSMtulVbNGZmPCG3YcDsTZTOifXjdNH0Asp
	 5ahHwt7ubMq26bbSXxo6HaIJuzcTQBnr6yE2mOSbMbQQH6PaEBUTBCqtGt2/esGvnVTuj
	 +n04NmYXbS75r5zTjfblzlb3kDwpzOuiYZHd5rKFz1IOlF/5Liyi5qDVGFDFJ2uBpw0Fi
	 HaSaMohMBSZN259nwfsB7DwFFX0EOJHEJa1ixsOi4BDNTaTe/Jdtx9dt0w5XPcvdnTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mG8cr3aE;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E8C606A32F
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E8C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mG8cr3aE
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2551310f8f.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 06:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777648; x=1798382448; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=mG8cr3aEtYnDzU3Bu+RZXA6AX65/h1bXKtID58j5IRLHK7v7Ehs2NZ7kHMjKBBVcPU
         kmTKLaJMXT2dvFbSDR2dqO5YR3G6tZFNwDfnj+ExI2kj4ycQx535JMBOFko5PgdIFrX9
         CGMcNHnvKStyRX7+nmSz3QSXEjYJmX+tMr126/75pyraOn9VcOF+DASVCxOucKPe+1sK
         DZT88c53J3MzPL9YgYB6FFIsIims65qLb23KtrIetolEv3gIcnivndulQ9YEIK2H6eZx
         t19fZqGfvP2NLEWYr/qEkp4cUSnszaIxp6Aj/dwfefZuKMhF2FGklaIRnGDMdGiiJ0Jf
         VEcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777648; x=1798382448;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=EMZQD4v8yWWYTa1y2utGjvS+uvu0Vr+Gr2q32/mgL6uGehXFD0Ly8HOAWh7jXTSXzo
         gwmBJ9KsA+zEShzEIygUDm2RcpEkRF22FLToY2UOfmbUkh32IK6SVMtT0nXWsu76plEZ
         4sxVR1TTnB1evnmkJQaqdfCBO+5dJUB/SQAK80AqlyKm3IbU4iUI0MgYalbXEEqMBLbX
         NTBWlIXnaIsCxUTGvstHidLx+CbQI7F/I8dyjzAR3Z+hM/6mjMe4Q01rSetsPyzxtQfo
         wWAfTZkl4m+9OB5A0MRkqXftmuX8lDbyzeZT10nRVppEzDrhFH9YVczpCId9zgwVpowt
         lQlg==
X-Forwarded-Encrypted: i=1; AL+hErHDKnJeWkPStdjizy3CEOvjwFQVg6JUa9DLjbZCgEi9IRffzWoB95vrPBY2rlaV2U/pnnJTvTr9EcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4UdY7EUOz4jHh6PBFUx0h6n1gz+3tQzZr1bzcYDuce40JQ85V
	aoR/qYif3DTjyz//Nfbtd2IoR26aaMsTpH5jCeTo2eq9Yq3xYsFlVIVYWQH/wEiDaRc=
X-Gm-Gg: AZFdTZcXWrEcX0NqhtXeO6Cm0zfSGdQzAUJ+5O0i18MUsVFXqEwm3NSfFny1eZNU1vl
	9EZAQAOLDAfoRHht+pZwObuGBe5QOBE8CWUWFG6TqBFsPCcAsUJ4te1O0pF6ow2L9qKtIM2MWja
	GiO8VI+9EjZCCLf9Yt3bFtSVfxFxo9NUoXiuOsV5IEIrss9ijb8sgzFIYHDJZmP73alcD1Y9uwc
	tsK2xk7NL9HBONLu/YJxnqSGbOqdWqwZZFjwUxvt4VVpEwmWbRoxnXYwql/BfWTncduhPaNiI3W
	wIvbOLY7Ze0Ep6PteKdWf7zFVy3df9xyEwNyHzvbUz2r3YEKyCQedLjwG4PpDcJW++XdRWp1zqL
	SEsrxVSNf0kGkR0zyWDHoo0rz5Kv3rAKP2Dts0H+ocyhYMsxK0gXCnKXkDNEYii4HBHOjV91Jns
	v8lxWZ/Xz3zX4T/4PMgqZTm+UrNUr5k07gAck+lc5KEKl6SEQEdJV45hwX0r/upTu18WuNdSllz
	2y/ly91zUh/zG+ARJJAvl8VdefKbrgt9Rv+ZcAwbjxrCsJrP9z2/95Ria4jqBMrd+gw66N2scbr
	tDstMJYVzMKhFmlG4xwFG81ssm4GAxbD3+aY3IZUoVyFxJDpOTohaEHWLtC3KT5uTJOCPQ==
X-Received: by 2002:a05:6000:22c9:b0:4ed:fd2c:fe06 with SMTP id ffacd0b85a97d-4eef34a08famr7472361f8f.6.1797777647905;
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm11053772f8f.57.2026.12.20.06.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: msingh2127@gmail.com, Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>
Cc: Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
In-Reply-To: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
Date: Sun, 20 Dec 2026 15:40:46 +0100
Message-ID: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org> wrote:

> The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> (0x200). Both the demodulator core and the external ADC clock use
> this register on S4.
>
> Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> clock table omits both clock paths and the demodulator bus gate while
> preserving the IDs of the remaining clocks.
>
> These two patches apply independently of the other SC2 series.
>
> Testing: Booted next-20261217 with the combined SC2 and thermal patches
> on a Jio JMSC200A (S905X4) into Debian 13.
> eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> list contained neither demodulator nor ADC external clocks.
>
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.

Being that close I suspect the ip are actually the same ip, just not
documented or implemented in the AML SDK. If it is not necessary, I'd
prefer to not add another match for this.

Jian, could you comment on this please ?

>
> ---
> Mayank Raut (2):
>       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock controllers
>       clk: meson: s4: Add SC2 support
>
>  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
>  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
>  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++++++++++
>  drivers/clk/meson/s4-pll.c                         |   4 +
>  4 files changed, 253 insertions(+), 2 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-sc2-clk-c3c16df667f7
>
> Best regards,
> --  
> Mayank Raut <msingh2127@gmail.com>
>
>
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome
