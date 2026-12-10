Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900855;
	b=s7jKcnmAql4siU/xHn4eXovK1rTgA/SIoSDz3oMChZYpA7HLfo3oC6GwDxX8yW/onSSE
	 wxbOzZjDbsTS+Y77gUCcScqN9xjGNOBmLx2qA3vbZyoFQ7CznHWomjQwJPdRPtDuPxbdq
	 iBu5l9Xh/vS+bkUk0XMSoDZQpxKK7BzXykvt+ewZtsqs9NL0KXK0razaLul4BCF8ix1W0
	 xukHX56fXVAK24y0hubTmb9+eaVV52MHgeYMG0SS4e8JRBubdjPTn25cwCPDWdvXFhQH4
	 3DaYORtA+OtYxLdXrw5LmgWJSlsmbY6SyggYs7pj2EvZg/IV9NR435AB16zfxGJV26w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m+tyPQMEM/5GuGh/NwPSCpXEJyinC7C8Ohlmo0ifY48=;
	b=I3QDYUz0wfV9PIbNokFlR+PC29QdLSxWJyKHUlAMIyeELQxf8XBnTrk4NSOx3/DvSCS4
	 3d0NRxjrM2BljALFQHmL0aeF5/8bEDqANSxvIfRoJOguTyMer2y2YGpsK8Bq8HqlhY01a
	 q6ZAr2Q75yyVNtmq6XIXPXLgpwrvySYaUn0n1iWPrJS/mwyW7BgResyukytrkQ8iDSS6o
	 mz01Ym2iSGNdREpqd2ubhUAczZV6TxV3eWl9rnAMEYgr8iQ7xJBPy/zFq0Uu2XcbOmjLr
	 Z41xaSV8mE+zBlQvEjQAEFtPC5ftQod2CNN5ERQTfxDn63+w9zYFfZreb3Likz1Dw0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoJGBsSj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C17F606A31A;
	Thu, 10 Dec 2026 11:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoJGBsSj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46CDD1F00936;
	Thu, 10 Dec 2026 11:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900855;
	bh=m+tyPQMEM/5GuGh/NwPSCpXEJyinC7C8Ohlmo0ifY48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aoJGBsSjp7gC4CQToDUJyiegqsFJCYzFhQoX+1azPffQLqlr4P/hvqRI3T3E1NvmG
	 nn3kOpt1wNiCHVq2qAtZKP4ObMBJZK/Ls6fvXB+6OpX903RRvhlcktqxPLrvmkfzqe
	 +ax0BLkhw02ji9rcYYpjQVbUyrRP7QWhYk4SHLvyJEtxI4PoB2oQq+Rb1DpNebgQby
	 QObN1+zEyJnoNuHhqzdkCfU1YpIhRjU9pdZ4CCYtX0604XY7bDQ+XSdFNmtXtmKbKe
	 vXCac0K27WGzytoqvY7Jr/I5lzn0Os5xTiMv7wyOveG45UPecoFgvJKN6lx2mtMySP
	 vodnwIc84iqwQ==
Message-ID: <sashiko-outbox-260878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] clk: metanoia: add MT2824 CFG gate driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-mt2824-clk-v1-4-3b9858947189@bootlin.com>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-4-3b9858947189@bootlin.com>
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
Date: Thu, 10 Dec 2026 11:07:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: metanoia: missing select REGMAP_MMIO for CLK_MT2824_GATE
- [Low] clk: metanoia: duplicate clk-gate implementation instead of
  generic helper
--

commit ad2c4502639f588bd9ab03420015a6088fca8422
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

clk: metanoia: add MT2824 CFG gate driver

This commit adds the peripheral clock gate driver for the Metanoia MT2824 C=
FG
block, exposing active-high-disable gates derived from the PLL pclk/2 and
pclk/4 clocks through a fast_io MMIO regmap.

> diff --git a/drivers/clk/metanoia/Kconfig b/drivers/clk/metanoia/Kconfig
> index 9f94e5f92203c..8ee66333b0b39 100644
> --- a/drivers/clk/metanoia/Kconfig
> +++ b/drivers/clk/metanoia/Kconfig
> @@ -10,3 +10,13 @@ config CLK_MT2824_PLL
>  	  MT2824 SoC. It provides the platform clocks derived from the
>  	  external reference and reports their rates from the hardware
>  	  configuration programmed by the boot firmware.
> +
> +config CLK_MT2824_GATE
> +	tristate "Metanoia MT2824 CFG clock gates"
> +	depends on CLK_MT2824_PLL
> +	default ARCH_METANOIA

[Severity: High]
Does CLK_MT2824_GATE need to select REGMAP_MMIO?

clk-mt2824-gate.c unconditionally calls devm_regmap_init_mmio(), which has =
no
!CONFIG_REGMAP stub and links against __devm_regmap_init_mmio_clk() from
regmap-mmio.o.  Because REGMAP_MMIO is a promptless tristate symbol, builds
with CONFIG_REGMAP=3Dn or CONFIG_REGMAP_MMIO=3Dn fail to compile or link.

[ ... ]

> diff --git a/drivers/clk/metanoia/clk-mt2824-gate.c b/drivers/clk/metanoi=
a/clk-mt2824-gate.c
> new file mode 100644
> index 0000000000000..d9cc34eb63344
> --- /dev/null
> +++ b/drivers/clk/metanoia/clk-mt2824-gate.c

[ ... ]

> +static int mt2824_gate_enable(struct clk_hw *hw)
> +{
> +	struct mt2824_gate *gate =3D to_mt2824_gate(hw);
> +
> +	return regmap_update_bits(gate->regmap, 0, BIT(gate->bit), 0);
> +}
> +
> +static void mt2824_gate_disable(struct clk_hw *hw)
> +{
> +	struct mt2824_gate *gate =3D to_mt2824_gate(hw);
> +
> +	regmap_update_bits(gate->regmap, 0, BIT(gate->bit), BIT(gate->bit));
> +}
> +
> +static int mt2824_gate_is_enabled(struct clk_hw *hw)
> +{
> +	struct mt2824_gate *gate =3D to_mt2824_gate(hw);
> +	int ret;
> +
> +	ret =3D regmap_test_bits(gate->regmap, 0, BIT(gate->bit));
> +	if (ret < 0)
> +		return ret;
> +
> +	return !ret;
> +}
> +
> +static const struct clk_ops mt2824_gate_ops =3D {
> +	.enable =3D mt2824_gate_enable,
> +	.disable =3D mt2824_gate_disable,
> +	.is_enabled =3D mt2824_gate_is_enabled,
> +};

[Severity: Low]
Can this use devm_clk_hw_register_gate_parent_data() instead of a custom
clk_ops implementation and a single-register regmap?

The generic clk-gate helper already supports struct clk_parent_data with
.fw_name, CLK_GATE_SET_TO_DISABLE for active-high-disable bits, and spinlock
serialization on a 32-bit MMIO register.  Using it would drop the custom ga=
te
wrapper and remove the REGMAP_MMIO dependency altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-mt2824-clk=
-v1-0-3b9858947189@bootlin.com?part=3D4
