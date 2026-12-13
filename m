Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200341;
	b=L9JekmIxRQCRgUlB0dvAhxfaHkKpvYI3jUfyjDGTl6vND7ol+27aABn6WHdH/78c2fje
	 zdNwaEbtq747rIY9m7bGF5sx0u3kkHWjp3IH23DXqGbBdeYCxIto55dVF0seJtXvJVs/H
	 nSmrKpDsrCocjOfY81Gm01UmRxqd5fCTjfhSbwxhStuC0UNC+6/ZpEDZm98d2lYvLB93H
	 z5cAGJx8pFQXI3xwkTKDPG2o1qnghktFBYSMw01gAAN4Ws/ghbkxEssBWsDhCVEKbxl42
	 FCmHobakVF355XFQ6+56mq9LGcY7hP+LsFDnsRwQmWNo1r1AE883VTIPRGAHgAxRfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pFO3fdhUVwcDxsUKOFVC6UnFUYfVGukdnT0ngxolssY=;
	b=cmAAbSA4ByJPSyoBx09LFFFkjFlOICYuDl5jm/e8wdSMfAPjBlaTQ7IKhcXOJOxVSfvc
	 A42vp3Kd0DgrlPMxpWrVupe0uBFJkfd5ysxvOA/559iDy8e7HRPtraSaLGk97+R4LcObK
	 +SUpRRefisX5waj6RX2DJIjZez0gRu/eIBIiDL55srcQVHkmIqZp1COK9pc+Lc8VDa2yH
	 pYg19caDpxbNbIGxfiMv4GoHj9+ELWQZh2wl9+CAeztAhK7nPujat3uKyV1nnCZDZ0Umy
	 TylTo82jj7wmr2R9VKxrjA6AW7SFaPLqazAT2ieAxbC0kYxGwjqQBIGvx9O4PRg8/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKCEuiGe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69EA606A32F
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 22:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKCEuiGe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74BBB1F00936;
	Sun, 13 Dec 2026 22:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797200340;
	bh=pFO3fdhUVwcDxsUKOFVC6UnFUYfVGukdnT0ngxolssY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKCEuiGeOB8QkrDYujnDP1kGd9Lnb3+o5464plecFnCpZX7I54zcaNbtGP6WEEeEX
	 667j1XkBbmQ8pp3WsEl7q7RMr58n5gZuR5D1AiYWS+Yyg8jrQBG6Wmy5jxiz7HLeb3
	 RI1kmsYuO3XbCuEsjSCt9KexK7or34U5e+XYbFF5ZbKnof//R8+MrgQ/ZqOSiPQ5cN
	 z2S5/cJpgsemecPwzqh8li+84apwzUp5/Lqxe6onIxXmB8WY0FafZmZ4509jAJ2j5a
	 eIN9AR99yfLS4DpRFkVfl7fyr9ZFqoKGrQGvU9j5aTS9AkXCbL2y3nQ0hhFhXF9B/5
	 bmUAw32ub75Ng==
Message-ID: <sashiko-outbox-267348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: skip used clocks before enabling their parents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213220818.13944-1-zy349931@163.com>
References: <20261213220818.13944-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 22:19:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: clk_disable_unused_subtree() wakes parents of non-gating
  unused clocks
- [Low] clk: commit message contradicts diff and omits error-handling
  change
- [Low] clk: missing Fixes trailer for commit a4b3518d146f
--

commit 92b46247293b30ed41bcf914b54f7be52529718a
Author: Yong Zhang <zy349931@163.com>

> clk: skip used clocks before enabling their parents
>
> clk_disable_unused_subtree() enables the parent of every clock with
> CLK_OPS_PARENT_ENABLE before it looks at the clock itself.  That wakes up
> parents of clocks that are still in use or that are explicitly ignored,
> which is not needed: those clocks are not touched at all.
>
> Move the software checks before the parent handling, so that only clocks
> that will really be looked at bring their parents up.  Clocks that are
> off in hardware are still handled as before.
>
> This matters for platforms whose unused clocks have parents that cannot
> be prepared at late_init, such as a DSI PHY PLL that has not been
> powered yet.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
Does the commit message accurately describe what this patch changes?

When core->enable_count is nonzero, clk_core_prepare() and clk_core_enable()
have already prepared and enabled core->parent, so the old code only
incremented refcounts rather than waking disabled parents of in-use clocks.

Also, the patch only skips clocks with core->enable_count or
CLK_IGNORE_UNUSED, so unused clocks without CLK_IGNORE_UNUSED still call
clk_core_prepare_enable(core->parent) on an unpowered parent.

Finally, the diff starts returning early when
clk_core_prepare_enable(core->parent) fails, avoiding an unbalanced
clk_core_disable_unprepare(core->parent), which is not mentioned here.

[Severity: Low]
This fixes the unconditional parent prepare/enable and unbalanced
disable/unprepare on failure in clk_disable_unused_subtree().  Should this
include:

  Fixes: a4b3518d146f ("clk: core: support clocks which requires parents en=
able (part 1)")

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f63967250573..3af01ab4981dd 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -1541,29 +1541,42 @@ static void __init clk_disable_unused_subtree(str=
uct clk_core *core)
[ ... ]
> +	if (core->enable_count || (core->flags & CLK_IGNORE_UNUSED)) {
> +		clk_enable_unlock(flags);
> +		return;
> +	}
> +
> +	clk_enable_unlock(flags);
> +
> +	if (core->flags & CLK_OPS_PARENT_ENABLE) {
> +		if (clk_core_prepare_enable(core->parent))
> +			return;
> +
> +		parent_on =3D true;
> +	}
> +
> +	flags =3D clk_enable_lock();
> +
> +	if (!core->enable_count && clk_core_is_enabled(core)) {
> +		/*
> +		 * some gate clocks have special needs during the
> +		 * disable-unused sequence.  call .disable_unused if
> +		 * available, otherwise fall back to .disable
> +		 */
>  		trace_clk_disable(core);
>  		if (core->ops->disable_unused)
>  			core->ops->disable_unused(core->hw);
>  		else if (core->ops->disable)
>  			core->ops->disable(core->hw);

[Severity: Medium]
Should this early return also skip clocks without .is_enabled or without
.disable_unused and .disable?

When core->ops->is_enabled is NULL, clk_core_is_enabled() returns
core->enable_count, which is already zero here, so the disable block never
runs after waking core->parent.  When both .disable_unused and .disable are
NULL, the block performs no hardware gate disable at all.

For example, Qualcomm DSI clock sources like disp_cc_mdss_pclk0_clk_src
(using clk_pixel_ops) set CLK_OPS_PARENT_ENABLE without CLK_IGNORE_UNUSED
and have no disable callbacks, so clk_disable_unused_subtree() still calls
clk_core_prepare_enable(core->parent) on an unpowered DSI PHY PLL.

That invokes dsi_pll_7nm_vco_prepare() at late_initcall_sync, writing
unpowered PHY registers and polling PLL lock, or resetting a PLL left on by
the bootloader.  Checking !core->ops->is_enabled ||
(!core->ops->disable_unused && !core->ops->disable) before enabling
core->parent avoids these unnecessary parent wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213220818.1394=
4-1-zy349931@163.com?part=3D1
