Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621579;
	b=C8EILVfZ0GzC+pDZn9MDLuEKbbhVJeez9OrJ5kOrubQMOjr5vOvG/gI/fEPT3afaHC8n
	 is8p4GRrqHMBKgSdrri5Nu/E5d8QX/FTYTEA2NfBCtMz0+wuRIFgy7iJ+72xfirxddtat
	 YkefRItDAFqUXpMXdnKRxlKQK6RO+arKNJiw+k/G37ihDnPyRcVSk3d02UYh93YJUd44A
	 1aRh6TAsi6RKWYAC1pziSdbd2Kl9WUxoSXsxYzgDyx2FfuYf6q5gtPIC+A3Yl3YuxQyu0
	 44BOwghc/rxaRQL2PGteEDcaR8EMUrUhNvlbs7RbXtp4iTsWAqCVOF2rHKE7eHo6KJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OuaeBEK9svKZRvXAXXYHnmdFZqum4vXsalcSIymkQpM=;
	b=d6caakMxpk7BwCHxX2IHzBtnYLbuTJ5BS4vbuQV3HOdwvtTAQDL+Oa6m2Rhnw56/ZTfB
	 QnymZlDzxMI8jYfzFK8OQROxTeHY44OE+039y3qHNWaTRtGnWzlQmkQskDM8zg2Q8tp4v
	 9viTDnED2UUYWN+MBcB90d4LSyS0lbZgKWk+NvNvloujvNTBUfBFiIXZC7b0hzWH9JLdx
	 /ZBxBoRJTN9ZhqpNE9sgQ1wnxgE0NGMu7TxZaiU8AO/klV4vmGHlM5A1JIVnKq9dL+qVw
	 WT0RQMg+M9AuUNScDOT+qak+tM21kmWoMB6fYBI+bQgNY8qnM8hcqnq6miDqmtzZCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELO5aVCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA0B60A2610
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELO5aVCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E7A1F000D9;
	Fri, 18 Dec 2026 19:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621579;
	bh=OuaeBEK9svKZRvXAXXYHnmdFZqum4vXsalcSIymkQpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ELO5aVCnePShUx/bdMNkyFGJ6UxUW+f4alIdrwj4OYcqq2dm6/gBqAmzo5YGPgMG1
	 FaHbBSB1Naoo5bV+WK+2qXZCdEl9sn0PYIn3Ktyx7DiFyj5Z68uREAE6IenHhxWG3v
	 B8RIF1U7ckXMtpbnEKHaIUAeHKExyV710kEylWsQ+Ou1vnwFOSMcu2NdJao61+EjM0
	 cF+o67aFrUIQ3fNx/WLJhStkHsFqqUuEVp3Ww+FkLnJ5rH/fqzWf/X92vISZVQyGXt
	 RaKqSZaKay4pjcJGPQA05mbP3eMsC99P/ajgEjqTtdxHBnBCukt+/zCO0Jk+uef1Ow
	 3IXy9QE46NVXg==
Message-ID: <sashiko-outbox-278496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] clk: report a refused parent switch from
 clk_set_rate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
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
Date: Fri, 18 Dec 2026 19:19:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: wrong ABORT_RATE_CHANGE and silent rate update on
  partial failure
- [Medium] clk: __clk_recalc_rates() corrupts cached rate on runtime PM
  failure
- [Low] clk: wrong Fixes trailer for runtime PM failure in
  clk_change_rate()
--

commit 2125a02a46c8d3066f3c34b829513c68aa52b026
Author: Jerome Brunet <jbrunet@baylibre.com>

> clk: report a refused parent switch from clk_set_rate()
>
> The hardware can refuse a parent switch during a rate change. In this
> case, clk_change_rate() continues as if the clock has the new parent,
> and clk_set_rate() returns 0. A failure of clk_pm_runtime_get() is also
> silent. In the two cases, the notifiers that got PRE_RATE_CHANGE get
> POST_RATE_CHANGE for a change that did not occur, or get no other event.
>
> Return the first error from clk_change_rate(). The clock that cannot
> change and the clocks below it get ABORT_RATE_CHANGE. The remaining part
> of the plan is still applied, and the rates are then recalculated.
>
> The parent that CLK_OPS_PARENT_ENABLE enables is now released before the
> clock is gated again. This has no effect on the hardware, because an
> enabled clock keeps its parent enabled.
>
> Fixes: 71472c0c06cf ("clk: add support for clock reparent on set_rate")
> Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

[Severity: Low]
Commit 9a34b45397e5 ("clk: Add support for runtime PM") did not touch
clk_change_rate().  The silent clk_pm_runtime_get() return in
clk_change_rate() was introduced later, so should the second Fixes tag be:

  Fixes: 588fb54b0cc5 ("clk: Manage proper runtime PM state in clk_change_r=
ate()")

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 16ca51eae7507..816a1d4dac6fc 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -2549,14 +2574,27 @@ static void clk_change_rate(struct clk_core *core)

[ ... ]

> +abort:
> +	clk_propagate_rate_change(core, ABORT_RATE_CHANGE);
> +
> +	return ret;
>  }

[Severity: Medium]
Can this send ABORT_RATE_CHANGE to clocks whose rate actually changed,
leaving their notifiers out of sync with the hardware?

If an ancestor under top has already been reprogrammed and a descendant
fails clk_pm_runtime_get(), that descendant subtree is now running at a
new rate.  This path sends ABORT_RATE_CHANGE to it, and
clk_core_set_rate_nolock() then calls __clk_recalc_rates(top, false, 0).

Because msg is 0, __clk_recalc_rates() updates core->rate without firing
POST_RATE_CHANGE.  Notifier consumers such as peripheral drivers then keep
timings configured for the old rate while the clock runs at the new one.

> @@ -2629,7 +2667,14 @@ static int clk_core_set_rate_nolock(struct clk_cor=
e *core,
>  	}
> =20
>  	/* change the rates */
> -	clk_change_rate(top);
> +	ret =3D clk_change_rate(top);
> +
> +	/*
> +	 * A clock that refused to move sits below a parent this change may
> +	 * have reprogrammed, so its rate is not the one cached anymore.
> +	 */
> +	if (ret)
> +		__clk_recalc_rates(top, false, 0);
> =20
>  err:
>  	clk_pm_runtime_put(core);

[Severity: Medium]
Does __clk_recalc_rates() corrupt cached rates when clk_change_rate()
fails in clk_pm_runtime_get()?

Inside __clk_recalc_rates(), clk_recalc() falls back to parent_rate (or 0
for a root clock) if runtime PM resume fails:

drivers/clk/clk.c:clk_recalc() {
	unsigned long rate =3D parent_rate;

	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
		rate =3D core->ops->recalc_rate(core->hw, parent_rate);
		clk_pm_runtime_put(core);
	}
	return rate;
}

When a runtime-PM-backed clock fails clk_pm_runtime_get() in
clk_change_rate(), clk_recalc() fails the same check, skips recalc_rate(),
and overwrites core->rate with raw parent_rate or 0, propagating that bogus
rate to all descendants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-ra=
nge-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D4
