Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903191;
	b=fWZ43Wyi4+OmOGfenGc2upWzVRGlLa6FQpqCo628MEjiQ11WanryMZhFMV2Ne+oMk4iA
	 gSXayL/cNZ7LqbssRIFASd71f80TGSwg3uBdw7DotIUnDwGcwlvyUtl4YkSmAfxJRoIBf
	 xUrGMib4KuteRyDC11KQNE/sdf2jZiVgI4AGNTnsWyBH9wwIpPRUPPDDxnWDtWjpf+6Da
	 LDS8dqxpjtmLTb1RAo0ROvqMDhBNtxyv3KbB7RSEg6ZfaPG0SZvyZbqu3dseGi2cryzKF
	 Z2/TgFSgUkRxaehXLwJiMArJR+nd+z1a2jhHPuzDCzxnPu4Y8bgZ/He1bysbsBNkRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AV1zweWoQnWYgTNRU0oQ6HQBDJ4fDdVqr0DsPPAfI7c=;
	b=SISq6laHNziQcDnOCPBaJ45ZPcKQ0GZlFtvo2MnsoVrXwgdp3fRjuYtuPTfpsaCmlabv
	 eiOslXR6C6tlkj8Km9LfXV/HFHneTscExP7z0CrZseDXxuYD0iXfVQQhL8GCejSLFdrV7
	 WdwQihZsQsl4SIF/uAidA3wjd60TBCJMMSBvokqeStpeWo9qWa+G1QUq5Ka8FXdIv+tnh
	 Wo1OwcfmIinHyvF71wadAB6Wk/tDf50Pv0TZn9e4pYA+OujyV8zuVP+P+eK1C//imPauE
	 o3mAw4ggOviMwnfX9RlY277QsuzJHJQdkAcA9bO76vpqLl23jYoufGDxnY8/3wO2cBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbsoUvNx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C480C606A684;
	Thu, 10 Dec 2026 11:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbsoUvNx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49CEB1F00A13;
	Thu, 10 Dec 2026 11:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903191;
	bh=AV1zweWoQnWYgTNRU0oQ6HQBDJ4fDdVqr0DsPPAfI7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TbsoUvNxCYBTEGcHwwReJ+vSWYreodyd137LSNtbS1xCfhnmAJbRJJE2Q9LLfes1R
	 uMuIBNgDcJo2ZkA7445/s70UtW/TMgWmGVn1Uk+T6NhGfzLis6PH2neR1nzdZwseOf
	 p82jx3MkN43dDP8avctapMcnHGOvcVMFCIaKwLPT8av+rd6TNdEy1nG7G56mX2jNn3
	 BSxBt5bwMraSThMiZxX58MTX11UMUfRCYsFR7/FFB2WpVCEcpORkfS4AM6i7BOruVr
	 lBBa8W51h8TvV9giLINK0xDqYSnb+vlWv+DFLCnZYLnE+LyrnCWDr3lVabcXDVWXmH
	 Uz6u7xMq4+37w==
Message-ID: <sashiko-outbox-260941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 05/14] clk: meson: axg: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-5-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-5-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 11:46:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] clk: meson: axg: meson_clk_pll_determine_rate() breaks prediv
  propagation
- [Medium] clk: meson: axg: prediv set_rate() writes N before PLL
  disable/reset
- [Low] clk: meson: axg: omit CLK_DIVIDER_INVALID_ZERO on fixed and sys
  pre-dividers
- [Low] clk: meson: axg: single-entry prediv table misreports non-1 N as
  0 Hz
--

commit 2cf3160c63669c814f5d382146d35b22e06c1fad
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: axg: Model the PLL pre-divider as a divider clock

This commit models the AXG PLL pre-dividers as standalone clk_regmap divider
clocks and reparents the PLL DCO clocks to them instead of using the
dedicated n parameter.  It also replaces the GP0 PLL parameter table with a
multiplier range and sets n to 1 in the PCIe PLL table.

> diff --git a/drivers/clk/meson/axg.c b/drivers/clk/meson/axg.c
> index 280842e9cb371..9f916a86d3f74 100644
> --- a/drivers/clk/meson/axg.c
> +++ b/drivers/clk/meson/axg.c
> @@ -107,6 +107,24 @@
>  #define HHI_DPLL_TOP_I			0x318
>  #define HHI_DPLL_TOP2_I			0x31C
> =20
> +static struct clk_regmap axg_fixed_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset	=3D HHI_MPLL_CNTL,
> +		.shift	=3D 9,
> +		.width	=3D 5,
> +		/* Fixed PLL pre-divider: divide by 1, 24 MHz input, 2 GHz PLL */
> +		.flags	=3D CLK_DIVIDER_ONE_BASED,
> +	},

[Severity: Low]
Should axg_fixed_prediv and axg_sys_prediv also set CLK_DIVIDER_INVALID_ZER=
O?

If firmware leaves the 5-bit pre-divider field at 0 (for example in
HHI_SYS_PLL_CNTL when SCP firmware manages CPU DVFS), divider_recalc_rate()
emits a WARN(1) during clock registration and returns the undivided 24 MHz
parent rate instead of 0 Hz.

divider_ro_determine_rate() similarly warns and substitutes a divisor of 1
instead of returning -EINVAL, whereas meson_clk_pll_recalc_rate() previously
returned 0 cleanly for n =3D=3D 0.

[ ... ]

> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table axg_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap axg_gp0_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_GP0_PLL_CNTL,
> +		.shift	=3D 9,
> +		.width	=3D 5,
> +		.table	=3D axg_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},

[Severity: Low]
Will a single-entry divider table with CLK_DIVIDER_INVALID_ZERO cause
axg_gp0_prediv and axg_hifi_prediv to misreport valid bootloader rates as
0 Hz?

Neither axg_gp0_init_regs nor axg_hifi_pll_init_regs writes HHI_GP0_PLL_CNTL
or HHI_HIFI_PLL_CNTL.  If firmware leaves bits [13:9] in 2..31, table lookup
fails and divider_recalc_rate() reports 0 Hz until clk_set_rate() writes
N =3D 1, whereas meson_clk_pll_recalc_rate() previously handled 1..31.

> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "gp0_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "xtal",
> +		},
> +		.num_parents =3D 1,
> +	},
> +};

[Severity: Medium]
Can clk_regmap_div_set_rate() update the pre-divider in HHI_GP0_PLL_CNTL or
HHI_HIFI_PLL_CNTL while the PLL is still enabled and out of reset?

Previously meson_clk_pll_set_rate() called meson_clk_pll_disable() before
writing pll->n.  With axg_gp0_prediv and axg_hifi_prediv as separate parent=
s,
clk_change_rate() runs clk_regmap_div_set_rate() top-down before descending
to meson_clk_pll_set_rate().

If firmware left the PLL enabled with N in 2..31, the first clk_set_rate()
writes N =3D 1 into the live PLL before disabling and resetting it, transie=
ntly
multiplying the PFD reference frequency and risking VCO overshoot or glitch=
es
to downstream consumers.

[ ... ]

> @@ -300,17 +317,18 @@ static struct clk_regmap axg_gp0_pll_dco =3D {
>  			.shift   =3D 29,
>  			.width   =3D 1,
>  		},
> -		.table =3D axg_gp0_pll_params_table,
> +		.range =3D &axg_gp0_pll_mult_range,
>  		.init_regs =3D axg_gp0_init_regs,
>  		.init_count =3D ARRAY_SIZE(axg_gp0_init_regs),
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "gp0_pll_dco",
>  		.ops =3D &meson_clk_pll_ops,
> -		.parent_data =3D &(const struct clk_parent_data) {
> -			.fw_name =3D "xtal",
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&axg_gp0_prediv.hw
>  		},
>  		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
>  	},
>  };

[Severity: Medium]
Does removing .n and relying on CLK_SET_RATE_PARENT here (and on
axg_hifi_pll_dco and axg_pcie_pll_dco) break clk_set_rate() until
meson_clk_pll_determine_rate() negotiates the parent rate?

At this commit, meson_clk_pll_determine_rate() passes req->best_parent_rate
unchanged to meson_clk_get_pll_settings() without querying
req->best_parent_hw, so clk_calc_new_rates() never propagates rate changes =
to
the pre-divider parent.

When HHI_HIFI_PLL_CNTL[13:9] starts at 0 out of reset, divider_recalc_rate()
returns 0 Hz.  On clk_set_rate() (e.g. assigned-clock-rates for
CLKID_HIFI_PLL in meson-axg-s400.dts), rounding fails with -EINVAL and
clk_core_set_rate_nolock() silently returns 0 without programming hardware.

A subsequent clk_enable() then enables the PLL with N =3D 0 and busy-waits
100 ms with IRQs disabled in meson_clk_pll_wait_lock() before failing with
-EIO.

This regression is fixed later in the series by commit "clk: meson: pll:
Remove the dedicated n parameter", so adding parent-rate negotiation in
clk-pll.c before migrating the SoC drivers would preserve git bisect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D5
