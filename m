Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584222;
	b=b8LyadD4J0MV/3ClMzCNTKIoEY5nx3JGuQOkksZ5DcAoAPG7/uwxICxK/uvlz74UzlEk
	 uA0qlyI9FFErs7cRTLM3PqyBrqmTMwSSpohGmJVh4AFBmza7o9B+HP2om/I7sim1eZGBQ
	 ekdFtcv0FCTWTrBcU0PndQNICw6f8WscaRWptI40ZWDG4Jr72QoS80aCpREk6ESDsH+S0
	 tl3pgbABK4PzyK/VjHiF+ArNp4XqtveAJH5cVOUylN3ZvR9E3+WVR1EsBrzqocL0gu7DS
	 s8G/oeLGMn65ytWRqj/zflvRL/IEtjsLDF5Y+os4aUZzJZGZdOVPHN07Kw9LtQlZCeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rPtfoFwXO/JTzlJ2MUzqrHkfSrPiHsRsdm79nWCzZh8=;
	b=m+gfifByDYLNTtv6M7XWKhaIgA5PFOrYMswUaFHdwXQynBwL/ImLfkYmM7xEkYlJPl1E
	 LzwDqugEjqme8MYDJ1VfUxRvI3PlNtj+ItiOOgn88BVMfkX7uWR1uLCpTlKSz81ue8h8I
	 knmkZo6c4MF+0d/0UVClut127CWpqdewXXcEJQahjdvIK0iuiHHNcqF9w0+FlgaOhBk6K
	 hMqjs7cSUKYsn4fpHvn99CY23YqvD7HOXl1Zg9KpEjihSN0zhDD2o5glCzULaxV1WiiYf
	 swuKxl6fkd3QiCMjhWERPxwc8TvfdvOg73PrRDEqZrvs04S1bgMW6Fob+Va+tYWnLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1kwAOAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A68E606A6B0;
	Fri, 18 Dec 2026 08:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1kwAOAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960151F000DC;
	Fri, 18 Dec 2026 08:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584221;
	bh=rPtfoFwXO/JTzlJ2MUzqrHkfSrPiHsRsdm79nWCzZh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d1kwAOAm6mthigkF7rssYYa4pUgbrsek52tRhdVX1sM/fvjON97YA+HWiSV+9IzqV
	 qEiTzhk8hRYCFXsFxAkNOOr+2AewGT3vrC0OV1EW09s+RQp4Wa++hERTBe6AMQvUE2
	 MULx+axuWg93ZaIARX4flDYWuqHI2qyrxrQSye/aZ6KZUZyvQjRLsMULz7oSpnmpM6
	 ITQgncnUECEYxUaqdMqJLteYKXnt6P8KozWeppklcZI1t65XbnmEEvpPSxUeMxbOyX
	 VTU5nEmb6Rnld0eRl+pJr3HaUD6vMwdyk1IyEQh1tk4Tw122RkvqyvZ7VPFJDdWQ+V
	 SYDhKC35MehfQ==
Message-ID: <sashiko-outbox-277074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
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
Date: Fri, 18 Dec 2026 08:57:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: qcom: gcc-camano: UFS/USB3 PHY muxes lack
  clk_regmap_phy_mux_ops
- [High] clk: qcom: gcc-camano: missing suppress_bind_attrs crashes on
  rebind
- [Low] clk: qcom: gcc-camano: sentinel in num_post_div causes
  divide-by-zero
--

commit b513134ed4ee2db561b30f4c7c4e336f7a521340
Author: Aditya Choudhury <mail@inferno0230.in>

clk: qcom: Add Global Clock controller (GCC) driver for Camano

This commit adds the Global Clock Controller (GCC) driver for Qualcomm
Camano (SM7550) platforms, along with its Kconfig and Makefile entries.

> diff --git a/drivers/clk/qcom/gcc-camano.c b/drivers/clk/qcom/gcc-camano.c
> new file mode 100644
> index 0000000000000..0cd6723d87914
> --- /dev/null
> +++ b/drivers/clk/qcom/gcc-camano.c

[ ... ]

> +static const struct clk_div_table post_div_table_gcc_gpll0_out_even[] =
=3D {
> +	{ 0x1, 2 },
> +	{ }
> +};
> +
> +static struct clk_alpha_pll_postdiv gcc_gpll0_out_even =3D {
> +	.offset =3D 0x0,
> +	.post_div_shift =3D 10,
> +	.post_div_table =3D post_div_table_gcc_gpll0_out_even,
> +	.num_post_div =3D ARRAY_SIZE(post_div_table_gcc_gpll0_out_even),
> +	.width =3D 4,
> +	.regs =3D clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE],

[Severity: Low]
Can ARRAY_SIZE(post_div_table_gcc_gpll0_out_even) cause a divide-by-zero
in clk_alpha_pll_postdiv_fabia_recalc_rate()?

Because num_post_div includes the trailing { } sentinel, if the 4-bit
post-divider field in PLL_USER_CTL reads 0 (bypass / divide-by-1), the
lookup loop matches the { 0, 0 } sentinel and divides parent_rate by 0,
propagating a 0 Hz rate to downstream clocks.

Using ARRAY_SIZE(post_div_table_gcc_gpll0_out_even) - 1 avoids matching
the terminator.

[ ... ]

> +static struct clk_regmap_mux gcc_ufs_phy_rx_symbol_0_clk_src =3D {
> +	.reg =3D 0x77064,
> +	.shift =3D 0,
> +	.width =3D 2,
> +	.parent_map =3D gcc_parent_map_11,
> +	.clkr =3D {
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "gcc_ufs_phy_rx_symbol_0_clk_src",
> +			.parent_data =3D gcc_parent_data_11,
> +			.num_parents =3D ARRAY_SIZE(gcc_parent_data_11),
> +			.ops =3D &clk_regmap_mux_closest_ops,
> +		},
> +	},
> +};

[ ... ]

> +static struct clk_regmap_mux gcc_usb3_prim_phy_pipe_clk_src =3D {
> +	.reg =3D 0x3906c,
> +	.shift =3D 0,
> +	.width =3D 2,
> +	.parent_map =3D gcc_parent_map_14,
> +	.clkr =3D {
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "gcc_usb3_prim_phy_pipe_clk_src",
> +			.parent_data =3D gcc_parent_data_14,
> +			.num_parents =3D ARRAY_SIZE(gcc_parent_data_14),
> +			.ops =3D &clk_regmap_mux_closest_ops,
> +		},
> +	},
> +};

[Severity: High]
Should gcc_ufs_phy_rx_symbol_0_clk_src, gcc_ufs_phy_rx_symbol_1_clk_src,
gcc_ufs_phy_tx_symbol_0_clk_src, and gcc_usb3_prim_phy_pipe_clk_src use
struct clk_regmap_phy_mux with clk_regmap_phy_mux_ops instead of
clk_regmap_mux_closest_ops?

All four map the PHY clock to cfg 0 and BI_TCXO to cfg 2, just like the
PCIe pipe muxes above.  clk_regmap_mux_closest_ops has no enable or
disable callbacks, and the Qualcomm UFS and USB3 drivers only enable and
disable the downstream branch clocks without calling clk_set_parent().

Without clk_regmap_phy_mux_ops, these muxes are never switched to the PHY
clock source on enable or parked on BI_TCXO on disable, which can break
UFS and USB3 PHY bring-up, GDSC transitions, or suspend/resume.

[ ... ]

> +static struct platform_driver gcc_camano_driver =3D {
> +	.probe =3D gcc_camano_probe,
> +	.driver =3D {
> +		.name =3D "gcc-camano",
> +		.of_match_table =3D gcc_camano_match_table,
> +	},
> +};

[Severity: High]
Does omitting .suppress_bind_attrs =3D true in gcc_camano_driver cause a
NULL pointer dereference on sysfs unbind and rebind?

gcc_camano_clocks[] holds file-scope static struct clk_regmap objects
passed directly to devm_clk_register_regmap() -> __clk_register().
__clk_register() clears hw->init to NULL on first registration and
dereferences init->name unconditionally on the next probe.

Setting .suppress_bind_attrs =3D true prevents unbind/rebind via sysfs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-camano-clk=
-v2-0-7c392a88448d@inferno0230.in?part=3D2
