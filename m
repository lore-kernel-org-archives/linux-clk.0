Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433216;
	b=ODsIfhOSynBq7DeDFwTU5Q+LcwTTk1fKikADa8cLoCYrIpdvrI2ve0LWEJhl9y1Vdens
	 2IHxKzbcPCsQisfj+w1pWOVNRgsbJ62TT5qkNmymb+tY0Kv/USMm4gBQnvyuDLkY0fSxD
	 FHWnuusuIPFa/82yDvZTyOnLb5TLhR1ARSb8CC1wJ1wc3G54hASoZobo9yrfgFlITcuFW
	 1QuZchHMJBPJp0P7sl948ST8DV2Ui7sC3FrgqYZl/XVYUFIMWa37hsYGV530JWuKagsqa
	 ij/FEs69xHo2KA0PPuXTGCE7cex+NE+PXxOZRDm/xOyNtxeIqLd+MPzmkOxfvdK2teA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ENw1C9Zit+BqGCCX9fes8VPvvB7LLs9BCNNaoUWi848=;
	b=5t2w18TVwiAPYDDLf2lj1qcAavUpUcD4tBg6ImAUI9HtQkaA1PtY1gEyD79vHQOZc41h
	 VsXhSJR2Ryr2ED3Vmj5JDmPxHVVR4DOXqLjCe+Ly9wJ/v5wk/63aLSCzxTnFC7FnrVxGX
	 3UaqqDc+eVKSBUyBIAM4xp2nawIDs7ZbQ3cXS9jd9XbpbH2Lsjffjt4eUPYvEx3IJ0924
	 eASKRiKklmYj1kdm7HkcPxmHvB380XQTae2X3tSKoFnT/SqIEYKDbhSBt7IvyGPcICg5P
	 dxuOX9gn0P+ImZit9F/1lF2oZjC1N9NDcQtZIqkqYuxF1F1b3JbZwpz7yZ5NjDZ6l8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToqSwcDF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EB2606A31F;
	Mon, 28 Dec 2026 04:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToqSwcDF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007E01F000D9;
	Mon, 28 Dec 2026 04:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433216;
	bh=ENw1C9Zit+BqGCCX9fes8VPvvB7LLs9BCNNaoUWi848=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ToqSwcDFlons79zytHw1iaWiogM18NtDCkdymr++Kp+p33K0OfXbGGbxKDsIby8oX
	 weN/rXAKHQWd6OIVG+XI4SFcZ5PiZlnIIKDD0xNr3eFE1r/3kqrV4kUb9iL2uDxPn6
	 +DHRY+auyKaFUM1ydlOB79dybPxjGLw/Bt8SDBnTSrq8HmmT4dOLMq58DN62sngfe2
	 zyfDQ6f37qScJNXEEc7O9R2l2ZlP3zrbzVgaFysYkjquYkcAIY+w/TNRj3URrNb+So
	 bjWXSYsgtEdO4a8ycfx8pqs5va2iaCPM1PLYoW6IoPe/ChF5X4RjDFZID+VvabNgb9
	 2u/9e4vk/LYOg==
Message-ID: <sashiko-outbox-289980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] pinctrl: pxa27x: make the LCD and I2S clock output
 functions selectable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingjian Du" <xingjian.du97@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-4-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-4-a63c1416be8d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:46:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: pxa27x: LDD<16> and LDD<17> outputs omitted from
  rename
- [Low] pinctrl: pxa27x: missing Fixes trailer for commit d0e3096859ee
--

commit e70d07716698327bc83641e26841f443d90696e2
Author: Xingjian Du <xingjian.du97@gmail.com>

> pinctrl: pxa27x: make the LCD and I2S clock output functions selectable
>
> On PXA27x, the 16 LCD data lines (LDD<0..15> on pins 58..73) and
> I2S_BITCLK (pin 28) each have both an input entry (dir =3D 0) and an
> output entry (dir =3D 1) in pxa27x_pins[], and both entries currently
> share the exact same function name.
>
> Because pxa_desc_by_func_group() in pinctrl-pxa2xx.c scans the pin's
> function list in order and returns the first name match, it always
> selects the earlier input entry. As a result, a Device Tree pinctrl
> state can never configure LDD<0..15> or I2S_BITCLK as outputs, leaving
> the pins stuck as inputs.
>
> Rename the output variants to I2S_BITCLK_OUT and LDD<0..15>_OUT so
> Device Tree boards can select them explicitly. No in-tree Device Tree
> currently references these PXA27x pin functions, so this does not break
> any existing board.
>
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>

[Severity: Low]
This fixes a bug where the output functions were shadowed by same-named
input entries.  Should this include:

  Fixes: d0e3096859ee ("pinctrl: pxa: add pxa27x architecture")

> diff --git a/drivers/pinctrl/pxa/pinctrl-pxa27x.c b/drivers/pinctrl/pxa/p=
inctrl-pxa27x.c
> index b3acbaf8c85f5..7f00cda31d22d 100644
> --- a/drivers/pinctrl/pxa/pinctrl-pxa27x.c
> +++ b/drivers/pinctrl/pxa/pinctrl-pxa27x.c

[ ... ]

> @@ -252,52 +252,52 @@ static const struct pxa_desc_pin pxa27x_pins[] =3D {
>  		     PXA_FUNCTION(1, 3, "SSPTXD")),
>  	PXA_GPIO_PIN(PXA_PINCTRL_PIN(58),
>  		     PXA_FUNCTION(0, 2, "LDD<0>"),
> -		     PXA_FUNCTION(1, 2, "LDD<0>")),
> +		     PXA_FUNCTION(1, 2, "LDD<0>_OUT")),

[ ... ]

>  	PXA_GPIO_PIN(PXA_PINCTRL_PIN(73),
>  		     PXA_FUNCTION(0, 2, "LDD<15>"),
> -		     PXA_FUNCTION(1, 2, "LDD<15>")),
> +		     PXA_FUNCTION(1, 2, "LDD<15>_OUT")),

[Severity: Medium]
Should LDD<16> (pin 86) and LDD<17> (pin 87) also be renamed to LDD<16>_OUT
and LDD<17>_OUT?

PXA27x has 18 LCD data lines (see GPIO86_LCD_LDD_16 and GPIO87_LCD_LDD_17 in
arch/arm/mach-pxa/mfp-pxa27x.h), and pins 86 and 87 in pxa27x_pins[] still
list both dir =3D 0 and dir =3D 1 entries under the same names.

Because pxa_desc_by_func_group() returns the first match, 18-bit LCD panels
still cannot configure LDD<16> and LDD<17> as outputs, and the bus is left
with inconsistent function names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-series-=
1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com?part=3D4
