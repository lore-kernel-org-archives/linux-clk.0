Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973797;
	b=ZxZnvy3bHDpkwgqvYQeP6abOC/Qkc5It/E4FnBBaY3v75UfZtefFmk5b0AIRR15s87NL
	 nhILr4E8WR9VKC0/gAimqJunSpiNTuqCwOkBExz5oBUWKVL2dAM2iTqTpPb5x41wxuqUQ
	 /uE191m+9Y66Cq4+EyHYto9gZvBgHIbcEdriaSmBIAg7K2o6JezP80VyQbYnmeFgA/T0i
	 zaxSoz5htAS55B7qhNQkWu0EAzDVzU3LXrCDB3HhO7HrJc2c9JJRcY6uZftUhw2kz4rYy
	 Fy48HlHK1Wf+vxHW6gXbzYKw2kGbkKZfJBI7jDA2v851umHYnnOUi9GRE/gVOsogC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qD7WpLod+CKEqN8IbKDARqLl6GaMOMr1rLdCdAR85B8=;
	b=4oxUmInqei9AsFdoL4RaEJWeJq3uXaEpjEH280bXY10nwO3oISiIT6FwiMtgAQxa32GF
	 dsxx5oj1Eh4jN7xb8Vmud4a2/3IviBEXZeKj2hcUbnZM1LsHFtLmWAxw0pDnJ2etuDg4C
	 DFuxw4Wb/UTsq1ZsgNvhljkEnTfInt4oaEHAYGtrQtE6VLYv5GLBfPGx1r3IRVmWc//8E
	 Bf+597AkqiTyn8TXvn/n+bmMnGjHfR8MmHqRw1aPwiBxLF350/szoq6n/efs79ToCvP2w
	 mfxd2rhdfNeaqrCS+cvWEg/iTAgAj0+Jzw9PSbLSOv/0yrLAUVDR90ii88ZPHizF4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL5D8MGt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8AA606A31A
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL5D8MGt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D3E71F000D9;
	Tue, 22 Dec 2026 21:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973797;
	bh=qD7WpLod+CKEqN8IbKDARqLl6GaMOMr1rLdCdAR85B8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gL5D8MGtgGVW7i188HGyxnP1Hr7iY95C7/usBIfpIHKP/zJlIcrkkKst6a6HUsQfr
	 rTTmSQlf9v+l2T17Tyk5qLksuEHXx99XeYkBu1OFPVSIWDZlvarwJ4wllOrNbt4CN3
	 BL+f+rktoJiPabTQYvdFL/qUCp064QqDUvkmomcsoUawtPTJfS/nvo8/KLEf6pWw6u
	 7tbw0NgWS1VcOoTCOu3AcU5Co2UTNZwAOpP30MBycc2+josjUkKk4qXk6Kbpm9gPNj
	 yi/bppfoOwhxauLr4E9WpYpmPtRy53EF0pQtWhO37prFIzt/EtOOXQN+Ql4ywSdbbt
	 1p+jCZwQsOslw==
Message-ID: <sashiko-outbox-285012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 12/13] clk: meson: gxbb: allow reparenting of the
 CTS and HDMI TX muxes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-12-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-12-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:09:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: meson: gxbb: reparenting allows cts_encp/hdmi_tx to jump
  to vclk2
- [High] clk: meson: gxbb: cts_encp_sel and hdmi_tx_sel lack
  CLK_MUX_ROUND_CLOSEST
- [Medium] clk: meson: gxbb: cts_enci_sel and cts_vdac_sel keep
  CLK_SET_RATE_NO_REPARENT
--

commit 2e059c99e738bbc7dddbbf175b9b970c7589ff4c
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: allow reparenting of the CTS and HDMI TX muxes

This commit removes CLK_SET_RATE_NO_REPARENT from gxbb_cts_encp_sel and
gxbb_hdmi_tx_sel so clk_set_rate() can reparent them to a matching parent
clock.

> CLK_SET_RATE_NO_REPARENT prevents the CTS and HDMI TX muxes from
> selecting another parent on a rate request, so the display driver
> cannot get the divider it needs through clk_set_rate().

[Severity: Medium]
Should gxbb_cts_enci_sel and gxbb_cts_vdac_sel also drop
CLK_SET_RATE_NO_REPARENT, or should the commit message be narrowed to
gxbb_cts_encp_sel and gxbb_hdmi_tx_sel?

In meson_vclk_set(), interlaced HDMI modes (such as 480i/576i) select vclk
dividers on cts_enci_sel the same way progressive modes use cts_encp_sel,
so clk_set_rate() on cts_enci still cannot pick its divider.

If cts_enci_sel and cts_vdac_sel were left unchanged on purpose because
they are shared with CVBS on vclk2, the commit message should only refer
to cts_encp_sel and hdmi_tx_sel.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 09850160d7a5f..4301c2a23365f 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -2491,7 +2491,7 @@ static struct clk_regmap gxbb_cts_encp_sel =3D {
>  		.ops =3D &clk_regmap_mux_ops,
>  		.parent_hws =3D gxbb_cts_parents,
>  		.num_parents =3D ARRAY_SIZE(gxbb_cts_parents),
> -		.flags =3D CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE,
>  	},
>  };
> =20
> @@ -2592,7 +2592,7 @@ static struct clk_regmap gxbb_hdmi_tx_sel =3D {
>  		 */
>  		.parent_hws =3D gxbb_hdmi_tx_parents,
>  		.num_parents =3D ARRAY_SIZE(gxbb_hdmi_tx_parents),
> -		.flags =3D CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE,
>  	},
>  };

[Severity: High]
Can dropping CLK_SET_RATE_NO_REPARENT cause gxbb_cts_encp_sel or
gxbb_hdmi_tx_sel to reparent onto the vclk2 pipeline during clk_set_rate()?

Both gxbb_cts_parents and gxbb_hdmi_tx_parents include vclk_div1..12 and
vclk2_div1..12, and clk_mux_determine_rate_flags() compares all ten parents
by rate alone without checking PLL ancestry or reset state.

Whenever a vclk2_div* parent matches better (for example, from a leftover
CVBS or bootloader rate), HDMI output breaks because cts_encp or hdmi_tx
decouples from hdmi_pll or selects gxbb_vclk2_div while VCLK2_DIV_RESET is
asserted.

Conversely, if either mux is already on a vclk2_div* parent matching the
requested rate, clk_core_set_rate_nolock() returns early without switching
back to vclk_div*.  Keeping CLK_SET_RATE_NO_REPARENT and selecting the
parent with clk_set_parent() avoids cross-pipeline reparenting.

[Severity: High]
Do gxbb_cts_encp_sel and gxbb_hdmi_tx_sel also need CLK_MUX_ROUND_CLOSEST
in clk_regmap_mux_data.flags?

Without it, mux_is_better_rate() rejects any parent exceeding the requested
rate by even 1 Hz.  Upstream clocks (gxbb_hdmi_pll_dco, vid_pll_div) round
to closest or up, so fractional 1000/1001 HDMI modes such as 29.97 or
59.94 Hz routinely leave vclk_div* slightly above the requested rate.

When that happens, clk_set_rate() skips the intended vclk_div* parent and
either picks a much slower divider, jumps to a vclk2_div* parent, or fails
with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D12
