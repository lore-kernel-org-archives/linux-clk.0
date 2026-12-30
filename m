Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634672;
	b=gVaGos4zW9PuOj5PDI8oTClXIa2xTNd2uG4QzjhCUXo9+xAY1/G4/F1fZL5+fM4QZz+0
	 3VDd+Vh9rBfIlYN7/Nomk72kgPihBPHJNhxxDIpXNVoCXeb5rC0dCWDJ7kbcGC0FBqALN
	 yu0Akd+SRCSLEEl5xAvV7weGhe6N28PTvEKdoik2gJDyRghghdRkR3dXVbkcWSfmmAqY6
	 C4bEqmbsoGMtLj3diSP8g3u90b1ItAeumqet7bnrjNHjOHVHPdmALBPS6vahSTmODX6Bx
	 A246lsEVoHop7/YIqZdfj0MXsecywVjkMCZSzG720NctIw+X3YsUf8ng7ujMLQjLp5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dmrNh6SoWKVFg/HBFrVhGVNOempzm5LNiWSRfsBz8oU=;
	b=ncWV5Al1VxU7PIkezMYhhxcwT8DPaftAVuFGklFWK/8gLUHpF4/yWjM25dMtfZT4Sni1
	 KbMaw80bkRzAC3Hbhuf0QuLWqt5Tdh5WCYpxOZzoQMXWOix6BjaxOr+ajkHCy8YMa5Uhj
	 0gER9VN+ibDoyhVsBucGO2coghMrJ86Z+dsIVlZAeZYsgI00WzJeyOcgk5Vnyx4XdOA8I
	 g/l+xReyLYXK/XcEeUq2iKc8tIs445WH6mioDTN6Yzyd21bk3UKtATgWo7vmMELsW2EfD
	 OPHVJXsVJbVkhWYI+WN0+ycp7svoJ21Aat+AsPM6C1DsjMxzGnR/GyRtygKhUXH5lCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAU+R5Z7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD9E606A31F;
	Wed, 30 Dec 2026 12:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAU+R5Z7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6621F000D9;
	Wed, 30 Dec 2026 12:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634671;
	bh=dmrNh6SoWKVFg/HBFrVhGVNOempzm5LNiWSRfsBz8oU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAU+R5Z7ngHWMCIGJesuU4I6R2CioI2d+1navdgS9+xDfazWI4Gl6jEMEZOHHpjTc
	 CQmB1TqqUB5ZQc6LYScPJG75jiD09bK4lYzlLWC3Ese74fAX8/6e5SDxKKxIp43uEx
	 yFSX1hs5eQHdMry+IKVeFdtgOlV5+/W/bnPdBEyMLahkTiZpIcrIYCJ1tL55Eaza1c
	 oFby0n0+wXHDCgK1ABVdVK8Ts690zWhuW1Mj1sq9AMXUbvT2EE0SS+o7cHsLX+PuqP
	 9TTwL+VxDAFAmC0SgGQmrzCP5kEDimitKLIbMj6hzPh4aWvlgCYgYmJVibzGBDMr/V
	 P/rKjC+nu8pyA==
Message-ID: <sashiko-outbox-292811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 16/16] clk: meson: pll: Remove the dedicated n
 parameter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-16-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-16-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:44:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: pre-divider N written while PLL is enabled and
  out of reset
- [Medium] clk: meson: g12a: pcie_pll_dco fails determine_rate() and
  caches 0 Hz
--

commit adacd34f0f9332415f6b8fea3abc4c36c550573e
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: pll: Remove the dedicated n parameter

This commit removes the dedicated n pre-divider parameter and its rate
calculation paths from the Meson PLL clock driver.  It also replaces
struct pll_params_table arrays with 0-terminated unsigned int multiplier
tables.

[ ... ]

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 26dc7bb8c35c0..6288d962b3689 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c

[ ... ]

> @@ -664,7 +509,7 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, =
unsigned long rate,
>  {
>  	struct clk_regmap *clk =3D to_clk_regmap(hw);
>  	struct meson_clk_pll_data *pll =3D meson_clk_pll_data(clk);
> -	unsigned int enabled, m, n, frac =3D 0;
> +	unsigned int enabled, m, frac =3D 0;
>  	unsigned long old_rate;
>  	int ret;
> =20
> @@ -673,7 +518,7 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, =
unsigned long rate,
> =20
>  	old_rate =3D clk_hw_get_rate(hw);
> =20
> -	ret =3D meson_clk_get_pll_settings(rate, parent_rate, &m, &n, pll);
> +	ret =3D meson_clk_get_pll_mult(rate, parent_rate, &m, pll);
>  	if (ret)
>  		return ret;
> =20
> @@ -681,12 +526,10 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw=
, unsigned long rate,
>  	if (enabled)
>  		meson_clk_pll_disable(hw);
> =20
> -	if (MESON_PARM_APPLICABLE(&pll->n))
> -		meson_parm_write(clk->map, &pll->n, n);
>  	meson_parm_write(clk->map, &pll->m, m);
> =20
>  	if (MESON_PARM_APPLICABLE(&pll->frac)) {
> -		frac =3D __pll_params_with_frac(rate, parent_rate, m, n, pll);
> +		frac =3D __pll_params_with_frac(rate, parent_rate, m, pll);
>  		meson_parm_write(clk->map, &pll->frac, frac);
>  	}

[Severity: Medium]
As reported by Jerome Brunet on RFC v2 [1], can the parent pre-divider now
change N while the PLL is still enabled and out of reset?

None of the Meson pre-divider or PLL DCO clocks set CLK_SET_RATE_GATE.
When a rate change propagates to the pre-divider, clk_change_rate() runs
clk_regmap_div_set_rate() on the parent first, writing N while the PLL is
still enabled and out of reset with the old M active.

This triggers on a bootloader-enabled PLL such as g12a_sys_pll_dco when
firmware leaves N outside the single-entry pre-divider table, or whenever a
multi-entry pre-divider table is used.

If meson_clk_get_pll_mult() fails, meson_clk_pll_disable() never runs and
the running PLL stays with mismatched N and M.  On lock failure, the
rollback call to meson_clk_pll_set_rate() also runs with the already-updated
parent_rate and cannot restore N.

[ ... ]

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index 1bc27aff7140c..ae952b65f256e 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c
> @@ -740,10 +740,7 @@ static const struct reg_sequence g12a_pcie_pll_init_=
regs[] =3D {
>  };
> =20
>  /* Keep a single entry table for recalc/round_rate() ops */
> -static const struct pll_params_table g12a_pcie_pll_table[] =3D {
> -	PLL_PARAMS(150, 1),
> -	{0, 0},
> -};
> +static const unsigned int g12a_pcie_pll_mult_table[] =3D { 150, 0 };
> =20
>  static struct clk_regmap g12a_pcie_pll_dco =3D {
>  	.data =3D &(struct meson_clk_pll_data){
> @@ -772,7 +769,7 @@ static struct clk_regmap g12a_pcie_pll_dco =3D {
>  			.shift   =3D 29,
>  			.width   =3D 1,
>  		},
> -		.table =3D g12a_pcie_pll_table,
> +		.table =3D g12a_pcie_pll_mult_table,
>  		.init_regs =3D g12a_pcie_pll_init_regs,
>  		.init_count =3D ARRAY_SIZE(g12a_pcie_pll_init_regs),
>  	},

[Severity: Medium]
Does g12a_pcie_pll_dco now fail determine_rate() and stay cached at 0 Hz
after cold boot?

On power-on, HHI_PCIE_PLL_CNTL0 reads 0, so g12a_pcie_prediv caches 0 Hz
while meson_clk_pcie_pll_ops defers g12a_pcie_pll_init_regs until enable.
Without CLK_SET_RATE_PARENT on g12a_pcie_pll_dco,
meson_clk_get_pll_parent_rate() rejects the 0 Hz parent rate with -EINVAL.

When meson_pcie_probe_clock() calls clk_set_rate() on CLKID_PCIE_PLL before
clk_prepare_enable(), clk_round_rate() returns 0 and clk_set_rate() returns
early without configuring g12a_pcie_pll_od.  Direct clk_set_rate() on
g12a_pcie_pll_dco fails with -EINVAL.

Even after meson_clk_pcie_pll_enable() writes init_regs, CLK_GET_RATE_NOCAC=
HE
is only on g12a_pcie_prediv.  clk_core_get_rate_recalc() does not refresh a
parent's cached rate, so clk_get_rate(CLKID_PCIE_PLL) stays 0 Hz until
pcie_prediv itself is queried (t7_pcie_prediv has the same issue).

[1] https://lore.kernel.org/r/179390104085.2573818.48733523079260500.b4-rev=
iew@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D16
