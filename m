Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903009;
	b=rEtwppvDw+vuNB0aCd/OiBkIRA6CN1AJTkpBp87Y/ftLIMW34ogXkBUO+f/le6FXZ1nz
	 wrvOF3At/c3KmeDKeojFA2fy1x29IWLwWnyCz1LbuJ/kYYazN7lrHRJaqRVJJFxDueVA8
	 B1OxFilOMDzIz74+6jHO3F5beo0tE6kyK9tatN8B3dedKHkOZhrT+vW8d0y8oksZe5/hU
	 2J1gNzqHTOhEfyREeTrjPMp1YrCduPKw8prIY5i7wclVPZwn+3ML2MJ89RJnX82qmsQvr
	 69XjPwHpSXEaRTKJDZvyKeaqnHTGZ8UkhNBTgzZUn/ApCLYl2be/Kl53hbwOD60XTrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tf/vyBf9XMhn/DK8lZIfqo7EPE83hr1OKj8XFi9/c0k=;
	b=schSU2STFZkjOOJ77zBGLF/wRyH7b1Sc0T0ByD/Xj5PPwA4slBhj/sv4yno83oCLC1ku
	 NarXO8Su1M6zVG5DQ5aNhVr8sKie1+6/mR/M4TWlRpO2p3+lXc35UB69hQ+1Y+dVZ5MNy
	 Rh4KTOwtN7D3/FT1qx4f7bm8roTZ9xEqmbKHPOBrG+0eUovYCNug1bmTvEplLDa1mu8qZ
	 HcrfjvP3BdAWP1JNUApU3IqY7b2mP7iy1H+ViZ3pmxhfG91tJO2eZWAO5J5bQWLXO9Bps
	 shCxweSYs46Qz9cM4I+gamb/kyWvRy5+B0YlR00MougwYjWVy6wd/NJSc6kSz/ri/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q49HEYxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05736606A31D;
	Thu, 10 Dec 2026 11:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q49HEYxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9244E1F00A07;
	Thu, 10 Dec 2026 11:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903008;
	bh=Tf/vyBf9XMhn/DK8lZIfqo7EPE83hr1OKj8XFi9/c0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q49HEYxdMMmExEITwYy3O/RpEr/AnEbiyHl8Mq/CiUx6HZhdjE91R1CvpRoipZeab
	 Ac2gdKZrxJIylcvWidCF0Evbdv8PfyFAYyzL2hDN9sHGfhUoWpkomsVVixAyN5moCK
	 8Z0Ecp0y/ZYarJTGZCgWzBRsJ9UZzxK5fSR1bp31MF4MkbbQ1s6cDgaxXARJ3dR/0S
	 3NeFqZYEEhjAB/p0aO1g4yp6BJHfFLteDxgEagGQaMTlkHifJmP6WUottIBsf+oBJm
	 Hqk5g1KOfBObjZTNP8auPqfJMAAMAzZRrNKZ/TFuewYJmEypoIuzPS4zFQD/x052Rd
	 X6SxI5XXZ29zQ==
Message-ID: <sashiko-outbox-260934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 06/14] clk: meson: a1: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-6-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-6-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 11:43:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: a1: a1_hifi_pll relies on unimplemented parent
  rate negotiation
--

commit 3ba1dcef0f2a7cc96328698adfeace474fbdaea4
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: a1: Model the PLL pre-divider as a divider clock

This commit models the fixed and hifi PLL pre-dividers on Amlogic A1 as
separate clk_regmap divider clocks and reparents the PLL clocks to them,
removing the dedicated n parameter from both PLL definitions.

> diff --git a/drivers/clk/meson/a1-pll.c b/drivers/clk/meson/a1-pll.c
> index 100c4221256e6..e5e33cf4aee05 100644
> --- a/drivers/clk/meson/a1-pll.c
> +++ b/drivers/clk/meson/a1-pll.c

[ ... ]

> @@ -83,6 +96,30 @@ static struct clk_regmap a1_fixed_pll =3D {
>  	},
>  };
> =20
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table a1_hifi_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap a1_hifi_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D ANACTRL_HIFIPLL_CTRL0,
> +		.shift =3D 10,
> +		.width =3D 5,
> +		.table =3D a1_hifi_pll_prediv_div_table,
> +		.flags =3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "hifi_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "hifipll_in",
> +		},
> +		.num_parents =3D 1,
> +	},
> +};
> +
>  static const struct pll_mult_range a1_hifi_pll_range =3D {
>  	.min =3D 32,
>  	.max =3D 64,
> @@ -108,11 +145,6 @@ static struct clk_regmap a1_hifi_pll =3D {
>  			.shift   =3D 0,
>  			.width   =3D 8,
>  		},
> -		.n =3D {
> -			.reg_off =3D ANACTRL_HIFIPLL_CTRL0,
> -			.shift   =3D 10,
> -			.width   =3D 5,
> -		},
>  		.frac =3D {
>  			.reg_off =3D ANACTRL_HIFIPLL_CTRL1,
>  			.shift   =3D 0,
> @@ -140,10 +172,11 @@ static struct clk_regmap a1_hifi_pll =3D {
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hifi_pll",
>  		.ops =3D &meson_clk_pll_ops,
> -		.parent_data =3D &(const struct clk_parent_data) {
> -			.fw_name =3D "hifipll_in",
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&a1_hifi_prediv.hw
>  		},
>  		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
>  	},
>  };

[Severity: Medium]
Does this break rate setting for a1_hifi_pll until parent-rate negotiation
is added to meson_clk_pll_determine_rate()?

During probe, a1_hifi_pll is registered before a1_hifi_prediv and
a1_hifi_pll_init_regs writes 0x01f18000 to ANACTRL_HIFIPLL_CTRL0, clearing
the pre-divider and m fields to 0.  With CLK_DIVIDER_INVALID_ZERO and a
table only accepting val =3D 1, both a1_hifi_prediv and a1_hifi_pll cache 0=
 Hz.

At this commit, meson_clk_pll_determine_rate() does not negotiate
req->best_parent_rate, so meson_clk_get_pll_settings() gets a 0 Hz parent
rate and returns -EINVAL.  clk_core_set_rate_nolock() then rounds to 0 Hz,
matches the cached rate, and returns 0 without programming either clock.

A subsequent clk_prepare_enable() enables the PLL with n =3D 0 and m =3D 0,
causing meson_clk_pll_wait_lock() to spin for 100 ms under enable_lock
before failing with -EIO.

Later commit "clk: meson: pll: Remove the dedicated n parameter" adds
parent-rate negotiation to meson_clk_pll_determine_rate(); introducing that
change before converting the SoC PLL drivers would preserve bisectability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D6
