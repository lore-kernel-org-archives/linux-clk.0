Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190020;
	b=uN89OHX6szspkIQCBKMAzBUKqx1ufGGjpBbLIr/OM3H/lJLpUYodXhJ16VH9xG2foLji
	 1UFV4ljss+q2Zx4LYb6YG2NDL2zsTrIiKG9xYS9pGxNTGUZ75sdhvaN80UqhX8hQ6W2OQ
	 kXluxjRIcbemio88gYK8A9ifaMl166ZaLFrapbz6uwmG7EVymMt99pdWttI5dGE0mvVn3
	 xi/16WtCAkywJJKMew0AMlB1iKDOgHJZrl1PoxWbbNtjus4mQT9iibNpMu5d0yJ4d6ncq
	 yKTvXs+9IshNggnOBNM/vlt+zubaPk88cDLnJah2tRPIhxEnjj1iwUYtKjBRpilcdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IroACM0dPxQ503GcdORTneLl0Pv1qRdhRrhvR0P0rTA=;
	b=ohmUPTmJqfJ4BwXQT2I0Kuzu0CX2eA44SxlDn1dTNPstHPquCEuH0qKpLGClh4AVXkNr
	 nziZxEAV16F1nyEUyZnb1zNbRvNAgBbW2IvHupWXOPze5BtQHzlEYRsudpcXqhDEEmP1u
	 D+jdDKDg0xwv07aEswJTGFPbSTuc+C3u0G5gDODEzuWLbQtaHNLOcQ4yzV7uRgVQnWvVN
	 6Y+QjcVM+YJsO+llGx1ibXtGdUg9MjF8DiMDKqsADEYCWQoh7amkaYvvCtaeGRYu79vSC
	 IxHV/MhlusJJZrwL3RmIqkHSwxsUko3cDnPRVz9jjIkw6NGvMDSUqnEQMF06jE2JapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIPwwHrq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0E7606A331
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 19:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIPwwHrq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D441F00936;
	Sun, 13 Dec 2026 19:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797190019;
	bh=IroACM0dPxQ503GcdORTneLl0Pv1qRdhRrhvR0P0rTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NIPwwHrqJcTKNJK3Ml2aqz44JGiRTV7NiMWErxhlwq1vLFjneuYUog+soVNeRh8Mu
	 /6AJUIBe8ImMCSj5CxJA2ahHGaY0PDVnaLQOD4WVjZUyp5rCOfiAg67A+mX8N93qps
	 MnSe3XI4CeJT36KQdRrHkv/aitag6ABWCP7Yd1TY4WQvYlMLHCLTVztRyuQCTe0z4R
	 GjmyDoExL3IbdwWLtBhGjtbLMt8tu15pmvJx8QOuDt+lJkBe3ICDBj1L0M2PAeHie1
	 ax8EZ04WbXu5YMV5AVU2kOlv1bFZQdeiutpj4+AuLKOxHa0s91ccRuulHB9I1FOzwo
	 /8cT6WhidRTZQ==
Message-ID: <sashiko-outbox-267191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: clk-rcg2: clear the force enable bit when
 not parking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213191459.29134-1-zy349931@163.com>
References: <20261213191459.29134-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 19:26:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: qcom: clearing CMD_ROOT_EN without parking CFG_REG can
  still wedge GDSC
- [Low] clk: qcom: Fixes tag cites 01a0a6cc8cfd instead of 7b6dfa1bbe7f
- [Low] clk: qcom: commit message misidentifies sm8550 no_init_park
  clocks
--

commit 04dc4ac3c0b665c1620bdd409317ac5110f32920
Author: Yong Zhang <zy349931@163.com>

> clk: qcom: clk-rcg2: clear the force enable bit when not parking
>
> clk_rcg2_shared_no_init_park() only caches the configuration register, so
> an RCG that the bootloader left force enabled stays force enabled.  The
> force enable bit is only meant to be set while the RCG is parked or while
> its parent is being switched; while it is set, the RCG keeps running with
> all its branches off, and the clock framework can then turn off the
> parent PLL, which wedges the GDSC that owns the RCG.
>
> Clear the bit while caching the configuration, without parking the clock,
> so the rate is still left unchanged at registration time.
>
> Tested on the Xiaomi Pad 6S Pro (sm8550) with the msm driver built in:
> both clocks that use these ops (gcc_usb30_prim_master_clk_src and
> disp_cc_mdss_mdp_clk_src) are registered successfully and the display
> works.  The bootloader does not leave the force enable bit set on this
> board, so the change is defensive there.

[Severity: Low]
Does disp_cc_mdss_mdp_clk_src on sm8550 actually exercise this change?

In drivers/clk/qcom/dispcc-sm8550.c, disp_cc_mdss_mdp_clk_src uses
clk_rcg2_shared_ops rather than clk_rcg2_shared_no_init_park_ops or
clk_rcg2_shared_floor_ops.  On sm8550, the clocks using
clk_rcg2_shared_no_init_park() are gcc_usb30_prim_master_clk_src,
gcc_sdcc2_apps_clk_src, and gcc_sdcc4_apps_clk_src in gcc-sm8550.c.

> Fixes: 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration")
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
Should the Fixes tag cite 7b6dfa1bbe7f ("clk: qcom: gcc-sm8550: Don't park
the USB RCG at registration time") instead?

Commit 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration") only
added clk_rcg2_shared_init(), which calls clk_rcg2_shared_disable() and
already clears CMD_ROOT_EN.  That later commit introduced
clk_rcg2_shared_no_init_park() without clearing the force enable bit.

> diff --git a/drivers/clk/qcom/clk-rcg2.c b/drivers/clk/qcom/clk-rcg2.c
> index 9e3d7e5c81e50..88efd7629113b 100644
> --- a/drivers/clk/qcom/clk-rcg2.c
> +++ b/drivers/clk/qcom/clk-rcg2.c
> @@ -1556,13 +1556,25 @@ EXPORT_SYMBOL_GPL(clk_rcg2_shared_ops);
>  static int clk_rcg2_shared_no_init_park(struct clk_hw *hw)
>  {
>  	struct clk_rcg2 *rcg =3D to_clk_rcg2(hw);
> +	int ret;
> =20
>  	/*
>  	 * Read the config register so that the parent is properly mapped at
>  	 * registration time.
>  	 */
> -	return regmap_read(rcg->clkr.regmap, rcg->cmd_rcgr + CFG_REG,
> -			   &rcg->parked_cfg);
> +	ret =3D regmap_read(rcg->clkr.regmap, rcg->cmd_rcgr + CFG_REG,
> +			  &rcg->parked_cfg);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The force enable bit is only meant to be set while the RCG is
> +	 * parked or its parent is being switched, so drop whatever the
> +	 * bootloader left behind.  A force enabled RCG keeps running with
> +	 * all its branches off, and the clock framework can then turn off
> +	 * the parent PLL and wedge the GDSC that owns the RCG.
> +	 */
> +	return clk_rcg2_clear_force_enable(hw);
>  }
> =20
>  const struct clk_ops clk_rcg2_shared_floor_ops =3D {

[Severity: Medium]
Can clearing CMD_ROOT_EN without parking CFG_REG still leave the owning
GDSC exposed to wedging?

Neither clk_rcg2_shared_floor_ops nor clk_rcg2_shared_no_init_park_ops
sets .is_enabled, so clk_core_is_enabled() returns 0 for an unused clock.
clk_disable_unused_subtree() then skips clk_rcg2_shared_disable() and
leaves CFG_REG pointing at the bootloader's parent PLL instead of parking.

When the clock framework disables that parent PLL during
clk_disable_unused(), CFG_REG still selects the disabled PLL.  If the
owning GDSC later powers on and requests the RCG for housekeeping, the RCG
cannot toggle and the GDSC can still wedge.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213191459.2913=
4-1-zy349931@163.com?part=3D1
