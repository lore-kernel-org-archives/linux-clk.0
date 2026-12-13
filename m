Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182724;
	b=Tk7bkvunC+nejdIwusnQce58Euc6XiK8ec4diUpIdNPb+PCP3V/ekNjvDOgqFUJI+p6p
	 rdxEQSObJuIF5aBcpKXOebaucmeUiWvcOL96uXbUWHnd8IzBHzoafYyXl9qfiNI0jmoZS
	 4rZgBrcFQZIn8NGLMx2DpCBlRqGc8XV2vAOdFNdLiz5apChctoTnh1SUUUDyEA2F/m58/
	 C1Gfe+cJHQpQLe5ghmdV4nnQ4F3DsFh1+FDVD63AlyStH55KdI3cJB+hl2jbiSWY39VHb
	 962hEo1KalYv3wrei39Pl6/bDV8d86DSGYlgfwiZ1jFNu7ZcRciuDlquG2c9DSeuFZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4JbFjk05DIzgKuINloQR8+nl3KEBFrhMTS9ZsPFD0/4=;
	b=jxGPuYL/E4FjFue0LGcC3DRq4HX/1v6QD9gYsUIzDSGPcE/50gZLEYUhm0aF0FUNnBn2
	 CWOmP2MGqpope7cwZnfTvFmNf3pIkBog8qo2Rz1oCLp8toAaUqJNKTDVJYeqLuQ8KlYqu
	 cxrxL5CzO8X90yIdDCx0c2hNpTXHOwJA0wb7PNe1O1mwIcCxi/ZPeeQdRa4TYzUuzf5gv
	 kBBT6NlpbnDci4Rp62givHe6h6WYdJPTL9CoqFlXpMbKdUSFRct0sQ1xgYOY29KIp/lWY
	 tfXCAg7gKPQ4kAofGtMXm6zgvaufsgIOwwpL1NGNr8VCQ4DDoBbgd1E7+XbFFdkFZog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lbua/aoB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CECD606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 17:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbua/aoB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1256E1F01562;
	Sun, 13 Dec 2026 17:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182724;
	bh=4JbFjk05DIzgKuINloQR8+nl3KEBFrhMTS9ZsPFD0/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lbua/aoBXcnoA5rXBk7U4uRuJq7P83H5Q29FU9OWuO4Lrc2im4zamWNl2fq+BaMgA
	 ptyWUEppVLX3qPEE1t24ewKeL2hlo9N4IjZbalYw2vELDTp4l1zRI5s82Es/76k5jV
	 wGbNEZUFVyUtKyp4u9fuUrlJLjRLJla9SNRVlcGTcnG4mx+T5TUsAE3edW3B2UIJMV
	 CW9d7SNB4/IIq/sv9bOP0MeGN1MNLsq4LJ1Myhhf2aImZN+mZW45uH18zzaAtK4bl6
	 eaxWmQ8Q24koKvzIsJSb1lXl7MhvlijWW/B+EVSkYPb3EpOUlumRkXq4WpxibxfiCg
	 gFPFpenbL0pVw==
Message-ID: <sashiko-outbox-267077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: don't power up unprepared parents in
 clk_disable_unused
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213171658.25754-1-zy349931@163.com>
References: <20261213171658.25754-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 17:25:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: early return in clk_disable_unused_subtree() skips unused
  clocks
- [Low] clk: missing Fixes trailer referencing commit a4b3518d146f
--

commit 419f1f458313023e9dc731c201cdef62ffa2281b
Author: Yong Zhang <zy349931@163.com>

> clk: don't power up unprepared parents in clk_disable_unused
>
> clk_disable_unused_subtree() enables the parent of every clock with
> CLK_OPS_PARENT_ENABLE before checking whether the clock is unused.  If the
> parent is a PHY PLL that has not been initialised yet, the prepare fails
> and the matching disable then warns:
>
>   dsi0_phy_pll_out_dsiclk already disabled
>
> Skip the clock when its parent has not been prepared by anything: an
> unused clock cannot rely on that parent, and forcing it up during boot
> cleanup can fail.
>
> This change was developed with AI assistance: the analysis, initial patch
> text and the device testing were done with an AI coding assistant, and the
> submitter reviewed the result and takes responsibility for it.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
This looks like a bug fix for the CLK_OPS_PARENT_ENABLE handling in
clk_disable_unused_subtree().  Should this include:

  Fixes: a4b3518d146f ("clk: core: support clocks which requires parents en=
able (part 1)")

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f63967250573..34101c14d7f92 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -1547,8 +1547,17 @@ static void __init clk_disable_unused_subtree(stru=
ct clk_core *core)
>  	hlist_for_each_entry(child, &core->children, child_node)
>  		clk_disable_unused_subtree(child);
> =20
> -	if (core->flags & CLK_OPS_PARENT_ENABLE)
> +	if (core->flags & CLK_OPS_PARENT_ENABLE) {
> +		/*
> +		 * Do not power up a parent that nothing has prepared yet just
> +		 * to look at an unused clock.  This can hit a PHY PLL that is
> +		 * not initialised yet, and the clock is off anyway.
> +		 */
> +		if (!core->parent || !core->parent->prepare_count)
> +			return;
> +
>  		clk_core_prepare_enable(core->parent);
> +	}
> =20
>  	flags =3D clk_enable_lock();

[Severity: High]
Does this early return leave unused CLK_OPS_PARENT_ENABLE clocks enabled in
hardware?

A parent having prepare_count =3D=3D 0 does not mean the clock is off in ha=
rdware
at late_initcall_sync.  Bootloader- or reset-enabled gates with unprepared
parents, such as imx_clk_hw_gate4() clocks on i.MX7D/8M or i.MX93 gates on
always-on oscillators like osc_32k, will now be skipped and leak power.

This also regresses the case commit a4b3518d146f ("clk: core: support clocks
which requires parents enable (part 1)") was added for, where a bootloader
enabled a child gate and a probe briefly toggled its parent, leaving
parent->prepare_count =3D=3D 0.

In addition, !core->parent now skips parentless and orphan
CLK_OPS_PARENT_ENABLE clocks where clk_core_prepare(NULL) was previously a
no-op.

Finally, clk_unprepare_unused_subtree() in pass 2 does not mirror this chec=
k,
so it can unprepare ancestors or skipped children while the child gate is
still enabled in hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171658.2575=
4-1-zy349931@163.com?part=3D1
