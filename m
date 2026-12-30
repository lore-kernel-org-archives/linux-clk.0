Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633917;
	b=QSmhMOujBCKeAYc+NoQgdP38UyYuQCzkDuhIMIifvzY9PhAtHxvUblA/idVm3igzl6bo
	 ltzVNHD5UCUiQciUJH5bwAJGxqmzlHpnMDuVhjUleOxinLLO0i7QrUCpw8mLDFc742AMg
	 ljdsyGUGWevo/M4zHdNViM4r5voxAw5svVpfwZZOngxRyaa35vvWGnwnOibOceGTAVePi
	 ocoCu2zgmCH9zbNin1zmWRxpphKHMX/oYfAX6By7Z1MG6sW5xPdMEf3J5aKckDRjJrvqu
	 BtWUGAW3tYy7s5EWhd412heWQt9lARuy3TsYPKzF3ybrPZgLzuq7wxtnbsWDvCAz0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633917;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yKRG5Fv6Fd4Y1S8TybDg9mlAYlwshrMdSXvSLJXiLls=;
	b=fNYJMhsDI5NOqIm7EFun9d8vsjBMm6QowDr1nVDULCE9HO5T33konyAg5/n3GTilE9wH
	 fFMNNqjWjSfJuNrRUEzhQIKi81E7LDEx+8UDceNkAgSfwCJrr2IhUP6/V2YKxiNIdoiJm
	 R+jWVkayWGb7sf8NmHQzOJsjETdivlshnw5Jd/974OePAcRrkHXjwcb5wNbhov2cnb2Jf
	 KAXSv8eFOOSQfUJNZNX/FpVjmpWzdr6S2O2F0Ac+s/9XMbTCdbBm9/DLbLBM8au0DSiXR
	 nN3AFu2msxiSdkCw1sGv1KNz3B6AFI3g34fO3MXVZXF34eTUJx5rbiq5ItS77ULP80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt7DB4G7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10936606A31F;
	Wed, 30 Dec 2026 12:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt7DB4G7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F1F1F000D9;
	Wed, 30 Dec 2026 12:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633916;
	bh=yKRG5Fv6Fd4Y1S8TybDg9mlAYlwshrMdSXvSLJXiLls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bt7DB4G7jRrnvtbh7VFyy9Sl7O19WSIN9RfjRRpszUCzsciQ4ZW8DMEX2bzI8ec9i
	 vX13bZ/GHXC6igcAlOHzozVwi/7qhjvBMlGZXZMFX32cz4Nzwz8VnXsi6Jz6wht0rY
	 tBKFZEN89LMeLamN3PVd5Fyr0QuwHL1nzscYD9NDceN5JRYj0UfF6HJy+s6p0y/VDo
	 zBbgCoM6r55dNJqfBmaeoCYd3/3IMNIEMBoNWhVdfi17j60JwBlqIGbqFb0RsZ7mrI
	 29H9bzRXCX/2c7/8q0DbxYtGYv1f+s4gVDkntUsBjRy5kgIhN1P9+xaZaKZV5EsmD+
	 eqw+CCP9c8j0g==
Message-ID: <sashiko-outbox-292797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 06/16] clk: meson: pll: Add parent rate
 negotiation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-6-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-6-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:31:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: pll: parent rate change writes N while PLL is
  enabled
- [Low] clk: meson: pll: ceiling division in parent negotiation can
  overshoot rate
--

commit 18a1eac7449b1f4b361fdac04498c179c7bcd9b0
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: pll: Add parent rate negotiation

This commit adds parent rate negotiation helpers and uses them from
determine_rate() for Meson PLLs without an n parameter, preparing for the
pre-divider to become a separate parent divider clock.

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 29b5222983df4..26dc7bb8c35c0 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c

[ ... ]

> @@ -139,6 +140,226 @@ static bool meson_clk_pll_is_better(unsigned long r=
ate,

[ ... ]

> +/* m_hint must be non-zero */
> +static int __meson_clk_get_pll_parent_rate(struct clk_rate_request *req,
> +					   unsigned int m_hint,
> +					   unsigned long *parent_rate,
> +					   unsigned int *m,
> +					   struct meson_clk_pll_data *pll)
> +{
> +	unsigned long pr;
> +
> +	/*
> +	 * Compute ceil(rate / m_hint) by hand: DIV_ROUND_UP_ULL() adds
> +	 * (m_hint - 1) to the dividend and wraps to 0 for rates close to
> +	 * ULONG_MAX, which a divider parent clamps to when its own product
> +	 * overflows.
> +	 */
> +	pr =3D clk_hw_round_rate(req->best_parent_hw,
> +			       req->rate / m_hint + !!(req->rate % m_hint));
> +	if (!pr)
> +		return -EINVAL;
> +
> +	*parent_rate =3D pr;
> +	*m =3D meson_clk_pll_rate_to_mult(req->rate, pr, pll);
> +
> +	return 0;
> +}

[ ... ]

> +	if (clk_hw_get_flags(hw) & CLK_SET_RATE_PARENT) {
> +		mid =3D DIV_ROUND_UP(m_min + m_max, 2);
> +		ret =3D __meson_clk_get_pll_parent_rate(req, mid, parent_rate,
> +						      &m, pll);
> +		if (ret)
> +			return ret;
> +
> +		if (m > m_max)
> +			ret =3D __meson_clk_get_pll_parent_rate(req, m_min,
> +							      parent_rate,
> +							      &m, pll);
> +		else if (m < m_min)
> +			ret =3D __meson_clk_get_pll_parent_rate(req, m_max,
> +							      parent_rate,
> +							      &m, pll);
> +		if (ret)
> +			return ret;

[Severity: Low]
Can ceiling division in __meson_clk_get_pll_parent_rate() overshoot req->ra=
te
when meson_clk_get_pll_parent_rate() retries with m_min?

For a round-down divider parent (such as 24 MHz / N), the highest parent ra=
te
with parent_rate * m_min <=3D req->rate is floor(req->rate / m_min), not
ceil(req->rate / m_min).

For example, with req->rate =3D 959999999 Hz, m_min =3D 40, and m_max =3D 6=
8, the
mid attempt picks 12 MHz (m =3D 79 > 68, valid 816 MHz).  The m_min retry t=
hen
requests ceil(959999999 / 40) =3D 24000000 Hz and overwrites *parent_rate w=
ith
24 MHz, whose minimum PLL rate is 960 MHz.

A round-down table PLL then rejects all entries in meson_clk_get_pll_table()
and returns -EINVAL instead of 816 MHz, while a round-down range PLL clamps
to m_min and overshoots req->rate.  Using floor division when rounding down,
or keeping the initial parent_rate if the retry yields m < m_min, avoids th=
is.

[ ... ]

> +static int meson_clk_pll_determine_rate_no_n(struct clk_hw *hw,
> +					     struct clk_rate_request *req)
> +{
> +	struct clk_regmap *clk =3D to_clk_regmap(hw);
> +	struct meson_clk_pll_data *pll =3D meson_clk_pll_data(clk);
> +	unsigned int m, frac;
> +	unsigned long parent_rate, round;
> +	int ret;
> +
> +	ret =3D meson_clk_get_pll_parent_rate(hw, req, &parent_rate, pll);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D meson_clk_get_pll_mult(req->rate, parent_rate, &m, pll);
> +	if (ret)
> +		return ret;
> +
> +	req->best_parent_rate =3D parent_rate;

[Severity: Medium]
Does propagating a new parent_rate via CLK_SET_RATE_PARENT update the
pre-divider n while the PLL is still enabled?

In clk_change_rate(), CCF updates the parent clock before recursing into
children, so the pre-divider's set_rate() writes the new hardware n while t=
he
PLL still has pll->en set and pll->rst clear with the old m and frac active.
meson_clk_pll_set_rate() only disables the PLL afterward.

Without CLK_SET_RATE_GATE or a PRE_RATE_CHANGE notifier disabling the PLL,
reducing n can transiently overclock or glitch the live DCO (for example on
the first rate change if the bootloader left n at a different value).

In addition, if meson_clk_pll_enable() fails to lock, the recovery path in
meson_clk_pll_set_rate() calls meson_clk_pll_set_rate(hw, old_rate,
parent_rate) with the already-updated parent_rate, so it cannot restore the
previous (old_m, old_n) hardware state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D6
