Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109603;
	b=E6oEyxJWuAiBILMY2cGoXrjnPUaOyIN9VNMgmJMhn9LKlAtHod5ScldERuVxKfTz4m0o
	 hShOPiDL9QjQAJjlalZHXBAIefXy7MLbWOS5wC23Pkl+oMG/664shJF1e4vEbBQ48KL2f
	 fo87tVQ/R8iJMi8jzvmRahiNRYOBA8sXhNMS0rZO71JAp0Oav2V1KC8M+VoNxTGP2C72y
	 MFQPVvNC/4ZjDjT0jwTdUFR+eEo5umzJ2ncUoNKosaD1Ua+hWFGWfMj/Ud/BBdYU77vq7
	 /UMtaWeK4Poif1eADhvVfPgEEQQicHf4xkgC3KF6qVPS7OFKXV6Dw4RCGs0Xi2m6dRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=capcyZaBYwwtevSMANvh+t/eS9BBWeeDT06wI6bml24=;
	b=5ivDplvPQqr1QOgA67DPYl0hhpWuuH8d8lQ0A6WrUxQIiONEWHxNI18ROJ+OJKgz1P6b
	 0ZrOAyZItrPIv8AkKnd9OT9cWGeQ3RDhnPJUJWjEy145IqUnOKviSW3rbZ1y8uKlxawML
	 uylUthY7yXCDeer1Pqx7U80pAiJpe3NcqfQ+yqOkfnNOswJ/NrYVIpIEoRxNWhuCdC4v+
	 zXBxXaexhKlh1N1I6RmY7wJA0EXBII1aWgc9XEqEMX1ofivizAJq0gMukIxSqU4ov+B74
	 rRIP5yAbaREf5OAp1Rj23UBf0BnQZIwjm0z8LVTxaOKRhlRL2bJpPvgY0Wz71X7/lGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGUAMbvG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B72606A31D;
	Sat, 12 Dec 2026 21:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGUAMbvG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E8B1F01562;
	Sat, 12 Dec 2026 21:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109603;
	bh=capcyZaBYwwtevSMANvh+t/eS9BBWeeDT06wI6bml24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fGUAMbvGbRVDKoUjRHn73ZxgPRlQSqFezR/inPjXsPPy0Y+4pCL697o6mPWu7PEdJ
	 s0OLwIzMynqT2z5ODEr8ufQniLiFVwN9gp5Jeb/0J1dl8QtiwgGLwtPJiQ+kD/GvD7
	 ZPfuydg1mm1sm4TPf6eda/XPaLPAYRjgL3wyOYWtQqs1B3cOxaBJN+5L4xz2gSXRtQ
	 TY9Hyv9DRQh5p7CAMm+1JxsuQXcX8UeM1eQBZxV0E8On3erHRhOIuRPMFhc9WQ6TNb
	 1IfTFlX8I0BnKXj43c2kEuFMvXOkv7AUK/isFxmenYQPpVBR3wS5o4iFipBMBlkyeS
	 E9BTajsMo64XQ==
Message-ID: <sashiko-outbox-266019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 13/18] drm/meson: vclk: convert to CCF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-13-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-13-e23b60e8a3d8@aliel.fr>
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
Date: Sat, 12 Dec 2026 21:06:42 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/meson: vclk CCF switch breaks display when VPU DT lacks
  clock-names
- [High] drm/meson: read-only g12a_vid_pll_div causes HDMI PLL
  corruption on G12A
- [High] drm/meson: GXBB/GXL/GXM CVBS setup drops VCLK2_DIV_RESET and
  VCLK2_SOFT_RESET
- [High] drm/meson: CCF HDMI PLL path omits cold-start CNTL and CNTL2
  initialization
- [Medium] drm/meson: uninitialized pll_params od fields read in
  meson_vclk_set()
- [Medium] drm/meson: unbalanced clk_disable_unprepare() in
  meson_vclk_disable()
- [Medium] drm/meson: DSI px_clk rate protection breaks
  meson_venci_cvbs_clock_config()
- [Medium] drm/meson: clk_prepare_enable() busy-waits up to 100ms under
  CCF enable_lock
- [Medium] drm/meson: unsynchronized HHI_HDMI_CLK_CNTL RMW across CCF
  and priv->hhi
- [Medium] drm/meson: meson_vid_pll_set() reprograms VID_PLL_DIV without
  gating VID_PLL_EN
- [Low] drm/meson: wrong multiplier for VID_PLL_DIV_3p75 in
  meson_vid_pll_set()
--

commit e6193c4c2a674db0f3b9e26b4343cd0ceceaf028
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: vclk: convert to CCF

This commit replaces raw HHI register programming of the Meson video clock
tree with common clock framework calls for both HDMI and CVBS paths, and
adds meson_vclk_disable() to disable the leaf clock gates when an encoder
is turned off.

> diff --git a/drivers/gpu/drm/meson/meson_vclk.c b/drivers/gpu/drm/meson/m=
eson_vclk.c
> index c0be0b7655bf0..9eebe06dbf3dc 100644
> --- a/drivers/gpu/drm/meson/meson_vclk.c
> +++ b/drivers/gpu/drm/meson/meson_vclk.c

[ ... ]

> @@ -133,103 +79,74 @@ enum {
> =20
>  static void meson_vid_pll_set(struct meson_drm *priv, unsigned int div)
>  {

[ ... ]

>  	case VID_PLL_DIV_3p75:
> -		shift_val =3D 0x6666;
> -		shift_sel =3D 2;
> +		divider =3D 15;
> +		mult =3D 2;
>  		break;

[Severity: Low]
Should mult be 4 rather than 2 for VID_PLL_DIV_3p75?  With mult =3D 2 and
divider =3D 15, this computes parent / 7.5 (the same as VID_PLL_DIV_7p5)
instead of parent / 3.75 (15 / 4 in vid_pll_div_table), which would halve
the clock rate whenever a caller uses VID_PLL_DIV_3p75.

[ ... ]

> +	parent =3D clk_get_rate(MESON_CLK(priv, HDMI_PLL));
> +	ret =3D clk_set_parent(MESON_CLK(priv, VID_PLL_SEL),
> +			     MESON_CLK(priv, VID_PLL_DIV));
> +	if (ret)
> +		dev_err(priv->dev, "Set rate vid_pll_sel error: %d\n", ret);
> +	ret =3D clk_set_rate(MESON_CLK(priv, VID_PLL_DIV),
> +			   DIV_ROUND_CLOSEST_ULL((u64)parent * mult, divider));
> +	if (ret)
> +		dev_err(priv->dev, "Set rate vid_pll_div error: %d\n", ret);
>  }

[Severity: High]
Does clk_set_rate() on VID_PLL_DIV clobber g12a_hdmi_pll on G12A, G12B,
and SM1?

Unlike gxbb_vid_pll_div, g12a_vid_pll_div in drivers/clk/meson/g12a.c
still uses read-only meson_vid_pll_div_ro_ops without a preset field and
keeps CLK_SET_RATE_PARENT.  In clk_calc_new_rates(), CCF treats a clock
with no rate-rounding ops and CLK_SET_RATE_PARENT as a pass-through and
forwards the parent / 5 rate request up to g12a_hdmi_pll, leaving
HHI_VID_PLL_CLK_DIV unprogrammed and overwriting the od3 divider just set
in meson_vclk_set().  This breaks every HDMI and DMT mode on G12A/G12B/SM1
without logging an error.

[Severity: Medium]
Can reprogramming VID_PLL_SEL and VID_PLL_DIV here propagate glitches into
the VCLK tree when the bootloader hands off an active display?

Both gxbb_vid_pll and g12a_vid_pll carry CLK_IGNORE_UNUSED, so VID_PLL_EN
remains set in hardware on the initial modeset (atomic_disable() does not
run first).  Switching VID_PLL_SEL to VID_PLL_DIV and calling
meson_vid_pll_div_set_rate() then writes zeroed sel/preset/val fields and
toggles preset while the output gate is still enabled, whereas the
previous code cleared VID_PLL_EN first.

[ ... ]

> @@ -239,104 +156,40 @@ static void meson_vid_pll_set(struct meson_drm *pr=
iv, unsigned int div)
>   */
>  static void meson_venci_cvbs_clock_config(struct meson_drm *priv)
>  {

[ ... ]

>  	/* select vid_pll for vclk2 */
> -	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
> -		regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -					VCLK2_SEL_MASK, (0 << VCLK2_SEL_SHIFT));
> -	else
> -		regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -					VCLK2_SEL_MASK, (4 << VCLK2_SEL_SHIFT));
> +	clk_set_parent(MESON_CLK(priv, VCLK2_SEL), MESON_CLK(priv, VID_PLL));
> =20
> -	/* enable vclk2 gate */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL, VCLK2_EN, VCLK2_EN);
> +	/* Setup the VCLK2 divider value to achieve 27MHz */
> +	clk_set_rate(MESON_CLK(priv, VCLK2_DIV), 27000000);

[Severity: Medium]
Will both clk_set_parent(VCLK2_SEL, ...) and clk_set_rate(VCLK2_DIV, ...)
fail silently with -EBUSY on G12A/G12B/SM1 when meson_dw_mipi_dsi is
bound?

meson_dw_mipi_dsi_probe() calls devm_clk_get_enabled(dev, "px"), keeping
CLKID_CTS_ENCL and its ancestor g12a_vclk2_div prepared from probe time.
Because g12a_vclk2_div sets CLK_SET_RATE_GATE, clk_core_prepare() rate-
protects g12a_vclk2_div and its ancestors including g12a_vclk2_sel, so
both unchecked CCF calls fail with -EBUSY and leave VCLK2 on GP0_PLL at
the DSI divider instead of 27 MHz from VID_PLL, breaking CVBS output.

>  	/* select vclk_div1 for enci */
> -	regmap_update_bits(priv->hhi, HHI_VID_CLK_DIV,
> -				CTS_ENCI_SEL_MASK, (8 << CTS_ENCI_SEL_SHIFT));
> +	clk_set_parent(MESON_CLK(priv, CTS_ENCI_SEL), MESON_CLK(priv, VCLK2_DIV=
1));
>  	/* select vclk_div1 for vdac */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_DIV,
> -				CTS_VDAC_SEL_MASK, (8 << CTS_VDAC_SEL_SHIFT));
> -
> -	/* release vclk2_div_reset and enable vclk2_div */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_DIV,
> -				VCLK2_DIV_EN | VCLK2_DIV_RESET, VCLK2_DIV_EN);
> -
> -	/* enable vclk2_div1 gate */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -				VCLK2_DIV1_EN, VCLK2_DIV1_EN);
> -
> -	/* reset vclk2 */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -				VCLK2_SOFT_RESET, VCLK2_SOFT_RESET);
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -				VCLK2_SOFT_RESET, 0);
> +	clk_set_parent(MESON_CLK(priv, CTS_VDAC_SEL), MESON_CLK(priv, VCLK2_DIV=
1));
> =20
>  	/* enable enci_clk */
> -	regmap_update_bits(priv->hhi, HHI_VID_CLK_CNTL2,
> -				CTS_ENCI_EN, CTS_ENCI_EN);
> +	clk_prepare_enable(MESON_CLK(priv, CTS_ENCI));
>  	/* enable vdac_clk */
> -	regmap_update_bits(priv->hhi, HHI_VID_CLK_CNTL2,
> -				CTS_VDAC_EN, CTS_VDAC_EN);
> +	clk_prepare_enable(MESON_CLK(priv, CTS_VDAC));
>  }

[Severity: High]
Does removing the VCLK2_DIV_RESET and VCLK2_SOFT_RESET writes break CVBS
bring-up on GXBB, GXL, and GXM?

On G12A, g12a_vclk2_div and g12a_vclk2 use meson_vclk_div_ops and
meson_vclk_gate_ops to clear HHI_VIID_CLK_DIV bit 17 and pulse
HHI_VIID_CLK_CNTL bit 15 on enable.  In drivers/clk/meson/gxbb.c, however,
gxbb_vclk2_div and gxbb_vclk2 still use generic clk_regmap_divider_ops and
clk_regmap_gate_ops, so neither reset bit is ever touched on GXBB/GXL/GXM,
leaving VCLK2 held in reset or unsynchronized.

[ ... ]

> @@ -832,217 +550,67 @@ static void meson_vclk_set(struct meson_drm *priv,
>  			   unsigned int hdmi_tx_div, unsigned int venc_div,
>  			   bool hdmi_use_enci, bool vic_alternate_clock)
>  {
> -	unsigned int m =3D 0, frac =3D 0;
> -
> -	/* Set HDMI-TX sys clock */
> -	regmap_update_bits(priv->hhi, HHI_HDMI_CLK_CNTL,
> -			   CTS_HDMI_SYS_SEL_MASK, 0);
> -	regmap_update_bits(priv->hhi, HHI_HDMI_CLK_CNTL,
> -			   CTS_HDMI_SYS_DIV_MASK, 0);
> -	regmap_update_bits(priv->hhi, HHI_HDMI_CLK_CNTL,
> -			   CTS_HDMI_SYS_EN, CTS_HDMI_SYS_EN);
> +	struct clk *cts_enc, *cts_enc_sel, *hdmi_tx_src, *venc_src;
> +	struct meson_hdmi_pll_params pll_params;
> +	unsigned long long rate;
> +	int ret;
> =20
>  	/* Set HDMI PLL rate */
>  	if (!od1 && !od2 && !od3) {
> -		meson_hdmi_pll_generic_set(priv, pll_base_freq);
> -	} else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB)) {
> -		switch (pll_base_freq) {
> -		case 2970000000:
> -			m =3D 0x3d;
> -			frac =3D vic_alternate_clock ? 0xd02 : 0xe00;
> -			break;
> -		case 4320000000:
> -			m =3D vic_alternate_clock ? 0x59 : 0x5a;
> -			frac =3D vic_alternate_clock ? 0xe8f : 0;
> -			break;
> -		case 5940000000:
> -			m =3D 0x7b;
> -			frac =3D vic_alternate_clock ? 0xa05 : 0xc00;
> -			break;
> -		}
> +		pll_params.freq =3D pll_base_freq;
> +		meson_hdmi_pll_generic_set(priv, &pll_params);
> +		pll_base_freq =3D pll_params.freq;
> +		od1 =3D pll_params.od1 ? pll_params.od1 : 1;
> +		od2 =3D pll_params.od2 ? pll_params.od2 : 1;
> +		od3 =3D pll_params.od3 ? pll_params.od3 : 1;
> +	}

[Severity: Medium]
Can this read uninitialized stack fields from pll_params when
meson_hdmi_pll_find_params() fails?

pll_params is not zero-initialized, and meson_hdmi_pll_generic_set()
returns void without populating od1, od2, or od3 on failure.  For example,
a concurrent DRM_MODE_ATOMIC_TEST_ONLY commit for a YUV420 mode can
overwrite encoder_hdmi->output_bus_fmt before a non-blocking DMT modeset
runs meson_encoder_hdmi_set_vclk(), halving a low-clock DMT mode below the
PLL minimum so meson_hdmi_pll_find_params() fails and meson_vclk_set()
passes bogus divisors and an un-multiplied frequency to clk_set_rate().
Having meson_hdmi_pll_generic_set() return an error and aborting would
avoid this.

> +	if (vic_alternate_clock)
> +		pll_base_freq =3D DIV_ROUND_CLOSEST_ULL(pll_base_freq * 1000, 1001);
> =20
> -		meson_hdmi_pll_set_params(priv, m, frac, od1, od2, od3);
> -	}
> +	clk_set_rate(MESON_CLK(priv, HDMI_PLL_DCO), pll_base_freq);
> +	rate =3D clk_get_rate(MESON_CLK(priv, HDMI_PLL_DCO));

[Severity: High]
Does removing raw HHI programming here break HDMI and CVBS display output
on every supported Meson board at this commit?

In meson_drv.c, meson_drm_get_clks() returns 0 leaving all
priv->clks[].clk pointers NULL when the VPU DT node lacks clock-names, and
none of the in-tree Amlogic DTSIs define VPU clocks at this commit.
Because CCF treats a NULL struct clk * as a silent no-op, every PLL,
divider, mux, and gate call is skipped, breaking git bisect across the
series.  Follow-up commit "drm/meson: add legacy clkc provider lookup for
old DTs" adds a fallback later in the series, but its hardcoded
"amlogic,g12a-clkc" lookup still fails with -ENODEV on old G12B
("amlogic,g12b-clkc") and SM1 ("amlogic,sm1-clkc") DTBs.

[Severity: High]
Does the CCF HDMI PLL path omit cold-start register initialization needed
to lock the PLL when the bootloader has not configured display?

The deleted register code initialized pre-divider N=3D1 and the upper
analog/DCO control bits in HHI_HDMI_PLL_CNTL/HHI_HDMI_PLL_CNTL0 across
GXBB, GXL/GXM, and G12A, plus HHI_HDMI_PLL_CNTL2 on GXL/GXM.  In
drivers/clk/meson/gxbb.c and g12a.c, gxbb_hdmi_prediv, gxl_hdmi_prediv,
and g12a_hdmi_prediv are all read-only (clk_regmap_divider_ro_ops with
CLK_DIVIDER_ALLOW_ZERO), hdmi_pll_dco lacks CLK_SET_RATE_PARENT, and the
hdmi_pll_init_regs tables omit those CNTL/CNTL0 and GXL CNTL2 control
bits, so on a cold boot without bootloader display setup the PLL fails to
lock and breaks HDMI and CVBS output.

[ ... ]

>  	/* Set HDMI-TX source */
> -	switch (hdmi_tx_div) {
> -	case 1:
> -		/* enable vclk_div1 gate */
> -		regmap_update_bits(priv->hhi, HHI_VID_CLK_CNTL,
> -				   VCLK_DIV1_EN, VCLK_DIV1_EN);
> -
> -		/* select vclk_div1 for HDMI-TX */
> -		regmap_update_bits(priv->hhi, HHI_HDMI_CLK_CNTL,
> -				   HDMI_TX_PIXEL_SEL_MASK, 0);
> -		break;

[ ... ]

> +	hdmi_tx_src =3D meson_vclk_src(priv, hdmi_tx_div);
> +	clk_set_parent(MESON_CLK(priv, HDMI_TX_SEL), hdmi_tx_src);

[Severity: Medium]
Can clk_set_parent(HDMI_TX_SEL, ...) race with meson_dw_hdmi_init() on
HHI_HDMI_CLK_CNTL?

meson_drv_bind_master() creates a private MMIO regmap priv->hhi with its
own lock, while CCF updates HHI_HDMI_CLK_CNTL bits 19:16 through the
clock controller's separate syscon regmap.  Because component binding does
not add a PM device link between meson_drv and meson_dw_hdmi, both resume
callbacks can run concurrently (for example with async PM enabled):

CPU0                                  CPU1
meson_drv_pm_resume()                 meson_dw_hdmi_pm_resume()
  drm_mode_config_helper_resume()       meson_dw_hdmi_init()
    ...                                   regmap_update_bits(priv->hhi,
      meson_vclk_set()                      HHI_HDMI_CLK_CNTL, 0xffff, 0x10=
0)
        clk_set_parent(HDMI_TX_SEL)           <-- unsynchronized RMW

An overlapping read-modify-write can clobber either HDMI_TX_SEL (bits
19:16) or the CTS_HDMI_SYS enable/divider (bits 15:0), breaking HDMI
output after resume.

> +	clk_prepare_enable(MESON_CLK(priv, HDMI_TX));

[Severity: Medium]
Does enabling HDMI_TX (and CTS_ENCI in meson_venci_cvbs_clock_config())
now busy-wait up to 100 ms with IRQs disabled under CCF's global
enable_lock?

Previously, HDMI PLL lock polling slept in process context via
regmap_read_poll_timeout().  Now clk_prepare_enable() enters
clk_core_enable_lock(), which takes the system-wide enable_lock spinlock
with local IRQs off and walks up to hdmi_pll_dco; meson_clk_pll_ops wires
meson_clk_pll_enable() to .enable instead of .prepare, where
meson_clk_pll_wait_lock() loops with udelay(20) for up to 100 ms.  A lock
timeout (made more likely on G12A by dropping the 100 us reset-retry loop)
stalls local interrupts and all other CPUs calling clk_enable() or
clk_disable() for 100 ms, and clk_set_rate(HDMI_PLL_DCO, ...) when already
enabled can similarly busy-wait up to 200 ms under the global
prepare_lock mutex.

[ ... ]

> @@ -1129,3 +697,20 @@ void meson_vclk_setup(struct meson_drm *priv, unsig=
ned int target,
>  		       hdmi_use_enci, vic_alternate_clock);
>  }
>  EXPORT_SYMBOL_GPL(meson_vclk_setup);
> +
> +void meson_vclk_disable(struct meson_drm *priv, unsigned int target, boo=
l hdmi_use_enci)
> +{
> +	if (target =3D=3D MESON_VCLK_TARGET_CVBS) {
> +		clk_disable_unprepare(MESON_CLK(priv, CTS_VDAC));
> +		clk_disable_unprepare(MESON_CLK(priv, CTS_ENCI));
> +		return;
> +	}
> +
> +	if (hdmi_use_enci)
> +		clk_disable_unprepare(MESON_CLK(priv, CTS_ENCI));
> +	else
> +		clk_disable_unprepare(MESON_CLK(priv, CTS_ENCP));
> +
> +	clk_disable_unprepare(MESON_CLK(priv, HDMI_TX));
> +}
> +EXPORT_SYMBOL_GPL(meson_vclk_disable);

[Severity: Medium]
Can meson_vclk_disable() trigger unbalanced clk_disable_unprepare() WARN
splats when enabling clocks failed or was skipped?

meson_vclk_set() and meson_venci_cvbs_clock_config() ignore the return
values of clk_prepare_enable() (which can fail with -EIO in
meson_clk_pll_enable() on PLL lock timeout without rolling back the first
clock), and meson_vclk_setup() has early error returns that exit without
enabling any clocks.  Because neither encoder tracks whether clocks were
successfully enabled, meson_encoder_hdmi_atomic_disable() and
meson_encoder_cvbs_atomic_disable() unconditionally call
meson_vclk_disable(), hitting the enable_count =3D=3D 0 WARN in
clk_core_disable() and clk_core_unprepare().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D13
