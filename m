Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447252;
	b=lxo24iWtENSCgfKMxoMTCfLWRx5MYK7HGPkIZsMH9xIg5Y2a1JCEKQc505ULC+/YvUJm
	 OWqOmO5UtC3OmV3q/OdE/geRUjsKIFEP43GoLGCuf3aQlVS0XqPlrDpc0iiDcBPe/kr6n
	 03Fbne5Ty68i9ZuSS8dYe/qnJqRzAQEyc5ZGMHAI6CS08wmR+sxYnf9JT1pkvjnCmqf7U
	 Q+g3ROWx79xU6VaGhrwI9cxBBVc6OxBbEYbuq5+cQeDBWH28rcSwMEEUkITWoPI5gjLja
	 Yc2hFvsncO1OuFd7VBSf3wljRB71ksJDflckPyN9q8RdzkjWPUcQVfPCInqu3xmWKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447252;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b39QnDBe7635ubBEZ0+pBLC+0hj+jLHq3Ujm+me60Vs=;
	b=sma5cZ36j+BhzsNHYXI9MvTDA423YyxAGs+4Jv6WNE9DBklWLk2l4oWht+JQPMrFxVhS
	 5V9VER0sbHlJpuVUhdTuYEqeOtF1NLT3XQAmQn64u9oMj84w96Yz6OQfCvs7kFsZ4U7L1
	 46NzRYV+E45Vln7b8FZZQWMUcl6GPutS+pJELdvtyyYfDiRhXPVxZcJZGo/o7XZsjipxC
	 jVmiMvfZSg/Ircd4afYl9xM4Ij99pAUiKcLZo9g9hutwjyrkzrlm/W4dgmNJm7grNzloX
	 /6jf9y9dBfzWpkHNy5ShhOr3maC7/TNvvI1afpCjPPixmRcuDotA5vO0znBPjB031Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGb5TcQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7558B606A31D;
	Wed, 16 Dec 2026 18:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGb5TcQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F851F00936;
	Wed, 16 Dec 2026 18:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447252;
	bh=b39QnDBe7635ubBEZ0+pBLC+0hj+jLHq3Ujm+me60Vs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HGb5TcQCsKvNOepgMw4uqFlWCPBjjcg+eUhSXA7+U504MDsGrjeq8l6IV5kqhitqx
	 pq7w72wnpcH7i/UP3JB0DLKhOwFq09hcW6kCv+BvmLv+xirAWdzbTt5j/l33bdSjWH
	 BuPDOdtoL63hfje1OP66HBXI7ppX5GnlZKayeqBmCwXvq2Zb22ABIMov39Js6S9DDY
	 fcM6Cq7qERxAmpDPcQ/lmp0Ryfxg3Yq5tM9iM/MMbJ0TNzI7WddziF/ClR3vWNuXB2
	 6yNzzEefRaOdUJz+X8qZ9ur8E8YaamCHIcO61ss2dtKBIT1skulg+XqVLfK4Bk+BR8
	 DiSVrzyJ2FIiQ==
Date: Wed, 16 Dec 2026 18:54:07 +0000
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
Subject: Re: [PATCH v3 2/4] dt-bindings: clock: add Metanoia MT2824 CFG
 system controller
Message-ID: <20261216-pretty-mockup-e56c787eaac1@spud>
References: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
 <20261216-mt2824-clk-v3-2-676473df6f0c@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="4tMHUiL4i4tsDsc+"
Content-Disposition: inline
In-Reply-To: <20261216-mt2824-clk-v3-2-676473df6f0c@bootlin.com>

--4tMHUiL4i4tsDsc+
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:32:42AM +0100, Beno=EEt Monin wrote:
> Add the devicetree binding for the MT2824 CFG system controller. The
> CFG block is shared with non-clock functions, so the node is described
> as a syscon and exposes the clock gates directly.
>=20
> Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> ---
>  .../bindings/clock/metanoia,mt2824-cfg.yaml        | 62 ++++++++++++++++=
++++++
>  .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
>  2 files changed, 97 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.=
yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
> new file mode 100644
> index 000000000000..e77da5460de8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
                                          ^^^^^

> @@ -0,0 +1,62 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/metanoia,mt2824-cfg.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Metanoia MT2824 CFG System Controller
> +
> +maintainers:
> +  - Jun Chang <jun.chang@metanoia-comm.com>
> +
> +description:
> +  The MT2824 CFG block is a shared system controller, containing system
> +  configuration, clock gates and pin mux registers. The clock gate

Probably should not be in clock, given all of the other things that this
can do. More likely it's mfd.

Otherwise, looks better than before!

pw-bot: changes-requested

Thanks,
Conor.

> +  provider consumes the platform clock dividers and exposes one gate
> +  clock per peripheral.
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: metanoia,mt2824-cfg
> +      - const: syscon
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
> +    system-controller@10010000 {
> +        compatible =3D "metanoia,mt2824-cfg", "syscon";
> +        reg =3D <0x10010000 0x9e0>;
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

--4tMHUiL4i4tsDsc+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLeTwAKCRB4tDGHoIJi
0s+GAP9dbPZQKASXKn6SGLxTKPpklFyL1dFq7fM1NE85RMyqLQD/aqdZfJM4L3Mb
bz1JYRD0260o1k1cS/OiYHLB51cM4AM=
=aCPV
-----END PGP SIGNATURE-----

--4tMHUiL4i4tsDsc+--
