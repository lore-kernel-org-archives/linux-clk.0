Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291509;
	b=5M5CTrPgboUmrA1tTtIgJ7LQbecde0BQ62DBpfUalRdnH/UhNum08B7SnWiL7Qj6O+uh
	 2L7hWx/5V46sAmbFhkZOdc0tO/XhaXkg4A4OQgCk3qM9WZo24yJXYyrLGJRScl9f98ZpA
	 fUGF1+fJ9WYsl3ELCahrlSygVvOe2GmTC9ZcQ1iCNdw+SHUh82tV8RbngjmuyyjrU112i
	 rR0QChXiPO1PnSmi9db1NkQnzoFNM/C371OsH+/108irtZ0XXtzEae7icDJLF+qTmxWIz
	 spuyqNn3U94dMueVdz34v2qxVqYZPXZXFqhW1WOY/nG2pFYUYuTfHS4PDB1n311j+Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291509;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w7qVz74+2nmAGfjDd+0qQXnWRwxCBwB7TyhxN9LZTaA=;
	b=DpOJvhgL29lkJn9KjW7GcH3lh9UF2QntF9J0VKajpVZy7Ii+ZBU6nqA/BD+KNBuQqxU2
	 VdTQ2wT0ngWWL0KoCE1gXyrpYEU8LR8LSvAY/BNzP6r6P1vGeJYKY5URKGi2aPTj0PMbc
	 Lyt4WDlQuLI0GdLeoI+N7kq3hO8fRr+qiul0oZROkfoIt65EUNyjh/nKPmVcSY5IvExky
	 nOB7Jy98vR4+yB8/b1+IWJk5X9XGXVJPqpwlzC2qwamFH1hP+ZHMz158nelWmTBxJtd9t
	 WGkBUK6FsncjZHMERBzD36YPD7luAZWuimr3/Rd7b0pVjjctQ+kKlQZmTyubPEy2dEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4S1xYfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D35A606A31D;
	Mon, 14 Dec 2026 23:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4S1xYfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409D81F00936;
	Mon, 14 Dec 2026 23:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291508;
	bh=w7qVz74+2nmAGfjDd+0qQXnWRwxCBwB7TyhxN9LZTaA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l4S1xYfaC4kVr4jePR8kiIvjmFtLKwqyQzk1kSXu16eXbgOLno/caOmVB+lgZS2pK
	 kiC+Vr6QeiAgErD1T9EXPjNaGuCH14nI8/SiKZG9Qidklch0rZwjQtn4ndFPFcC1N2
	 RZHRgVjDfiob77kODDfxvF5paV9gi/hGF8oX1N1PRECdba4MWZQoTh9vNQT6fjUNgv
	 GCQWwlMMCUo+daWralclGMpSZfsvSxlSIfsSDNSHj0wr60rYhD6/KXJ8is3H+D7tqb
	 v1ce4k1u68ENXcuI2kyNi4v5IcgYTBhkOTT5yM72uIMKaKvNmCPG+/4hjXh/i9KprX
	 Y+QkAg5yi5Q6w==
Date: Mon, 14 Dec 2026 23:38:24 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jun Chang <jun.chang@metanoia-comm.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] dt-bindings: clock: add Metanoia MT2824 CFG gate
 clocks
Message-ID: <20261214-oxidizing-jujitsu-51c2ab687cef@spud>
References: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
 <20261214-mt2824-clk-v2-2-ef58d51270ff@bootlin.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LvmwSqZJI+3Lf1hE"
Content-Disposition: inline
In-Reply-To: <20261214-mt2824-clk-v2-2-ef58d51270ff@bootlin.com>

--LvmwSqZJI+3Lf1hE
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 04:38:49PM +0100, Beno=EEt Monin wrote:
> Document the MT2824 CFG clock gate provider. In hardware the gates are
> a sub-block at offset 0x404 of the shared CFG system controller. The
> gate provider consumes the platform clock pclk/2 and pclk/4 dividers
> and exposes the peripheral gates.
>=20
> Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> ---
>  .../bindings/clock/metanoia,mt2824-cfg-clk.yaml    | 64 ++++++++++++++++=
++++++
>  .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
>  2 files changed, 99 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-=
clk.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.=
yaml
> new file mode 100644
> index 000000000000..dc6f49c75a34
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.yaml
> @@ -0,0 +1,64 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/metanoia,mt2824-cfg-clk.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Metanoia MT2824 CFG Clock Gates
> +
> +maintainers:
> +  - Jun Chang <jun.chang@metanoia-comm.com>
> +
> +description:
> +  The MT2824 CFG block is a shared system controller (syscon/simple-mfd).
> +  The clock gates described here are a sub-block of the CFG register
> +  space. The gate provider consumes the platform clock dividers and
> +  exposes one gate clock per peripheral.
> +
> +  The parent "metanoia,mt2824-cfg" syscon node is described by its own
> +  binding.

Sashiko's comments here are correct. This ideally should be part of the
parent syscon node, unless there's some mitigating circumstance.

pw-bot: changes-requested

Thanks,
Conor.

> +
> +properties:
> +  compatible:
> +    const: metanoia,mt2824-cfg-clk
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: platform clock divided by 2
> +      - description: platform clock divided by 4
> +
> +  clock-names:
> +    items:
> +      - const: pclk-div2
> +      - const: pclk-div4
> +
> +  '#clock-cells':
> +    const: 1
> +    description:
> +      See <dt-bindings/clock/metanoia,mt2824-cfg-clk.h> for the valid in=
dices.
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - '#clock-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/metanoia,mt2824-pll.h>
> +
> +    /* Child at offset 0x404 of the MT2824 CFG system controller */
> +    clock-controller@404 {
> +        compatible =3D "metanoia,mt2824-cfg-clk";
> +        reg =3D <0x404 0x4>;
> +        clocks =3D <&pll MT2824_PLL_PCLK_DIV2>,
> +                 <&pll MT2824_PLL_PCLK_DIV4>;
> +        clock-names =3D "pclk-div2", "pclk-div4";
> +        #clock-cells =3D <1>;
> +    };
> diff --git a/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h b/includ=
e/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
> new file mode 100644
> index 000000000000..b646498cd0a4
> --- /dev/null
> +++ b/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
> @@ -0,0 +1,35 @@
> +/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
> +/*
> + * Copyright (C) 2026 Metanoia Communications Inc.
> + */
> +
> +#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H
> +#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H
> +
> +#define MT2824_CLK_GPIO		0
> +#define MT2824_CLK_DMA		1
> +#define MT2824_CLK_QSPI		2
> +#define MT2824_CLK_SPI0		3
> +#define MT2824_CLK_SPI1		4
> +#define MT2824_CLK_SPI2		5
> +#define MT2824_CLK_SPI3		6
> +#define MT2824_CLK_SPI4		7
> +#define MT2824_CLK_SPI5		8
> +#define MT2824_CLK_SPI6		9
> +#define MT2824_CLK_SPI7		10
> +#define MT2824_CLK_I2C0		11
> +#define MT2824_CLK_I2C1		12
> +#define MT2824_CLK_I2C2		13
> +#define MT2824_CLK_UART0	14
> +#define MT2824_CLK_UART1	15
> +#define MT2824_CLK_UART2	16
> +#define MT2824_CLK_UART3	17
> +#define MT2824_CLK_LVDS0	18
> +#define MT2824_CLK_LVDS1	19
> +#define MT2824_CLK_IQB		20
> +#define MT2824_CLK_DPD0		21
> +#define MT2824_CLK_DPD1		22
> +#define MT2824_CLK_OTG		23
> +#define MT2824_CLK_MSHC		24
> +
> +#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H */
>=20
> --=20
> 2.56.1
>=20

--LvmwSqZJI+3Lf1hE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayB98AAKCRB4tDGHoIJi
0mX+AQDIQ2jBq3ShIYX4JqYl7pbqdr7w2Ejx1WWvRoeDCiRGUAD9FaBentDKRtXU
ZJPLpabLU5J6BLTs+bYOOCq5x+w57Ag=
=aYpQ
-----END PGP SIGNATURE-----

--LvmwSqZJI+3Lf1hE--
