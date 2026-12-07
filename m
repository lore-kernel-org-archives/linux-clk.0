Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678639;
	b=CVv0GLnhc3jOLiTDCVDzbm/dpT2xs/K4mdN2/oOZ+a3uZ/ZRZSYyx0ZifKSM/bfYegbg
	 wg4CG+/yQz/6zSsnS/97EDVfj5GgoHsYwlLUTzKEObguBEIeAAszGOEEtTqbbBcYXO7bt
	 E7KB3/C4JFUVnmMlKN5Y2vArH9PXA9RDNsF8K8KVmFj9hOPAWjVN178spni54Mpg1N5z5
	 6939xg/48mkOIAzeYoi3ioH6AsClwzEazJzuLXL5KCOwVhT8RnPvBLKADc0eclKBs77c3
	 r+Lxl3lZ5L++HZynddh7IjDwFHAWsVGelDMju5EngouLcai7/1YIBAFExdIU62ZAuyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yFvslCwK+TuBQaSrdXFK1M1HJLe1npBowdI1UxTHl/c=;
	b=bIOEn4OPjxGyRM3KYcIB9XvBn+jn6sI0q4cgyLF77XftMRkr6x9RYd8O/h/xPbNZR2dv
	 6vz7dNqpJhDPvLCAmtJVJAYGVab4vl+xw62PZYVcXDvAMv6H3S7W9q5NanTyypNQDbLCY
	 KswNYr0mKm3mox+Sjcj7hUas7d3D6bTc4K2Qa8FtuGPJiqkVeVDGkRyWC8oFIsjYg+1E4
	 6So2NFeqkcpHSruQ8fGajlFsI7ftolh2fIiAvcsUQHW9efNizR+2H1Id7W/MCtAMyrYg4
	 uKpKNOlvgXny+ywNGyfVtTtR7jIo6jZwRs2nXAe45b5II44iixH6Uc0nCziqvwY977Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdLy80Jl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311DA606A31C;
	Mon,  7 Dec 2026 21:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdLy80Jl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB581F00936;
	Mon,  7 Dec 2026 21:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678639;
	bh=yFvslCwK+TuBQaSrdXFK1M1HJLe1npBowdI1UxTHl/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EdLy80Jl4r/BrJqcGBIKfy27RBt2QPKfbwlGh26GvsFtNO9pD4q4xmvi/2LuVeaIX
	 yREz/s8UYZ2h3e6frbm8/e6LJkyNUpOynx00HaYGFxcHmrWKYzDoW01sWAI9NoxAvg
	 gN7V2aVIBwm80Mp+607b1zND1xX1UIz3FfPh3kXRmCoJZrLXMH9hbl7gkYaDqgu4X6
	 vffq2QuyKLfxVCRjjjVP8qbUxSNtfhxg4whi5xTUbTUjC+Kh0zVIlD8ewZDSYRridJ
	 Y80wvfa9GZVdxO4C9VQNpITz5l2Tr7UqcpV+UMjdRhzYuGwN1QP0x4RjrlaJx9XpCK
	 mCF9GOzqwYdkw==
Message-ID: <sashiko-outbox-255153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] MIPS: ath79: move the bootstrap reference clock
 to setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207204207.55818-3-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
 <20261207204207.55818-3-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:23:58 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] MIPS: ath79: ath79_setup_ref_clk() breaks DTBs omitting PLL
  clocks property
- [Low] MIPS: ath79: missing compatible and status checks in
  ath79_setup_ref_clk()
--

commit 139b11a570c5f4a4a87746a3ed903b54b09e9dcf
Author: Rosen Penev <rosenp@gmail.com>

MIPS: ath79: move the bootstrap reference clock to setup

This commit moves bootstrap reference clock detection from
arch/mips/ath79/clock.c into plat_time_init() in arch/mips/ath79/setup.c,
registering the clock as the DT node's provider when clock-frequency is
omitted and warning if a DT rate disagrees with the bootstrap pins.

> diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
> index d9e1cc77ad04d..d06e8cc378bca 100644
> --- a/arch/mips/ath79/setup.c
> +++ b/arch/mips/ath79/setup.c

[ ... ]

> +static void __init ath79_setup_ref_clk(void)
> +{
> +	struct device_node *np, *ref_np;
> +	unsigned long strap_rate;
> +	struct clk_hw *hw;
> +	bool strapped;
> +	u32 dt_rate;
> +	int ret;
> +
> +	strap_rate =3D ath79_bootstrap_ref_rate(&strapped);
> +
> +	np =3D of_find_matching_node(NULL, ath79_pll_ids);
> +	ref_np =3D np ? of_parse_phandle(np, "clocks", 0) : NULL;
> +	of_node_put(np);
> +	if (!ref_np)
> +		return;

[Severity: High]
Does returning early here break DTBs that omit the clocks property on the
PLL node?

Commit 8e641752824e ("MIPS: ath79: make specifying the reference clock in DT
optional") added fallback registration from the bootstrap pins when the PLL
node omits clocks.  Now clks[ATH79_CLK_REF] stays NULL and
ath79_get_ref_rate() panics at early boot.

> +
> +	if (!of_property_read_u32(ref_np, "clock-frequency", &dt_rate)) {
> +		if (strapped && dt_rate !=3D strap_rate)
> +			pr_warn("ath79: reference clock is %u Hz in the device tree, but the =
bootstrap pins select %lu Hz\n",
> +				dt_rate, strap_rate);
> +		goto out_put;
> +	}
> +
> +	hw =3D clk_hw_register_fixed_rate(NULL, "ref", NULL, 0, strap_rate);
> +	if (IS_ERR(hw)) {
> +		pr_err("ath79: failed to register the reference clock\n");
> +		goto out_put;
> +	}
> +
> +	ret =3D of_clk_add_hw_provider(ref_np, of_clk_hw_simple_get, hw);

[Severity: Low]
Should this check of_device_is_compatible(ref_np, "fixed-clock") before
registering a fallback clock?

For a non-fixed-clock provider without clock-frequency (such as
fixed-factor-clock), this registers a bootstrap provider on ref_np before
of_clk_init() runs, so parent_ready() binds the PLL to the wrong clock and
leaves duplicate of_clk_providers entries once the real driver registers.

Neither np nor ref_np is checked with of_device_is_available(), so this can
also stop at a disabled PLL node or register an unusable provider on a
disabled ref_np.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207204207.5581=
8-1-rosenp@gmail.com?part=3D2
