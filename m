Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194744;
	b=CNkTGKdAxK1HQ9PAzhhqfwu8tkpgLVkJxBY6yb52ioKMYBvp1sIxXvF347YfAvB6ODqZ
	 ebbVz3mHs/YkVluEOMhaErXjH2QANPy2GlQreymaV4U8A++ZdJ4Tzapel6sIm/HBOfNKO
	 hOHIaAHibDWSw7wu2OvztuK0yyF4snpBG7aXlgfIPdMRDrfBhuVGCoFJBC+VVyd53nr5W
	 BsmY+jT2qge53Q7Oi/ghOCGovWIPErtJ7banV58SwBkARtFoVE3K8cnlWWBBBCROjbeqS
	 MBhrWRndFKUYjgwOymYb6fKypsAkwTGCCwBdn/IqczviYL5jpuAuDvJOWiGFotEnZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7OvdJjHIdtTdISd4TvFR/41K/npJLg5fzdTxkiLhZO8=;
	b=sIbc08+pcVHNqMpjuzrUakA0euOE8zcUICD0bjDWzGRxFwBdub+2TnaC3nTMaxqSWUOR
	 Ofal+DToEROnLPkE+OTj4kbRxLBFg3h5mfk33/5+RR+k1T9fdF9+kiwy9D6jgQGAxgxS3
	 Pr4tBMd0QhesrZLBVekdIwWVvZO4n38LRGd9LOrFOqr866M3V3bywK8iSZGrn9+avzeLP
	 aldAxqHbTy5bcmY3ELji0zdCCpDFxU1a1rU2YF48RGi6MjqDoMQadT8XvNGYfTGbYzyFg
	 EKgKuxO4eRa95gkx8l57bM33iADMUr7AlqOTIv7/jBuL1e3ozzRxeAlVIgdc5VNqhtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q1dQ/qJn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4364260A2611
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 20:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1dQ/qJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9A81F0157E;
	Sun, 13 Dec 2026 20:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194744;
	bh=7OvdJjHIdtTdISd4TvFR/41K/npJLg5fzdTxkiLhZO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q1dQ/qJndGdVeC6NtMnJ2yAZpsQuVCYmqumnOZLg7oIaA7FD7BSHnmDhWW4hUJbyA
	 Ps7ogAVfRJb9mH5uvoD7R2zlqzhpa4cPsxocrDHet/Jw2rqBl9lNi7VKO1jJ6J+nCl
	 oSB4fbT04KmaspBXaqAuwiQNQ3plESVkhjU7lmwxN2fPqwTurieXre3dg9XEciImxn
	 3ksm06eyvSPWqfoVRsF5hbCCU3llWLZQQ2K5psLwjcemZLEELVpEgXJNtmVGYQYWAI
	 lYZRR20y4OmABCb209SNH3HdyRlST/pG6hkU9JcmHDToDAqDiHPeuh2RecNy7ld1Sn
	 fTXpYQA9hpP5Q==
Message-ID: <sashiko-outbox-267240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: clk-rcg2: park the no-init-park RCGs when
 they are unused
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213203348.26562-1-zy349931@163.com>
References: <20261213203348.26562-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 20:45:43 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] clk: qcom: clk_rcg2_is_enabled() breaks unused RCG parking in
  late_init
- [High] clk: qcom: .is_enabled breaks parked_cfg tracking in
  clk_rcg2_shared ops
- [High] clk: qcom: double-park in clk_rcg2_shared_disable() clobbers
  parked_cfg
- [Medium] clk: qcom: is_enabled race on CMD_ROOT_EN and CFG_REG in
  shared RCG ops
- [Low] clk: qcom: redundant disable_unused callback on
  shared_no_init_park_ops
- [Low] clk: qcom: missing Fixes trailer for commit 7b6dfa1bbe7f
--

commit 95e9953c9e8a39cf856ddc2347f5bef320a0edc9
Author: Yong Zhang <zy349931@163.com>

> clk: qcom: clk-rcg2: park the no-init-park RCGs when they are unused
>
> clk_rcg2_shared_no_init_park() only caches the configuration and leaves
> the RCG where the bootloader put it, which avoids changing the rate at
> registration time and the flicker that comes with it.  The drawback is
> that an RCG which is still running when the clock framework disables
> unused clocks can keep its configuration pointing at a parent PLL that
> is turned off afterwards, and the GDSC that owns the RCG can wedge when
> it tries to toggle it.
>
> Report the hardware state through .is_enabled and park the RCG from
> .disable_unused, so unused clocks are parked on the safe source at
> late_init while registration still leaves the rate untouched.
>
> Tested on the Xiaomi Pad 6S Pro (sm8550): the display comes up at the
> same rates as before, no RCG update failure is logged, and a clock that
> is still in use (the USB3 master RCG) is not parked.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
This looks like a bug fix for unused RCGs left unparked by
clk_rcg2_shared_no_init_park_ops.  Should this include:

  Fixes: 7b6dfa1bbe7f ("clk: qcom: gcc-sm8550: Don't park the USB RCG at re=
gistration time")

> diff --git a/drivers/clk/qcom/clk-rcg2.c b/drivers/clk/qcom/clk-rcg2.c
> index 9e3d7e5c81e50..97b4ba80b9226 100644
> --- a/drivers/clk/qcom/clk-rcg2.c
> +++ b/drivers/clk/qcom/clk-rcg2.c
> @@ -1586,6 +1586,8 @@ const struct clk_ops clk_rcg2_shared_no_init_park_o=
ps =3D {
>  	.init =3D clk_rcg2_shared_no_init_park,
>  	.enable =3D clk_rcg2_shared_enable,
>  	.disable =3D clk_rcg2_shared_disable,
> +	.disable_unused =3D clk_rcg2_shared_disable,

[Severity: Low]
Is .disable_unused needed when it points to the same function as .disable?

clk_disable_unused_subtree() already falls back to core->ops->disable()
when .disable_unused is NULL.

> +	.is_enabled =3D clk_rcg2_is_enabled,

[Severity: High]
Does wiring .is_enabled to clk_rcg2_is_enabled() break unused RCG parking
in late_initcall?

clk_disable_unused_subtree() disables child branches in post-order before
checking clk_core_is_enabled() on the parent RCG.  Shared RCGs rely on
branch feedback to keep CMD_ROOT_OFF clear, so once the last child branch
is disabled, clk_rcg2_is_enabled() returns 0 and skips parking.

Conversely, when an always-on or ignored child branch keeps CMD_ROOT_OFF
at 0 while enable_count is 0, clk_disable_unused_subtree() parks CFG_REG
onto XO underneath the active branch.

In dispcc-eliza.c, disp_cc_mdss_mdp_clk_src feeds the always-on
disp_cc_mdss_mdp_clk, so parking it here can also re-expose the stall
fixed by commit 2ef00630c5c0 ("clk: qcom: dispcc-eliza: Fix
disp_cc_mdss_mdp_clk_src RCG stall on Eliza EVK").

[Severity: High]
Can adding .is_enabled break rcg->parked_cfg tracking in the
clk_rcg2_shared callbacks?

Other shared RCG ops omit .is_enabled so clk_hw_is_enabled() returns
core->enable_count, telling the shared ops whether to use rcg->parked_cfg
or live CFG_REG.  Polling hardware CMD_ROOT_OFF breaks that invariant
whenever hardware state disagrees with enable_count.

For example, when clk_prepare() is followed by a reparenting
clk_set_rate(), __clk_set_parent_before() enables the RCG without child
branches, so CMD_ROOT_OFF goes back to 1 after clk_rcg2_shared_enable()
clears force-enable.

__clk_rcg2_shared_set_rate() then updates only parked_cfg, and
__clk_set_parent_after() immediately calls clk_rcg2_shared_disable(),
which reads the unchanged hardware CFG_REG back into parked_cfg and drops
the requested parent and divider.

On a boot-active RCG (enable_count =3D=3D 0, CMD_ROOT_OFF =3D=3D 0), calling
clk_set_rate() before clk_prepare_enable() takes the live hardware path
instead of updating parked_cfg, risking an update_config() timeout and
silently reverting to stale parked_cfg on the next enable.

Finally, when software-parked while an active branch keeps CMD_ROOT_OFF
clear, clk_rcg2_shared_get_parent() and clk_rcg2_shared_recalc_rate() read
XO from live CFG_REG instead of rcg->parked_cfg.

[Severity: High]
Will clk_disable_unused_subtree() double-park an already-parked RCG and
clobber rcg->parked_cfg?

If a consumer configures, enables, and disables an RCG whose always-on
child branch keeps CMD_ROOT_OFF at 0 (such as disp_cc_mdss_mdp_clk_src in
dispcc-eliza.c), the first clk_rcg2_shared_disable() saves the PLL config
in rcg->parked_cfg and writes safe_src_index to CFG_REG.

When clk_disable_unused_subtree() runs, enable_count is 0 while
clk_rcg2_is_enabled() still returns true, so clk_rcg2_shared_disable()
runs again and reads safe_src_index into rcg->parked_cfg.  The next
clk_enable() then restores XO instead of the configured PLL rate.

[Severity: Medium]
Does polling CMD_ROOT_OFF in clk_rcg2_is_enabled() introduce a race on
CMD_ROOT_EN and CFG_REG between enable_lock and prepare_lock callers?

Previously, clk_hw_is_enabled() checked core->enable_count, which stayed 0
throughout clk_rcg2_shared_disable() and clk_rcg2_shared_enable().  Now
both functions assert CMD_ROOT_EN via clk_rcg2_set_force_enable(), making
clk_hw_is_enabled() return true while holding only enable_lock:

CPU0 (prepare_lock)              CPU1 (enable_lock)
clk_change_rate()                clk_core_disable_lock()
                                   clk_rcg2_shared_disable()
                                     clk_rcg2_set_force_enable()
  __clk_rcg2_shared_set_rate()
    clk_hw_is_enabled() =3D=3D 1
    clk_rcg2_shared_force_enable_clear()
      write CFG_REG/CMD_UPDATE       write safe_src_index/CMD_UPDATE
                                     clk_rcg2_clear_force_enable()
                                     <-- races on CMD_ROOT_EN/CFG_REG

CPU1 can clear CMD_ROOT_EN during CPU0's update_config() (triggering WARN
and -EBUSY), or CPU0 can unpark CFG_REG right before clk_core_disable()
turns the parent off.  A concurrent recalc_rate or get_parent can also
read the transient safe_src_index from CFG_REG instead of parked_cfg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203348.2656=
2-1-zy349931@163.com?part=3D1
