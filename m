Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903213;
	b=TVHST8/7c67bF6ghhS8YGcjr+zD5Hcb46drzReXV6qw/PREwkgUR+5KHy2YjvYRNZB0+
	 5U4EeK9txJnao+g0aWDpP29gEOdbARxLBKVAPRvjbM1cdmGRNZQa1SJFINPqaUvpVYT70
	 NtCbL9eDMWyJHRBKEPs4j2u8e+Qfptd6ejvTiU209+w2X21blYeuljDgaLyGcK94/xEoT
	 YP6bLuP8vppmsA/K/adhZLOH8C+Nl2El2HJip6KgFPYHWueuI5jUd44ELG90jfX7Zw+UY
	 RL25/yjvXw2Qb/vUh6hSYPL61bh9aefMr+SQmmKZIXKj4Pu0t6JpvUwNeF6bJMVRUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pci9hUPaqwmgzE53GJXrhrXHs8a/qO4tymWf4G/tAyg=;
	b=iLG+sxiTebuideisE71VBRZuwUNnDSOwW1HQb3yygXzjcxNsmdtEMUWAl1TTZ787E9UF
	 78kzfKygrp8QfB8xTRQKQiKgSV8YFOZ/pz42Tq6qamTzY9P4qVI9LJXTjtICtL5hwmqGj
	 Wdug2gXbuqVhsdRxUMydIL+m2zLZqM6oMGNODx2g1vzZZW48rME8mZRWOSr8toYgE+2xo
	 MMw5y2pHRSPAzmL/qgbEMPmAchNB/yWneunHAKieId3aT73ftVmTV5f1tzY6Rm8E1YoCh
	 8kszhRC8hhR4U8k52N9XpYrbYSkjt+J9oqYKEfPMLERL8oqHswIUS9mKZvjhX13PA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxtZTUfp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD548606A330;
	Thu, 10 Dec 2026 11:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxtZTUfp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3C51F00936;
	Thu, 10 Dec 2026 11:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903213;
	bh=pci9hUPaqwmgzE53GJXrhrXHs8a/qO4tymWf4G/tAyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NxtZTUfpJUxRGYpU9O2qtU/SSD8BMoRyMauYh1Gn44gyaw8SDXhTG5TFLs+Ao5ApG
	 1xiXN4LudEJqzExptWmtNahYS+AAyinAf9+JEwE7ur2nEvKRpLtOhGGavHfY32awDO
	 QIWngTPPc+2g0ndxzYrmnW+jBT1d6MzUhsyH3o/0guMpfll9xCDJbCv955Te2AlDpV
	 mwue939SAut8ah3UgFfPSE6lwHcbcjS0hS01YAV/MiLfJGNKpJccxBO6xDQbtF/e2I
	 TDMiLaFwdRfF4fMCumCJEWnOlpUNQTjnMpk77XrYXN0wrf5e9yXDkwBdxwwaHcEuC9
	 CroMLBPgS7TbA==
Message-ID: <sashiko-outbox-260942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 08/14] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 11:46:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: gxbb: HDMI pre-dividers use ALLOW_ZERO instead of
  INVALID_ZERO
- [Low] clk: meson: gxbb: redundant duplicate gxl_gp0_prediv clock
  definition
--

commit 2f11ddcd7b26641826e9e3ffcd54fb53e990dac4
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: gxbb: Model the PLL pre-divider as a divider clock

This commit splits the PLL pre-dividers out of the GXBB and GXL PLL DCO
definitions into separate regmap divider clocks and converts the GP0 PLL
parameter tables to pll_mult_range descriptions.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 2d5128c0bf9e6..69ba06c367f24 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c

[ ... ]

> @@ -192,6 +210,29 @@ static struct clk_fixed_factor gxbb_hdmi_pll_pre_mul=
t =3D {
>  	},
>  };
> =20
> +static struct clk_regmap gxbb_hdmi_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_HDMI_PLL_CNTL,
> +		.shift	=3D 9,
> +		.width	=3D 5,
> +		/* The pre-divider: divide by 1, 48 MHz input */
> +		.flags	=3D CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,
> +	},

[ ... ]

> +static struct clk_regmap gxl_hdmi_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_HDMI_PLL_CNTL,
> +		.shift	=3D 9,
> +		.width	=3D 5,
> +		/*
> +		 * The pre-divider: divide by 1, 24 MHz input.
> +		 * The same applies to below.
> +		 */
> +		.flags	=3D CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,
> +	},

[Severity: Medium]
Should gxbb_hdmi_prediv and gxl_hdmi_prediv use CLK_DIVIDER_INVALID_ZERO
instead of CLK_DIVIDER_ALLOW_ZERO?

With CLK_DIVIDER_ALLOW_ZERO, _get_div() turns an uninitialized zero
pre-divider into a divide-by-1 bypass.  When HHI_HDMI_PLL_CNTL[13:9] reads
zero out of reset before the DRM driver programs the HDMI PLL,
divider_recalc_rate() reports 48 MHz on GXBB or 24 MHz on GXL instead of
0 Hz, and divider_ro_determine_rate() succeeds instead of returning -EINVAL.

Before this change, meson_clk_pll_recalc_rate() returned 0 when n =3D=3D 0,
and meson_hdmi_pll_set_params() always programs N =3D 1 (0x200) rather than
0.  Earlier commit "clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag" in
this series added CLK_DIVIDER_INVALID_ZERO for this reset state.

[ ... ]

> +static struct clk_regmap gxbb_gp0_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_GP0_PLL_CNTL,
> +		.shift	=3D 9,
> +		.width	=3D 5,
> +		.table	=3D gxbb_gp0_pll_prediv_div_table,
> +		.flags =3D CLK_DIVIDER_INVALID_ZERO,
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

[ ... ]

> +static struct clk_regmap gxl_gp0_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_GP0_PLL_CNTL,
> +		.shift	=3D 9,
> +		.width	=3D 5,
> +		.table	=3D gxbb_gp0_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "gp0_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
>  		.parent_data =3D &(const struct clk_parent_data) {
>  			.fw_name =3D "xtal",
>  		},
>  		.num_parents =3D 1,
>  	},
>  };

[Severity: Low]
Is gxl_gp0_prediv needed here?  It is identical to gxbb_gp0_prediv, so
gxl_gp0_pll_dco and gxl_hw_clks[CLKID_GP0_PREDIV] can share
&gxbb_gp0_prediv.hw directly, like gxbb_fixed_prediv and gxbb_sys_prediv.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D8
