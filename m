Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157225;
	b=A+0wBc1984QG2EZbEz7+staTSlJzXnxsfAFGpXePhwwAjvUz0ukDBE8txdLJN64tgSzy
	 eDyZP59gUELypRgG7v5I6MYMZDmlgj55X1HGyrY1wgrphTosGifV+Z2g+EaVnz8GLwyI7
	 DIVmtjaGVwxwdVHUsathroetVewQV5A0XEGNI1w51DXBIHn4fxJ+EfzEoNHiecJXP2acH
	 /O2LtSlHMHVSelokVnZqUnZNyKbEx1I2iu9pWTRaTkbxQK1l13a8+KsW345lOUXaaPc9J
	 FTrOpRjnbSVuZegxGVgfRE9W4TNUVd7VtSEfs+ds9r7TCZub/a+tm7clf6m+huqq2Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CKXdSJ7WDFldBweCMtydxZy8by/WpvezgeMtPeND//U=;
	b=DjmEHF+6ClF6ETRQlKp2gltRK2FFtc7P8tJO54ZF8xegZFqf6CXNMaQFsLbZQLSsjNDx
	 Sx38vebYxm6vTRNQ+My38xC8KcLvg2vkBEoXsTcK3LsKeVIFB6G44gdxaIzzjwou/l+Dg
	 FHxv7NZarNlJseP5fpJ1jjJ/4SF9vklsGjf5pT8AqAcAHYfd2pW/A/RVB/NR0Y+tfESDQ
	 Sywn6AJKqt1gcGQ2F68UanZBgTHLHLpbJ9hrXGFy24wQYUmFdC+BL23AHh1aOH8qyyh0j
	 T+X03XwHoRDB56GnjW+aZCp2R50GvlK2rLFrkiKzHIkhihRQJenzptIYZ9RVaTtEJdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9AK3fkM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A74606A682;
	Sun, 13 Dec 2026 10:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9AK3fkM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721201F00936;
	Sun, 13 Dec 2026 10:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157225;
	bh=CKXdSJ7WDFldBweCMtydxZy8by/WpvezgeMtPeND//U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9AK3fkM5hpPuDv7fon/Bs+8qY1uBsALTtmWVIOzKoyRycvfjVgK9AMOHJklh6HQw
	 zjJ3fIX+HNGB+iFVPZ/v3Z3FZsrZWyVpuNFBhEp9Ry0pmFQiU6fZ0FTe5fyqB+zCbl
	 LXz5O0gfX0clVW7bcudgtzgNfUd48gl8dZDcD0vx2+LT5zYy8EPfefA7iIBBH9yb6O
	 piH3ao+I3188cLTWCJprGlXo/OK4I8eN4Qd236Vhfw2v/s0pzcmHb4czLIYxRqfdHF
	 cXCW2DhyeTExdov3PfvUrrRJ85wLS3gbKTz8NZOZWPoB+dJYlBc8OpEsxFcJ5IKotk
	 ZzswDMNTF5aJA==
Message-ID: <sashiko-outbox-266626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 09/22] clk: meson: t7: fix the HDMI PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-10-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-10-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 10:20:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] clk: meson: t7: hdmi_pll_dco still picks n=3D2 and m>250 for
  3012-3072 MHz
- [Medium] clk: meson: t7: incomplete t7_hdmi_pll_od3_table triggers
  WARN on boot
- [Medium] clk: meson: t7: NOINIT_ENABLED permanently skips
  t7_hdmi_init_regs
- [Medium] clk: meson: t7: uncapped power-of-two od/od2 dividers select
  /8 (val 3)
- [Low] clk: meson: t7: HDMIPLL_CTRL0 init clears reset before CTRL1-6
  writes
--

commit fcbd5a290c2e01286253080f0a75e17b625a163c
Author: Lucas Tanure <tanure@linux.com>

clk: meson: t7: fix the HDMI PLL

This commit updates the T7 HDMI PLL initialization values, multiplier and
fractional parameters, reset delay, and output dividers, and adds
CLK_MESON_PLL_NOINIT_ENABLED to preserve a bootloader-enabled PLL.

> diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
> index 0a622f45fa368..5d668282cc131 100644
> --- a/drivers/clk/meson/t7-pll.c
> +++ b/drivers/clk/meson/t7-pll.c
> @@ -625,12 +625,13 @@ static struct clk_regmap t7_mpll3 =3D {
>  };
> =20
>  static const struct reg_sequence t7_hdmi_init_regs[] =3D {
> +	{ .reg =3D HDMIPLL_CTRL0, .def =3D 0x0b100400 },
>  	{ .reg =3D HDMIPLL_CTRL1, .def =3D 0x00000000 },
>  	{ .reg =3D HDMIPLL_CTRL2, .def =3D 0x00000000 },
> -	{ .reg =3D HDMIPLL_CTRL3, .def =3D 0x6a28dc00 },
> -	{ .reg =3D HDMIPLL_CTRL4, .def =3D 0x65771290 },
> -	{ .reg =3D HDMIPLL_CTRL5, .def =3D 0x39272000 },
> -	{ .reg =3D HDMIPLL_CTRL6, .def =3D 0x56540000 }
> +	{ .reg =3D HDMIPLL_CTRL3, .def =3D 0x6a685c00 },
> +	{ .reg =3D HDMIPLL_CTRL4, .def =3D 0x33771290 },
> +	{ .reg =3D HDMIPLL_CTRL5, .def =3D 0x3927200a },
> +	{ .reg =3D HDMIPLL_CTRL6, .def =3D 0x55540000 }
>  };

[Severity: Low]
Does writing 0x0b100400 to HDMIPLL_CTRL0 clear the active-high reset bit
(bit 29) before HDMIPLL_CTRL1 through HDMIPLL_CTRL6 are written?

meson_clk_pll_init() asserts reset before regmap_multi_reg_write() and
deasserts it afterward so the init sequence runs in reset.  Setting bit 29
(0x2b100400) here keeps reset asserted until CTRL6 is programmed.

> @@ -643,13 +644,18 @@ static struct clk_regmap t7_hdmi_pll_dco =3D {
>  		.m =3D {
>  			.reg_off =3D HDMIPLL_CTRL0,
>  			.shift   =3D 0,
> -			.width   =3D 9,
> +			.width   =3D 8,
>  		},
>  		.n =3D {
>  			.reg_off =3D HDMIPLL_CTRL0,
>  			.shift   =3D 10,
>  			.width   =3D 5,
>  		},

[Severity: Medium]
Can meson_clk_get_pll_settings() still pick n =3D 2 with m > 250 here?

meson_clk_get_pll_range_index() only enforces pll->range->max (250) when
*n =3D=3D 1; for *n >=3D 2 it only checks *m >=3D (1 << pll->m.width) (256)=
.  For
a target DCO rate like 3020 MHz (151 MHz pixel clock), n =3D 2 with m =3D 2=
51
beats n =3D 1 in the integer search before the fractional divider is applie=
d.

Since a pre-divider above 1 does not lock on the T7 HDMI PLL,
meson_clk_pll_enable() times out with -EIO and mode setting fails.
Omitting .n on t7_hdmi_pll_dco (t7_hdmi_init_regs already programs n =3D 1)
or capping *m at pll->range->max avoids selecting n > 1.

[ ... ]

> @@ -663,6 +669,8 @@ static struct clk_regmap t7_hdmi_pll_dco =3D {
>  		.range =3D &t7_media_pll_mult_range,
>  		.init_regs =3D t7_hdmi_init_regs,
>  		.init_count =3D ARRAY_SIZE(t7_hdmi_init_regs),
> +		.rst_delay_us =3D 50,
> +		.flags =3D CLK_MESON_PLL_NOINIT_ENABLED,
>  	},

[Severity: Medium]
If the bootloader leaves the HDMI PLL enabled, will t7_hdmi_init_regs[]
ever be applied on later mode changes?

meson_clk_pll_init() is the only place in meson_clk_pll_ops that writes
pll->init_regs, and it returns early when the PLL is already enabled.
meson_clk_pll_set_rate() only updates n, m, and frac, leaving the
bootloader's CTRL4/CTRL6 values in place and risking -EIO on mode switches.

[ ... ]

> @@ -678,8 +686,8 @@ static struct clk_regmap t7_hdmi_pll_od =3D {
>  	.data =3D &(struct clk_regmap_div_data){
>  		.offset =3D HDMIPLL_CTRL0,
>  		.shift =3D 16,
> -		.width =3D 4,
> -		.flags =3D CLK_DIVIDER_POWER_OF_TWO,
> +		.width =3D 2,
> +		.flags =3D CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
>  	},

[ ... ]

> +static struct clk_regmap t7_hdmi_pll_od2 =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HDMIPLL_CTRL0,
> +		.shift =3D 18,
> +		.width =3D 2,
> +		.flags =3D CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
> +	},

[Severity: Medium]
Should t7_hdmi_pll_od and t7_hdmi_pll_od2 be capped at /4 instead of using
CLK_DIVIDER_POWER_OF_TWO?

In Amlogic's G12A/SM1 HDMI PLL layout (g12a_hdmi_pll_od_div_table in
drivers/clk/meson/g12a.c), these 2-bit OD fields cap at /4, with values 2
and 3 both selecting /4.  With CLK_DIVIDER_POWER_OF_TWO,
clk_divider_bestdiv() picks od =3D 8 (val =3D 3) for 720p60 (74.25 MHz).

Programming val =3D 3 then produces twice the expected clock frequency in
hardware (1485 MHz instead of 742.5 MHz for 720p60), breaking HDMI output.
A /4-capped table matching g12a_hdmi_pll_od_div_table avoids selecting /8.

[ ... ]

> +static const struct clk_div_table t7_hdmi_pll_od3_table[] =3D {
> +	{ .val =3D 1, .div =3D 2 },
> +	{ .val =3D 2, .div =3D 4 },
> +	{ }
> +};
> +
>  static struct clk_regmap t7_hdmi_pll =3D {
>  	.data =3D &(struct clk_regmap_div_data){
>  		.offset =3D HDMIPLL_CTRL0,
>  		.shift =3D 20,
>  		.width =3D 2,
> -		.flags =3D CLK_DIVIDER_POWER_OF_TWO,
> +		.table =3D t7_hdmi_pll_od3_table,
> +		.flags =3D CLK_DIVIDER_ROUND_CLOSEST,
>  	},

[Severity: Medium]
Can t7_hdmi_pll_od3_table trigger a WARN() on boot if the bootloader leaves
HDMIPLL_CTRL0[21:20] set to 0 or 3?

Because CLK_MESON_PLL_NOINIT_ENABLED skips t7_hdmi_init_regs[] when the
PLL is already enabled, divider_recalc_rate() reads the bootloader's od3
value.  With 0 and 3 missing from the table and CLK_DIVIDER_ALLOW_ZERO
unset, _get_table_div() returns 0, firing WARN() and returning parent_rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D9
