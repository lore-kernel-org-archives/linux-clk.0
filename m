Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532778;
	b=od73pBy+Ebt3THALfuO51KKg0yGTd7MC7HfacTJOIJMBFA6vfbjcDAXmJ+WlKK1Rorrc
	 xOFN9TI+m/gTCuONQV2BVnC/fKMupX55Gh0KLz55lSikdwYdcGvIOFBb1+zvosHFdCV+B
	 IAj0BaDs9s3ANhbt6MstTrB/2gJpBvnCdDocFEnfk0FTusvBZK3v/G4HiQeZvju7j/LA3
	 nvjz/kwk0vwseWa6nw1NfxHW+wlFcliwJIiwQu5JzkF0+TM4brpfSlSxE09HsW33GA+w6
	 iZp3TF9ssNoXYIH9iyIOkzhDS7EBmsFj/2ne+uGU+081GXhPHov+2Mf2/6E6jzlvpKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yaMiKhmz1HaEgocy/udyw54pzjlq3XPp7auM5KeASj0=;
	b=5POrWWqtXBm0e3dVRke5lRBH+WFPNBjSqxynIVWGi1MmsBNP4jkZUcyEId9uBZ3pZL7k
	 ie2qMga1HK1gvOUp8nJ/OhYKZ5N/Q83hj2JBaypghtbC+VTkqPDjodlUnpC2J48VuooTp
	 HO22cAR96VoYvEGUutAVvtTMcemEwP5NgZRbSFKlXv7E4FwNRGH9LsPso8JAixakMIv7P
	 E2C278Yp4hfPUUUphkQ3RURkf7PkAbvTTBL93q+vEXmp2q3Xcl/sRb6fQiLU8NYp8UWKk
	 J4GSqu6OL7sengvXdIyjGG48KVzm10jHbogK0Gvv2NVUK0wDXH92237sJvpszzkT7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyLdzT8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD56606A323
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyLdzT8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150B11F000DA;
	Thu, 17 Dec 2026 18:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532778;
	bh=yaMiKhmz1HaEgocy/udyw54pzjlq3XPp7auM5KeASj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gyLdzT8bqzFkgSNXW/arN7vSNAmSwgOyORwSDIw+wAi3kA3laYIPyGxEjqwI0Skjs
	 yQFCXnWnMBxCOSTY8tnvSaoohfE/gQk0ZjutySgXPEPZaxsT2cXnkr6C24hcM5dI7a
	 LN2JBosQguJPXSTw9BIX08jIVEYu+peZiuLHFTXOPzbFOOu70jWM9bSig75YmJRDnP
	 ExwQAT/JbIS4S+QRcPYpy2yMELV1mGjEoU3Q01kAYdP0wxv0hbA11XMJPSuQqBqAyh
	 qKrkenJeeYEIV1ze6nlE3mkZgJHMkl9fkpjvyPJbojIvuvT4ArMkre7ZusUggAZZG6
	 QEqnQ6o30dkhA==
Message-ID: <sashiko-outbox-275935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 04/11] clk: meson: gxbb: enable rate setting for
 HDMI PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-4-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-4-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:39:37 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clk: meson: gxbb: HDMI PLL output dividers lack
  CLK_DIVIDER_ROUND_CLOSEST
- [High] clk: meson: gxbb: read-only hdmi_prediv leaves PLL pre-divider
  N unprogrammed
- [High] clk: meson: gxbb: hdmi_pll init_regs omits CNTL and CNTL2
  initialization
- [Low] clk: meson: gxbb: commit message omits addition of
  CLK_IGNORE_UNUSED
--

commit 818bdb21494f556c1a63c87c525da29b970e7515
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for HDMI PLL

This commit configures the multiplier range, init register sequence, and
frac_mode for gxbb_hdmi_pll_dco, and switches the GXBB HDMI PLL DCO and its
output dividers from read-only to read-write clock ops while dropping
CLK_SET_RATE_PARENT from the dividers.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 69ba06c367f24..243505f9900b0 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -233,6 +233,18 @@ static struct clk_regmap gxbb_hdmi_prediv =3D {
>  	},
>  };
> =20
> +static const struct pll_mult_range gxbb_hdmi_pll_mult_range =3D {
> +	.min =3D 53,
> +	.max =3D 123,
> +};
> +
> +static const struct reg_sequence gxbb_hdmi_pll_init_regs[] =3D {
> +	{ .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x0d5c5091 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x801da72c },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x71486980 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x00000e55 },
> +};

[Severity: High]
Does gxbb_hdmi_pll_init_regs[] also need to initialize HHI_HDMI_PLL_CNTL
and HHI_HDMI_PLL_CNTL2?

In drivers/gpu/drm/meson/meson_vclk.c, both meson_hdmi_pll_set_params() and
meson_venci_cvbs_clock_config() set bit 27 (0x08000000) and clear bit 29
and bits 26:14 in HHI_HDMI_PLL_CNTL, and write HHI_HDMI_PLL_CNTL2 as a full
word so its unmodeled bits are cleared.

Neither meson_clk_pll_init(), meson_clk_pll_set_rate(), nor
meson_clk_pll_enable() touches those bits.  On a cold boot where firmware
did not already configure the HDMI PLL, leaving bit 27 cleared or stale
bits set in HHI_HDMI_PLL_CNTL and HHI_HDMI_PLL_CNTL2 can prevent
meson_clk_pll_enable() from locking (-EIO) or lock at the wrong frequency.

[ ... ]

> @@ -260,10 +277,15 @@ static struct clk_regmap gxbb_hdmi_pll_dco =3D {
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

[Severity: High]
Can gxbb_hdmi_pll_dco lock on cold boot while gxbb_hdmi_prediv remains
read-only?

meson_clk_pll_set_rate() only writes m, frac, and frac_mode, so programming
the pre-divider N in HHI_HDMI_PLL_CNTL[13:9] depends on gxbb_hdmi_prediv
being writable with CLK_SET_RATE_PARENT set on gxbb_hdmi_pll_dco.

Because gxbb_hdmi_prediv still uses clk_regmap_divider_ro_ops with
CLK_DIVIDER_ALLOW_ZERO, a reset value of 0 is reported to CCF as
divide-by-1 (48 MHz) without ever writing N =3D 1 (bit 9) to hardware,
causing meson_clk_pll_wait_lock() to time out with -EIO.  Switching
gxbb_hdmi_prediv to clk_regmap_divider_ops with a { .val =3D 1, .div =3D 1 }
table and CLK_DIVIDER_INVALID_ZERO, and adding CLK_SET_RATE_PARENT to
gxbb_hdmi_pll_dco (as done for gxbb_gp0_prediv), would ensure N =3D 1 is
programmed.

>  		.num_parents =3D 1,
>  		/*
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: Low]
Should the commit message and the comment above this line also mention
adding CLK_IGNORE_UNUSED?

Switching gxbb_hdmi_pll_dco to meson_clk_pll_ops adds a .disable callback,
so CLK_IGNORE_UNUSED changes late-boot clk_disable_unused() behavior by
keeping a bootloader- or DRM-enabled HDMI PLL from being gated while its
CCF enable count is 0.

[ ... ]

> @@ -360,12 +382,12 @@ static struct clk_regmap gxbb_hdmi_pll_od =3D {
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_od",
> -		.ops =3D &clk_regmap_divider_ro_ops,
> +		.ops =3D &clk_regmap_divider_ops,
>  		.parent_hws =3D (const struct clk_hw *[]) {
>  			&gxbb_hdmi_pll_dco.hw
>  		},
>  		.num_parents =3D 1,
> -		.flags =3D CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
> +		.flags =3D CLK_GET_RATE_NOCACHE,
>  	},
>  };

[Severity: High]
Should gxbb_hdmi_pll_od, gxbb_hdmi_pll_od2, and gxbb_hdmi_pll also set
CLK_DIVIDER_ROUND_CLOSEST?

With CLK_MESON_PLL_ROUND_CLOSEST set on gxbb_hdmi_pll_dco, fractional HDMI
modes routinely produce a DCO rate slightly above the target and odd in Hz
(for example, 1080p59.94 targeting 2967032967 Hz produces 2967035157 Hz).

Because the three output dividers now drop CLK_SET_RATE_PARENT and only set
CLK_DIVIDER_POWER_OF_TWO, clk_divider_bestdiv() calls _div_round_up(),
where DIV_ROUND_UP_ULL(parent_rate, rate) followed by
__roundup_pow_of_two() doubles the divisor whenever parent_rate exceeds
rate * desired_div by even 1 Hz.  That selects /2 instead of /1 (or /4
instead of /2 for an odd DCO rate divided by 2), halving the requested HDMI
clock frequency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D4
