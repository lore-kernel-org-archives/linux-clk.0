Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532626;
	b=38KZXVfbFOw3DJIhJO9HOuTmy08ce7jYFoKbrDQm9Xbu5SrfLrE08trag6P6GdSbXl9f
	 o7pRh/kigROyqIksFGAU1YarrsQ6pPrEEprr4XBVoFivycfHihdg2ugvS12Bj6ZKAXNS6
	 Y6TqrDA1UMq6SylIMiMGqQZuTbQ+in6rEWSRAOPB3WBedeWnzmd9bCARiG5vnBgrWZlHt
	 BlC/oN27IG5oxcULqcIMYT/0VfgjOJeqFtX+5Dv79Dbj6dRfM1ZaQgQDF6pA7WXAv1PVz
	 Bk4tnDefmR7vNuM80dSj1f8M95Kf4wdpcF5FdDhJFxjiXImrns9faAFSwlc6H4iqgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iVz5CvSQ/5oALqAe37kqlWwrqmxIKlDRT1No3A1W5JI=;
	b=XJ0H2UIDpkuzC1l3R5euzqD760sSEXqRO5Fxm24LWthOEZHRUbDr6xDWW6UVi1JStwKT
	 HXk5lZsvjCm9ymso7RJUOddTYXvvL4CWpio7SKaTaNNXE0Jx3vJy9zvVK/7MPaZp21SGv
	 b18mUyBbhTCJhLl+HHu3nR7KPQM+SluMNo9YD5PDS7XmhU866vPahJsmMa1fdTaIbFmjx
	 G0JA0US0j+GojguLGcaKY98B8v1WG+xl1j0Irg5JQEoHcdv6QHSkDJ6iQZEdHtxN1M2Da
	 g4ea+k56loNhxpVbcnU6u45JwOvJlJPh1f0A7aQ8kPA1W1YIy7RLlRs0Q+4Ua1MuM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSsFpG83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BC6606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSsFpG83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568261F000D9;
	Thu, 17 Dec 2026 18:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532626;
	bh=iVz5CvSQ/5oALqAe37kqlWwrqmxIKlDRT1No3A1W5JI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bSsFpG83gFFiMPAuA/KWfoAdVa3sITi08EvvhijGjG6oOEfL4uFvDRGAwhcKxLXIF
	 BsGSpFbWI089hXT7fKY/hNlggTBWV4LEdrgJK82dGYqa11Btl2FFEz1fKdJRcfLYFZ
	 s6MjS6KKv9WiPtV8g0wasem9G+vfOTmGKN4UipcsFurALEwC4uaVLA4Agh4FpZ/c7i
	 Z4TDlRSWuamIjh4GZ6y53k8+wE0NOZeUY540/jMQyZC2oVBtms/9CiIDhV6idNxVDe
	 NS6bhRogdKeD8z/PXb98rAzI2skL9yKTKVKSBe49sZruzMLAPCzbjtGvPfbh0VsKdw
	 J6CuZPeMLHANw==
Message-ID: <sashiko-outbox-275929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 05/11] clk: meson: gxbb: enable rate setting for
 GXL HDMI PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-5-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-5-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:37:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clk: meson: gxl_hdmi_pll_init_regs omits HHI_HDMI_PLL_CNTL2
  control bits
- [High] clk: meson: gxl_hdmi_prediv stays read-only preventing N=3D1
  setup
- [High] clk: meson: gxbb_hdmi_prediv stays read-only and misses CNTL
  bit 27
- [Medium] clk: meson: NOINIT_ENABLED retains incompatible GXL HDMI PLL
  analog state
--

commit 850abdd0a572c6b28407300a3afaab9decbe2a8b
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for GXL HDMI PLL

This commit switches the GXL HDMI PLL DCO and its three output dividers
from read-only to writable clock ops, configures the DCO multiplier
range and init register sequence with CLK_MESON_PLL_NOINIT_ENABLED, and
drops CLK_SET_RATE_PARENT from the output dividers.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 243505f9900b0..10ffcbb72b2b1 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -324,6 +324,18 @@ static struct clk_regmap gxl_hdmi_prediv =3D {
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
Does gxl_hdmi_pll_init_regs also need to initialize HHI_HDMI_PLL_CNTL2
with 0x800cb000?

On GXL and GXM, HHI_HDMI_PLL_CNTL2 holds the 10-bit frac field in bits
[9:0] and analog/SDM control bits 0x800cb000 in bits [31:12], as written
in drivers/gpu/drm/meson/meson_vclk.c:meson_hdmi_pll_set_params().
Because meson_clk_pll_set_rate() only updates bits [9:0] via
meson_parm_write(), bits [31:10] remain 0 after a cold boot where the
bootloader did not configure the PLL, breaking fractional synthesis and
PLL locking.  gxl_gp0_pll_init_regs handles the same layout by
initializing HHI_GP0_PLL_CNTL1 in init_regs.

[ ... ]

> @@ -357,10 +369,15 @@ static struct clk_regmap gxl_hdmi_pll_dco =3D {
>  			.shift   =3D 28,
>  			.width   =3D 1,
>  		},
> +		.range =3D &gxl_hdmi_pll_mult_range,
> +		.init_regs =3D gxl_hdmi_pll_init_regs,
> +		.init_count =3D ARRAY_SIZE(gxl_hdmi_pll_init_regs),
> +		.flags =3D CLK_MESON_PLL_ROUND_CLOSEST |
> +			 CLK_MESON_PLL_NOINIT_ENABLED,
>  	},

[Severity: Medium]
Can setting CLK_MESON_PLL_NOINIT_ENABLED leave incompatible analog
parameters in HHI_HDMI_PLL_CNTL3 and HHI_HDMI_PLL_CNTL4 when switching
modes?

meson_clk_pll_init() only runs once at probe time, and neither
meson_clk_pll_set_rate() nor meson_clk_pll_enable() writes init_regs
later.  Unlike GXBB, GXL and GXM use different analog bits for CVBS
(0xa6212844 and 0x0c4d000c in meson_venci_cvbs_clock_config()) than for
HDMI (0x860f30c4 and 0x0c8e0000).  If the bootloader leaves the PLL
enabled in CVBS mode, later HDMI rate changes through CCF will retain
the CVBS analog bits and can fail to lock or run out of spec.

>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_dco",
> -		.ops =3D &meson_clk_pll_ro_ops,
> +		.ops =3D &meson_clk_pll_ops,
>  		.parent_hws =3D (const struct clk_hw *[]) {
>  			&gxl_hdmi_prediv.hw
>  		},
> @@ -369,7 +386,7 @@ static struct clk_regmap gxl_hdmi_pll_dco =3D {
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: High]
Can gxl_hdmi_pll_dco lock from cold boot while gxl_hdmi_prediv remains
read-only?

Neither meson_clk_pll_init() nor meson_clk_pll_set_rate() writes the
pre-divider N in HHI_HDMI_PLL_CNTL[13:9].  When N is 0 at power-on reset,
CLK_DIVIDER_ALLOW_ZERO on gxl_hdmi_prediv makes _get_div() report a
divisor of 1 (24 MHz), so CCF computes M and frac and tries to lock the
PLL while hardware N is still 0, failing with -EIO in
meson_clk_pll_wait_lock().  Switching gxl_hdmi_prediv to
clk_regmap_divider_ops with a val=3D1/div=3D1 table and
CLK_DIVIDER_INVALID_ZERO, and adding CLK_SET_RATE_PARENT to
gxl_hdmi_pll_dco (as done for gxl_gp0_prediv and gxl_gp0_pll_dco), would
ensure N=3D1 is programmed.

[Severity: High]
Similarly, do gxbb_hdmi_prediv and gxbb_hdmi_pll_dco from commit "clk:
meson: gxbb: enable rate setting for HDMI PLL" have the same cold-boot
problem on GXBB?

gxbb_hdmi_prediv is also left with clk_regmap_divider_ro_ops and
CLK_DIVIDER_ALLOW_ZERO while gxbb_hdmi_pll_dco lacks CLK_SET_RATE_PARENT,
so hardware pre-divider N stays 0 on cold boot.  In addition,
meson_hdmi_pll_set_params() sets bit 27 (0x08000000) in
HHI_HDMI_PLL_CNTL on GXBB, which nothing in the clock driver initializes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D5
