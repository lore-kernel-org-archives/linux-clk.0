Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634122;
	b=0b1BiCCEfgHnvkV9FDhI8t+UcgGpS4TPzEv+EEYtsSYaQIHssrIurmYUxFIo15reWow7
	 qZPK0gmCgwQ0BeHSJDSmeFd3XgxJmObZcvqQtWxalwQCca+0ZMlAr9fFeEP+Pb4owsv4o
	 Mfo8z2kn42fLQQxNGosRgIyjMPLOLhh1ioIsNCgtxP2ruTQCRzoBCGqFWyyC1jWxUD8gi
	 1JvHNrWHgft10H18CMFGvUYSdj8aj9awRO74wsOiVyN+GOK1PmYwyiC/7mNpBSGj/32TI
	 rVub7AII063qjI8t5mAr3Ki5rA0127fkPiTneg5ReWk9R/TJgDebc/iR33QL0kPwcyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vzQX4iNfaOWlawhtTHWgFuk3+YBGlNsJKqpNlnoZtnw=;
	b=XlUYvaIdLv7rTBAMiYX86k09dIyfaPFnlw5afsDLDoLOVSVGKyOHXBPrQ8Ktzjq1ESwE
	 69FnkFAw83CBvgy/UKqwfHGGOhAF9Kgye1+Q37S/YZPoOGXQ/RnXnA45QFB2yCRrs2Yki
	 cTVBgE/smFUAWmbVuyTckmr2LhgMirHy0RSEukgl2Yt7X0T9+YLjOrXiKNkvzL98CEvSN
	 zbp0FKVfAkhq9Js1R+RlhFLOc0tKmcua1erWVgOSyOS1hHeeWWQBgN4/Y8FSaw+ijw2WM
	 Zyt8K038hhcAHuUGczrlwUg0AlBtkXzt6W/2SQ30PDVdWGrjsh7pnhaWoZEaNZgDMqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wy2TIXZx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D017606A31F;
	Wed, 30 Dec 2026 12:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wy2TIXZx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C401F000D9;
	Wed, 30 Dec 2026 12:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634122;
	bh=vzQX4iNfaOWlawhtTHWgFuk3+YBGlNsJKqpNlnoZtnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wy2TIXZx+delpnaOE5Gm/XHQYQ1RiJ3ovsAQyyMEkYRl7ydfUhDuuFnIVNnCePIJ/
	 HouZYGjrKGDawwtmYaXr4uvkssyxt8PAtRnu0BDkaPU/6fHOiNMg9FiYGtWaHWuPuW
	 hpeZoaA7i1SQjHE+UODCBLzSBTzu4oi8U7UL/vxwsnCLxkdvmnJhy9+j2C4x9Lm0/V
	 fZ+xAM4XCDD3drIOTPI87wXNQRkxYQ6i22NlV7+pWbaJTUf6+8eZj183VTCaJuC9lR
	 vz5eQaMV0ccBU3zYWu6MfF7xAJ8YvLmhzuJGtyIwxUJW0d7SoVSI2GRLmnxMxMeNTH
	 omDRbubRz1hWA==
Message-ID: <sashiko-outbox-292800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 13/16] clk: meson: s4: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-13-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-13-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:35:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: meson: s4: UAF via dangling hw.core from parent
  registration order
- [Medium] clk: meson: s4: prediv table misreports 0 Hz for valid
  hardware N >=3D 2
- [Medium] clk: meson: s4: pre-divider updated while child PLL is
  enabled and active
--

commit 0a9a69c0884a54400b5e4e4739eac1af0f0c4da4
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: s4: Model the PLL pre-divider as a divider clock

This commit splits the fixed, gp0, hifi, and hdmi PLL pre-dividers out of
meson_clk_pll_data into standalone divider clocks and makes them the
parents of their respective DCO clocks.

> diff --git a/drivers/clk/meson/s4-pll.c b/drivers/clk/meson/s4-pll.c
> index 56ce6f566e537..b2706b92cdbdd 100644
> --- a/drivers/clk/meson/s4-pll.c
> +++ b/drivers/clk/meson/s4-pll.c

[ ... ]

> @@ -273,6 +285,30 @@ static struct clk_regmap s4_fclk_div2p5 =3D {
>  	},
>  };
> =20
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table s4_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap s4_gp0_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D ANACTRL_GP0PLL_CTRL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D s4_pll_prediv_div_table,
> +		.flags =3D CLK_DIVIDER_INVALID_ZERO,
> +	},

[Severity: Medium]
Will s4_gp0_prediv, s4_hifi_prediv, and s4_hdmi_prediv misreport 0 Hz when
the bootloader leaves a valid pre-divider value in 2..31?

Because s4_pll_prediv_div_table only lists val =3D 1, divider_recalc_rate()
gets 0 from _get_table_div() for any register value in 2..31 and returns
0 Hz due to CLK_DIVIDER_INVALID_ZERO.  Previously meson_clk_pll_recalc_rate=
()
computed the real frequency for any non-zero N.

Until clk_set_rate() reprograms N to 1, the PLL and its consumers will see
0 Hz, and meson_clk_pll_set_rate() will fail to restore old_rate on lock
failure because 0 Hz is rejected with -EINVAL.

[ ... ]

> @@ -324,10 +355,11 @@ static struct clk_regmap s4_gp0_pll_dco =3D {
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "gp0_pll_dco",
>  		.ops =3D &meson_clk_pll_ops,
> -		.parent_data =3D (const struct clk_parent_data []) {
> -			{ .fw_name =3D "xtal", }
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&s4_gp0_prediv.hw
>  		},
>  		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
>  	},
>  };

[Severity: Medium]
Can setting CLK_SET_RATE_PARENT on s4_gp0_pll_dco (and similarly on
s4_hifi_pll_dco and s4_hdmi_pll_dco) reprogram the pre-divider while the
PLL is still enabled and out of reset?

Previously, meson_clk_pll_set_rate() disabled and reset the PLL before
writing pll->n.  Now clk_change_rate() updates parents top-down, so if
firmware left the PLL enabled with N >=3D 2, the first clk_set_rate() writes
N =3D 1 via clk_regmap_div_set_rate() before the DCO is disabled.

Changing N while the PLL is active abruptly multiplies the PFD input
frequency before M is updated, risking VCO over-frequency, loss of lock,
or glitches on active consumers.

[ ... ]

> @@ -760,6 +820,7 @@ static struct clk_regmap s4_mpll3 =3D {
> =20
>  /* Array of all clocks provided by this provider */
>  static struct clk_hw *s4_pll_hw_clks[] =3D {
> +	[CLKID_FIXED_PREDIV]		=3D &s4_fixed_prediv.hw,
>  	[CLKID_FIXED_PLL_DCO]		=3D &s4_fixed_pll_dco.hw,
>  	[CLKID_FIXED_PLL]		=3D &s4_fixed_pll.hw,
>  	[CLKID_FCLK_DIV2_DIV]		=3D &s4_fclk_div2_div.hw,
> @@ -774,10 +835,13 @@ static struct clk_hw *s4_pll_hw_clks[] =3D {
>  	[CLKID_FCLK_DIV7]		=3D &s4_fclk_div7.hw,
>  	[CLKID_FCLK_DIV2P5_DIV]		=3D &s4_fclk_div2p5_div.hw,
>  	[CLKID_FCLK_DIV2P5]		=3D &s4_fclk_div2p5.hw,
> +	[CLKID_GP0_PREDIV]		=3D &s4_gp0_prediv.hw,
>  	[CLKID_GP0_PLL_DCO]		=3D &s4_gp0_pll_dco.hw,
>  	[CLKID_GP0_PLL]			=3D &s4_gp0_pll.hw,
> +	[CLKID_HIFI_PREDIV]		=3D &s4_hifi_prediv.hw,
>  	[CLKID_HIFI_PLL_DCO]		=3D &s4_hifi_pll_dco.hw,
>  	[CLKID_HIFI_PLL]		=3D &s4_hifi_pll.hw,
> +	[CLKID_HDMI_PREDIV]		=3D &s4_hdmi_prediv.hw,
>  	[CLKID_HDMI_PLL_DCO]		=3D &s4_hdmi_pll_dco.hw,
>  	[CLKID_HDMI_PLL_OD]		=3D &s4_hdmi_pll_od.hw,
>  	[CLKID_HDMI_PLL]		=3D &s4_hdmi_pll.hw,

[Severity: High]
Does placing the pre-dividers at indices 32..35 in s4_pll_hw_clks[] cause
a use-after-free on driver unbind and rebind?

meson_clkc_init() registers s4_pll_hw_clks[] in ascending index order, so
the child DCOs (indices 0, 14, 16, 18) are registered before their parent
pre-dividers (32..35).  On unbind, devres unregisters the pre-dividers
first, and clk_unregister() frees clk->core without clearing hw->core.

On a subsequent rebind (or probe retry), s4_fixed_pll_dco is registered
before s4_fixed_prediv, so __clk_core_init() -> clk_core_fill_parent_index()
reads the dangling static s4_fixed_prediv.hw.core pointer, links the DCO
into the freed parent's children list, and dereferences freed fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D13
