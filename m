Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634133;
	b=4RinkM0TUiMNr+TL04Kkws/+/8TNIjiC5V+O9MYyIqtd5RO2U4wT/hicyJ7UW8TOvz7c
	 lqkXBfU5wwhwMgzx16+l9iboQ1s7iEpPFDkgA2+EWdfOHqsSRT9TEX65Xc0FhfZ6WyvhK
	 i9cMly1D0EbTgskpP6+A1SrRYKFtfDwj2QfgrRz3ewBc1V7RaWZABOr8TDJD/tRmJehJl
	 diegcd8NmeEd11lgSH4Oy9YeWw1+TOsB4rb1LRqKZjf9n4TextdLdjGljMU8Af8X66C6X
	 kNJdLIdImWN7POGrVYz9HQG5LtTeEdrqrcsg2VGJbBC1c3eLyWk7A/7atXWH4nhg6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A73Bk+qHE7BxbN73HamTEqL1zGRuOTaNesYvAJrGNTA=;
	b=a6s+jGbhbOrKL/0C9OVHf5TvRz9RAxB9EKMqkcPVJaXcfQ5x+D8qZqb09Sq2Mczf8zk4
	 yeP7EI4PpJEBQpUbOzCWu0yw+A/w7GHkIonEPyRsVR6SqJjFCKEfrXfOMaiIY/QxReyzC
	 4rOLB4fQEugeNfz17+GrlKact03PjwtoOVRgq0YFtpycBgmVOZqGuufE8deVsc+WZm2sc
	 EWkVW+MGwNzGsI9xlJCJ4LfOnxwzk+CI88xYn9D9jbk3Be03NNnhWjX+4VYr7slAOvWCD
	 jyefA7apcy9m/25i6mliX3Z4ZBDwIDhNmy+UvNjRWYcCMHKVwnhHQ9veKoaz3N+164Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PK/nNhzZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60188606A31F;
	Wed, 30 Dec 2026 12:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK/nNhzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4C31F000DB;
	Wed, 30 Dec 2026 12:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634133;
	bh=A73Bk+qHE7BxbN73HamTEqL1zGRuOTaNesYvAJrGNTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PK/nNhzZt6klau3cXCR8h3EOP3k7pKQMiDiGAnk4vWkf4z/v0QPRvsdc7LRkzkl8d
	 Gk0+QWnGyefaHOobZzPmc/JpCSCbW+rukuouMtH0x4xWDeFhGTT6hqNwwRSSRGdTo7
	 BtScv5ChW3jK+LU7pp1KA5Cvi8cCxPDVvGQmGJ4vcH13jMLOPZlK6YbqdAEZ8OU0Ih
	 PbRUvoRhsQPiwf0tAaVTgwxn3JCKx59ur+2Ghe+cnuejzvL0gGrY2ZFXEXqF/qm5GM
	 5kxe5Ckzto0PKL6zgAd+5vFm8WNalw4ByJDQ3J4scjMn2+WWuDjWZWEAn6vRFj1r4D
	 6EmI6ry4UNMyg==
Message-ID: <sashiko-outbox-292801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 11/16] clk: meson: g12a: Model the PLL
 pre-divider as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-11-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-11-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:35:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: g12a: missing CLK_SET_RATE_PARENT breaks PCIe PLL
  rate ops
--

commit f76293737a508409a36b1343daffbd2a488f79c9
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: g12a: Model the PLL pre-divider as a divider clock

This commit models the G12A/G12B/SM1 PLL pre-dividers as standalone
clk_regmap divider clocks and reparents each PLL DCO to its pre-divider
instead of using the dedicated n parameter.

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index beed610e4a825..1bc27aff7140c 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c

[ ... ]

> @@ -609,6 +693,32 @@ static struct clk_regmap g12a_hifi_pll =3D {
>  	},
>  };
> =20
> +static struct clk_regmap g12a_pcie_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_PCIE_PLL_CNTL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D g12a_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "pcie_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "xtal",
> +		},
> +		.num_parents =3D 1,
> +		/*
> +		 * The PCIe prediv register reads zero on power-on.
> +		 * CLK_DIVIDER_INVALID_ZERO makes the first rate return 0 Hz,
> +		 * which gets cached by CCF. The PCIe PLL enable callback
> +		 * later writes a valid non-zero divider value. Use
> +		 * CLK_GET_RATE_NOCACHE to avoid stale cached rate.
> +		 */
> +		.flags =3D CLK_GET_RATE_NOCACHE,
> +	},
> +};

[ ... ]

> @@ -674,8 +779,8 @@ static struct clk_regmap g12a_pcie_pll_dco =3D {
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "pcie_pll_dco",
>  		.ops =3D &meson_clk_pcie_pll_ops,
> -		.parent_data =3D &(const struct clk_parent_data) {
> -			.fw_name =3D "xtal",
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&g12a_pcie_prediv.hw
>  		},
>  		.num_parents =3D 1,
>  	},

[Severity: Medium]
Does omitting CLK_SET_RATE_PARENT on g12a_pcie_pll_dco break rate
negotiation and caching for CLKID_PCIE_PLL?

On power-on, HHI_PCIE_PLL_CNTL0 reads 0 so g12a_pcie_prediv caches 0 Hz.
When usb3_pcie_phy applies its 100 MHz assigned-clock-rates,
clk_core_init_rate_req() passes that cached 0 Hz to
meson_clk_get_pll_parent_rate(), which returns -EINVAL.

clk_hw_round_rate() turns -EINVAL into 0 Hz, matching the cached 0 Hz
rate, so clk_core_set_rate_nolock() bails out early returning 0 without
configuring g12a_pcie_pll_od or refreshing cached rates.

CLK_GET_RATE_NOCACHE on g12a_pcie_prediv does not avoid this because
clk_core_get_rate_recalc() only checks the flag on the queried clock, not
ancestors.  Even after meson_clk_pcie_pll_enable() writes the register,
clk_get_rate(CLKID_PCIE_PLL) stays 0 Hz and clk_set_rate() still no-ops.

Adding CLK_SET_RATE_PARENT to g12a_pcie_pll_dco lets rate determination
negotiate g12a_pcie_prediv to 24 MHz (N =3D 1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D11
