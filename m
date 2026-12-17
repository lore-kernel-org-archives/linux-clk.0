Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532552;
	b=Xez1LRjDEM+PcScKHhDsoU2aK8Cwl2nW6/UodpdeccGGf/RMi7M/3YVrrTvfFZWEOUDp
	 oB/qNstgsNVWfVBCtimK40wOW/ptw/vLkhrwR47VaTtWUjMzSvm9nAkv7RePYBu7ZDG8Z
	 ol/L+nI01TL5bLF5FL+COVyHUs7qgab/BN+r/NQ94KGG6nv/XP43WQ6SiVevb7QHy7+rO
	 Jtu0E9nqkQBTO/dW7CH++mBtnH1K5s/9qftwXacC58l8EMCSl2BfCedC2H8VWPD4VzuAG
	 M4PQtJdOPc9TSp3rjfuBst4f9WJcO2Ee75oSbduqgRjTQZPTRYgoqSXOOWAcKfvMAvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FYsPPavnF3r4kmxA3z4CJV+6iChsoJIo33VFxJvgDXc=;
	b=0YLw5tARyHiXQvlBHNeaeYxre+7Tyw2NAtWZGi01pjj11fji2UWSkzQFZLs6YIs6Ww30
	 nBxyl3kkJ2Yh8flb55U0HLVJMRtiHLVpHKeWZQqRB2LScEYJ2uW/J9C4kb/z3ZNHypmEP
	 uJzOCVvnuj2nf8WVekZEQMSCcyigIVpTQvrd8BMfnDgedjLNO4bo97sD18a3dD+y0dujf
	 70rM77WYfS/oSRy1E2fdlSjt2AqDNnz9oCAwIxtymxbBjBc4+r15WTWmbKoIIQNpIKX7n
	 Gp1iZY8iUNYnV5ojI/hhZri88KuzVHP704AA8ZVu/ExOdK8t1ro/6IHvNHrTE7SExIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOljGtvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA14606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOljGtvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E2F1F000D9;
	Thu, 17 Dec 2026 18:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532551;
	bh=FYsPPavnF3r4kmxA3z4CJV+6iChsoJIo33VFxJvgDXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOljGtvR3yfUUUIIS/6ZYUhvEbH5AB7Vihdw+K545CxrjvslyiGXw3JcygyYec31u
	 1dSYFCGUqXD9nSbagapObyfAl//IJApuLCXTUUNDGPrgHAA97RIHUCVfl3Yl7reXFl
	 VuBQ4G1cH2AKp2ClHTo9IOq3g8lxy3Xfr72TJvMvXyPCE+ZKB4ClXSUo959ApbnLLI
	 XZAJKDnj6eDrNfPlfRvRILjRTX3dCcWJQ0gjZNPpRALeQpapmQpOkQBuV8AsLjuyeL
	 GTMdtHeN9fWFlIA8bVLog9Nk4y5XjzMNI1qrKkesnjRd3Yk5J2LBxlMeXln97hl8ey
	 gZqXsNt5wx5bg==
Message-ID: <sashiko-outbox-275927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 03/11] clk: meson: vid-pll-div: add set_rate and
 determine_rate support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-3-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-3-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:35:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: wrong preset and val write order in
  meson_vid_pll_div_set_rate()
--

commit 41f27ca30adcc3953aab18e2fc735d7076abab9f
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: vid-pll-div: add set_rate and determine_rate support

This commit adds a preset parameter to struct meson_vid_pll_div_data and
implements determine_rate() and set_rate() callbacks for the Amlogic video
PLL divider driver, exporting meson_vid_pll_div_ops.

> diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-=
div.c
> index 2a3cdbe6d86a8..0a5aad8b2f8de 100644
> --- a/drivers/clk/meson/vid-pll-div.c
> +++ b/drivers/clk/meson/vid-pll-div.c

[ ... ]

> +static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long r=
ate,
> +				      unsigned long parent_rate)
> +{
> +	struct clk_regmap *clk =3D to_clk_regmap(hw);
> +	struct meson_vid_pll_div_data *pll_div =3D meson_vid_pll_div_data(clk);
> +	const struct vid_pll_div *div =3D meson_vid_pll_div_get_div(rate, paren=
t_rate);
> +
> +	if (!div)
> +		return -EINVAL;
> +
> +	/* Clear sel, preset, val */
> +	meson_parm_write(clk->map, &pll_div->sel, 0);
> +	meson_parm_write(clk->map, &pll_div->val, 0);
> +
> +	if (MESON_PARM_APPLICABLE(&pll_div->preset)) {
> +		meson_parm_write(clk->map, &pll_div->preset, 1);
> +		usleep_range(10, 20);
> +		meson_parm_write(clk->map, &pll_div->preset, 0);
> +		usleep_range(10, 20);
> +	}
> +
> +	/* Setup sel, then val under preset */
> +	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
> +	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
> +
> +	if (MESON_PARM_APPLICABLE(&pll_div->preset)) {
> +		meson_parm_write(clk->map, &pll_div->preset, 1);
> +		usleep_range(10, 20);
> +		meson_parm_write(clk->map, &pll_div->preset, 0);
> +		usleep_range(10, 20);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does meson_vid_pll_div_set_rate() write pll_div->val and pll_div->preset in
the wrong order?

During setup, pll_div->val is written before asserting pll_div->preset,
which contradicts both the comment above it and the existing Amlogic
sequence in drivers/gpu/drm/meson/meson_vclk.c:meson_vid_pll_set():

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

Writing pll_div->val outside pll_div->preset risks mis-latching or glitching
the shift-register divider and breaking the video clock output.

In the clear phase as well, pulsing pll_div->preset high and low loads an
all-zero pattern into the shift register and adds 20-40 us of delay instead
of simply clearing pll_div->preset to 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D3
