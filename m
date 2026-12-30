Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674236;
	b=GNRgTenxWbGmm4yQRdUvFb7j3B0fZ/5ABkvGbrMQtIjCf3lmaC9KiM7EcBwi+giXjF1f
	 Hr8DG5yjh6N74bx8IK5IVaKbes8RDWHHk2+1CxT9U1EjH99+ZK9wVCQuZfVmQdeRaCcOT
	 8WoUfer5eZkffsh8KplgigZySijzMJ+tFEGS2dPYrFun7FRLheJ+Gb4peqlGJIRe6+c2C
	 f2XDub90OCsbGblDu4qBcSjYYxmpEL7+c8nnFMfQqOdU63Hqv0GmJWzCvb/BGX+O8yFMO
	 334fp8/Kpt4FXczMp+dTsWFyInCRxG4MntNF9tBz6Zv1leyWTxq9WjP2nVcuPG5MCAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aDej+0t1YO6e+OospxhTluHUqb5mptNOEAlJXtGe8Os=;
	b=cH09+zxEYGyIA4lvVEkFXNV5nRVmjGYR8X3CSbys0vNaWitX5uPPtxbVa4He48BULbin
	 RpApkoMY8v736WvutLgBtnxlIkyyUAb2gxayho7PRuwR8H/quFW3Ypu945U09SoZFT9C+
	 12xfPixdcwMBjtyIKf6zVqQ5VeYw6dUqtfKFeHlS8Lvl0/eBHjjMv8oL5vSy1WXTHBHTH
	 y0/LeIZiKa3e5kDvD4ujPBZ7A5OrB9tk21bJuulFIFmVTG1tQCjKMxNJixxjHX8+yM4LA
	 6/7cIU+sGxuAqNn8eQaSC+IZlOA604Lv3CfyvEcIbmPGiwpr9TxbiM4TVld49XtRZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5QOks9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BE7606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 23:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5QOks9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806791F000DA;
	Wed, 30 Dec 2026 23:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798674235;
	bh=aDej+0t1YO6e+OospxhTluHUqb5mptNOEAlJXtGe8Os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V5QOks9db05knI7E4W1qVyTod9hvjExa5YuTQJbpTDtUEEKWcTUK8a5l9tQwGuGhX
	 mYNzclGKjpL5Bbjl7tpcypknAsQoWi/YjX6l1OnRA/OfJ8ITtHoJXnL2xv8NqVw4l7
	 rVBUTV12K5v9RyMUoVNbEYyDokhUp+XUVqFHnQeyaNLKZVd86fvQbszfcLO7236iqw
	 hBiop2+yWkZCbEq0FuHP+dQVYcnmE5laxpaTOVtofoImZDFwJATnTDTao3Q96P0Pm8
	 Otqc7MqFzvepjIxeb+jHmIFsvkzoSk5i2n2q3mNptvskip5K/0odiuazy6lKTXyW3P
	 EK4sCShfVMXdA==
Message-ID: <sashiko-outbox-293415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] clk: rockchip: allow to limit the input rate of
 fractional dividers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Giulio Benetti" <giulio.benetti@benettiengineering.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261230233053.3819208-2-giulio.benetti@benettiengineering.com>
References: <20261230233053.3819208-1-giulio.benetti@benettiengineering.com>
 <20261230233053.3819208-2-giulio.benetti@benettiengineering.com>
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
Date: Wed, 30 Dec 2026 23:43:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: rockchip: shift underflow when max_prate lowers parent
  below rate
- [Medium] clk: rockchip: max_prate limit bypassed when cached rate
  matches request
--

commit b40e96c9709b8e7e505513b75df5a742121ebcb9
Author: Finley Xiao <finley.xiao@rock-chips.com>

clk: rockchip: allow to limit the input rate of fractional dividers

This commit adds a max_prate field to struct rockchip_clk_branch and the
COMPOSITE_FRACMUX_LIMIT() macro, and updates
rockchip_fractional_approximation() to ask the parent integer divider to
bring the input rate below max_prate.

Link: https://lore.kernel.org/r/20201014022812.6733-2-zhangqing@rock-chips.=
com
Link: https://lore.kernel.org/r/20201028114259.219698-1-jagan@amarulasoluti=
ons.com

> diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
> index 8160e07ed1026..c51c9f62c9e21 100644
> --- a/drivers/clk/rockchip/clk.c
> +++ b/drivers/clk/rockchip/clk.c

[ ... ]

> @@ -177,20 +182,31 @@ static int rockchip_clk_frac_notifier_cb(struct not=
ifier_block *nb,
>  /*
>   * fractional divider must set that denominator is 20 times larger than
>   * numerator to generate precise clock frequency.
> + *
> + * Some fractional dividers do not work above a maximum input rate. In t=
hat
> + * case let the integer divider in front of them bring the rate below it.
>   */
>  static void rockchip_fractional_approximation(struct clk_hw *hw,
>  		unsigned long rate, unsigned long *parent_rate,
>  		unsigned long *m, unsigned long *n)
>  {
>  	struct clk_fractional_divider *fd =3D to_clk_fd(hw);
> -	unsigned long p_rate, p_parent_rate;
> +	struct rockchip_clk_frac *frac =3D to_rockchip_clk_frac_div(fd);
> +	unsigned long max_prate =3D frac->max_prate;
> +	unsigned long p_rate, p_parent_rate, div;
>  	struct clk_hw *p_parent;
> =20
>  	p_rate =3D clk_hw_get_rate(clk_hw_get_parent(hw));
> -	if ((rate * 20 > p_rate) && (p_rate % rate !=3D 0)) {
> +	if (((rate * 20 > p_rate) && (p_rate % rate !=3D 0)) ||
> +	    (max_prate && p_rate > max_prate)) {
>  		p_parent =3D clk_hw_get_parent(clk_hw_get_parent(hw));
>  		p_parent_rate =3D clk_hw_get_rate(p_parent);
>  		*parent_rate =3D p_parent_rate;
> +
> +		if (max_prate && p_parent_rate > max_prate) {
> +			div =3D DIV_ROUND_UP(p_parent_rate, max_prate);
> +			*parent_rate =3D DIV_ROUND_UP(p_parent_rate, div);
> +		}
>  	}

[Severity: Medium]
Can the max_prate limit be bypassed when the fractional divider's cached
rate already matches the requested rate?

For example, if firmware leaves the parent integer divider at 1200 MHz
(above a 600 MHz max_prate) with the fractional divider outputting
24 MHz, a request for 24 MHz through the downstream mux has
clk_mux_determine_rate_flags() keep only parent_req.rate and discard the
lowered parent_req.best_parent_rate.  clk_calc_new_rates() then sees
best_parent_rate =3D=3D parent->rate and skips recursing into the fractional
divider, reparenting the mux onto a clock still fed at 1200 MHz.

A direct clk_set_rate() hits the same bypass in
clk_core_set_rate_nolock(), which returns early when the rounded rate
equals the cached rate.  Either way the fractional divider stays above
its hardware input limit.

> =20
>  	fd->flags |=3D CLK_FRAC_DIVIDER_POWER_OF_TWO_PS;

[Severity: Medium]
Can lowering *parent_rate here underflow the shift calculation in
clk_fractional_divider_general_approximation() when rate > *parent_rate?

With CLK_SET_RATE_PARENT set, clk_fd_determine_rate() does not return
early when req->rate >=3D req->best_parent_rate.  If a caller such as
dw8250_set_termios() requests a rate above the clamped *parent_rate,
*parent_rate / rate is 0:

drivers/clk/clk-fractional-divider.c:clk_fractional_divider_general_approxi=
mation() {
    ...
	if (fd->flags & CLK_FRAC_DIVIDER_POWER_OF_TWO_PS) {
		unsigned long scale =3D fls_long(*parent_rate / rate - 1);

		if (scale > fd->nwidth)
			rate <<=3D scale - fd->nwidth;
	}
    ...
}

*parent_rate / rate - 1 underflows to ULONG_MAX, so scale becomes
BITS_PER_LONG and rate is shifted left by 48 bits on 64-bit (16 bits on
32-bit).  rational_best_approximation() then returns a bogus m/n ratio
such as 0/1 or 65535/1, corrupting the rounded rate or programming an
invalid m > n divider into hardware.  Clamping rate to *parent_rate
before calling clk_fractional_divider_general_approximation() would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230233053.3819=
208-1-giulio.benetti@benettiengineering.com?part=3D1
