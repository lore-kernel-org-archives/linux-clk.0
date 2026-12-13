Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201473;
	b=4mMgrVehD2cNf6umJwp58tKP2bWxfcGQZ+qgPzr4DP9vIPP1zbj8ztnMoatBUy6R4VuA
	 NiW2m/IpJ87arMzMLXhQlFZfb5E0zXb/d1Wf21frbvpu3BQXtJvfNYIgICBxWq8QC/ih8
	 H3B+HrdoW4ZxHPtN1lBHxL3J1hix020yw4LQ9D94/BwymmDtHgpu8vAve3rC5xv6JNDox
	 j1T9f6c3LnreR5ZCT1+SeYzYWz63bWHc2mGXzBHxKIQ4eiKEuQSVKJ92qnVPUFVmOuvHJ
	 9++6Xp6vv0nHpILYNXaC1AgmUulaZEvhd/2PDnovX4IFXJedx7joQIrnH7y8gDhvQ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FUO6b+QOfbZF3R6kzfhg0+2tUu83xQ0Vp5By5TQ1Qcg=;
	b=GHlyElf6ty+HgX1GatwgAOEZZMuRQuUjBLK8RvTi2Luk4fJcl1l05wqXhPl3+KOVvs5L
	 uv5aEEXVCNnO37DzJNRVBWDDkQKdrOQqQIgEucfGJIne9jHFq3GQyKXt4Q0diZXxZBxzE
	 j5l0CupFGOifMRISmLAuWvTzEqBJZ4RYUeuK5Vz67hmeYpls9/cnAL7BlCAIuGE4I8mhG
	 K0sjvY6MrqguAlDFRRtlZzD2UVWmswucw8ur9N/d6SAAJPKJkdMnE0wQueZdRtUxzZMe9
	 SoaAnnpAQg17VNhuE9nZPNnV1IxCxsk1kmFtKn8xlZBcBw1cwDgMNeMJoLuvvc1dfPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OImKaIb5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68949606A330;
	Sun, 13 Dec 2026 22:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OImKaIb5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7311F0156B;
	Sun, 13 Dec 2026 22:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201473;
	bh=FUO6b+QOfbZF3R6kzfhg0+2tUu83xQ0Vp5By5TQ1Qcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OImKaIb5CO9OaNS6WNx5XtjdSTwOGxi2Zqs2K/wJWUov99FNvW7GtL4kDh5XiRSYx
	 hR/feEVDQD5LOUxmA8xDojP2rmWpKpWafFIyfRcqBOFEITOzowOimCF1GoZM7a97jB
	 WZHEGeum0uZEVus0vtnBXrLSEiU1OcGAIzk6K/nt7o0k9bxUz3T4L5n2/VeQ1dibMW
	 cpcajnNjE9ig1TOIR/nSZgwRi6Md5zhIV/4uYQSkm7BdhkD4oxL2gTrwCekVyxYmHw
	 stE9XmHtyTSNFAAhVKmcdAgQsx8XpEalLG9qMTgmwRMEuhVmKX9DH0diifC4FRhRUS
	 1pmjFuribfDDA==
Message-ID: <sashiko-outbox-267360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/7] clk: siflower: Add SF19A2890 clock manager
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-sf19a2890-sysm-v8-4-7a111a28557f@telaak.dev>
References: <20261213-sf19a2890-sysm-v8-0-7a111a28557f@telaak.dev>
 <20261213-sf19a2890-sysm-v8-4-7a111a28557f@telaak.dev>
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
Date: Sun, 13 Dec 2026 22:37:52 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] clk: siflower: early provider init fails on deferred
  assigned-clocks
- [Medium] clk: siflower: permanent EPROBE_DEFER and dev ref in
  sf19a2890_clk_probe()
- [Low] clk: siflower: unmasked REG_PLL_SRC_OVERRIDE read in
  sf19a28_pll_get_parent()
- [Low] clk: siflower: unmasked REG_MUXDIV_RATIO read in
  sf19a28_muxdiv_recalc_rate()
- [Low] clk: siflower: bypass and power-down ignored in
  sf19a28_pll_recalc_rate()
- [Low] clk: siflower: MUXDIV_USE_NCO ignored in muxdiv recalc_rate()
  and set_rate()
--

commit 87dfe64fb45cce1599429687cdafdba2b05f653d
Author: Joseph Telaak <joseph@telaak.dev>

clk: siflower: Add SF19A2890 clock manager driver

This commit adds the clock manager driver for the Siflower SF19A2890 SoC,
registering the CPU clock and PLLs early via CLK_OF_DECLARE_DRIVER and the
remaining muxdiv clocks from a platform driver.

Link: https://github.com/981213/linux/commit/0466d6303c25

> diff --git a/drivers/clk/siflower/clk-sf19a2890.c b/drivers/clk/siflower/=
clk-sf19a2890.c
> new file mode 100644
> index 0000000000000..0cc4eb187d37b
> --- /dev/null
> +++ b/drivers/clk/siflower/clk-sf19a2890.c

[ ... ]

> +static unsigned long sf19a28_pll_recalc_rate(struct clk_hw *hw,
> +					     unsigned long parent_rate)
> +{
> +	struct sf_clk_common *cmn_priv =3D hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv =3D cmn_to_clk(cmn_priv);
> +	u32 refdiv =3D sf_pll_param_get(priv, PLL_REFDIV_HI, PLL_REFDIV_LO);
> +	u32 fbdiv =3D sf_pll_param_get(priv, PLL_FBDIV_HI, PLL_FBDIV_LO);
> +	u32 postdiv1 =3D sf_pll_param_get(priv, PLL_POSTDIV1_HI, PLL_POSTDIV1_L=
O);
> +	u32 postdiv2 =3D sf_pll_param_get(priv, PLL_POSTDIV2_HI, PLL_POSTDIV2_L=
O);
> +	u32 pll_pd =3D sf_readl(cmn_priv, priv->offset + REG_PLL_PD);
> +	u64 rate;
> +	u32 frac;
> +
> +	if (!refdiv || !postdiv1 || !postdiv2)
> +		return 0;

[Severity: Low]
Should sf19a28_pll_recalc_rate() handle PLL_CFG_BYPASS and the power-down
bits (PLL_PD and PLL_PD_POSTDIV)?  When a PLL is bypassed or powered down by
firmware, this still computes the VCO-divided rate (or 0 if bypassed with
zero dividers) and propagates wrong rates to downstream muxdivs.

Without an is_enabled callback in sf19a28_pll_ops, the clock core also
cannot detect a hardware-disabled PLL.

[ ... ]

> +static u8 sf19a28_pll_get_parent(struct clk_hw *hw)
> +{
> +	struct sf_clk_common *cmn_priv =3D hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv =3D cmn_to_clk(cmn_priv);
> +	u32 cfg;
> +
> +	if (sf_readl(cmn_priv, priv->offset + REG_PLL_SRC_OVERRIDE))
> +		return 1;

[Severity: Low]
Should this read of REG_PLL_SRC_OVERRIDE be masked with BIT(0)?  The comment
above REG_PLL_SRC_OVERRIDE notes that only the first bit forces the 40 MHz
oscillator, so any non-zero upper bit while bit 0 is clear would report
osc40m instead of checking PLL_CFG_SRC and miscalculate downstream rates.

[ ... ]

> +static unsigned long sf19a28_muxdiv_recalc_rate(struct clk_hw *hw,
> +						unsigned long parent_rate)
> +{
> +	struct sf_clk_common *cmn_priv =3D hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv =3D cmn_to_clk(cmn_priv);
> +	u32 div;
> +
> +	div =3D sf_readl(cmn_priv, priv->offset + REG_MUXDIV_RATIO) + 1;
> +
> +	return parent_rate / div;
> +}

[Severity: Low]
Can this unmasked read of REG_MUXDIV_RATIO wrap div to 0 or corrupt the
calculated rate?  REG_MUXDIV_RATIO is bounded by MUXDIV_RATIO_MAX (0xff), so
masking the register value before adding 1 prevents a divide-by-zero if the
read ever returns 0xffffffff and avoids reserved upper bits skewing it.

[ ... ]

> +	div =3D DIV_ROUND_CLOSEST(parent_rate, rate);
> +	if (div < 1)
> +		div =3D 1;
> +	else if (div > MUXDIV_RATIO_MAX + 1)
> +		div =3D MUXDIV_RATIO_MAX + 1;
> +	div -=3D 1;
> +
> +	sf_writel(cmn_priv, priv->offset + REG_MUXDIV_RATIO, div);
> +
> +	return 0;
> +}

[Severity: Low]
What happens if a bootloader on another SF19A2890 board leaves
MUXDIV_USE_NCO set in REG_MUXDIV_CFG?  sf19a28_muxdiv_set_rate() writes
REG_MUXDIV_RATIO without clearing MUXDIV_USE_NCO, so the hardware stays in
fractional mode and ignores the new divider while the clock core caches it.

sf19a28_muxdiv_recalc_rate() similarly ignores MUXDIV_USE_NCO and would
report the wrong initial rate.

[ ... ]

> +	ret =3D of_clk_add_hw_provider(node, of_clk_hw_onecell_get, data);
> +	if (ret) {
> +		pr_err("failed to add the clock provider: %d\n", ret);
> +		goto err_unregister;
> +	}

[Severity: Medium]
Can of_clk_add_hw_provider() fail with -EPROBE_DEFER here and tear down all
early clocks?

of_clk_add_hw_provider() immediately calls of_clk_set_defaults(np, true) and
deletes the provider on any negative return.  If the clock controller DT
node uses assigned-clocks for any of the 17 probe-registered clocks, looking
them up in data->hws[] returns ERR_PTR(-EPROBE_DEFER).

err_unregister then unregisters all 4 early clocks (including muxdiv_cpu
needed by the MIPS GIC timer), frees data, and leaves sf19a2890_clk_data
NULL so sf19a2890_clk_probe() later fails permanently with -ENODEV.

sf19a2890_clk_probe() also never applies self-supplied assigned-clocks
after registering the remaining clocks, as platform_probe() calls
of_clk_set_defaults() with clk_supplier=3Dfalse.

[ ... ]

> +		/*
> +		 * Not devm: the clocks use nothing of this device, and the CPUs,
> +		 * the memory and every peripheral run from some of them, so
> +		 * those registered stay registered if a later one fails.
> +		 */
> +		ret =3D clk_hw_register(dev, hw);
> +		if (ret) {
> +			WRITE_ONCE(data->hws[i], ERR_PTR(-EPROBE_DEFER));
> +			return dev_err_probe(dev, ret, "failed to register clock %u\n", i);
> +		}

[Severity: Medium]
Does this error path leave data->hws[i] and the remaining slots permanently
set to ERR_PTR(-EPROBE_DEFER)?  Since __clk_register() only returns
permanent errors, probe will not retry and consumers will defer until
deferred_probe_timeout expires; storing ERR_PTR(ret) avoids stuck deferrals.

In addition, clk_hw_register(dev, hw) records core->dev =3D dev, contradict=
ing
the comment above and risking a dangling pointer if the platform device is
removed.  Using of_clk_hw_register(dev->of_node, hw) as in
sf19a2890_clk_early_init() avoids retaining dev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-sf19a2890-=
sysm-v8-0-7a111a28557f@telaak.dev?part=3D4
