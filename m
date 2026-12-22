Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973879;
	b=stkYpib5qRupp8gIJrugFtY6rHcFtxNxMxusee7fup4uFkCno6SkBRcSSg7ZubdiPZmb
	 PGEXhl9JoiryuycgD3HeGQrzUrUMlACmlNYncZ3+3YXYNcSoyb/VBnFFJHfXvwZeIXN3S
	 U1QVD9LplMna+XTpmAB0NJb7pCwPIBZ+TodRGJBKBU+JYxtHqyJrT9Ws38HHEmDHmE+kb
	 EWAFzLsXdTOM/prwAr2Jz+I/NlvgzEwzW86Zh+PJcT2cAwHsExjubJLSTLc10vfVl8rqM
	 N7ZSIaUuccG7mE0UDbgJX1BsLPeFPxxnMQgrRvm5whrEAPap3yzAtFPpudq8rqhZ2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Ilseg8lfIYLmaEtLgT1Mh/SMJBrZPAdArDB2vvGmO8=;
	b=BU1VxAk7LZKl1LYznFPihJx6k64+YZ1duXNJLt/AHEmKivwUQH7BsGjTL3uqaxSbaIOK
	 l4vjGaslWaom19rAZPCSU43v4LP2qSd7t9aVFrG4/m1wtRd/TJwz2E2zkeFWPl+anmAS1
	 rihCKBy43b8Pe/CPBI8g7b+0HWr/iksiZgBTVWV8fBs/Zj6l5yM/9plGHYDMM7GuLfHEg
	 r5mb7qk7y/5Th9B3R+KUYNPU8QElsQ/DanQkoTUcqmRl0ArkbKPM9OM5Axk7g8kFjvPAT
	 im7ofx/poyXMh/JnRQNVzxeJrv50UJb9uhWx+cVw8ExzpxBtO650Cb3Dfb2y3vKdhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrOIl07t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6C5606A31A
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrOIl07t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3624B1F000D9;
	Tue, 22 Dec 2026 21:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973879;
	bh=4Ilseg8lfIYLmaEtLgT1Mh/SMJBrZPAdArDB2vvGmO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HrOIl07tGcdpRCkaZ2a6iVezQAzYq0N+/zfbjiwUb6XRynEb6Il6Hios0dhW4Yh2D
	 nAyeCwu212pLE5F1ZHY5m86qq1nDJUmDHPatMZCUbf256Ft1b3LGnDB+9IyjUEafYl
	 vgy4MTCN0Tq0O9feYfDuZ1UEhELZaHFRl9dh+nJ+TNJhkoAUgEsHwPOfqStM08Ydc+
	 3OcQ459ftxegKtrh0U7CbPcqib7k4XaUaPYi5JskLAFSb1Wcw/cxFmypFFz4tH+0v+
	 5ihlVkXQjW8rAa343tLACwyfmFoocnD420RFt3OeukHW7vn5Vp0P/lGRCsLMwLq12t
	 PGY067RU1qDoA==
Message-ID: <sashiko-outbox-285015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 10/13] clk: meson: g12a: enable rate setting for
 HDMI PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-10-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-10-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:11:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clk: meson: g12a: HHI_HDMI_PLL_CNTL0 prediv and control bits
  uninitialized
- [High] clk: meson: g12a: missing CLK_DIVIDER_ROUND_CLOSEST on HDMI PLL
  dividers
- [Medium] clk: meson: g12a: single-bit lock check and missing reset
  retry on HDMI PLL
- [Medium] clk: meson: g12a: g12a_hdmi_pll_prepare_lock() bypassed on
  enable at m >=3D 0xf7
--

commit 65fbbef5b7a600f27a95f7a99b5997b9738a7d46
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: g12a: enable rate setting for HDMI PLL

This commit configures the G12A HDMI PLL multiplier range, init registers,
and prepare_lock() callback, and switches the DCO and output dividers from
read-only to writable clock ops.

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index 667ae27dcadc6..b403fb3aeb73e 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c
> @@ -851,6 +851,41 @@ static struct clk_regmap g12a_hdmi_prediv =3D {
>  	},
>  };
> =20
> +static void g12a_hdmi_pll_prepare_lock(struct clk_regmap *clk, unsigned =
int m,
> +				       unsigned int frac)
> +{
> +	if (m >=3D 0xf7) {
> +		if (frac < 0x10000) {
> +			regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0x6a685c00);
> +			regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x11551293);
> +		} else {
> +			regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0xea68dc00);
> +			regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x65771290);
> +		}
> +		regmap_write(clk->map, HHI_HDMI_PLL_CNTL5, 0x39272000);
> +		regmap_write(clk->map, HHI_HDMI_PLL_CNTL6, 0x55540000);
> +	} else {
> +		regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0x0a691c00);
> +		regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x33771290);
> +		regmap_write(clk->map, HHI_HDMI_PLL_CNTL5, 0x39270000);
> +		regmap_write(clk->map, HHI_HDMI_PLL_CNTL6, 0x50540000);
> +	}
> +}
> +
> +static const struct pll_mult_range g12a_hdmi_pll_mult_range =3D {
> +	.min =3D 106,
> +	.max =3D 247,
> +};
> +
> +static const struct reg_sequence g12a_hdmi_pll_init_regs[] =3D {
> +	{ .reg =3D HHI_HDMI_PLL_CNTL1, .def =3D 0x00000000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL2, .def =3D 0x00000000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x0a691c00 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x33771290 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x39270000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x50540000 },
> +};

[Severity: Medium]
Can g12a_hdmi_pll_prepare_lock() be bypassed when enabling the PLL at
m >=3D 0xf7?

If the PLL is disabled at probe time with HHI_HDMI_PLL_CNTL0.m left at
0xf7, meson_clk_pll_init() writes g12a_hdmi_pll_init_regs[], zeroing
HHI_HDMI_PLL_CNTL1 and loading the m < 0xf7 loop parameters into CNTL3..6
without touching CNTL0.m.

Because pll->prepare_lock() is only called from __meson_clk_pll_set_rate(),
a direct clk_prepare_enable() or a clk_set_rate() for the matching rate
(where clk_core_set_rate_nolock() returns early) reaches
meson_clk_pll_enable() with mismatched parameters and can fail with -EIO.

[ ... ]

> @@ -878,10 +913,16 @@ static struct clk_regmap g12a_hdmi_pll_dco =3D {
>  			.shift   =3D 29,
>  			.width   =3D 1,
>  		},
> +		.range =3D &g12a_hdmi_pll_mult_range,
> +		.init_regs =3D g12a_hdmi_pll_init_regs,
> +		.init_count =3D ARRAY_SIZE(g12a_hdmi_pll_init_regs),
> +		.flags =3D CLK_MESON_PLL_ROUND_CLOSEST |
> +			  CLK_MESON_PLL_NOINIT_ENABLED,
> +		.prepare_lock =3D g12a_hdmi_pll_prepare_lock,
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_dco",
> -		.ops =3D &meson_clk_pll_ro_ops,
> +		.ops =3D &meson_clk_pll_ops,

[Severity: Medium]
Is meson_clk_pll_ops sufficient for locking the G12A HDMI PLL?

g12a_hdmi_pll_dco defines .l as bit 30 only, whereas
meson_hdmi_pll_set_params() in drivers/gpu/drm/meson/meson_vclk.c requires
both bits 31 and 30 (HDMI_PLL_LOCK_G12A =3D 3 << 30).  Checking only bit 30
can report lock before bit 31 asserts, leaving downstream clocks unstable.

meson_clk_pll_enable() also pulses reset only once and returns -EIO on
timeout, whereas meson_hdmi_pll_set_params() retries reset in a loop
because a single reset release can fail to lock on G12A hardware.

[ ... ]

> @@ -890,7 +931,7 @@ static struct clk_regmap g12a_hdmi_pll_dco =3D {
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: High]
Will the HDMI PLL lock on a cold boot when the bootloader has not
configured HHI_HDMI_PLL_CNTL0?

g12a_hdmi_pll_dco omits CLK_SET_RATE_PARENT, and g12a_hdmi_prediv stays
read-only with CLK_DIVIDER_ALLOW_ZERO instead of using
clk_regmap_divider_ops, g12a_pll_prediv_div_table, and
CLK_DIVIDER_INVALID_ZERO like g12a_sys_prediv.

When HHI_HDMI_PLL_CNTL0[14:10] resets to 0, CLK_DIVIDER_ALLOW_ZERO reports
divisor 1 in software without writing N =3D 1 (0x0400) to hardware, and a
bootloader-configured N > 1 cannot be restored to 1.

g12a_hdmi_pll_init_regs[] also omits HHI_HDMI_PLL_CNTL0 control bits
[27:24] (written as 0x0b000000 in meson_hdmi_pll_set_params()), so
meson_clk_pll_enable() will time out with -EIO on a cold boot.

[ ... ]

> @@ -915,12 +956,12 @@ static struct clk_regmap g12a_hdmi_pll_od =3D {
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_od",
> -		.ops =3D &clk_regmap_divider_ro_ops,
> +		.ops =3D &clk_regmap_divider_ops,
>  		.parent_hws =3D (const struct clk_hw *[]) {
>  			&g12a_hdmi_pll_dco.hw
>  		},
>  		.num_parents =3D 1,
> -		.flags =3D CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
> +		.flags =3D CLK_GET_RATE_NOCACHE,
>  	},
>  };

[Severity: High]
Should g12a_hdmi_pll_od, g12a_hdmi_pll_od2, and g12a_hdmi_pll set
CLK_DIVIDER_ROUND_CLOSEST in clk_regmap_div_data.flags?

g12a_hdmi_pll_dco uses CLK_MESON_PLL_ROUND_CLOSEST and
__pll_params_to_rate() rounds fractional Hz up, so the achieved DCO rate
routinely exceeds the target multiple for fractional modes such as 59.94 Hz.

Without CLK_DIVIDER_ROUND_CLOSEST and with CLK_SET_RATE_PARENT dropped,
_div_round_up() rounds any 1 Hz overshoot up to the next power-of-two
divisor in g12a_hdmi_pll_od_div_table, halving the HDMI PLL output rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D10
