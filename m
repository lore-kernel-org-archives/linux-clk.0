Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200617;
	b=MG6HmJw1/YRiM38C8JVaZ43ymrFrUtTNy7wKtJ/EuLUx+9HinhNXPP12m6tGf0LTYqWl
	 aZA14Y0qL6wEZY6wiQv/ZksT5EBOvaFcRtX6uaGQ0+jmhKcwk8IAg8m2qnw/C5CpiDr5i
	 F+fS89xf0PZm41sKTQFwHpHLymwSDMNXBjGnOhpRbzIxpNvtMB2Ue4qn0ysg9gwgyaIEI
	 GuS+XC5DPfKOaXLYrqLiXBY+vD6/GusasTd8DPEwjEUHso3Pb5k+K684DhSrZJuZEdvpv
	 2sH7pumqybxWEsvMt19ck2ocsSzbQERlxoY2fW1/pjkKo33/02Y5K2W+17xh1Fh/Kag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0cYgosuGE0OlTe1lrZ3GRi92CqFfXv0xe1UIDosSqVk=;
	b=Xpdm0bysReX/txuYCc8HtDQKDjA+he6z9EGBQFyH+lIWhbsdFIXhrR1YH7FgDCaPluSZ
	 2U3XaLpl9CyePYExStNSi2iAOpAXqX06OUXaDtqbRri13tBAEMpHjDwroeo12SFJjcV2i
	 241n5dijFMgE8lLs9KUYZ+qXXcGyfI7tdfbMQex//tz3KyvWmw0yvWSUwFpcDoOFswQvo
	 kc4sUfLp66zRClV0eDNW6fAmZUXEKmmA5tPlg5KkLC2LM6sSo050468u0PHNeoPMuYsjp
	 3kGWm9v+sSD2NDFBY0J0naSa6LxfnYNyev2TraHm5rZYPw7o8rSTXjWQUFtFTUhnmCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1mVkjk2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9974F606A331
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 22:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1mVkjk2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F68C1F01568;
	Sun, 13 Dec 2026 22:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797200617;
	bh=0cYgosuGE0OlTe1lrZ3GRi92CqFfXv0xe1UIDosSqVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N1mVkjk2+GdJeLWqBPAryNHCyAm3ZGqWTJBd3g0VvTwX5eVdM46InrPeM87yt2sOk
	 ECwfR8/Ep1vLcbfCk2EO1jyQ5RelCuCArw93PvPt/BxLSBSaQ0RlnVjj8fxLBY9C7A
	 UOhpBhfAcV4Fb19CpgDt0iOk8sEyT2dt0xe5xFnKXIJPuHydO2B6Xqq0QYvISx/73T
	 Y8MRSGUemNmfpz7rFtaIm6ujM6sX5kWD8lAjVpM8B/HUdReG2ZEOKsA0Vvs2fu4kSY
	 ZqCGVJUYN5J1GCf2GqScdrzfzSd1ovi+LW0G8bcX3PMcCqVbED9IJ5uV9C6aXuM4K8
	 I/E2ydPXM4vMQ==
Message-ID: <sashiko-outbox-267350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] clk: qcom: dispcc-sm8550: enable byte/pixel RCG
 parents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213220822.14035-1-zy349931@163.com>
References: <20261213220822.14035-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 22:23:36 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] clk: qcom: dispcc-sm8550: CLK_OPS_PARENT_ENABLE breaks DSI
  probe reparenting
- [High] clk: qcom: dispcc-sm8550: AB-BA deadlock on prepare_lock and
  mdss RPM
- [Medium] clk: qcom: dispcc-sm8550: CLK_IGNORE_UNUSED fails to protect
  DSI PLLs
- [Medium] clk: qcom: dispcc-sm8550: clk_unregister() triggers CCF WARNs
  on PHY unbind
- [Medium] clk: qcom: dispcc-sm8550: race on DSI PLL state in
  clk_disable_unused()
- [Medium] clk: qcom: dispcc-sm8550: 5 ms atomic busy-waits under
  prepare_lock
--

commit 81e373a615dfa5826040b585c010f167678d3f7f
Author: Yong Zhang <zy349931@163.com>

clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents

This commit adds CLK_OPS_PARENT_ENABLE and CLK_IGNORE_UNUSED to the four
DSI byte and pixel RCGs in dispcc-sm8550 so their parent clocks are
enabled around rate updates and skipped by clk_disable_unused().

> diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-s=
m8550.c
> index 030fc7ef1fbff..cc668097aa3a3 100644
> --- a/drivers/clk/qcom/dispcc-sm8550.c
> +++ b/drivers/clk/qcom/dispcc-sm8550.c
> @@ -308,7 +308,8 @@ static struct clk_rcg2 disp_cc_mdss_byte0_clk_src =3D=
 {
>  		.name =3D "disp_cc_mdss_byte0_clk_src",
>  		.parent_data =3D disp_cc_parent_data_2,
>  		.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_2),
> -		.flags =3D CLK_SET_RATE_PARENT,
> +		.flags =3D CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
> +			 CLK_IGNORE_UNUSED,
>  		.ops =3D &clk_byte2_ops,
>  	},
>  };

[Severity: High]
Does adding CLK_OPS_PARENT_ENABLE break probe-time DSI clock reparenting
when an RCG is not already pre-parented by the bootloader?

Unlike SM8750 (0acf9e65a47d ("clk: qcom: dispcc-sm8750: Fix setting rate
byte and pixel clocks")), where dsi_link_clk_set_rate_6g_v2_9() reparents
the RCGs after msm_dsi_phy_enable(), SM8550, SM8650, and SAR2130P rely on
assigned-clock-parents in DT because dsi_link_clk_set_rate_6g() never
calls clk_set_parent().  During platform_probe(), of_clk_set_defaults()
reparents all four RCGs before msm_dsi_phy_enable() powers or configures
the DSI PHY.

If an RCG starts on bi_tcxo (such as a cold boot without splash),
__clk_set_parent_before() calls clk_core_prepare_enable() on the unpowered
DSI PHY PLL and discards the error.  dsi_pll_7nm_vco_prepare() then times
out with -ETIMEDOUT while leaking pll_enable_cnt and leaving
REG_DSI_7nm_PHY_CMN_PLL_CNTRL set, __clk_set_parent_after() triggers
already-disabled and already-unprepared WARNs, and clk_rcg2_set_parent()
fails with -EBUSY, leaving the DSI link clocks permanently on bi_tcxo.

[Severity: Medium]
Is CLK_IGNORE_UNUSED effective at stopping clk_disable_unused() from
touching the DSI PHY PLLs?

Neither clk_byte2_ops nor clk_pixel_ops implements disable or unprepare
callbacks, and clk_disable_unused_subtree() prepares and unprepares
core->parent around the CLK_IGNORE_UNUSED check:

drivers/clk/clk.c:clk_disable_unused_subtree() {
    ...
	if (core->flags & CLK_OPS_PARENT_ENABLE)
		clk_core_prepare_enable(core->parent);

	flags =3D clk_enable_lock();

	if (core->enable_count)
		goto unlock_out;

	if (core->flags & CLK_IGNORE_UNUSED)
		goto unlock_out;
    ...
unlock_out:
	clk_enable_unlock(flags);
	if (core->flags & CLK_OPS_PARENT_ENABLE)
		clk_core_disable_unprepare(core->parent);
}

When the display driver has not yet enabled the DSI link clock, a
bootloader-enabled DSI PHY PLL has prepare_count =3D=3D 0 despite its own
CLK_IGNORE_UNUSED flag.  clk_disable_unused_subtree() then runs
dsi_pll_7nm_vco_prepare() and dsi_pll_7nm_vco_unprepare(), pulsing PHY
digital reset and shutting down the live display PLL (or hitting a lock
timeout and refcount WARNs if the PHY is off).

[Severity: Medium]
Can unbinding msm_dsi_phy or unloading the msm module trigger CCF refcount
WARNs during clk_unregister()?

devres unregisters dsi{0,1}_phy_pll_out_{dsiclk,byteclk} before
dsi{0,1}vco_clk.  clk_unregister() swaps their ops to clk_nodrv_ops (whose
prepare returns -ENXIO) before reparenting child RCGs to NULL via
clk_core_set_parent_nolock().

With CLK_OPS_PARENT_ENABLE, __clk_set_parent_before() calls
clk_core_prepare_enable(old_parent) and discards the -ENXIO error after
recursing into dsi_pll_7nm_vco_prepare() on the powered-off PHY.
__clk_set_parent_after() then calls clk_core_disable_unprepare(old_parent)
with zero refcounts, firing already-disabled and already-unprepared WARNs.

[Severity: High]
Could CLK_OPS_PARENT_ENABLE cause an ABBA deadlock between CCF
prepare_lock and mdss runtime PM during mdss_dsi probe?

dsi_phy->dev is a runtime-PM child of mdss->dev, and all DSI PHY clocks
are registered with runtime PM enabled.  When of_clk_set_defaults()
reparents BYTE0 and then PCLK0 back-to-back, suspending dsi_phy->dev at
the end of BYTE0 queues an async suspend of mdss->dev on pm_wq that can
overlap the PCLK0 reparenting:

CPU0                              CPU1 (pm_wq)
----                              ----
lock(prepare_lock)
                                  mdss->dev =3D RPM_SUSPENDING
wait(mdss->dev.power.wait_queue)
                                  lock(prepare_lock)

 *** DEADLOCK ***

CPU0: of_clk_set_defaults() -> clk_set_parent() ->
      __clk_set_parent_before() -> clk_pm_runtime_get() ->
      pm_runtime_resume_and_get(dsi_phy->dev) -> rpm_resume(mdss->dev)
CPU1: rpm_suspend(mdss->dev) -> mdss_runtime_suspend() ->
      msm_mdss_disable() -> clk_bulk_disable_unprepare()

CPU0 holds global prepare_lock while waiting uninterruptibly for
mdss->dev to finish suspending, while CPU1 blocks on prepare_lock inside
mdss_runtime_suspend(), permanently hanging boot.

[Severity: Medium]
Can clk_disable_unused() race with deferred DSI PHY bring-up on
pll->pll_enable_cnt and PHY control registers?

With CLK_OPS_PARENT_ENABLE, clk_disable_unused_subtree() invokes
dsi_pll_7nm_vco_prepare() and dsi_pll_7nm_vco_unprepare() without
serializing against msm_dsi_phy_enable():

CPU0                              CPU1
clk_disable_unused_subtree()
  dsi_pll_7nm_vco_prepare()
    dsi_pll_enable_pll_bias()
    /* pll_enable_cnt: 0 -> 1 */
                                  msm_dsi_phy_enable()
                                    dsi_7nm_phy_enable()
                                      pll_enable_cnt =3D 1  <-- clobbers
                                      writel(0, CMN_PLL_CNTRL)
  dsi_pll_7nm_vco_unprepare()
    dsi_pll_disable_pll_bias()
    /* pll_enable_cnt: 1 -> 0 */  <-- powers down active PLL bias

Because dsi_7nm_phy_enable() resets pll_enable_cnt to 1 (and writes
REG_DSI_7nm_PHY_CMN_CTRL_0 without pll_enable_lock), the subsequent
dsi_pll_7nm_vco_unprepare() drops pll_enable_cnt to 0 and clears
DSI_7nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB mid-bring-up, breaking DSI enable
and causing later bias-disable underflows.

[Severity: Medium]
Will this introduce 5 ms atomic busy-waits per RCG while holding the
global CCF prepare_lock during boot?

Whenever a DSI PHY PLL is unpowered or unconfigured during
of_clk_set_defaults() or clk_disable_unused(), dsi_pll_7nm_vco_prepare()
calls dsi_pll_7nm_lock_status(), which runs readl_poll_timeout_atomic()
with a 5 ms timeout.  Across the byte and pixel RCGs (up to 40 ms on
dual-DSI), these non-sleeping busy-waits hold prepare_lock and stall
concurrent driver probes and clock operations during boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213220822.1403=
5-1-zy349931@163.com?part=3D1
