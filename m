Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263451;
	b=X+Fs+wHLrhzmE+Tv7/Ka9p2cPJ/4ANSD8b97ylK73GGEgS+wbDp6cL50ofY6cJurjRP2
	 +szPIObCdv1nNGKd3u7RfekdGHbBRF8uDcCTlBY/OcPVXBERzV0GFoDW6hOZYlCV3ue2F
	 xN9mVhD0VMdggwOQyaJYG0gD3I/4YqKyjRPu1AU0cQjwAp2m/cLk9C9mTdBs8mQ8D1Y32
	 OxG4ZkXxN+BxHndxtRuMu0LKGsmXQSqpu16z+FmzJ2ByUv4Ja8uUQpe5iZi5Bn9zXvIN/
	 Z9p/wtafKp29ZnQgH+61yv7+F5YRk7ZNtPlEmgdTYYhXDXC+eWFdornDa3FA7lWZEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OOOiJ3OWmYykt2chVdyvOK0Qbr0sF2pWlro/kx0SDRw=;
	b=O53st6/ihphzbl/QU1s0jn8uGZpG5FME8eO7lqK4T2vNavQJOZ5C/qP9Onve7tmmxqht
	 Y264NnzI5uCtLOvxIS+EvaCfHqNOnorbViZV1arcLtzobyZHoKK4FYxcdtTGrxS8IZ0a8
	 NtJRg3vpw6RZCCGHYOLSJG+qs5h7T6PWiey1H4yIdyW0X78IL56MrZ5DbWaU+qEDkryHF
	 O4HqlqG8z4QRbbXy4HBIq2ttoKjRn04aztBzcklD+4LsU3/dfMq/04bQqbH84DTR64MdJ
	 ejlwwObY3OC32TH1A8NyThD5yQ2SWSmxrdVyJwHlaRSaWIHe4RnIzN7SnDiOCeDnpZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mar7vq9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E655606A681;
	Mon, 14 Dec 2026 15:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mar7vq9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2171F01566;
	Mon, 14 Dec 2026 15:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263450;
	bh=OOOiJ3OWmYykt2chVdyvOK0Qbr0sF2pWlro/kx0SDRw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mar7vq9XZ//MyTK6QXc2LFC771rDwMXqWG6+G8YkuNBMllDb0yIRaDPOjCNtYkLHT
	 TmQu2j/CDbHI2SZZocPL7A37+HWGkZBaiNVXwnHTgnC8/EBy4GEZAZ6dGAp+Zlly6y
	 0BQjWVr1QuSHBS2p0d0ZzPHRH7VU0chS9ER3LvBWuMEridlNqsurf4tLBhcUeBAC/w
	 dekqlH1JXT8gQdwQwWzw0kXCxV5/gkVSq0cu+giacIOPHy1dfdzfcSOfVvfSqGH4XR
	 izKFJwbmtDM4VZDB6lSmhe4sMyBTCOsEQTMCMpNjcK8xLgtzNkzdfCrIb80hysxnc+
	 xBR0czgUGH1Yg==
Message-ID: <sashiko-outbox-268931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] clk: metanoia: add MT2824 PLL driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mt2824-clk-v2-3-ef58d51270ff@bootlin.com>
References: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
 <20261214-mt2824-clk-v2-3-ef58d51270ff@bootlin.com>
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
Date: Mon, 14 Dec 2026 15:50:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] clk: metanoia/ inserted out of lexicographical order in
  drivers/clk/Makefile
- [Low] clk: metanoia: mt2824_pll_recalc_rate() drops remainder before
  DSM addition
--

commit 1e5be472718ce7d9e9d7fcac91345ab3e69828af
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

clk: metanoia: add MT2824 PLL driver

This commit adds the read-only PLL clock provider driver for the Metanoia
MT2824 SoC, reporting pclk, pclk/2, pclk/4, and pll-out3 rates from
hardware registers.

> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 52d138d4ffc88..c42ca55035cc1 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -142,6 +142,7 @@ obj-y					+=3D imx/
>  obj-y					+=3D ingenic/
>  obj-y					+=3D keystone/
>  obj-y					+=3D mediatek/
> +obj-y					+=3D metanoia/
>  obj-$(CONFIG_ARCH_MESON)		+=3D meson/
>  obj-y					+=3D microchip/
>  ifeq ($(CONFIG_COMMON_CLK), y)

[Severity: Low]
Should metanoia/ go after meson/ here?  This section of drivers/clk/Makefile
asks to stay sorted lexicographically by directory path name.

[ ... ]

> diff --git a/drivers/clk/metanoia/clk-mt2824-pll.c b/drivers/clk/metanoia=
/clk-mt2824-pll.c
> new file mode 100644
> index 0000000000000..108216babbb70
> --- /dev/null
> +++ b/drivers/clk/metanoia/clk-mt2824-pll.c

[ ... ]

> +static unsigned long mt2824_pll_recalc_rate(struct clk_hw *hw,
> +					    unsigned long parent_rate)
> +{

[ ... ]

> +	fvco =3D div_u64((u64)parent_rate * fbdiv, refdiv);
> +
> +	if (FIELD_GET(MT2824_PLL_DSMEN, cr1)) {
> +		u32 frac =3D FIELD_GET(MT2824_PLL_FRAC_MASK, cr2);
> +
> +		fvco +=3D div_u64((u64)parent_rate * frac, refdiv << 24);
> +	}

[Severity: Low]
Can truncating these two divisions separately under-report fvco by 1 Hz?

When MT2824_PLL_DSMEN is enabled with refdiv > 1, the remainders dropped by
the integer and fractional divisions can add up to 1 Hz, propagating into
the output rate.  For example, parent_rate =3D 25 MHz, refdiv =3D 3,
fbdiv =3D 100, frac =3D 0x800000 yields 837499999 Hz instead of 837500000 H=
z.

Capturing the first remainder with div_u64_rem() and adding (u64)rem << 24
to the fractional dividend avoids the precision loss.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mt2824-clk=
-v2-0-ef58d51270ff@bootlin.com?part=3D3
