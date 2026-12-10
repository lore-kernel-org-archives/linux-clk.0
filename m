Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904295;
	b=Ofck/msCHXyFRXsM5sU4+mIP4m18QbapsrMIMgTlc6xxppRGZyWnKoubuQfkNkpz+jLs
	 2jMotkVYt4o/BsZqfPYShkttJ9BfSikMX0QCj6KpgXI5skGgp9Wt01UtCu1gh1KAOpLz+
	 wUoZBf04zXAE43T3she3EosqD1RJXDu7XVQj2ryq6jaGhIComF6xFVS+P3F9nyAC5um/B
	 lBLLYT/9bXeLAAndB4xNWI3dmZ/xZ/BClB52agwBpzpupL3EJYc/U/OZzBQkCRP+ALvU1
	 bnpDg4qkS+p53SruTh8xP/GfM/dh/RDImrTPExmqx5GeFGFAT9MYzQhki2ei+HH3/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SlJlKdKHkgsd3BsKK/AteoQ1mIq0jFBkVS5IpLIhL4A=;
	b=mVpmnJt/oXG7f1GjzDWp0JULQRztI0JkdpTDLIYS7+jsWgjbvxfoJVxH8WIGdJdx9yjA
	 k+FpnZMSXX8R3p417ZQHt4XgaiiGjpkon7NXBuyfw4Gz9Y4hHn65rBZF8+6ZLyQxLBtQK
	 lRA7dTJdpsbx+mHUD6Ow7ebEEDsdATEI7Ko8cD32RDJw4N43DkFmDpTM2/ymEj6JIdk2F
	 D80iRStJqd0tQF2j9zEIsB47R/Z1euVRj0VIwvI3vDhzCvx33PyUPtq972ZXzYRDfgOxO
	 FCXgkQj272aJUQpTznj9A4tAeL6o8Tqd0hiV40bhhIwXAmo10YrqhUVse6GmEnoDJ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmplLzMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61122606A329;
	Thu, 10 Dec 2026 12:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmplLzMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9581F00A1A;
	Thu, 10 Dec 2026 12:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904295;
	bh=SlJlKdKHkgsd3BsKK/AteoQ1mIq0jFBkVS5IpLIhL4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BmplLzMie0M4zjdFRq0e3WTR01o6ufRDOk8k0tfD6ZRYTjAnygEA0t7cXYqFrKeWT
	 14HmEx7knNtFeRN2q1Z2AeqehpRoRXCniFkT8uhB/86Peec1u3bwAfZ7CIpnyyKB5P
	 11RoSmPTNiBbSo0i37V5Vykqt/kYN69f1UexSAm0jveSG1z3mhiJ2cSG6x5EvbAeWG
	 YPs5IhYJmPwRsf//HVf+M3NeueYX/7UgnkuPJOrI8gXn3mP67kH6+2BYXDacBWGwa+
	 zHqonwT5zr0XloIqZwd4dL/vIUix7WfR2jOHdtgf93flOVL59xCvIjZ9nDqrkuSiyw
	 J0Oh/4hm/wBww==
Message-ID: <sashiko-outbox-260980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 14/14] clk: meson: pll: Remove the dedicated n
 parameter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-14-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-14-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 12:04:53 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] clk: meson: 64-bit overflow and 32-bit truncation in PLL
  parent negotiation
- [Medium] clk: meson: t7: missing CLK_GET_RATE_NOCACHE on
  t7_pcie_prediv
- [Medium] clk: meson: pll: below-min -EINVAL breaks best-effort
  determine_rate()
- [Medium] clk: meson: pll: parent pre-divider N updated while PLL is
  still enabled
- [Low] clk: meson: pll: meson_clk_pll_determine_rate() ignores
  CLK_SET_RATE_PARENT
- [Low] clk: meson: meson_clk_pll_determine_rate() drops valid parent on
  retry
--

commit a5e9c4ffcfe19703e5960dac97a7ef79aa73c86a
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: pll: Remove the dedicated n parameter

This commit removes the dedicated pre-divider (n) field from
struct meson_clk_pll_data, replaces pll_params_table arrays with
0-terminated multiplier arrays, and updates meson_clk_pll_determine_rate()
to negotiate the parent rate on every rate request.

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 29b5222983df4..c7ef84c8a23f7 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c

[ ... ]

> @@ -139,58 +126,77 @@ static bool meson_clk_pll_is_better(unsigned long r=
ate,

[ ... ]

> +static unsigned int meson_clk_pll_rate_to_mult(unsigned long rate,
> +					       unsigned long parent_rate,
> +					       struct meson_clk_pll_data *pll)
> +{
>  	if (__pll_round_closest_mult(pll))
> -		return DIV_ROUND_CLOSEST_ULL(val, parent_rate);
> +		return DIV_ROUND_CLOSEST_ULL(rate, parent_rate);
> =20
> -	return div_u64(val,  parent_rate);
> +	return div_u64(rate, parent_rate);
>  }
> =20
> -static int meson_clk_get_pll_range_index(unsigned long rate,
> -					 unsigned long parent_rate,
> -					 unsigned int index,
> +/* m_hint must be non-zero */
> +static int meson_clk_get_pll_parent_rate(struct clk_rate_request *req,
> +					 unsigned int m_hint,
> +					 unsigned long *parent_rate,
>  					 unsigned int *m,
> -					 unsigned int *n,
>  					 struct meson_clk_pll_data *pll)
>  {
> -	*n =3D index + 1;
> +	unsigned long pr;
> =20
> -	/* Check the predivider range */
> -	if (*n >=3D (MESON_PARM_APPLICABLE(&pll->n) ? 1 << pll->n.width : 2))
> +	pr =3D clk_hw_round_rate(req->best_parent_hw,
> +			       DIV_ROUND_UP_ULL(req->rate, m_hint));
> +	if (!pr)
>  		return -EINVAL;
> =20
> -	if (*n =3D=3D 1) {
> -		/* Get the boundaries out the way */
> -		if (rate <=3D pll->range->min * parent_rate) {
> -			*m =3D pll->range->min;
> -			return -ENODATA;
> -		} else if (rate >=3D pll->range->max * parent_rate) {
> -			*m =3D pll->range->max;
> -			return -ENODATA;
> -		}
> +	*parent_rate =3D pr;
> +	*m =3D meson_clk_pll_rate_to_mult(req->rate, pr, pll);
> +
> +	return 0;
> +}

[Severity: Medium]
Can DIV_ROUND_UP_ULL() and meson_clk_pll_rate_to_mult() overflow or
truncate on 64-bit platforms when req->rate is large?

Child post-dividers in clk_divider_bestdiv() clamp target_parent_rate to
ULONG_MAX on multiplication overflow and pass it here.  On 64-bit
platforms, DIV_ROUND_UP_ULL(ULONG_MAX, m_hint) overflows the 64-bit
addition (ll) + (d) - 1 and wraps to 0, asking the parent for 0 Hz.

In addition, meson_clk_pll_rate_to_mult() truncates the 64-bit quotient
to unsigned int before meson_clk_get_pll_mult() can clamp to m_max, and
DIV_ROUND_CLOSEST_ULL() overflows for rates near ULONG_MAX.  If the
truncated or overflowed value lands below m_min (for example
req->rate =3D (1ULL << 32) * parent_rate), meson_clk_pll_determine_rate()
fails with -EINVAL instead of clamping to m_max.

[ ... ]

> @@ -199,67 +205,89 @@ static int meson_clk_get_pll_range_index(unsigned l=
ong rate,

[ ... ]

>  static int meson_clk_pll_determine_rate(struct clk_hw *hw,
>  					struct clk_rate_request *req)
>  {
>  	struct clk_regmap *clk =3D to_clk_regmap(hw);
>  	struct meson_clk_pll_data *pll =3D meson_clk_pll_data(clk);
> -	unsigned int m, n, frac;
> -	unsigned long round;
> +	unsigned int m, m_min, m_max, frac;
> +	unsigned long parent_rate, round;
>  	int ret;
> =20
> -	ret =3D meson_clk_get_pll_settings(req->rate, req->best_parent_rate,
> -					 &m, &n, pll);
> +	if (!req->best_parent_hw)
> +		return -EINVAL;
> +
> +	m_min =3D meson_clk_pll_min_mult(pll);
> +	m_max =3D meson_clk_pll_max_mult(pll);
> +	if (!m_min || !m_max)
> +		return -EINVAL;

[Severity: Medium]
Does this leave t7_pcie_prediv stuck at a cached 0 Hz rate on Amlogic T7?

In commit "clk: meson: t7: Model the PLL pre-divider as a divider clock",
t7_pcie_prediv omits CLK_GET_RATE_NOCACHE, so if PCIEPLL_CTRL0 has N =3D 0
at probe time CCF caches 0 Hz.  Because t7_pcie_pll_dco defines neither
.range nor .table, meson_clk_pll_determine_rate() now returns -EINVAL and
clk_set_rate() can never update t7_pcie_prediv, while
meson_clk_pcie_pll_enable() writes N =3D 1 directly to PCIEPLL_CTRL0
without refreshing the cached parent rate.

Adding CLK_GET_RATE_NOCACHE to t7_pcie_prediv would prevent stale 0 Hz
rate reporting after the PCIe PLL is enabled.

> +	/*
> +	 * The pre-divider is a regular clock now, so the parent rate must be
> +	 * negotiated. Aim for the middle of the multiplier range first, so a
> +	 * divider parent, which can only round down, still leaves the
> +	 * multiplier within [m_min, m_max].
> +	 */
> +	ret =3D meson_clk_get_pll_parent_rate(req,
> +					    DIV_ROUND_UP(m_min + m_max, 2),
> +					    &parent_rate, &m, pll);
> +	if (ret)
> +		return ret;

[Severity: Low]
Should parent-rate negotiation be skipped when CLK_SET_RATE_PARENT is not
set on the PLL?

clk_calc_new_rates() only propagates req->best_parent_rate when
CLK_SET_RATE_PARENT is set, so negotiating a new parent rate without it
would compute req->rate against a parent rate CCF will not apply.  On S7,
where the four s7_*_pll_vco clocks omit CLK_SET_RATE_PARENT, this also
causes unnecessary clk_hw_round_rate() calls into
clk_regmap_div_ro_determine_rate(), adding hundreds of redundant regmap
spinlock acquisitions and MMIO reads during s7_hdmi_pll rate searches.

Checking clk_hw_get_flags(hw) & CLK_SET_RATE_PARENT and otherwise using
req->best_parent_rate directly would match other CCF providers such as
sclk_div_bestdiv().

> +	/* Parent rounded too far: retry from the other end of the range */
> +	if (m > m_max)
> +		ret =3D meson_clk_get_pll_parent_rate(req, m_min, &parent_rate,
> +						    &m, pll);
> +	else if (!m || m < m_min)
> +		ret =3D meson_clk_get_pll_parent_rate(req, m_max, &parent_rate,
> +						    &m, pll);
> +	if (ret)
> +		return ret;

[Severity: Low]
Can the m > m_max retry discard a valid clampable parent rate from the
first attempt?

When req->rate is not divisible by m_min, DIV_ROUND_UP_ULL(req->rate,
m_min) rounds up above req->rate / m_min.  With a round-down multi-rate
parent offering 12 MHz and 24 MHz and a PLL with m_min =3D 40 and
m_max =3D 68, req->rate =3D 959999999 first gets 12 MHz (m =3D 79 > m_max),
then retries with 24 MHz and gets m =3D 39 < m_min.

Because parent_rate and m were overwritten in place, the check below
returns -EINVAL instead of falling back to the 12 MHz parent clamped to
m_max.  Storing the retry result in temporary variables and keeping the
first attempt when the retry fails or undershoots m_min would avoid this.

> +	if (!m || m < m_min)
> +		return -EINVAL;

[Severity: Medium]
As reported by Jerome Brunet on RFC v3 [1], should below-minimum rate
requests be clamped instead of returning -EINVAL?

CCF determine_rate() is a best-effort operation; returning -EINVAL here
(and in meson_clk_get_pll_table() on round-down PLLs) breaks
clk_divider_bestdiv()'s fallback clk_hw_round_rate(parent, 1), causing
child post-dividers to round below-minimum requests to 0 Hz instead of
the minimum achievable rate.

This also leaves range-based PLLs inconsistent: meson_clk_get_pll_range()
clamps rate <=3D pll->range->min * parent_rate to pll->range->min when
called directly from meson_clk_pll_set_rate(), whereas
meson_clk_pll_determine_rate() rejects those same rates with -EINVAL.

[ ... ]

> @@ -457,12 +485,10 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw=
, unsigned long rate,
>  	if (enabled)
>  		meson_clk_pll_disable(hw);
> =20
> -	if (MESON_PARM_APPLICABLE(&pll->n))
> -		meson_parm_write(clk->map, &pll->n, n);
>  	meson_parm_write(clk->map, &pll->m, m);

[Severity: Medium]
As reported by Jerome Brunet on RFC v2 [2], can the parent pre-divider
now change N while the PLL is still enabled and out of reset?

None of the Meson pre-divider or PLL clocks set CLK_SET_RATE_GATE, so
clk_change_rate() runs clk_regmap_div_set_rate() on the parent before
recursing into meson_clk_pll_set_rate().  When N changes on a running PLL
(such as a bootloader-enabled g12a_sys_pll_dco left with a non-table N,
or any future multi-entry pre-divider), the new N is written into the PLL
control register with the old M still active before meson_clk_pll_disable()
is called.

On lock failure, the recursive rollback meson_clk_pll_set_rate(hw,
old_rate, parent_rate) also runs with the already-changed parent_rate and
cannot restore N, or fails immediately with -EINVAL if old_rate was 0.

[1] https://lore.kernel.org/r/179631186464.3767986.17231959955084064873.b4-=
review@b4
[2] https://lore.kernel.org/r/179390104085.2573818.48733523079260500.b4-rev=
iew@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D14
