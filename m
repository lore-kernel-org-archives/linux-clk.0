Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986125;
	b=FbzDKuI5eNjyvyDDcippaoXMkOEL5a1mjuB535ZnpI/OScqxGoE7QrYo2A/YSvZ2PS+y
	 Oz3eXiuv8FDq9n7vPOh9GMC1v6ECFcmYuZoSUnp8StZCgGInFEq+UE5FN2AKKBwuhqhR2
	 bFoSe1rKtDO35O4NJE8a3g5JcXJA/trr+WCjFg1CA2nsQ/G5GDyWZxG/yxg7keQ+rYJhc
	 ndboGnb3Wh01A4UiHhmPoO4MVbFcCaX8Ag72HHaSR2dN2a1/IrZmNcxBs2GJbYZCjDBYR
	 KROa8c9sWrtLhGvApoTeRUVN4baEQ3q1eU5qgJB/aFtFIB494hvLGnTxjtuJnouoSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986125;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=q2jS67pXBL/AQRu45c6tBAtMMmtTfnqYRm/yXPcXNho=;
	b=RS5+K/8wd/tCLQnldb09vDeA8rDgpfaKGqtA1/LBRtQGrCuPScASWLa2eziFNu2sGPD0
	 zdUYFKDd9cde37jKVpXaat0XUfGBLpmobzOaXhMAj7NLi+CpK3wMYRH5F3Gh5wtedIYfi
	 /eIRTRN4dUIj62PwDK/C1aPpD+P/DtSDfw+P6QVnKLkK7gZzeMDKPig1t57sSeYPBc6gz
	 sRZYSIq+06Mwg/06ms5sZodfVY9hTK2cJwEt78g0mgD9h1HXi4O0/hnvUzw6obl3+gxeh
	 ws/S65OSliY+qsHEtUeiUvPp2Ju2+JlY9MbeXR9hE+CZQ12DjGIjN2ZAkaRj26UMiJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1IRlbIEO;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06881606A31A;
	Fri, 11 Dec 2026 10:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06881606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1IRlbIEO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 60EA1C000A4;
	Fri, 11 Dec 2026 10:48:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 795B660223;
	Fri, 11 Dec 2026 10:48:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5835911ED04E6;
	Fri, 11 Dec 2026 11:48:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796986123; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=q2jS67pXBL/AQRu45c6tBAtMMmtTfnqYRm/yXPcXNho=;
	b=1IRlbIEO7HXNe1E4EW8NpXrmTDdU1Ah5vpjL//mXBERK/jyPi37FlIQmzYkd6tB07Xp8SC
	gMd4aU37JiNpepBC6cfg0eAyAmdw3CVG74wZ1qLn4uBgv1oynDjVQXwQI9Rkbfn8WGkcRv
	UJMurBwfkk3J7tZjhtLzqZio95E/nCjjFZVW8TT6PyN/zPTsuinI4DNfazyOzUkve2sXF7
	sKZFib6BHIKIKOE+1RYuunwOMSOvvJ8YI1ME4o3G94xoaMyH0LgHnlSGq9Acug3rv8q/kl
	eZZTIVAp+iMFyvHUqo3qqtF7NCbW2SXdV3WuU0jibcRfJBLtJQrA48gM9BtTIg==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject: Re: [PATCH 4/4] clk: metanoia: add MT2824 CFG gate driver
Date: Fri, 11 Dec 2026 11:48:41 +0100
Message-ID: <VvwQFzbvRaKU8zkPcbs02g@bootlin.com>
In-Reply-To: <sashiko-outbox-260878@kernel.org>
References:
 <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-4-3b9858947189@bootlin.com>
 <sashiko-outbox-260878@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Thursday, 10 December 2026 at 12:07:34 CET, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] clk: metanoia: missing select REGMAP_MMIO for CLK_MT2824_GATE
> - [Low] clk: metanoia: duplicate clk-gate implementation instead of
>   generic helper
> --
>=20
> commit ad2c4502639f588bd9ab03420015a6088fca8422
> Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
>=20
> clk: metanoia: add MT2824 CFG gate driver
>=20
> This commit adds the peripheral clock gate driver for the Metanoia MT2824=
 CFG
> block, exposing active-high-disable gates derived from the PLL pclk/2 and
> pclk/4 clocks through a fast_io MMIO regmap.
>=20
> > diff --git a/drivers/clk/metanoia/Kconfig b/drivers/clk/metanoia/Kconfig
> > index 9f94e5f92203c..8ee66333b0b39 100644
> > --- a/drivers/clk/metanoia/Kconfig
> > +++ b/drivers/clk/metanoia/Kconfig
> > @@ -10,3 +10,13 @@ config CLK_MT2824_PLL
> >  	  MT2824 SoC. It provides the platform clocks derived from the
> >  	  external reference and reports their rates from the hardware
> >  	  configuration programmed by the boot firmware.
> > +
> > +config CLK_MT2824_GATE
> > +	tristate "Metanoia MT2824 CFG clock gates"
> > +	depends on CLK_MT2824_PLL
> > +	default ARCH_METANOIA
>=20
> [Severity: High]
> Does CLK_MT2824_GATE need to select REGMAP_MMIO?
>=20
> clk-mt2824-gate.c unconditionally calls devm_regmap_init_mmio(), which ha=
s no
> !CONFIG_REGMAP stub and links against __devm_regmap_init_mmio_clk() from
> regmap-mmio.o.  Because REGMAP_MMIO is a promptless tristate symbol, buil=
ds
> with CONFIG_REGMAP=3Dn or CONFIG_REGMAP_MMIO=3Dn fail to compile or link.
>=20
With devm_clk_hw_register_gate_parent_data() as you suggest I can drop the
regmap altogether.

> [ ... ]
>=20
> > diff --git a/drivers/clk/metanoia/clk-mt2824-gate.c b/drivers/clk/metan=
oia/clk-mt2824-gate.c
> > new file mode 100644
> > index 0000000000000..d9cc34eb63344
> > --- /dev/null
> > +++ b/drivers/clk/metanoia/clk-mt2824-gate.c
>=20
> [ ... ]
>=20
> > +static int mt2824_gate_enable(struct clk_hw *hw)
> > +{
> > +	struct mt2824_gate *gate =3D to_mt2824_gate(hw);
> > +
> > +	return regmap_update_bits(gate->regmap, 0, BIT(gate->bit), 0);
> > +}
> > +
> > +static void mt2824_gate_disable(struct clk_hw *hw)
> > +{
> > +	struct mt2824_gate *gate =3D to_mt2824_gate(hw);
> > +
> > +	regmap_update_bits(gate->regmap, 0, BIT(gate->bit), BIT(gate->bit));
> > +}
> > +
> > +static int mt2824_gate_is_enabled(struct clk_hw *hw)
> > +{
> > +	struct mt2824_gate *gate =3D to_mt2824_gate(hw);
> > +	int ret;
> > +
> > +	ret =3D regmap_test_bits(gate->regmap, 0, BIT(gate->bit));
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	return !ret;
> > +}
> > +
> > +static const struct clk_ops mt2824_gate_ops =3D {
> > +	.enable =3D mt2824_gate_enable,
> > +	.disable =3D mt2824_gate_disable,
> > +	.is_enabled =3D mt2824_gate_is_enabled,
> > +};
>=20
> [Severity: Low]
> Can this use devm_clk_hw_register_gate_parent_data() instead of a custom
> clk_ops implementation and a single-register regmap?
>=20
> The generic clk-gate helper already supports struct clk_parent_data with
> .fw_name, CLK_GATE_SET_TO_DISABLE for active-high-disable bits, and spinl=
ock
> serialization on a 32-bit MMIO register.  Using it would drop the custom =
gate
> wrapper and remove the REGMAP_MMIO dependency altogether.
>=20
Yes, using devm_clk_hw_register_gate_parent_data() will simplify the driver.
I will do that.


Best regards,
=2D-=20
Beno=C3=AEt



