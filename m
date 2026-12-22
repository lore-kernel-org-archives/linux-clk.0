Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973715;
	b=tXBSk9X1SFTL8jo+mJjuUuIHHi05tfqPunfU6Kem1s1zEXjeKzKQ9remyDZarImf6/Sy
	 a34QC/RsiSlUZc8KUAjX9HIziAdUuliWOBuWykrpPPPZjJT72jDIpNa1FXvonpWuobVY0
	 Wz5kXg85NTfj2Rm/ivyq56jIwgXO8ARfY8ElSmLdtglYXT4v+GRJk8rl+A6x7lPSrwcIf
	 kihMOKx54fsz+2rhI3AXqwZSUNnUXyW7YXe0URxd+U0lhCrqrACtCP0/K6gO8CdkF7KvH
	 qVcqgv6z8oAAzJEwrMuGIKkgAoadGniYJGp5aOnVVA5DwmJpKfRuN/Uq+GVI5EqIOEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+FjNhpyQEl4LK8iW7sdyeSr6jW1j7yOGe8VQUib0djI=;
	b=b/gzSpnbISjx3vRufuv92MDtzU87GA52+NBALt9W2bn3GIEX5hRXQvETEupJ3/y+Oskh
	 gyqe1Y1CPWPWG6HQ+/2HTF2AjlOHZFrDqFoJ5K/vjhzILlD82pglfjyKialVKZZ67zC0M
	 /tM/ab0qRSb444m5qG0A55yrhzIxX6NkMogmjHxR/EwKbfJJwvJvVRNerqsNGwzIxAQ42
	 3rxaO82YAAisRgYdvh4vo/vthKjmfz4hf0glPHPiM050MzLvZQdWXaF6oAI0jRH+968+P
	 /SsOt4ARY9GU2iDr6MVdLEYONbFQ0nchOM/TSYdxMikKkOks73e6eSve3uzlR3g3cow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df5f0FLT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF6E606A31A
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df5f0FLT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311D71F000D9;
	Tue, 22 Dec 2026 21:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973715;
	bh=+FjNhpyQEl4LK8iW7sdyeSr6jW1j7yOGe8VQUib0djI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=df5f0FLT4sQ9BzbzllCOLGIY7pIivFe0NTbyxS5XWdUXZnBVdnX6SB3NniwBwfHHt
	 uHdlQyJOAlUfRRSTZrSf9KAH4by3OxbX+yKPQe9EQKCUtRsNMNN40O9djsf5uoRGnx
	 i71MJUjl6yqnSOK0IigMS5WNT96f4smByW/j+Cbm+bYz60Qpw25iNmqHNPcNm2AVT7
	 o8pLX8mIyJ0TCTezctDLrFx7U5U+F4mb0DuVAT8YTXOuSanoUxGnucu3ikhgsjitHR
	 m+c5ARy4k8l9tse4tRks1dnqoWV7pwmfmdcKViOyLI+vNs2CrP/+nr0mDSl4x31B3W
	 oHmSNc63FQG0Q==
Message-ID: <sashiko-outbox-285008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 04/13] clk: meson: gxbb: enable rate setting for
 HDMI PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-4-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-4-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:08:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: meson: gxbb: read-only hdmi_prediv leaves PLL pre-divider
  N unprogrammed
- [High] clk: meson: gxbb: hdmi_pll init_regs omits HHI_HDMI_PLL_CNTL
  control bits
--

commit 1082e13588144d114cd6cabe3cb22753a71fdbba
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for HDMI PLL

This commit switches the GXBB HDMI PLL DCO and its output dividers from
read-only to writable clock ops, adds the multiplier range, frac_mode,
and initialization register sequence, and drops CLK_SET_RATE_PARENT from
the output dividers.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 69ba06c367f24..9ed33ca9e96f1 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -233,6 +233,19 @@ static struct clk_regmap gxbb_hdmi_prediv =3D {
>  	},
>  };
> =20
> +static const struct pll_mult_range gxbb_hdmi_pll_mult_range =3D {
> +	.min =3D 53,
> +	.max =3D 123,
> +};
> +
> +static const struct reg_sequence gxbb_hdmi_pll_init_regs[] =3D {
> +	{ .reg =3D HHI_HDMI_PLL_CNTL2, .def =3D 0x00000000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x0d5c5091 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x801da72c },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x71486980 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x00000e55 },
> +};

[Severity: High]
Does gxbb_hdmi_pll_init_regs need to initialize HHI_HDMI_PLL_CNTL as well?

Both GXBB sequences in drivers/gpu/drm/meson/meson_vclk.c
(meson_hdmi_pll_set_params() and meson_venci_cvbs_clock_config()) set
bit 27 (0x08000000) and clear bit 29 and bits 26:14 in HHI_HDMI_PLL_CNTL.
meson_clk_pll_{init,set_rate,enable}() only touch rst, en, and m there.

On a cold boot where the bootloader left the HDMI PLL disabled, bit 27
stays unset and stale bits in bit 29 or bits 26:14 are never cleared,
causing meson_clk_pll_enable() to fail to lock with -EIO.

[ ... ]

> @@ -260,10 +278,15 @@ static struct clk_regmap gxbb_hdmi_pll_dco =3D {
>  			.shift   =3D 28,
>  			.width   =3D 1,
>  		},
> +		.range =3D &gxbb_hdmi_pll_mult_range,
> +		.init_regs =3D gxbb_hdmi_pll_init_regs,
> +		.init_count =3D ARRAY_SIZE(gxbb_hdmi_pll_init_regs),
> +		.flags =3D CLK_MESON_PLL_ROUND_CLOSEST |
> +			 CLK_MESON_PLL_NOINIT_ENABLED,
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_dco",
> -		.ops =3D &meson_clk_pll_ro_ops,
> +		.ops =3D &meson_clk_pll_ops,
>  		.parent_hws =3D (const struct clk_hw *[]) {
>  			&gxbb_hdmi_prediv.hw
>  		},
> @@ -272,7 +295,7 @@ static struct clk_regmap gxbb_hdmi_pll_dco =3D {
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: High]
Can gxbb_hdmi_pll_dco program the pre-divider N in HHI_HDMI_PLL_CNTL[13:9]
while gxbb_hdmi_prediv remains read-only?

gxbb_hdmi_prediv still uses clk_regmap_divider_ro_ops with
CLK_DIVIDER_ALLOW_ZERO, and gxbb_hdmi_pll_dco omits CLK_SET_RATE_PARENT.
When HHI_HDMI_PLL_CNTL[13:9] is 0 on cold boot, _get_div() reports 48 MHz
without writing N =3D 1, causing meson_clk_pll_enable() to fail with -EIO.

Making gxbb_hdmi_prediv writable with a { .val =3D 1, .div =3D 1 } table and
CLK_DIVIDER_INVALID_ZERO, and adding CLK_SET_RATE_PARENT to
gxbb_hdmi_pll_dco (as gxbb_gp0_prediv and gxbb_gp0_pll_dco do), would let
CCF program N =3D 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D4
