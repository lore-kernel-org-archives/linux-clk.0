Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903272;
	b=RejZuRltVud16/kagiaAgziDfAIoDgXzbspvCsj4G4yaTB9eXq4GE6RsPXXgjxSdBNdF
	 Wcckd+eV+9D9xuo3A70a2T8YyOxhaR4g+I/ggDtpzLgwHjriMyzSIi0sXuEH4NqRPnQr8
	 6ZiUH6PqtEJDCZhpoJmtTKiocbUbG/G8Wand3t1rsckEZNwM2OKNZ/tOaTCueMafsmUor
	 2uS2bBsfE/s0WKhxO0tQ0AospePzaCnGJUlPODjga7fs4WtE06bStNkp9CbGoTi8jbfHZ
	 s9Beuj9qY5wbkj56yecyJNboko+UY5ZIlUnt74jyjMF+IO8OqkFcZ75El5VbvCjmKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xloXmNfrD3SPaRRmwr698zQNMoxJiUpCgdrREKgVVC8=;
	b=NPULNfipj1dl9hBBaBTGil3v+GRPC8qrhvFo1i1TU0OxREX04q7eQFlJb3MG8TxRWCn5
	 wjsxdlf5Dwd3dgjvr54nvG3goAcpWEeL/8k8WVXfle+QvTu9xpXP/vjlN7xQJRNnmPPUU
	 EYO+Mt35A+I49lEJ7hOKbQ8Fol9Tnl6aXYWwaiV1wX6Hh622XrLeVLL7xnHK9Kzm3d6MJ
	 k348myH3FImhZkMfzBoRT/JCbAoqbXN35qH7jYH7P6aD73wyAZxysQTV/m0ZORJDu3Kc2
	 xuIrn+Wy/CbcI6d0jaTVMetx5jFWI2l0pzgZQJ9x0gA/3cAoKgwVdrZ+3BJGH1KqPtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io67hZ6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7395606A31A;
	Thu, 10 Dec 2026 11:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io67hZ6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DDAE1F0092B;
	Thu, 10 Dec 2026 11:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903272;
	bh=xloXmNfrD3SPaRRmwr698zQNMoxJiUpCgdrREKgVVC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Io67hZ6DsQz29EyuG+pmzdQQ0f9hlax5JITLQ3Qm76g1VfC0wc9U98yeBoBMbIAxU
	 yJtBHmFZE0GAlIa0MGz4m94IidLye/QlAnDge1jXDwp2Tlfh66DWo05JsCu/kLM0ew
	 C4nxxVcaDHH2esahA8nDrBYKeqsj/TY1mIu9ziN8SddvzalUh+HHZT/HF8qYeL+/K3
	 mr2s3viMpVdQIuU9JiXv6UBpKgL4NGpP7ugWJQB8tzh7EJi2nKAZdlMHJjyYh8wn2U
	 iaNULXgSmMwKGnI7o52g3xzng1NioNq42lJ/wUUXgtXUMoofFJBO6a8iF5LDOg5VOI
	 ITGRH6hCxR64w==
Message-ID: <sashiko-outbox-260945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 09/14] clk: meson: g12a: Model the PLL
 pre-divider as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-9-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-9-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 11:47:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: g12a: removing PLL n breaks clk_set_rate() until
  later patch
- [Medium] clk: meson: g12a: wrong zero-divisor flag on g12a_hdmi_prediv
--

commit ebf1b488d4138a81efa049693a1402baa9be4f1f
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: g12a: Model the PLL pre-divider as a divider clock

This commit models the G12A/G12B/SM1 PLL pre-dividers as separate divider
clocks, removes the dedicated n parameter from the PLL DCO clocks, and
reparents each DCO to its pre-divider clock.

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index beed610e4a825..7aefbb7247517 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c

[ ... ]

> @@ -201,6 +214,30 @@ static struct clk_regmap g12a_fixed_pll =3D {
>  	},
>  };
> =20
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table g12a_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap g12a_sys_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_SYS_PLL_CNTL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D g12a_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "sys_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "xtal",
> +		},
> +		.num_parents =3D 1,
> +	},
> +};
> +
>  static const struct pll_mult_range g12a_sys_pll_mult_range =3D {
>  	.min =3D 128,
>  	.max =3D 250,
> @@ -218,11 +255,6 @@ static struct clk_regmap g12a_sys_pll_dco =3D {
>  			.shift   =3D 0,
>  			.width   =3D 8,
>  		},
> -		.n =3D {
> -			.reg_off =3D HHI_SYS_PLL_CNTL0,
> -			.shift   =3D 10,
> -			.width   =3D 5,
> -		},
>  		.l =3D {
>  			.reg_off =3D HHI_SYS_PLL_CNTL0,
>  			.shift   =3D 31,
> @@ -238,12 +270,12 @@ static struct clk_regmap g12a_sys_pll_dco =3D {
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "sys_pll_dco",
>  		.ops =3D &meson_clk_pll_ops,
> -		.parent_data =3D &(const struct clk_parent_data) {
> -			.fw_name =3D "xtal",
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&g12a_sys_prediv.hw
>  		},
>  		.num_parents =3D 1,
>  		/* This clock feeds the CPU, avoid disabling it */
> -		.flags =3D CLK_IS_CRITICAL,
> +		.flags =3D CLK_SET_RATE_PARENT | CLK_IS_CRITICAL,
>  	},
>  };

[Severity: Medium]
Does removing .n from the writable PLL DCO clocks (g12a_sys_pll_dco,
g12b_sys1_pll_dco, g12a_gp0_pll_dco, g12a_hifi_pll_dco, and
g12a_pcie_pll_dco) break clk_set_rate() at this commit?

When a pre-divider register reads 0 out of reset (for example on
CLKID_GP0_PLL configured via assigned-clocks at boot),
divider_recalc_rate() returns 0 Hz because of g12a_pll_prediv_div_table
and CLK_DIVIDER_INVALID_ZERO, leaving the pre-divider, DCO, and PLL
cached at 0 Hz.

At this commit, meson_clk_pll_determine_rate() passes
req->best_parent_rate (0 Hz) straight to meson_clk_get_pll_settings()
without querying req->best_parent_hw, so rounding fails and returns 0.
Because that matches the cached 0 Hz rate, clk_core_set_rate_nolock()
returns 0 silently without programming the pre-divider or PLL, and a
later clk_prepare_enable() busy-waits 100 ms in meson_clk_pll_wait_lock()
and fails with -EIO.

Commit "clk: meson: pll: Remove the dedicated n parameter" later in the
series adds parent-rate negotiation to meson_clk_pll_determine_rate();
introducing that before this patch would preserve bisectability.

[ ... ]

> @@ -729,6 +832,28 @@ static struct clk_fixed_factor g12a_pcie_pll =3D {
>  	},
>  };
> =20
> +static struct clk_regmap g12a_hdmi_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_HDMI_PLL_CNTL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.flags	=3D CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "hdmi_prediv",
> +		.ops =3D &clk_regmap_divider_ro_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "xtal",
> +		},
> +		.num_parents =3D 1,
> +		/*
> +		 * Display directly handle hdmi pll registers ATM, we need
> +		 * NOCACHE to keep our view of the clock as accurate as possible
> +		 */
> +		.flags =3D CLK_GET_RATE_NOCACHE,
> +	},
> +};

[Severity: Medium]
Should g12a_hdmi_prediv use CLK_DIVIDER_INVALID_ZERO instead of
CLK_DIVIDER_ALLOW_ZERO?

With CLK_DIVIDER_ALLOW_ZERO, _get_div() maps an uninitialized zero
pre-divider (for example on headless boot before DRM configures HDMI) to
a divisor of 1.  That causes g12a_hdmi_prediv to report 24 MHz instead of
0 Hz (and divider_ro_determine_rate() to succeed instead of returning
-EINVAL), so g12a_hdmi_pll_dco and its children report a bogus non-zero
rate whenever m or frac is non-zero.

Previously, meson_clk_pll_recalc_rate() returned 0 Hz when n =3D=3D 0,
matching the hardware encoding where N =3D 1 is divide-by-1 and N =3D 0 is
invalid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D9
