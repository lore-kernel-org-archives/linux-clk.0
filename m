Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109169;
	b=TzV0i/Hx6RELaBK8UwYOqK4ailDfU4jEGR+MVcxZwivhWQ0Z575ssskegqfKLatFVZ5S
	 mqfzas7q4v7fQxS2O3tqYFj3LScrn4muNprwo7WIH0hoex/uC0fUn51dhpfsVeLTN0u/R
	 VjiI5joBLaL7VcodPvZDBm+nqXeGWDgsbvtW01OcgFrVCqVFspcqc3dRAKQsDVlKLEMBG
	 5b4bgRRUF2Z+38VNxJQ9m3tt7prQ9v5nyn2SgAcN/PHZY8GtJuX2bw+CdGtCcw/jy6RMH
	 b1RuUVrlE9A/vHnTAnF8xwB81bgjb0k9UkUgyKIqw3OfXe1SVAV4TMebllK1eTmTHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A0kSBvVc1J+cQcB1F6LcMS9UwhE8L07ODHC4/H135Ik=;
	b=BT0QtAMttWG4wldhE3lDGD2q8fk2TDde4RKowjwsha02agEJNSS4ZXzTeazuorfp5cTt
	 uJkzM7H3BsfAi8J1CeoTQQk6JFoe1ECKTu5jEOXOxhPv3WPYkn5NEGRJjXSFi0K3LyNsT
	 3nAT7DTF68vdUwSVBahMFnSVCr45UwLQxBQumTdiEd8ZSSUnemzd5OnfrVA0JLyh3VNr1
	 rpBgNoF+k2kbn0QZxvvkZcqrFoUuKw0lwy8qk9mujlFdn4KfN7eJCCHkQhpVzyp9K5Wm9
	 5Y1dJnsyfXv3Yk6qj7NQDRRkEVo/p+yAJ4HS7WdYmAxiYi2IRFTMDVphz/WRVz3Ageg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az2gRPgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6A9606A31A;
	Sat, 12 Dec 2026 20:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az2gRPgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0BC1F00936;
	Sat, 12 Dec 2026 20:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109168;
	bh=A0kSBvVc1J+cQcB1F6LcMS9UwhE8L07ODHC4/H135Ik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=az2gRPgfkRw2d9VnDF9BjjnmnjP85eLZHF9CdNpeMw3CB8MiNQM7L4XkGKBj12shu
	 2zfwiNq4cH4d2inCICMX+p03aMCl5e/MnEUI72k9SkNYmvE5IAuKqTMSoFUu6Mjjk9
	 a+fxq2niwA4J7/9IKo9+pEaQ8VfOLk+yYviQptYTycIfzWgO59RoUyq2jNhiTu8AsN
	 KmPPjlwcgk/SUCLORqBiWQM703QNE7/HMVh+dmT7rEqnohTgsDjpzMaIA7aF/Y2vVs
	 Nu0UWgN6ipOXeQ/wfWYCJOdiIvzNh6sqeJH/3NH2vGpEFBL7UqfFYJU2ob0PSS3f8N
	 5zWuKDp35drZw==
Message-ID: <sashiko-outbox-266010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 06/18] clk: meson: gxbb: enable rate setting
 for vid_pll_div
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-6-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-6-e23b60e8a3d8@aliel.fr>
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
Date: Sat, 12 Dec 2026 20:59:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: rounding mismatch in meson_vid_pll_div ops
- [Medium] clk: meson: gxbb_vid_pll_div lacks CLK_SET_RATE_GATE for live
  reprogramming
--

commit 13a928d51964107befe210d3079413d6596b6ce7
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for vid_pll_div

This commit switches gxbb_vid_pll_div from read-only to read-write clock
operations, adds the preset bitfield in HHI_VID_PLL_CLK_DIV, and drops
CLK_SET_RATE_PARENT.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index c2175da6c8d82..d30c38a31f859 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c

[ ... ]

> @@ -1975,7 +1980,7 @@ static struct clk_regmap gxbb_vid_pll_div =3D {
>  	},
>  	.hw.init =3D &(struct clk_init_data) {
>  		.name =3D "vid_pll_div",
> -		.ops =3D &meson_vid_pll_div_ro_ops,
> +		.ops =3D &meson_vid_pll_div_ops,

[Severity: Medium]
Does meson_vid_pll_div_ops have a rounding mismatch between
recalc_rate() and determine_rate()/set_rate()?

In drivers/clk/meson/vid-pll-div.c, meson_vid_pll_div_recalc_rate() uses
DIV_ROUND_UP_ULL(), while meson_vid_pll_div_determine_rate() and
meson_vid_pll_div_get_div() use DIV_ROUND_CLOSEST_ULL().  For remainders
in (0, divider / 2), such as 1485 MHz / 7, recalc_rate() is 1 Hz higher.

When hdmi_pll changes rate, clk_calc_subtree() computes new_rate with
recalc_rate() and passes it to meson_vid_pll_div_set_rate(), where
meson_vid_pll_div_get_div() fails with -EINVAL.

The 1 Hz disagreement also defeats the no-op bailout in
clk_core_set_rate_nolock() and causes clk_set_rate_range() to reject
min_rate equal to clk_get_rate().

[ ... ]

> @@ -1988,7 +1993,7 @@ static struct clk_regmap gxbb_vid_pll_div =3D {
>  			.index =3D -1,
>  		},
>  		.num_parents =3D 1,
> -		.flags =3D CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE,
>  	},
>  };

[Severity: Medium]
Should gxbb_vid_pll_div set CLK_SET_RATE_GATE now that it supports rate
changes?

meson_vid_pll_div_set_rate() unconditionally clears sel, preset, and val
and pulses preset across seven writes to HHI_VID_PLL_CLK_DIV without
gating VID_PLL_EN (gxbb_vid_pll).  Without CLK_SET_RATE_GATE, changing
vid_pll_div or an ancestor hdmi_pll can glitch active video clocks.

Because set_rate() holds prepare_lock while clk_enable() on gxbb_vid_pll
holds only enable_lock, a concurrent enable can also assert VID_PLL_EN
mid-sequence:

CPU0 (prepare_lock)               CPU1 (enable_lock)
clk_set_rate(vid_pll_div, ...)
  meson_vid_pll_div_set_rate()
    sel =3D 0, preset =3D 0, val =3D 0
                                  clk_enable(gxbb_vid_pll)
                                    VID_PLL_EN =3D 1  <-- enabled mid-update
    sel =3D ..., preset =3D 1, ...

Adding CLK_SET_RATE_GATE rate-protects gxbb_vid_pll_div and its parents
under prepare_lock whenever gxbb_vid_pll is prepared, preventing both
live updates and this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D6
