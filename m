Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692158;
	b=pQMS75QuySx5qIg1S3zxwx8mPSLKmvCVnci6la4L8QilGpJAIFtoYmk7VAlldb98LQnA
	 0WhrbAY95fRX8K5EPgHT9oqgiO7x6RpxTR9kv3HeM/EGBA+KeDTBkPQrfgvilYCL4Tzpo
	 bbgl8NtL8ErOa6V38Ul12kZTPkSqSxzTYRAYWt5RxSS2C40akysXDd+ki0ny/bdSIWvwk
	 69Go8F6cBBMt0UmtircJpMqmSpjImJa48U7Y/NBW/i0GcwTe2ePvRfFwLkPgsTQM4iQSx
	 y4Dey11yZNkrgCT8U1UA4pe96k2qd++qLnQ085qETlPPLJMQN62qsdp4OitAQZbiGTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lKGNAENFt5S/Bx+4Ab+bVdBhUqIkhBfAsa1p2RmRz+8=;
	b=BqB/vqJnOE79OlDwjXgFDp57BFGJmVoiQu2cPqmqLwympEYq0mOHQ6ktPHAjrPHCXhdw
	 dPS8TaBjzu76dh29xu257SjILAXPfs3pEIN9pAerJYedyk8eFLZA2qaSFrW4iDpSyXIIv
	 C3qGmqrykH+jdqCxiteOc/lRlalrzMHw6aPcIUFrJfrXSAHakCvzfVKsXU380qCPKsQsa
	 HoIXyBwdFj5gChEGXGVxItm0mBkzCgIzCRchVbZ45xyQhcxL9iDO8indrK04JAw0MX7zZ
	 260hEHhDED0laoM6AJvMLJ3VUaFu3rm2Uz3IR/HQemLZ8eScJmUmRpecLNCgF3XuLXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlTootkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E78B606A32F;
	Sat, 19 Dec 2026 14:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlTootkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C591F000D9;
	Sat, 19 Dec 2026 14:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692158;
	bh=lKGNAENFt5S/Bx+4Ab+bVdBhUqIkhBfAsa1p2RmRz+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HlTootkHGRBKy5W6iHoKZhfd3wDkuKrdXXQtohjCaMlsSCIDsD79BYi/FaaO4VdQ1
	 jJMtIMZZgn42J1asReffvnloQ10guPuTyiefbQDUfMVcHYT7aZFWFm27/0y8ALX1Jz
	 4+d/LDSsMHjR9QSL2y8dJ2Di8pjml3wICjFf92/IKYYdoI0GKlUJ2GXKc95KAMMHYb
	 dyPJVSnP8KsrOai92aZ9PXJJ2y49m7X2/zaUsFgca6HnHE1zl74MNX/5rbB8L8V0zh
	 mehOKmKH1Y9pXR7dNcAZtSkUm0M//IwW4kE00PDRK8DyD1AYtgiZ1qs4N6R67NpN+i
	 d1t356s40R9NQ==
Message-ID: <sashiko-outbox-279554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/4] clk: Add TI CDCE6214 clock driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sen Wang" <sen@ti.com>
Cc: mfd@lists.linux.dev, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219144030.1613133-4-sen@ti.com>
References: <20261219144030.1613133-1-sen@ti.com>
 <20261219144030.1613133-4-sen@ti.com>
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
Date: Sat, 19 Dec 2026 14:55:57 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Medium] clk: cdce6214: unexported REF/PFD clocks make PFD and ref mux
  unreachable
- [Medium] clk: cdce6214: fw_name lookup fails when optional DT
  clock-names is absent
- [Medium] clk: cdce6214: cdce6214_configure() forces SECREF when priref
  is present
- [Medium] clk: cdce6214: 32-bit overflow and range clobber in pll
  determine_rate()
- [Medium] clk: cdce6214: missing R30_PLL_NDIV bounds check in
  pll_calc_values()
- [Medium] clk: cdce6214: unchecked regmap reads use uninitialized val
  and ignore errors
- [Medium] clk: cdce6214: ignored regmap write errors in configure and
  clock ops
- [Medium] clk: cdce6214: divide-by-zero in cdce6214_clk_pfd_set_rate()
  on zero rate
- [Medium] clk: cdce6214: cdce6214_clk_pll_prepare() leaks PLL power on
  lock timeout
- [Medium] clk: cdce6214: empty clk_ops for OUT0 never controls R25/R78
  enable bits
- [Medium] clk: cdce6214: R5_PLL_POWER_BITS omits CP LDO, lockdet, and
  PFD PD bits
- [Medium] clk: cdce6214: PLL is_prepared/set_rate state mismatch
  triggers recalibration
- [Medium] clk: cdce6214: non-forced regmap_set_bits() for RO_RECAL may
  skip write
- [Medium] clk: cdce6214: cdce6214_clk_out_set_parent() gates ref clk
  before mux switch
- [Low] clk: cdce6214: undocumented unused reset GPIO requested after
  pinctrl wait
--

commit fc792252aa1c43f47de4c476eace88a61cb592a1
Author: Sascha Hauer <s.hauer@pengutronix.de>

clk: Add TI CDCE6214 clock driver

This commit adds a common clock framework driver for the TI CDCE6214
clock synthesizer, binding as a platform child of the CDCE6214 MFD core.
It registers the reference input mux, PFD divider/doubler, PLL, PSA/PSB
post dividers, and OUT0-OUT4 output clocks.

> diff --git a/drivers/clk/clk-cdce6214.c b/drivers/clk/clk-cdce6214.c
> new file mode 100644
> index 0000000000000..e0cf2bfe35d95
> --- /dev/null
> +++ b/drivers/clk/clk-cdce6214.c
> @@ -0,0 +1,771 @@

[ ... ]

> +static struct clk_hw *cdce6214_of_clk_get(struct of_phandle_args *clkspe=
c,
> +					  void *data)
> +{
> +	struct cdce6214 *priv =3D data;
> +	unsigned int idx =3D clkspec->args[0];
> +
> +	if (idx > CDCE6214_CLK_PSB)
> +		return ERR_PTR(-EINVAL);
> +
> +	return &priv->clk[idx].hw;
> +}

[Severity: Medium]
Are CDCE6214_CLK_REF and CDCE6214_CLK_PFD reachable from Device Tree or
consumers?

Rejecting indices above CDCE6214_CLK_PSB leaves both internal clocks
unexported, while CDCE6214_CLK_PLL is registered without
CLK_SET_RATE_PARENT and OUT1-OUT4 wire mux input 3 to CDCE6214_CLK_REF.
Because of this, assigned-clock-rates and assigned-clock-parents cannot
configure the PFD divider/doubler, switch between PRIREF and SECREF, or
mux OUT1-OUT4 to the reference input, and PLL rate requests fail with
-EINVAL whenever the PFD rate exceeds about 109.375 MHz.

> +
> +static int cdce6214_configure(struct cdce6214 *priv)
> +{
> +	unsigned int refsel =3D R2_REFSEL_SW_PRIREF;
> +
> +	if (of_property_match_string(priv->dev->of_node, "clock-names", "secref=
") >=3D 0)
> +		refsel =3D R2_REFSEL_SW_SECREF;

[Severity: Medium]
Should this only fall back to R2_REFSEL_SW_SECREF when "priref" is
absent?

The ti,cdce6214.yaml binding allows describing both "priref" and "secref"
in clock-names, in which case this check unconditionally selects SECREF
even though priref is present.

> +
> +	regmap_update_bits(priv->regmap, R2, R2_REFSEL_SW,
> +			   FIELD_PREP(R2_REFSEL_SW, refsel));
> +	regmap_clear_bits(priv->regmap, R25, R25_REF_CH_MUX);
> +
> +	return 0;
> +}

[Severity: Medium]
Are regmap write failures intentionally ignored here and in the other
clock ops?

cdce6214_probe() checks the return value of cdce6214_configure(), but
both regmap calls discard their errors and this always returns 0.  The
same pattern appears in cdce6214_clk_pfd_set_rate(),
cdce6214_clk_out_set_rate(), cdce6214_clk_out_set_parent(),
cdce6214_clk_pll_prepare(), and cdce6214_clk_pll_set_rate(), leaving the
clock framework out of sync with hardware after an I2C write failure.

> +
> +static unsigned long cdce6214_clk_pfd_recalc_rate(struct clk_hw *hw,
> +						  unsigned long parent_rate)
> +{
> +	struct cdce6214_clock *clock =3D hw_to_cdce6214_clk(hw);
> +	struct cdce6214 *priv =3D clock->priv;
> +	unsigned int val, div;
> +
> +	regmap_read(priv->regmap, R25, &val);
> +
> +	div =3D FIELD_GET(R25_IP_RDIV, val);

[Severity: Medium]
Can val be used uninitialized if regmap_read() fails?

regmap_read() leaves *val untouched when the underlying I2C transfer
fails, so an error here feeds stack garbage into FIELD_GET().  The same
unchecked regmap_read() pattern appears across
cdce6214_clk_ref_get_parent(), cdce6214_clk_out_is_prepared(),
cdce6214_clk_out_recalc_rate(), cdce6214_clk_out_get_parent(),
cdce6214_clk_pll_recalc_rate(), cdce6214_pll_locked(),
cdce6214_clk_pll_powered(), cdce6214_clk_psx_is_prepared(), and
cdce6214_clk_psx_recalc_rate().

[ ... ]

> +static int cdce6214_clk_pfd_set_rate(struct clk_hw *hw, unsigned long ra=
te,
> +				     unsigned long parent_rate)
> +{
> +	struct cdce6214_clock *clock =3D hw_to_cdce6214_clk(hw);
> +	struct cdce6214 *priv =3D clock->priv;
> +	unsigned int div;
> +
> +	if (rate > parent_rate) {
> +		regmap_update_bits(priv->regmap, R25, R25_IP_RDIV, FIELD_PREP(R25_IP_R=
DIV, 0));
> +		return 0;
> +	}
> +
> +	div =3D DIV_ROUND_CLOSEST(parent_rate, rate);

[Severity: Medium]
Can DIV_ROUND_CLOSEST(parent_rate, rate) divide by zero when rate is 0?

During subtree rate propagation (clk_calc_subtree() ->
clk_change_rate()), an upstream reference clock transitioning to 0 Hz
invokes set_rate() directly with rate =3D=3D 0 and parent_rate =3D=3D 0,
bypassing determine_rate().  If parent_rate =3D=3D 0 and rate > 0, the
preceding branch also enables the doubler instead of returning -EINVAL.

[ ... ]

> +static const struct clk_ops cdce6214_clk_out0_ops =3D {};

[Severity: Medium]
Does OUT0 need prepare, unprepare, and is_prepared ops to control
R25_IP_BYP_OUT0_EN and R78_CH0_EN?

Those enable bits are defined in include/linux/mfd/cdce6214.h but never
touched by either this driver or pinctrl-cdce6214, so OUT0 cannot be
enabled if EEPROM leaves them cleared and cannot be gated off when
disabled.

[ ... ]

> +static int cdce6214_clk_out_set_parent(struct clk_hw *hw, u8 index)
> +{
> +	struct cdce6214_clock *clock =3D hw_to_cdce6214_clk(hw);
> +	const struct cdce6214_clk_data *data =3D &cdce6214_clk_data[clock->inde=
x];
> +	struct cdce6214 *priv =3D clock->priv;
> +
> +	regmap_update_bits(priv->regmap, R25, data->ref_en_mask,
> +			   index =3D=3D CDCE6214_CH_MUX_INPUT_CLK ? data->ref_en_mask : 0);
> +	regmap_update_bits(priv->regmap, data->reg, data->mux_mask,
> +			   field_prep(data->mux_mask, index));
> +
> +	return 0;
> +}

[Severity: Medium]
When reparenting away from CDCE6214_CH_MUX_INPUT_CLK, does clearing
R25_IP_REF_TO_OUTn_EN first stop the active clock before CHn_MUX
switches?

The output channels support glitchless mux switching (CHn_GLITCHLESS_EN),
which requires the old clock source to keep toggling across the switch.
R25_IP_REF_TO_OUTn_EN should be enabled before updating CHn_MUX when
selecting the input clock, and cleared after updating CHn_MUX when
switching away.

[ ... ]

> +	*den =3D 10000000;
> +	*ndiv =3D out / parent_rate;
> +	a =3D out % parent_rate;
> +	a *=3D *den;
> +	do_div(a, parent_rate);
> +	*num =3D a;

[Severity: Medium]
Can *ndiv overflow the 15-bit R30_PLL_NDIV field (max 32767) for low PFD
rates?

Neither cdce6214_clk_pll_determine_rate() nor pll_calc_values() checks
that *ndiv fits in [CDCE6214_PLL_NDIV_MIN, FIELD_MAX(R30_PLL_NDIV)], so
a low PFD rate such as 32.768 kHz causes FIELD_PREP(R30_PLL_NDIV, ndiv)
in cdce6214_clk_pll_set_rate() to silently truncate the upper bits and
program the wrong frequency.  do_div(a, parent_rate) also truncates the
unsigned long divisor to u32 on 64-bit kernels instead of using
div64_ul().

[ ... ]

> +	req->rate =3D clamp(req->rate, CDCE6214_VCO_MIN, CDCE6214_VCO_MAX);
> +
> +	if (req->rate < req->best_parent_rate * CDCE6214_PLL_NDIV_MIN)
> +		return -EINVAL;
> +
> +	req->min_rate =3D CDCE6214_VCO_MIN;
> +	req->max_rate =3D CDCE6214_VCO_MAX;

[Severity: Medium]
Can req->best_parent_rate * CDCE6214_PLL_NDIV_MIN overflow unsigned long
on 32-bit platforms?

For a PFD rate of 178.96 MHz or higher, the 32-bit product wraps below
CDCE6214_VCO_MIN, bypassing the minimum NDIV check and allowing
cdce6214_clk_pll_set_rate() to program an out-of-spec divider (< 24).
Overwriting req->min_rate and req->max_rate also discards caller
clk_set_rate_range() constraints; hardware VCO bounds should be set with
clk_hw_set_rate_range() instead.

[ ... ]

> +#define R5_PLL_POWER_BITS (R5_PLL_VCOBUFF_LDO_PD | \
> +			   R5_PLL_VCO_LDO_PD | \
> +			   R5_PLL_VCO_BUFF_PD)

[Severity: Medium]
Should R5_PLL_POWER_BITS also include R5_PLL_CP_LDO_PD,
R5_PLL_LOCKDET_PD, and R5_PLL_PFD_PD?

If EEPROM leaves any of those sub-blocks powered down in R5,
cdce6214_clk_pll_prepare() never powers them on and
cdce6214_wait_pll_lock() will time out; conversely,
cdce6214_clk_pll_unprepare() leaves them powered when the PLL is
disabled.

> +
> +static int cdce6214_clk_pll_prepare(struct clk_hw *hw)
> +{
> +	struct cdce6214_clock *clock =3D hw_to_cdce6214_clk(hw);
> +	struct cdce6214 *priv =3D clock->priv;
> +
> +	regmap_clear_bits(priv->regmap, R5, R5_PLL_POWER_BITS);
> +
> +	regmap_set_bits(priv->regmap, R0, RO_RECAL);
> +
> +	return cdce6214_wait_pll_lock(priv);
> +}

[Severity: Medium]
Does this leave the PLL powered on if cdce6214_wait_pll_lock() fails?

clk_core_prepare() does not call ops->unprepare() when ops->prepare()
returns an error, so R5_PLL_POWER_BITS stay cleared.  Later
cdce6214_clk_pll_set_rate() calls on the unprepared PLL then see
cdce6214_clk_pll_powered() return true and stall polling for lock.

[ ... ]

> +static int cdce6214_clk_pll_is_prepared(struct clk_hw *hw)
> +{
> +	struct cdce6214_clock *clock =3D hw_to_cdce6214_clk(hw);
> +	struct cdce6214 *priv =3D clock->priv;
> +
> +	return cdce6214_pll_locked(priv);
> +}

[Severity: Medium]
Does checking R7_LOCK_DET here while cdce6214_clk_pll_set_rate() checks
R5_PLL_POWER_BITS create a state mismatch?

If R5_PLL_POWER_BITS are clear at boot before the reference clock is
prepared (for example during assigned-clock-rates),
cdce6214_clk_pll_set_rate() triggers RO_RECAL and stalls for 20 ms
polling for lock instead of checking clk_hw_is_prepared().  An unused
powered-but-unlocked PLL also reports is_prepared() =3D=3D 0, so
clk_unprepare_unused_subtree() will never power it down.

[ ... ]

> +	if (cdce6214_clk_pll_powered(priv)) {
> +		regmap_set_bits(priv->regmap, R0, RO_RECAL);
> +		ret =3D cdce6214_wait_pll_lock(priv);
> +	}

[Severity: Medium]
Should RO_RECAL be written with regmap_write_bits() instead of
regmap_set_bits() here and in cdce6214_clk_pll_prepare()?

regmap_set_bits() uses force =3D false and skips the bus write if RO_RECAL
already reads back as 1, which can leave VCO recalibration untriggered.

[ ... ]

> +	pdata_ref[0].fw_name =3D "priref";
> +	pdata_ref[1].fw_name =3D "secref";

[Severity: Medium]
Will parent lookup fail when a Device Tree omits the optional clock-names
property?

ti,cdce6214.yaml does not list clock-names under required, but when
fw_name is non-NULL, of_parse_clkspec() looks up clock-names and fails
with -EINVAL if it is absent, leaving CDCE6214_CLK_REF and all
descendant clocks orphaned at 0 Hz.

[ ... ]

> +	if (IS_ENABLED(CONFIG_PINCTRL_CDCE6214) && !of_pinctrl_get(dev->parent-=
>of_node))
> +		return dev_err_probe(dev, -EPROBE_DEFER, "pin controller not ready\n");
> +
> +	device_set_of_node_from_dev(dev, dev->parent);
> +
> +	priv->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LO=
W);
> +	if (IS_ERR(priv->reset_gpio)) {
> +		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
> +				     "failed to get reset gpio\n");
> +	}

[Severity: Low]
Is reset_gpio dead code here, and should it be removed or moved to the
MFD parent?

ti,cdce6214.yaml sets additionalProperties: false without defining
reset-gpios, and priv->reset_gpio is never used after probe.  If a board
did wire a reset GPIO, waiting for the sibling pinctrl driver to probe
over I2C before releasing reset here would invert the reset sequence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219144030.1613=
133-1-sen@ti.com?part=3D3
