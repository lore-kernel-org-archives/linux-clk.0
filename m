Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900879;
	b=jkrR4ZHhhQl1RwzDoC+K2/IRqidzlv66Wn7ykea02CjL54Qam3C+SRxiFypZlnaUEW5a
	 GqMJ+iOQiCjRyCkeqFTpI3nJL7BIG7f955pD6cvj6frfMnk4s2dy2aEBzUrDhTt0h271N
	 NsmqR+sYYshAENY7JqkEGpV+0D9zlYS0DvWHniSWDRRitwg+w9Y71HtlMoVLOOEwuUG5u
	 rNcfv2RvkF+AY7LiAgRLvbH/V2/5aNaE7/Gr8vfy4go29+DRHd2/8szlI1c80eKtgcORP
	 ayoYxwVk1C1n2ogmp9IIqiuCOqSj/9KfprhHdUJN21ZRG3AsB3SFJ721hHgUGJcaWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nuts4xffId/Sh1OTfkAFgvUPPxgUJ2eZz2XcIkWpr0Y=;
	b=bLPDCt6PL9wd86XKs+NjetnctUO8GVZ1eE62pLOHgLjqdIQ4f6Nfd8NHk+1iDLq8aUHj
	 VOUCcP/l20T218cPq7+Fe5R4bVOeYNvJJmnCtge2TFWFkbcMf6dsI82Bcpcj6ryDn9FOp
	 w+aAvouc6HF1q0IWaFL2oeFL7NYTGecUFTpNDjrTR25SEdkEDAX0JWQcsRPy/VRdZxPuz
	 I/s7JJE1SrsVvyfCqOQxWb92BH4zoU2wYf6ebjKqYPFAPESKJE/NnuFMkda5linvxPdv1
	 lnZ3lnYuKlvEho+0Qs3ktB7EA+mJJ4cncicnbs/exfejWD/UoolyfT5rTXBkrhwInPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPS92qPS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B72606A681;
	Thu, 10 Dec 2026 11:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPS92qPS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64EF81F00A10;
	Thu, 10 Dec 2026 11:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900878;
	bh=nuts4xffId/Sh1OTfkAFgvUPPxgUJ2eZz2XcIkWpr0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPS92qPSVCcwWwwxpRbADWUaF6ZP0oAroXJe7gtEUPjrQrxw1WKUFa9/WlDiqxAkl
	 ZJXI27gFKfsfVeBybnPgttsG7246HgO6BruUCYlbkgBHfuwteT5qCgOA1NKHEfMMyj
	 dn/1pGqXa3NMcOo5wtDEi9/HNeXyc5hhcMpM3Vmk2vTCzNSgp/CIsRCJDxVbY7Erop
	 Nj5i6j9Y8Fp5hi61qJBGnl/pTgO2Jth0hpvnVLFErTV/AemohEbtRqW/3FUla+w8ef
	 gTa0QZ+R9zmIbEFa2HNj4tq50prmhWt9ipdBFfwjcJxK2bOHxD5V6wF8pXlUr7DdqY
	 wrFoL3k+8Gydg==
Message-ID: <sashiko-outbox-260880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-mt2824-clk-v1-1-3b9858947189@bootlin.com>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-1-3b9858947189@bootlin.com>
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
Date: Thu, 10 Dec 2026 11:07:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: clock: unregistered metanoia vendor prefix in
  mt2824-pll
- [Low] dt-bindings: clock: mt2824-pll header exposes MT2824_PLL_NR_CLKS
  count
- [Low] dt-bindings: clock: unrelated fixed-clock node in mt2824-pll
  example
--

commit d5b557e247d8cad14ca594109f3ac410a7598f36
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: clock: add Metanoia MT2824 PLL

This commit adds the Devicetree binding schema and clock index header
for the Metanoia MT2824 PLL clock controller.

> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.=
yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
> new file mode 100644
> index 0000000000000..83ad8a08fa204
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: metanoia,mt2824-pll

[Severity: Medium]
Is the "metanoia" vendor prefix registered in
Documentation/devicetree/bindings/vendor-prefixes.yaml?  It is missing
there, so make dt_binding_check fails vendor-prefix validation on this
schema.

Adding "^metanoia,.*" to vendor-prefixes.yaml in a prerequisite commit
would resolve this.

[ ... ]

> +examples:
> +  - |
> +    ext_clk: ext-clk {
> +        compatible =3D "fixed-clock";
> +        #clock-cells =3D <0>;
> +        clock-frequency =3D <20000000>;
> +    };

[Severity: Low]
Should this fixed-clock node be dropped from the example?  Per
Documentation/devicetree/bindings/writing-schema.rst, examples should
not define unrelated phandle-target nodes since phandles do not need to
be resolvable.

The ext-clk node name also falls back to the deprecated branch in
fixed-clock.yaml.  Keeping clocks =3D <&ext_clk>; in the controller node
without defining ext_clk is sufficient.

> diff --git a/include/dt-bindings/clock/metanoia,mt2824-pll.h b/include/dt=
-bindings/clock/metanoia,mt2824-pll.h
> new file mode 100644
> index 0000000000000..2abe657eff4d5
> --- /dev/null
> +++ b/include/dt-bindings/clock/metanoia,mt2824-pll.h

[ ... ]

> +#define MT2824_PLL_PCLK		0
> +#define MT2824_PLL_PCLK_DIV2	1
> +#define MT2824_PLL_PCLK_DIV4	2
> +#define MT2824_PLL_OUT3		3
> +
> +#define MT2824_PLL_NR_CLKS	4

[Severity: Low]
Should MT2824_PLL_NR_CLKS be moved out of this DT binding header and
kept private to the clock driver?  Clock count macros in stable DT ABI
headers cannot change without breaking ABI if more clocks are added
later.

The binding schema also points consumers to this header for valid
#clock-cells indices, and 4 is out of range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-mt2824-clk=
-v1-0-3b9858947189@bootlin.com?part=3D1
