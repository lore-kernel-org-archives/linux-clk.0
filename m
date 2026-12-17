Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538226;
	b=aHhOdaLksivdmFyKBwBhZ85XRJgIrPJydPdJKu5NKO53OKENnkNruJVUUCb9w7vrpzET
	 hztfDAs9dEqbGyl2NtNaeN1jJOS3uVqSc4o2dAUhXQY4dypgX5ToZ7O6hNW+jpUEnDA7j
	 ZYYKY+MQ2pV+Lztr1VvZI3s74vC58CRMRlRwyBtE4Wm8paztg9OnP7vQEtdSYvw+PvLnX
	 RDjbn8Ly5++xBLciH2QZ5zbsleEx2dVQBR2EJ+OUDHeCDRBs3Ut0JgQqon9EzdCMx03jh
	 X7nIcIRoOPrbk2OsY7t81f9oscwvJp/bVQ/9SkRbOKiMUNCiHn5h6YjLnsz2fDkwpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538226;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7exL87kJ7rVnTt82frWtRU+0X37lzQ0pichh1wuzokc=;
	b=CeiC1uHOSe1rhWw8VbkW43wKEmUiMvyXKS84wLdTQBJ0avtTwdL1vjSXxaYLEV90DGUJ
	 FYqVWXrRJEqcda1UgSaZxoj4QROSYKdLmkEX0+OkrzD1NS5OfyfoqsdRzp2RwTumcvhiW
	 A/fv9XVwk6vK/LQCzwYCUV60/fpR3/a1d3dGQxaUvVnI/eEkm9E46oVhzc45RFBUhmkuX
	 Vs49cKH7Ed1BTgNJpS9O1qnUKLCrGR3b4mZjKisnARMN8luptBlBTVOJrTHC3k24VBX9V
	 WhvUn631XjNtcQJyLmAjsbPI81LJLasLtgj3haE68r/z3tmt3L5YHI4E7OxZ2qhMtow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDqCUROz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6BA606A31D;
	Thu, 17 Dec 2026 20:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDqCUROz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FDE11F000D9;
	Thu, 17 Dec 2026 20:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538226;
	bh=7exL87kJ7rVnTt82frWtRU+0X37lzQ0pichh1wuzokc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QDqCUROzioPtUcuDKu5hVJwAjCfVJmnN9oI5tPsg/TLKn8lJrjwCGXqgvZQaPdfPN
	 RHbVco+tL3GM6Aa2qHBHoluiDpNYXLmCqbSf5gstumxlOwhFL4dJjWQJV4UZzHk2Ms
	 RpfQJFMOhOYRq0blj4Hode6EsDWOGhaFIhn8dbVVFNBJ3E//GIPkG8EOfq7yhpUfbH
	 Mfmpe11s3rc3zHy2D/zubpLBKqBsvi6FDirszmqgedUGJbOapTbm5tn+nGZwio1wQ/
	 1ffF/MiKnLMVKHnEAciPeZcCSphTPQ4RTwYPzIBbFGw0RLKT2rK4LW9Xm/+muROKp6
	 4NYlHvHgnz+vA==
Date: Thu, 17 Dec 2026 20:10:22 +0000
From: Conor Dooley <conor@kernel.org>
To: lyf98405@gmail.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG
Message-ID: <20261217-carbon-chokehold-f3fb8d2b1840@spud>
References: <20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com>
 <20261217-b4-hi3516cv610-clk-v2-1-f51053c3d8b1@gmail.com>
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
	protocol="application/pgp-signature"; boundary="oqEQwpMoNBzKXO+r"
Content-Disposition: inline
In-Reply-To: <20261217-b4-hi3516cv610-clk-v2-1-f51053c3d8b1@gmail.com>

--oqEQwpMoNBzKXO+r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 10:00:01PM +0800, Liu Yufei via B4 Relay wrote:
> From: Liu Yufei <lyf98405@gmail.com>
>=20
> Add Devicetree binding schema and clock/reset ID definitions for the
> HiSilicon Hi3516CV610 Clock and Reset Generator (CRG).
>=20
> Signed-off-by: Liu Yufei <lyf98405@gmail.com>
> ---
>  .../clock/hisilicon,hi3516cv610-clock.yaml         | 65 +++++++++++++++++
>  include/dt-bindings/clock/hi3516cv610-clock.h      | 84 ++++++++++++++++=
++++++
>  2 files changed, 149 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv61=
0-clock.yaml b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv61=
0-clock.yaml
> new file mode 100644
> index 000000000..e9648cb8b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock=
=2Eyaml
> @@ -0,0 +1,65 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/hisilicon,hi3516cv610-clock.yam=
l#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: HiSilicon Hi3516CV610 Clock and Reset Generator (CRG)
> +
> +maintainers:
> +  - Liu Yufei <lyf98405@gmail.com>
> +
> +description: |
> +  The HiSilicon Hi3516CV610 Clock and Reset Generator (CRG) provides clo=
ck
> +  muxing, gating, and software reset control for the SoC peripherals.
> +
> +  See also:
> +    dt-bindings/clock/hi3516cv610-clock.h
> +
> +properties:
> +  compatible:
> +    const: hisilicon,hi3516cv610-clock
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +    description: External 24 MHz reference oscillator
> +
> +  '#clock-cells':
> +    const: 1
> +
> +  '#reset-cells':
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - '#clock-cells'
> +  - '#reset-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    osc24m: oscillator {
> +        compatible =3D "fixed-clock";
> +        #clock-cells =3D <0>;
> +        clock-frequency =3D <24000000>;
> +    };

Get rid of this, we don't put providers in examples. The tooling will
insert one during testing.

Otherwise, this looks okay.

pw-bot: changes-requested

Thanks,
Conor.

> +
> +    soc {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +
> +        clock-controller@11010000 {
> +            compatible =3D "hisilicon,hi3516cv610-clock";
> +            reg =3D <0x11010000 0x5000>;
> +            clocks =3D <&osc24m>;
> +            #clock-cells =3D <1>;
> +            #reset-cells =3D <1>;
> +        };
> +    };
> +...
> diff --git a/include/dt-bindings/clock/hi3516cv610-clock.h b/include/dt-b=
indings/clock/hi3516cv610-clock.h
> new file mode 100644
> index 000000000..f88a5906e
> --- /dev/null
> +++ b/include/dt-bindings/clock/hi3516cv610-clock.h
> @@ -0,0 +1,84 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Copyright (c) 2026 Liu Yufei <lyf98405@gmail.com>
> + */
> +
> +#ifndef __DT_BINDINGS_CLOCK_HI3516CV610_H
> +#define __DT_BINDINGS_CLOCK_HI3516CV610_H
> +
> +/* Mux clocks */
> +#define HI3516CV610_CPU_MUX		0
> +#define HI3516CV610_FMC_MUX		1
> +#define HI3516CV610_MMC0_MUX		2
> +#define HI3516CV610_MMC1_MUX		3
> +#define HI3516CV610_UART0_MUX		4
> +#define HI3516CV610_UART1_MUX		5
> +#define HI3516CV610_UART2_MUX		6
> +#define HI3516CV610_I2C0_MUX		7
> +#define HI3516CV610_I2C1_MUX		8
> +#define HI3516CV610_I2C2_MUX		9
> +#define HI3516CV610_ETH_MUX		10
> +#define HI3516CV610_PWM1_MUX		11
> +
> +/* Gate clocks */
> +#define HI3516CV610_FMC_CLK		12
> +#define HI3516CV610_MMC0_CLK		13
> +#define HI3516CV610_MMC0_HCLK		14
> +#define HI3516CV610_MMC1_CLK		15
> +#define HI3516CV610_MMC1_HCLK		16
> +#define HI3516CV610_UART0_CLK		17
> +#define HI3516CV610_UART1_CLK		18
> +#define HI3516CV610_UART2_CLK		19
> +#define HI3516CV610_SPI0_CLK		20
> +#define HI3516CV610_SPI1_CLK		21
> +#define HI3516CV610_I2C0_CLK		22
> +#define HI3516CV610_I2C1_CLK		23
> +#define HI3516CV610_I2C2_CLK		24
> +#define HI3516CV610_ETH0_CLK		25
> +#define HI3516CV610_FEPHY_CLK		26
> +#define HI3516CV610_EDMAC_AXICLK	27
> +#define HI3516CV610_EDMAC_APBCLK	28
> +#define HI3516CV610_GPIO0_CLK		29
> +#define HI3516CV610_GPIO1_CLK		30
> +#define HI3516CV610_GPIO2_CLK		31
> +#define HI3516CV610_GPIO3_CLK		32
> +#define HI3516CV610_GPIO4_CLK		33
> +#define HI3516CV610_GPIO5_CLK		34
> +#define HI3516CV610_GPIO6_CLK		35
> +#define HI3516CV610_GPIO7_CLK		36
> +#define HI3516CV610_GPIO8_CLK		37
> +#define HI3516CV610_GPIO9_CLK		38
> +#define HI3516CV610_GPIO10_CLK		39
> +#define HI3516CV610_LSADC_CLK		40
> +#define HI3516CV610_PWM1_CLK		41
> +#define HI3516CV610_TIMER01_APBCLK	42
> +#define HI3516CV610_TIMER01_CLK		43
> +#define HI3516CV610_TIMER23_APBCLK	44
> +#define HI3516CV610_TIMER23_CLK		45
> +
> +/* Resets */
> +#define HI3516CV610_RST_CPU0_CORE	0
> +#define HI3516CV610_RST_CPU1_CORE	1
> +#define HI3516CV610_RST_EDMAC		2
> +#define HI3516CV610_RST_MMC0_CRG	3
> +#define HI3516CV610_RST_MMC0_DLL	4
> +#define HI3516CV610_RST_MMC0_SAMPLE	5
> +#define HI3516CV610_RST_MMC0_CARD	6
> +#define HI3516CV610_RST_MMC1_CRG	7
> +#define HI3516CV610_RST_MMC1_DLL	8
> +#define HI3516CV610_RST_MMC1_SAMPLE	9
> +#define HI3516CV610_RST_MMC1_CARD	10
> +#define HI3516CV610_RST_ETH0		11
> +#define HI3516CV610_RST_FEPHY		12
> +#define HI3516CV610_RST_UART0		13
> +#define HI3516CV610_RST_UART1		14
> +#define HI3516CV610_RST_UART2		15
> +#define HI3516CV610_RST_I2C0		16
> +#define HI3516CV610_RST_I2C1		17
> +#define HI3516CV610_RST_I2C2		18
> +#define HI3516CV610_RST_SPI0		19
> +#define HI3516CV610_RST_SPI1		20
> +#define HI3516CV610_RST_PWM1		21
> +#define HI3516CV610_RST_LSADC		22
> +
> +#endif /* __DT_BINDINGS_CLOCK_HI3516CV610_H */
>=20
> --=20
> 2.53.0
>=20
>=20

--oqEQwpMoNBzKXO+r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRBrgAKCRB4tDGHoIJi
0kl7AQDfiZ9z/vBpWIPrgXbXH8wjSEQ7zyoX5j67m+wOgyvIEwEA2izBdscUx+wQ
LRRSu5kNZi5C5+sjoArSjjlPkhc43Qk=
=qpj1
-----END PGP SIGNATURE-----

--oqEQwpMoNBzKXO+r--
