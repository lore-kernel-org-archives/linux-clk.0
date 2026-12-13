Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157105;
	b=YRXsYdLs60IOo9x3kLj+nOBE4vGrQdow2ZSLV5+YGY0PDtp8OwJahEki9MtTgg3EiwtY
	 VxxEl74YBCkLLt6/+uDsF3DQ/z3qseNNHFilKq/coP7OJ160B98Keo0ovRrdzwAPgZnyb
	 fhEdwHx4umVeW6Lxi/rtfI9EE8RB0gmA5qbl6XX5ZxFC5pHGoFoADm+00/bI8kpCWxL4l
	 VNI6MBXKRE6gvnIOfxaSBVYrwAzLP6lrG/oJkKSJ0UtHymWKvVr5wlSJ+0FQ17amu2/sl
	 CcF2EWQinQvAaF8JFVgAIfjMWUZSAmfiPGXnJqvXQISJTyzQy22If1OtBnaV4bTAUTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+oHqDhkBWECxWs1fsFOkaqWRa3Yq4GNwx7GF7rUs+FQ=;
	b=NTYkZWLEv9PwlivvgErhSYA/FkKrOIKlPz1N3VnQ/6jCj1Dp1VvbHgyVTgj3rTjuj87S
	 pS/iQ+c0C6LuRToMa2oU2ALQ6TKJIDhnX98PBKMzbMl64F9EBl82my+jNVxmmOjZUarNl
	 Ws6RaWNFXyuaBzV7OjdWxWx02/n6E3jkxX/3HdzNK2/kpBtHHqVp8M3pa0UBXyjm03WgI
	 LgezHutumS6ti7ZSnoAjCCZSKWLoDxxy2fzY4ej8VQ1yAYwpbVkmTBzYlzTk5UgWOv7JN
	 mSxyG8ajNCgBpBx2/IGonrw1jLNeiQ0BA/w0uHTJkwwmch8K7sO8j9Uj0v7MDYddzOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bScDZDpR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52116606A327;
	Sun, 13 Dec 2026 10:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bScDZDpR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F89F1F01563;
	Sun, 13 Dec 2026 10:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157105;
	bh=+oHqDhkBWECxWs1fsFOkaqWRa3Yq4GNwx7GF7rUs+FQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bScDZDpRPvjh+WH/tXda4ZyxkVyuIk/RfcAjXSbvfNGH1DqZW343SWo8V/b0+FNiV
	 PqPUy/7p/gNMf/+QGMda0JjWNfUhxMGwARrDqMZaRDLszRWAJy+8jNIov0rWu4HphH
	 EvjO10brX946CR2JADuck6nDNRnszVHSLc8AlnXGc48NFSFFNz53jHtFJmrAGygtRj
	 F9k1jouCfp7ygWW2GpJk0FATK70QCm8dIuFWuoRFFGlpgVI0JSUgYZrrCUA8DFP7Bx
	 MVe2MbD4dqR+5iHoy0TiX8deuRJT9juQDxzJBvAd4Z8Xlr51pumtrO6xSCycQQDCpb
	 fQtZgVlgdnkXQ==
Message-ID: <sashiko-outbox-266624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 11/22] clk: meson: vid-pll-div: add rate setting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-12-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-12-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 10:18:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: vid-pll-div: inverted val/sel order in
  meson_vid_pll_div_set_rate()
- [Low] clk: meson: vid-pll-div: meson_vid_pll_div_best() returns NULL
  on ULONG_MAX
--

commit 21ba5ff0f550dc5b4b0832926dbd0506207a29d9
Author: Lucas Tanure <tanure@linux.com>

clk: meson: vid-pll-div: add rate setting

This commit adds determine_rate and set_rate clock operations for the
Amlogic video PLL divider so the clock framework can select and program
the closest divider from vid_pll_div_table.

> diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-=
div.c
> index 2a3cdbe6d86a8..be36d04d6cf2f 100644
> --- a/drivers/clk/meson/vid-pll-div.c
> +++ b/drivers/clk/meson/vid-pll-div.c

[ ... ]

> @@ -95,6 +96,71 @@ const struct clk_ops meson_vid_pll_div_ro_ops =3D {
>  };
>  EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ro_ops, "CLK_MESON");
> =20
> +static const struct vid_pll_div *
> +meson_vid_pll_div_best(unsigned long rate, unsigned long parent_rate)
> +{
> +	const struct vid_pll_div *best =3D NULL;
> +	unsigned long best_diff =3D ULONG_MAX;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
> +		const struct vid_pll_div *div =3D &vid_pll_div_table[i];
> +		unsigned long r =3D DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplie=
r,
> +						   div->divider);
> +		unsigned long diff =3D abs_diff(r, rate);
> +
> +		if (diff < best_diff) {
> +			best_diff =3D diff;
> +			best =3D div;
> +		}
> +	}
> +
> +	return best;
> +}

[Severity: Low]
Can meson_vid_pll_div_best() return NULL when parent_rate is 0 and rate
is ULONG_MAX?

An unprogrammed parent PLL reports 0 Hz from meson_clk_pll_recalc_rate(),
so every table entry computes r =3D 0 and diff =3D ULONG_MAX.  With the
strict diff < best_diff check, best stays NULL and
clk_round_rate(clk, ULONG_MAX) fails with -EINVAL instead of returning 0.

Checking if (!best || diff < best_diff) avoids this boundary failure.

[ ... ]

> +static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long r=
ate,
> +				      unsigned long parent_rate)
> +{
> +	struct clk_regmap *clk =3D to_clk_regmap(hw);
> +	struct meson_vid_pll_div_data *pll_div =3D meson_vid_pll_div_data(clk);
> +	const struct vid_pll_div *div;
> +
> +	div =3D meson_vid_pll_div_best(rate, parent_rate);
> +	if (!div)
> +		return -EINVAL;
> +
> +	meson_parm_write(clk->map, &pll_div->preset, 0);
> +	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
> +	meson_parm_write(clk->map, &pll_div->preset, 1);
> +	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
> +	meson_parm_write(clk->map, &pll_div->preset, 0);
> +
> +	return 0;
> +}

[Severity: Medium]
Are val and sel written in the inverted order relative to preset here?

The existing Amlogic driver programs the same VID_PLL_CLK_DIV register
layout in the opposite order: it disables VID_PLL_EN, clears sel, preset,
and val, writes sel before asserting VID_PLL_PRESET, and writes val while
VID_PLL_PRESET is asserted:

drivers/gpu/drm/meson/meson_vclk.c:meson_vid_pll_set() {
    ...
		/* Clear sel */
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   3 << 16, 0);
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   VID_PLL_PRESET, 0);
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   0x7fff, 0);

		/* Setup sel and val */
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   3 << 16, shift_sel << 16);
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   VID_PLL_PRESET, VID_PLL_PRESET);
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   0x7fff, shift_val);

		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   VID_PLL_PRESET, 0);
    ...
}

Writing val while preset is 0, asserting preset while sel still holds the
old mode, and updating sel afterwards without clearing prior fields or
gating VID_PLL_EN off can latch the wrong shift-register pattern or
glitch the video clock, causing a wrong pixel clock or blank display.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D11
