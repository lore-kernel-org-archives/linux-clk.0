Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109142;
	b=OONVDij234DRZ5a7WC0Y4jy+zHBn6gU/8Ggb2Jf8QtXvtRGw+ob5EwTnUt9w/D6zPDJ7
	 E4Q5iCfaE4igCxGtDpkMsCYNHz5jr0a812nWMoHYHeW2k61ocm249vLw4g2O4Ixpk8fHG
	 f7WGOS7+bbca50n9Xxoc03xsKRTuBIuE0yiVfMoYxmBelIA8shSx9zN/EfJIe8K4Gy5WO
	 FS1VLxGO1wk0QVKVUd54MTFc9R/VIXHxWnZ/J3AfjXXatHpVxxjtT9/XPNOQlVi1xyb0G
	 omVnGLh7E6ffzUKqGWg17Fv2v8LiP0B8Nk2kBJWjRWqp2IabxWMxEq+hwaJwKki6xMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109142;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5tlscQNglG91lUPAjvSGtnOScaJ0uaH1HEy0b8nGxdI=;
	b=KBm9m0x1KDWxenek76YsPgLYVtInvsIfccsaoquhJKf8Sf+JVde/OuLUCXMg9lgxtRHE
	 928DjhS+61nc2dfVbWsRMfd1YhjXsv30KXw/M/KmTmMI82Hm7pjr+DydxC/o+1lcxJBlM
	 wDJo0ajPfnQJzAxjeNz40DrwYu0F0cxxNcKa3/MGHaGgB2N72DQ943zP/Sdmqwzcf3weo
	 cKwLaSM3OxAVaMiU3vZqSuDFOkKGFeFCyozV6vmQbkTrYzHFQJkUudRGa1I3YrtLU6D22
	 dbnsVs/clNPx64VB7Rro3uD+fkddpecRrBn3alATsfzHsKmKiQhU6Iygsd0U7CVawmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaaK5Fl6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA78606A31A;
	Sat, 12 Dec 2026 20:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaaK5Fl6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8C61F01565;
	Sat, 12 Dec 2026 20:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109141;
	bh=5tlscQNglG91lUPAjvSGtnOScaJ0uaH1HEy0b8nGxdI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PaaK5Fl6arI5sWqEZbSjvq7S4LKTdApvpv0w4hn1fmX2+z991p6xmTudCx8dgwYlb
	 kYlO6/bFShGVjacTQuHxYJYOS5UEO6QQVSvRvU8RIYvTwWVs3tkjU4W6+L3LOKB6t5
	 FXsTgKftUuEknv0apeJqWsRE5rEKZPp7TVpvSmGRbStuQRPHRw3V2mK2J/1+0rRoB4
	 rCon5gFPsRljDicCVHI3jM9Imq9ju/X7PG3K9ZOEcZF7HTbNdf4ghzHTU37asuCg9n
	 VbXxuwD1Y+08c06BXnhLHQERo0Pxc2qvX3+H1BWNIIkV5Kd8jzFWocdWbrwQwOKf+A
	 +TYEmfwK+UyFw==
Message-ID: <sashiko-outbox-266008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 05/18] clk: meson: gxbb: enable rate setting
 for GXL HDMI PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-5-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-5-e23b60e8a3d8@aliel.fr>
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
Date: Sat, 12 Dec 2026 20:59:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: meson: gxl_hdmi_pll_init_regs omits HHI_HDMI_PLL_CNTL2
  control bits
- [High] clk: meson: gxl_hdmi_prediv stays read-only preventing N=3D1
  setup
- [Medium] clk: meson: gxl_hdmi_pll_dco lacks
  CLK_MESON_PLL_NOINIT_ENABLED
--

commit 88323bbec69cd2eaac59ae7f9a53504bd6bdee5a
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for GXL HDMI PLL

This commit adds the multiplier range and initialization register sequence
for the GXL HDMI PLL, switches gxl_hdmi_pll_dco and its three output
dividers from read-only to read-write clock ops, and drops
CLK_SET_RATE_PARENT from the output dividers.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index e33d355056920..c2175da6c8d82 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -323,6 +323,18 @@ static struct clk_regmap gxl_hdmi_prediv =3D {
>  	},
>  };
> =20
> +static const struct pll_mult_range gxl_hdmi_pll_mult_range =3D {
> +	.min =3D 106,
> +	.max =3D 247,
> +};
> +
> +static const struct reg_sequence gxl_hdmi_pll_init_regs[] =3D {
> +	{ .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x860f30c4 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x0c8e0000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x001fa729 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x01a31500 },
> +};

[Severity: High]
Should gxl_hdmi_pll_init_regs also initialize HHI_HDMI_PLL_CNTL2 to
0x800cb000?

On GXL and GXM, HHI_HDMI_PLL_CNTL2 holds both the 10-bit frac field in
bits [9:0] and the upper PLL control bits 0x800cb000, which
meson_hdmi_pll_set_params() currently writes.  meson_clk_pll_set_rate()
only updates pll->frac, so bits [31:10] are never set by CCF.

On a cold boot without bootloader display initialization, leaving those
upper bits uninitialized breaks fractional synthesis or causes PLL lock
to fail (-EIO).  gxl_gp0_pll_init_regs avoids this by initializing
HHI_GP0_PLL_CNTL1 in its init sequence.

[ ... ]

> @@ -356,10 +368,14 @@ static struct clk_regmap gxl_hdmi_pll_dco =3D {
>  			.shift   =3D 28,
>  			.width   =3D 1,
>  		},
> +		.range =3D &gxl_hdmi_pll_mult_range,
> +		.init_regs =3D gxl_hdmi_pll_init_regs,
> +		.init_count =3D ARRAY_SIZE(gxl_hdmi_pll_init_regs),
> +		.flags =3D CLK_MESON_PLL_ROUND_CLOSEST,
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_dco",
> -		.ops =3D &meson_clk_pll_ro_ops,
> +		.ops =3D &meson_clk_pll_ops,

[Severity: Medium]
Can switching gxl_hdmi_pll_dco to meson_clk_pll_ops without
CLK_MESON_PLL_NOINIT_ENABLED disrupt an active bootloader display during
probe?

With meson_clk_pll_ops, clock registration runs meson_clk_pll_init(),
which unconditionally resets the PLL without waiting for lock and writes
gxl_hdmi_pll_init_regs unless CLK_MESON_PLL_NOINIT_ENABLED is set.

Because HHI_HDMI_PLL_CNTL3 also holds all three GXL output dividers,
writing 0x860f30c4 clobbers the active display dividers and undermines
CLK_IGNORE_UNUSED.  Setting CLK_MESON_PLL_NOINIT_ENABLED (as in
s7_hdmi_pll_vco) avoids resetting an already-enabled PLL.

>  		.parent_hws =3D (const struct clk_hw *[]) {
>  			&gxl_hdmi_prediv.hw
>  		},
> @@ -368,7 +384,7 @@ static struct clk_regmap gxl_hdmi_pll_dco =3D {
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: High]
Does leaving gxl_hdmi_prediv read-only and omitting CLK_SET_RATE_PARENT
on gxl_hdmi_pll_dco prevent CCF from programming the pre-divider N to 1?

Nothing in meson_clk_pll_init(), meson_clk_pll_set_rate(), or
meson_clk_pll_enable() writes HHI_HDMI_PLL_CNTL[13:9].  At power-on
reset those bits are 0, and gxl_hdmi_prediv's CLK_DIVIDER_ALLOW_ZERO
flag reports that as a divisor of 1 (24 MHz).

As a result, CCF computes M and frac for a 24 MHz input while hardware
N stays 0, causing meson_clk_pll_enable() to fail to lock (-EIO) on cold
boot.  If firmware left N > 1, CCF cannot reprogram it to 1 either.

Making gxl_hdmi_prediv writable with a { .val =3D 1, .div =3D 1 } table and
CLK_DIVIDER_INVALID_ZERO, and adding CLK_SET_RATE_PARENT to
gxl_hdmi_pll_dco (matching gxl_gp0_prediv / gxl_gp0_pll_dco), ensures
N=3D1 is programmed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D5
