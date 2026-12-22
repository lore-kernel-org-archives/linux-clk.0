Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973516;
	b=0b5m9urShLkYu67hBUhFW95NR6SEz2hCcJQcPd2vP/RRXQcxwHXLeIFflivaccMY76Q+
	 ogO166eogCsQYXUzbc0vYCk5eUEbX6RULv3faI7MCCWjpe+GI+l/LeFSFKKAkM1JV4G0S
	 Iui167c9e7fbahasFMjGCIFY0nX0Vydmy2JExjkxn8lX9rpxnu5ACzkr4bFVllTHYBEeP
	 fUQZ3E+Hy6BlOG3lyqKjVut6PTHOrBCDjN0OsQTNtTxmcgw2lXSTuKfiCFwkOHWejFK3S
	 KPtJ8SJzgS+WFCeweIP6hNrdLR6nn1xoQnkKDPYAf0N54b+OCf+98zZa3GJaZHqA4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=04aM1+S92aiwE8aDu+ltPFZYEXafPECed+Lyj2BY6Ws=;
	b=RAL8PXY8q+wA/J2TZEjau38KCtD/H5TvShMMGNnX17d+7GNPJACTsDeJ60i3dlCBYIB6
	 XiBWeumQRyOGdlQlvSaA6RQPe40RUk8jDztXY2Yt+eh9MsDRiQlox28qDXY0wtCeqvWfw
	 HK6qgLbgmsE37JIGlnegDj1k+GbQeNZAAE+C7s6KtrFnzIhB8vcCjm26F0ljA2JvqLvWb
	 Y5j40iPYAglIEfRYFzsQhTtI/cnoNNPXiuvdVI/k8b0WKbn2Zoe3Wu1RD8ra8Ja2NfPnZ
	 BoIDFKBhXmQolNjLC9feW3qt40N0hgnI/XX402kJL0R+TocrQAIub7DF4/3h6DXgzkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnO8fPkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9D1606A333
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnO8fPkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866031F000D9;
	Tue, 22 Dec 2026 21:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973516;
	bh=04aM1+S92aiwE8aDu+ltPFZYEXafPECed+Lyj2BY6Ws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WnO8fPkQHGzescaK2Lq8BXrMf4i3qK3rJSh6daXu9d+b1j/h5LOFeYOhR0mRVmgn0
	 omQj8HdVWhRxpUtcUYENP3/ckuTSXMv4CE3Nd6qOb/QjXeMkp0XU5Uk8GHFBwsaxyM
	 /qrL8eaYCsA+mQfHTDO01fT92ulvT6A6z9WVtftZm0vsRGuso6ClUa0bWmlgjUsvwr
	 vQHu+ovyI0Ns0nHXBnvXwsO6UscdU36JHOX+emZJ0oWdcplXmAtrwOVIiYg/qRlLj6
	 pB6KeT5s5lVyB5cpCZPDPGaRn6+0yMx+B0INtUdzeinJ5pGvjzR74KD1JTUTbUSHDF
	 dj286aGEqFxuw==
Message-ID: <sashiko-outbox-284998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 05/13] clk: meson: gxbb: enable rate setting for
 GXL HDMI PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-5-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-5-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:05:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: meson: gxl_hdmi_prediv stays read-only preventing N=3D1
  setup
- [High] clk: meson: gxbb_hdmi_prediv stays read-only and misses CNTL
  bit 27
- [Medium] clk: meson: NOINIT_ENABLED permanently skips GXL HDMI PLL
  init_regs
--

commit 2e6d2b6f89f658b5089ed67903bdc8d947808908
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for GXL HDMI PLL

This commit configures the multiplier range and initialization register
sequence for gxl_hdmi_pll_dco, switches the GXL HDMI PLL and its output
dividers to read-write ops, drops CLK_SET_RATE_PARENT from the output
dividers, and sets CLK_MESON_PLL_NOINIT_ENABLED on the DCO.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 9ed33ca9e96f1..4d692c28f452c 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -325,6 +325,19 @@ static struct clk_regmap gxl_hdmi_prediv =3D {
>  	},
>  };
> =20
> +static const struct pll_mult_range gxl_hdmi_pll_mult_range =3D {
> +	.min =3D 106,
> +	.max =3D 247,
> +};
> +
> +static const struct reg_sequence gxl_hdmi_pll_init_regs[] =3D {
> +	{ .reg =3D HHI_HDMI_PLL_CNTL2, .def =3D 0x800cb000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x860f30c4 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x0c8e0000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x001fa729 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x01a31500 },
> +};
> +
>  static struct clk_regmap gxl_hdmi_pll_dco =3D {
>  	.data =3D &(struct meson_clk_pll_data){
>  		.en =3D {
> @@ -358,10 +371,15 @@ static struct clk_regmap gxl_hdmi_pll_dco =3D {
>  			.shift   =3D 28,
>  			.width   =3D 1,
>  		},
> +		.range =3D &gxl_hdmi_pll_mult_range,
> +		.init_regs =3D gxl_hdmi_pll_init_regs,
> +		.init_count =3D ARRAY_SIZE(gxl_hdmi_pll_init_regs),
> +		.flags =3D CLK_MESON_PLL_ROUND_CLOSEST |
> +			 CLK_MESON_PLL_NOINIT_ENABLED,

[Severity: Medium]
Can CLK_MESON_PLL_NOINIT_ENABLED permanently skip gxl_hdmi_pll_init_regs
when the bootloader leaves the HDMI PLL enabled in a different mode?

meson_clk_pll_init() only runs once at clock registration, and neither
meson_clk_pll_set_rate() nor meson_clk_pll_enable() applies init_regs.

If firmware leaves the PLL enabled for CVBS, where
meson_venci_cvbs_clock_config() sets different HHI_HDMI_PLL_CNTL3 and
HHI_HDMI_PLL_CNTL4 analog values, later HDMI clk_set_rate() calls program
m and frac against stale registers, risking lock failure (-EIO).

>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_dco",
> -		.ops =3D &meson_clk_pll_ro_ops,
> +		.ops =3D &meson_clk_pll_ops,
>  		.parent_hws =3D (const struct clk_hw *[]) {
>  			&gxl_hdmi_prediv.hw
>  		},
> @@ -370,7 +388,7 @@ static struct clk_regmap gxl_hdmi_pll_dco =3D {
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: High]
Will gxl_hdmi_pll_dco fail to lock on cold boot because gxl_hdmi_prediv
remains read-only and nothing programs pre-divider N=3D1?

gxl_hdmi_pll_init_regs only writes HHI_HDMI_PLL_CNTL2..6, leaving
HHI_HDMI_PLL_CNTL[13:9] at 0 on cold boot, while CLK_DIVIDER_ALLOW_ZERO
on gxl_hdmi_prediv masks N=3D0 as divisor 1 in _get_div().  CCF then tries
to lock with N=3D0 and fails with -EIO (and cannot restore N=3D1 if N > 1).

Switching gxl_hdmi_prediv to clk_regmap_divider_ops with a { .val =3D 1,
.div =3D 1 } table and CLK_DIVIDER_INVALID_ZERO, plus CLK_SET_RATE_PARENT
on gxl_hdmi_pll_dco (matching gxl_gp0_prediv and gxl_gp0_pll_dco), would
ensure clk_set_rate() always programs N=3D1.

[Severity: High]
Does gxbb_hdmi_pll_dco from commit "clk: meson: gxbb: enable rate setting
for HDMI PLL" have the same pre-divider bug, and also leave
HHI_HDMI_PLL_CNTL bit 27 cleared?

gxbb_hdmi_prediv stays read-only with CLK_DIVIDER_ALLOW_ZERO while
gxbb_hdmi_pll_dco omits CLK_SET_RATE_PARENT, and nothing sets bit 27
(0x08000000) in HHI_HDMI_PLL_CNTL as meson_hdmi_pll_set_params() does on
GXBB.  On cold boot, CCF tries to lock with both cleared and gets -EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D5
