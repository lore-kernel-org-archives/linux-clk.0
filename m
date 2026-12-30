Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634016;
	b=KLoMfx+jtKXPCEnTUhRyyWt9oLUT9H4UrwA/vuppZxfztPMpvJ359urLJSc2n5KhVt+Y
	 nhwbXGae6EaHat4EBoFA8rCKWo6TmE0XlQ8Egv8zZ4xY4pcajsuy9xDj+rTZwGDqXjC4q
	 mTCejKIQ6XDRBGSveM1w1QnAFLQuRF6xVBg37DXsu0NDEu8m5EkaZamWg9MuPDkZHlvpd
	 oBAWypMEeC754pYx+3if84PINzw4UHB9+oOQBGrWInhTHvpws9RaEZ59ntwiVNton6QkP
	 GOSubivUme8Ve0qzEqxkDQxwfhnDvC96ukn9VYIo57X67I5LgmOyJLtXD/HLVYkKBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lGb+TxtQfTSLV01K5tPo+3jZmZseWO/3elX6SjjQnWU=;
	b=sfjAUe/UfRtN5E50XQ7LtBwBABe14h7Nw8zZd5nrsqPCXD17EF5+kQ3omfwP6Klyt74S
	 LYMiPJuvRNAfbpTEIdMtNKmY9YVLcS3p2JSpq3nKZXR0hxhFAVNDmMmPTvoJ7z2PQzcVV
	 v8HYqMAexwLLOmrnZzoBZRs1N8VUaWCI7EjTKg2ggJOSQK/0uVo2I5Qb14cEWlYGe1M/z
	 tS0f9r45PBpnzzFNKyAy42CCCoO4OS+EKg1sqpeAcJMm27P/7HkTLZY2dSbtl40MLSst/
	 SE1jazd2hx8/k3FiM61uY2fZBokHiSOiM7tvmWSv6Wn6RrNni+v5kIUdvbZvRgMXMkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGqF2I4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B14606A68A;
	Wed, 30 Dec 2026 12:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGqF2I4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107B51F000D9;
	Wed, 30 Dec 2026 12:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634016;
	bh=lGb+TxtQfTSLV01K5tPo+3jZmZseWO/3elX6SjjQnWU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lGqF2I4zYtXwhA2QZrjJpx6Lekw278gdwUfvKgxqtWRACBEcDvRCwhQ7xwFb+3gQB
	 pDLbhdjNV8xlfi1pd9cfBmt5nwpLWYNqqvEK917k207dGUeULXM26r/MQ4J+Kw9cy7
	 u4aduT/p/fZPU1ITYrl+tuqQuPl7Zc7DkUvMDayj43X7IYiR++WKJbBZX2hI5ZYh9u
	 l3TU6QjW97FUGxT7xyIdH3tHofZ5WgWJ9LvZ4lEi31iJCKGvUjLab2PCTGgSBu7Zxb
	 Me7BEcccEna/162apElIe3LSj2UrXZ8prAXlpTnnzUjh0dn8Za9MhdR22USen4MI7R
	 S4PaBAkVbsuag==
Message-ID: <sashiko-outbox-292799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 07/16] clk: meson: axg: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-7-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-7-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:33:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: axg: prediv set_rate() writes N before PLL
  disable/reset
- [Low] clk: meson: axg: single-entry prediv table reports non-1 N as 0
  Hz
--

commit 5bc2169bb75e17fe1e28fe11623710bdaadaf488
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: axg: Model the PLL pre-divider as a divider clock

This commit models the AXG PLL pre-dividers as standalone clk_regmap
divider clocks and makes them the parents of their respective PLL DCO
clocks.  It also replaces the GP0/HiFi PLL parameter table with a
multiplier range and sets the PCIe PLL table's n to 1.

> diff --git a/drivers/clk/meson/axg.c b/drivers/clk/meson/axg.c
> index 280842e9cb371..ecd3dbf09c6c9 100644
> --- a/drivers/clk/meson/axg.c
> +++ b/drivers/clk/meson/axg.c

[ ... ]

> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table axg_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap axg_gp0_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_GP0_PLL_CNTL,
> +		.shift	=3D 9,
> +		.width	=3D 5,
> +		.table	=3D axg_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "gp0_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "xtal",
> +		},
> +		.num_parents =3D 1,
> +	},
> +};

[Severity: Low]
Will axg_pll_prediv_div_table cause divider_recalc_rate() to report 0 Hz
for gp0_prediv and hifi_prediv (and their child PLLs) when firmware leaves
the 5-bit pre-divider set to a value in 2..31?

Previously, meson_clk_pll_recalc_rate() read the one-based 5-bit n field
directly and returned 0 only when n was 0.  With a single-entry table and
CLK_DIVIDER_INVALID_ZERO, any register value other than 1 misses the table
and decodes to 0 Hz until clk_set_rate() reprograms n to 1.

[ ... ]

> @@ -280,11 +300,6 @@ static struct clk_regmap axg_gp0_pll_dco =3D {
>  			.shift   =3D 0,
>  			.width   =3D 9,
>  		},
> -		.n =3D {
> -			.reg_off =3D HHI_GP0_PLL_CNTL,
> -			.shift   =3D 9,
> -			.width   =3D 5,
> -		},
>  		.frac =3D {
>  			.reg_off =3D HHI_GP0_PLL_CNTL1,
>  			.shift   =3D 0,
> @@ -300,17 +315,18 @@ static struct clk_regmap axg_gp0_pll_dco =3D {
>  			.shift   =3D 29,
>  			.width   =3D 1,
>  		},
> -		.table =3D axg_gp0_pll_params_table,
> +		.range =3D &axg_gp0_pll_mult_range,
>  		.init_regs =3D axg_gp0_init_regs,
>  		.init_count =3D ARRAY_SIZE(axg_gp0_init_regs),
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "gp0_pll_dco",
>  		.ops =3D &meson_clk_pll_ops,
> -		.parent_data =3D &(const struct clk_parent_data) {
> -			.fw_name =3D "xtal",
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&axg_gp0_prediv.hw
>  		},
>  		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
>  	},
>  };

[Severity: Medium]
Can clk_set_rate() on gp0_pll_dco or hifi_pll_dco now write the
pre-divider while the PLL is still enabled and out of reset?

Previously, meson_clk_pll_set_rate() disabled and reset the PLL before
writing pll->n.  With the pre-divider split into a writable parent clock
and CLK_SET_RATE_PARENT set on the DCO, clk_change_rate() calls
clk_regmap_div_set_rate() on the parent before meson_clk_pll_set_rate().

Neither axg_gp0_init_regs nor axg_hifi_pll_init_regs writes
HHI_GP0_PLL_CNTL or HHI_HIFI_PLL_CNTL, and meson_clk_pll_init() leaves
pll->en unchanged.  If firmware leaves GP0 or HiFi PLL enabled with
n !=3D 1, the first clk_set_rate() writes n =3D 1 into the live PLL registe=
r.

That transiently multiplies the PFD reference frequency and risks VCO
overshoot or clock glitches on downstream consumers before
meson_clk_pll_set_rate() disables, resets, and relocks the PLL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D7
