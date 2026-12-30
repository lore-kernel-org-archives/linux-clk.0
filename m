Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633979;
	b=2/xXyzpuCMZkBpLzuaMKhPOVcZsi6SGyYPtCq1Ee8fj5cfcWKjgUpUQpU/2Tex8Sy0iJ
	 kCjcDIeMzeGKdYi4FEjkcjm/Rusv/yB2kxQojCfsxlJ8/qDhgxK8hHyzWDWkuY5cluSYs
	 aCc05XYZl5EBmfzaErNoTirNqCbF2CU09P/h1hrDhyADbhRgBP9xOO80z66UCETFijeRl
	 3AYX3pRYQCFbJLW5c1xFnIUKSUtAGSr0NFfYeGMqg8RTl4uXs3x699gCGvcCW8hKn0G8z
	 S/JtkTrATXikA5r6lXNLOVWNGKKQCJRE/7xBdSjygWFgzby3sIzAPJFBZGwU5pQhRdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3VFMQeVgmDOmWGvvMEuIXnbvTARe4hmAqnqrdDlr55g=;
	b=AC6t7gYBtZSWKmh4qDcPZ1mi3W5PMfHq2wBpihw6xiJTkkbRrf3/Sj2nAi6WrsTnbnI3
	 Su2BQNMmFJbVK5eZDrDkEUmlv3IYSFCm5MA/DmuLzUVrnQrHZeJ6duhH/w6vX7o2bBb+3
	 SajwR/SAAMHN1jYAiWCLylf3NcP8HXkhhzLcgAxDhIbU7OOMO40lpDK8wq3sNjKTStxJ9
	 TSNmNF1NKvw6PmDGJC7CAFFwQ7ePI4P9YlltuoUZklIFJ3OB3b3+wdiklXRuAQge/me28
	 MsL32i8jJjU0NxeeIvJfPrAVdrkGtr8/TFrLtpg9KZlrmV86JE/radrEJE0ZeOex5HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeSLrBiM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2610606A31F;
	Wed, 30 Dec 2026 12:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeSLrBiM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0D51F000D9;
	Wed, 30 Dec 2026 12:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633979;
	bh=3VFMQeVgmDOmWGvvMEuIXnbvTARe4hmAqnqrdDlr55g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HeSLrBiM1lLhWuRMv9WBVB7XgopfqAO92HQ0Wg/KTxhObmYL4OdsNa6lO2fLZtLTA
	 xk8umJMpCzEKea91dWPBKmwZ53f4Hhb3zUaPToM0Y6PiMQ9GVYGciE+ZXPZQv9UdyB
	 P/uXfhD/9eHXaWTp5O6MZ2ZKETAmP4u3VzVHWPL0+cdKkt6VmmK711fMLqYoiEM+ZT
	 Hy/yciiNRRk1FIed8qoVo0bFZ0yqypVTAAICUxaon14TaCeMDyCSrwo/lnEmxVu8Mg
	 enX/GL1EkMHIwkFLhFDHXXhidwjmfP1/Cg57Hcbq9BwKsXxNkVBf1stSO23oEHPPqf
	 mBm3C2rCx474Q==
Message-ID: <sashiko-outbox-292798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 09/16] clk: meson: c3: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-9-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-9-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:32:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: meson: c3: UAF via dangling hw->core on LIFO prediv
  teardown
- [Medium] clk: meson: c3: 1-entry prediv table breaks n>=3D2 recalc and
  drops n>1
- [Medium] clk: meson: c3: prediv set_rate() updates live PLL before
  disable/reset
--

commit 3aedd4ef286e9d3b79491ed717ec49c50956fb7f
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: c3: Model the PLL pre-divider as a divider clock

This commit removes the dedicated n pre-divider parameter from the C3 GP0,
HIFI, and MCLK PLL DCO clocks and models each pre-divider as a separate
clk_regmap divider clock parent.

> diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
> index dd047d17488c1..d1f53f1c7c981 100644
> --- a/drivers/clk/meson/c3-pll.c
> +++ b/drivers/clk/meson/c3-pll.c
> @@ -230,6 +230,30 @@ static struct clk_regmap c3_fclk_div7 =3D {
>  	},
>  };
> =20
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table c3_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap c3_gp0_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data) {
> +		.offset =3D ANACTRL_GP0PLL_CTRL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D c3_pll_prediv_div_table,
> +		.flags =3D CLK_DIVIDER_INVALID_ZERO,
> +	},

[Severity: Medium]
Does limiting c3_pll_prediv_div_table to a single entry break rate
recalculation when hardware has a pre-divider greater than 1?

With CLK_DIVIDER_INVALID_ZERO set on these 5-bit dividers (c3_gp0_prediv,
c3_hifi_prediv, and c3_mclk_prediv), divider_recalc_rate() calls
_get_table_div(), which returns 0 for any register value in 2..31.  If the
bootloader leaves a PLL configured with n >=3D 2, the pre-divider, PLL, and
downstream clocks report 0 Hz until clk_set_rate() reprograms it.

Locking n to 1 also drops the n =3D 2 and n =3D 3 integer steps previously
available on the fractional-less c3_mclk_pll_dco, restricting it to 24 MHz
multiples.  In addition, this behavioral change to force n =3D 1 is not
mentioned in the commit message.

[ ... ]

> @@ -260,11 +284,6 @@ static struct clk_regmap c3_gp0_pll_dco =3D {
>  			.shift   =3D 0,
>  			.width   =3D 19,
>  		},
> -		.n =3D {
> -			.reg_off =3D ANACTRL_GP0PLL_CTRL0,
> -			.shift   =3D 10,
> -			.width   =3D 5,
> -		},
>  		.l =3D {
>  			.reg_off =3D ANACTRL_GP0PLL_CTRL0,
>  			.shift   =3D 31,
> @@ -282,10 +301,11 @@ static struct clk_regmap c3_gp0_pll_dco =3D {
>  	.hw.init =3D &(struct clk_init_data) {
>  		.name =3D "gp0_pll_dco",
>  		.ops =3D &meson_clk_pll_ops,
> -		.parent_data =3D &(const struct clk_parent_data) {
> -			.fw_name =3D "top",
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&c3_gp0_prediv.hw
>  		},
>  		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
>  	},
>  };

[Severity: Medium]
Can updating the pre-divider as a parent clock modify a running PLL before
it is disabled and reset?

Previously, meson_clk_pll_set_rate() called meson_clk_pll_disable() before
writing pll->n.  With the pre-divider split out and CLK_SET_RATE_PARENT set
on c3_gp0_pll_dco, c3_hifi_pll_dco, and c3_mclk_pll_dco, if firmware leaves
a PLL enabled with prediv !=3D 1, its cached parent rate is 0 Hz.

On the first clk_set_rate() (such as DT assigned-clock-rates on
CLKID_MCLK_PLL), clk_calc_new_rates() promotes the rate change to the
pre-divider parent, and clk_change_rate() runs clk_regmap_div_set_rate()
before recursing into meson_clk_pll_set_rate().  Writing prediv =3D 1 into
ANACTRL_*PLL_CTRL0 while the PLL is still enabled and out of reset abruptly
multiplies the VCO frequency and risks glitches or loss of lock.

Disabling and resetting the PLL in a PRE_RATE_CHANGE notifier, or enforcing
CLK_SET_RATE_GATE, would avoid changing the pre-divider on a live PLL.

[ ... ]

> @@ -636,10 +684,13 @@ static struct clk_hw *c3_pll_hw_clks[] =3D {
>  	[CLKID_FCLK_DIV5]	=3D &c3_fclk_div5.hw,
>  	[CLKID_FCLK_DIV7_DIV]	=3D &c3_fclk_div7_div.hw,
>  	[CLKID_FCLK_DIV7]	=3D &c3_fclk_div7.hw,
> +	[CLKID_GP0_PREDIV]	=3D &c3_gp0_prediv.hw,
>  	[CLKID_GP0_PLL_DCO]	=3D &c3_gp0_pll_dco.hw,
>  	[CLKID_GP0_PLL]		=3D &c3_gp0_pll.hw,
> +	[CLKID_HIFI_PREDIV]	=3D &c3_hifi_prediv.hw,
>  	[CLKID_HIFI_PLL_DCO]	=3D &c3_hifi_pll_dco.hw,
>  	[CLKID_HIFI_PLL]	=3D &c3_hifi_pll.hw,
> +	[CLKID_MCLK_PREDIV]	=3D &c3_mclk_prediv.hw,
>  	[CLKID_MCLK_PLL_DCO]	=3D &c3_mclk_pll_dco.hw,
>  	[CLKID_MCLK_PLL_OD]	=3D &c3_mclk_pll_od.hw,
>  	[CLKID_MCLK_PLL]	=3D &c3_mclk_pll.hw,

[Severity: Medium]
Can LIFO devm teardown unregister the pre-divider parents before their child
DCO clocks and trigger a use-after-free?

CLKID_GP0_PREDIV (29), CLKID_HIFI_PREDIV (30), and CLKID_MCLK_PREDIV (31)
have higher indices in c3_pll_hw_clks[] than their child DCOs (14, 16, 18).
meson_clkc_init() registers clocks in ascending index order with
devm_clk_hw_register(), so driver unbind or module unload unregisters the
pre-dividers first.

clk_unregister() orphans the child DCO while leaving parents[0].hw pointing
to &c3_*_prediv.hw, drops prepare_lock, and frees the parent clk_core
without clearing hw->core.  A concurrent clock registration before the DCOs
are unregistered can then dereference the freed clk_core:

CPU0                                 CPU1
devres_release_all()
  clk_unregister(c3_mclk_prediv)
    clk_core_set_parent_nolock(dco, NULL)
    clk_prepare_unlock()
    __clk_release() // frees core,
                    // hw->core dangling
                                     clk_register(...)
                                       clk_core_reparent_orphans_nolock()
                                         clk_core_fill_parent_index()
                                           parent =3D entry->hw->core;
                                             <-- use-after-free
  ...
  clk_unregister(c3_mclk_pll_dco)

Registering clocks in parent-before-child order instead of ascending CLKID
index would ensure devm teardown unregisters the child DCOs first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D9
