Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928520;
	b=k+tZyC6iV+bwc0ufJ3M/7/RS340wv/4IZshgHw+Bwh4wHf1q5wgzmBQCSwiqc6w0nkZt
	 bHB8U9kARY3gZzLyfCptVd1fLJ2DgqeI/hkIo5zs19EKf57u+3TmlN2x9Q3iFDGcI4XZj
	 rDvYFB8uz9WenPZA1ZAkXvFxn59rE9912MhHFElvcV+KHLXiYQWLwvJe5mHdT60ndYZC5
	 IhJ9P01PBGIejexWhf/15erftQdRdlKyvtKS7CSGxNMCGtbMYJJCuIKqNT99DT2pFT2nN
	 spCvik+HTWRs1PH3hVcyy6aknNQRX3AcSS238k0/7TloMVYJO58khZIZaLYkStnVgwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928520;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UDqWi9yPlM2xzg8zvyOdSiHEMTEcqrxdHs4TXdlY20w=;
	b=jp5a9HqqcrIp024ORGXK+C0CxSC2ELJ+Nz3fElJv79ypLa3uE1ZP4DBHIzv1+6WIfKZa
	 EuPOPWt/Ee899gP26M7WpDsC/SNn8V7r8K8c0Qe4mNBbVL7OVzagZsNEjSE/HVObsYzXK
	 AVeQJC510SRaVMUi9zjeeuWmc5TPsA1c5I51cIgOjV2/y460o9oE+kuTbdIZB+vOI5WEy
	 6+PiXv2ntMkSAgYsBTQ3OvhgLEhCjk6l+WhDPf8G6jLGrQpA5Kp537KOrtjT/qtyHV+83
	 8l/gbLGfCq7JaSfpj14WAPbuhNHKW/qKSPv5JCtp/NnA4CoulZJMQiVimXLfaS/EYZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVvxI7Vp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B83606A31D;
	Thu, 10 Dec 2026 18:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVvxI7Vp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0A41F0092B;
	Thu, 10 Dec 2026 18:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928520;
	bh=UDqWi9yPlM2xzg8zvyOdSiHEMTEcqrxdHs4TXdlY20w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UVvxI7VpCdfQrr20b5Ma5VLvrCBnM4CXxOqkDzddixc1FZwQvWvvFNWS246Tc0sE/
	 guZIm9wVYvfWL4xohaaUVsUxhvb73ssnwzKY2j75HVre54DQTQljLeBjnJhzF864qK
	 I+J7l2nLicxDPTP1YhD7yvLs6tKL00ilWfU6CiCpdJXX1NOv1lIr3rue8givXuOVDD
	 bs+sj+WDntfUdXPr8qDBa4hogxQ7b2NXYY992FFevViqgXXatk6PSHCGK57+xXS/HC
	 guC7KetMsL389awCB2ePeGi1vzNZNA8gFJdc0V3oDOoCBUH563Gtv/BMzgV32kMcFO
	 9aUNzmesgsa7A==
Date: Thu, 10 Dec 2026 18:48:36 +0000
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
Subject: Re: [PATCH 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
Message-ID: <20261210-nuclear-tipoff-bc3d2d2c0667@spud>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-1-3b9858947189@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="5h0WTDgZI9FwI3gJ"
Content-Disposition: inline
In-Reply-To: <20261210-mt2824-clk-v1-1-3b9858947189@bootlin.com>

--5h0WTDgZI9FwI3gJ
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:57:32AM +0100, Beno=EEt Monin wrote:
> Document the MT2824 PLL clock controller. It takes the external
> reference clock and generates the platform clocks (pclk, pclk/2,
> pclk/4, and the PLL out3 clock). The rates are programmed by the boot
> firmware and are read-only from Linux.
>=20
> Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> ---
>  .../bindings/clock/metanoia,mt2824-pll.yaml        | 55 ++++++++++++++++=
++++++
>  include/dt-bindings/clock/metanoia,mt2824-pll.h    | 16 +++++++
>  2 files changed, 71 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.=
yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
> new file mode 100644
> index 000000000000..83ad8a08fa20
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
> @@ -0,0 +1,55 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/metanoia,mt2824-pll.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Metanoia MT2824 PLL Clock Controller
> +
> +maintainers:
> +  - Jun Chang <jun.chang@metanoia-comm.com>
> +
> +description: |
> +  The MT2824 PLL block generates the platform clocks from the external
> +  reference: pclk, pclk/2, pclk/4 and pll-out3.
> +
> +  The clock rates are read-only; the boot firmware programs the PLL.

Then it is probably not read only? E.g. if there was firmware using this
devicetree node the statement here would be false.

> +
> +properties:
> +  compatible:
> +    const: metanoia,mt2824-pll
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +    description: external reference clock.
> +
> +  '#clock-cells':
> +    const: 1
> +    description:
> +      See <dt-bindings/clock/metanoia,mt2824-pll.h> for the valid indice=
s.
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - '#clock-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    ext_clk: ext-clk {
> +        compatible =3D "fixed-clock";
> +        #clock-cells =3D <0>;
> +        clock-frequency =3D <20000000>;
> +    };

Drop this node, the tooling will falsify providers.

> +
> +    clock-controller@10040000 {
> +        compatible =3D "metanoia,mt2824-pll";
> +        reg =3D <0x10040000 0x20>;
> +        clocks =3D <&ext_clk>;
> +        #clock-cells =3D <1>;
> +    };
> diff --git a/include/dt-bindings/clock/metanoia,mt2824-pll.h b/include/dt=
-bindings/clock/metanoia,mt2824-pll.h
> new file mode 100644
> index 000000000000..2abe657eff4d
> --- /dev/null
> +++ b/include/dt-bindings/clock/metanoia,mt2824-pll.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
> +/*
> + * Copyright (C) 2026 Metanoia Communications Inc.
> + */
> +
> +#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
> +#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
> +
> +#define MT2824_PLL_PCLK		0
> +#define MT2824_PLL_PCLK_DIV2	1
> +#define MT2824_PLL_PCLK_DIV4	2
> +#define MT2824_PLL_OUT3		3
> +

> +#define MT2824_PLL_NR_CLKS	4

Drop this, it does not belong in a binding.

pw-bot: changes-requested

Thanks,
Conor.

> +
> +#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H */
>=20
> --=20
> 2.56.1
>=20

--5h0WTDgZI9FwI3gJ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr0AwAKCRB4tDGHoIJi
0sCuAP42mYskG8AxMUYMo6XvHDk//DZEomcYf24UizeXY8n4NgEA1hFc1NPmHxUx
aHFLNLLab6heKEd8EU0DbcSspxw0tQg=
=MSj3
-----END PGP SIGNATURE-----

--5h0WTDgZI9FwI3gJ--
