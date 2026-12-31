Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711325;
	b=0vVss+HerBSquvc3ruSLY+R2oP0VcKJdTXBTxlrRtNYLNmJgluzD6vltQ/zFZQwRMVgi
	 /wXYFsZvtiPNqm2ool/1PFmr6RhUYzQlMhxb1RRZmBARDTBJnn5FIKXNiKqwQ4otY5iJ2
	 FTUf/GolypUzZQ6+VcfEgb1SW3e2cvGiaoq7UIBBkPShiPbwvoJJ1/FhfZEjAe/G39P1o
	 mwBQyQGxQds3o/boo1Tiewm9q4nJXzvM+rVEd1gm2aQ+niEe34/L0OxdCmD7LoiTgW+QL
	 JtZq3NGGzq90gpdlGkGEZ+ntBZtPOfyYFfTJhdAFIAzFYN+GCCm5g12otWjrF8RiVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f4+1NWuyrcxNL56h8zdOKpLkFczNNwyQaIOXP8ME9EA=;
	b=3iJIymRto8+YP/MHAZffKbnZ6HyDi6cBI3JN8U42eVGgeBToRqB68I4vv34kMlwNlm4o
	 hiv8CbGrBbJeGxoiuj/Jfy/jcKAL0cfTUjhIaRaC1XzyCqTlfbvk4rVivya+FWoNqw7IA
	 SmF2R/s5ZBpTivG3xqPGDfLBMXe73qXN3M9p058OUu04XT/5XwtsRE7SML8CLUnCSJ5VF
	 jPabS/XnFae1knUz3BLgWFXH5tR5/Mt+k4OSA+tTmJDv4M49TA7QYbp1SotcSG7dVtZIN
	 kDEA9v/njIefVjE+8DlErlS78rrxW8Ait35JPWZz/Y38pt03+mfp9b85FVnaO9BKFsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5Kr5CeZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C2E606A31F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 10:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5Kr5CeZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 660B21F000DB;
	Thu, 31 Dec 2026 10:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711325;
	bh=f4+1NWuyrcxNL56h8zdOKpLkFczNNwyQaIOXP8ME9EA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R5Kr5CeZoB6n0BoxEcHXoMERbABhv3sfUCtxaNRsKrAeo5+mbJvkQzbVO3wO/ARQF
	 9Pw4SweZbm4QoiN7ZLdEm5DE9HimCj5YtDZNnnT9iJET236lQIf+3v2W0EM8jCAahU
	 O2xOMoyVKZphKvwwgpnImSwZAZkz8C2/kVicO+/8hWO2KSj14qwcHXxxnefUbMtvb3
	 m2CJ58OYKo9U9dnz/Nx4kE6vVwD+ct8sFC/N/H+ADUf9/Dhmc0sR+5cIhw2FmFL23G
	 /2pr0j/PqYZsYEnWlB+aRUvZM/WpDsq+OnwrqrPDANspyvXyyjDRM3El4LtkXrv1Hs
	 K9hKTZFDfEiyw==
Message-ID: <sashiko-outbox-293844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] clk: rockchip: allow to limit the input rate of
 fractional dividers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Giulio Benetti" <giulio.benetti@benettiengineering.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261231094737.1916649-3-giulio.benetti@benettiengineering.com>
References: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
 <20261231094737.1916649-3-giulio.benetti@benettiengineering.com>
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
Date: Thu, 31 Dec 2026 10:02:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: rockchip: max_prate limit bypassed when cached rate
  matches request
--

commit ee473e0199c9732f17f2e35b445bd0a109200745
Author: Finley Xiao <finley.xiao@rock-chips.com>

clk: rockchip: allow to limit the input rate of fractional dividers

This commit adds COMPOSITE_FRACMUX_LIMIT() and a max_prate field so
rockchip_fractional_approximation() can lower *parent_rate when the
parent clock exceeds the fractional divider's maximum input rate.

Link: https://lore.kernel.org/r/20201014022812.6733-2-zhangqing@rock-chips.=
com
Link: https://lore.kernel.org/r/20201028114259.219698-1-jagan@amarulasoluti=
ons.com

> diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
> index bb148737b5ae9..9783d780d8e20 100644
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
> =20
>  	fd->flags |=3D CLK_FRAC_DIVIDER_POWER_OF_TWO_PS;

[Severity: Medium]
Can the max_prate limit be bypassed whenever the fractional divider's
cached output rate already matches the requested rate?

If firmware leaves the parent integer divider at 1200 MHz and the
fractional divider at 24 MHz, requesting 24 MHz directly returns early
in clk_core_set_rate_nolock() because the rounded rate equals the
cached rate, skipping clk_calc_new_rates().

Through the downstream fracmux, clk_mux_determine_rate_flags() drops
parent_req.best_parent_rate, and clk_calc_new_rates() skips recursing
into the fractional divider when its cached rate already matches.  In
both cases, the parent stays above max_prate and overclocks the divider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094737.1916=
649-1-giulio.benetti@benettiengineering.com?part=3D2
