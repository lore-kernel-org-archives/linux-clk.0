Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732310;
	b=Eru0wZOUAqg2sYk5+0MVUu4rgtKcRm6C6l68cnb4HR/lQAco7amPNBVfRqJMe76C/+5N
	 UqhfGQFeR6jcynT9rksHnQtPYOIoRwwG797UbOXaggzVyKTsaDTR0qbD92jY95xKlrKKJ
	 kMx8UKc5JXrN1UHVfx1P1uab+8A2/hghc23PRC0FPMCUOp5SGjFwa5BwhyYMT1umFzIvf
	 r/biKG9hY0ReJPUdeg0iOatJvVMHA/zvR2whH4MFm9JWJuq0bx8mwF8PVAmBBjqyTGblR
	 /Su3go0yqcXcP0nINYnGpAJelMhpJrrnoS+Y7Pnkh5GqOgCGKtZqb85zEImk8VoA1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e0l+2JTeF/AXKwcy25r16zBAOZpvc6fSXOom+hwUf5M=;
	b=EcWNv3azkUMgr7K+Q651IVDKmi+Hcnn+s12XKHgQDOCmnujsjcWxPII9HjMrgRNzyQSb
	 NXEJ+TddaeWZdfyXZ1BplowXf3Af8b6vpY7u1CQkku4ur9jurjNng8FhqTKYzM+/RiVdS
	 0RgkuQQwej0Y2FugNWptuM5X6HHWSmJ0L1vvRuRGRcM8wE7TSOwkRRgb31erpAVhpqyma
	 YO4VEdzJ9rnAxgfuYozJUGI/8rpCfOpAego/ilu6bRXY/atgD0O8WubXFnvXPRi3nNLU0
	 NQBr0VCnoekwEfbkpDNzQ22KzML8qHsmMhnLQIPau8Hlm8mKiWSo82WHR6u/quUz0DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzu+28lU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962B9606A333;
	Tue,  8 Dec 2026 12:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzu+28lU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210A81F0092B;
	Tue,  8 Dec 2026 12:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732310;
	bh=e0l+2JTeF/AXKwcy25r16zBAOZpvc6fSXOom+hwUf5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mzu+28lUM4UY13+tdB9hhcJf+fSpfQQ4wwxAYjfudD/J53VFfaUlLHQSmb5QNh7yV
	 kjhFOy3s8raLLqtusxx2iFiXf9O2IIcOPZa+tOnZBPaq4iReTvJC3ckM/sdpSR5rEt
	 sKTHL9EwyTBjgs/UOQhl7vGJ90kfu7xtPwDjkXg3PJsMl0nWQ5kqV0kpyGq5k/XfIe
	 jZZwtYCu9oeomhrA5we+0MBtKmKTMCrXoMRoOBCKwwdICUqyLA4afnPzffaTYlBmFb
	 ulpQFf9gnnuoVV0bUQCFFca/YQ4TirvaEqZElJ/b2DjhGFZTVWVcvT1DnU2tDdRJ0p
	 WbiGaCcBzDW2g==
Message-ID: <sashiko-outbox-256440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-topic-sm8650-el2-clks-v3-2-04b203eaaed8@linaro.org>
References: <20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org>
 <20261208-topic-sm8650-el2-clks-v3-2-04b203eaaed8@linaro.org>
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
Date: Tue, 08 Dec 2026 12:18:29 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] clk: qcom: lpassaudiocc-sm8650 TX MCLK branches parented to WSA
  CDIV
- [High] clk: qcom: AB-BA deadlock between prepare_lock and pm_clk in
  lpassaudiocc
- [High] clk: qcom: unclocked GDSC access in lpass_aon_cc when
  runtime-suspended
- [Medium] clk: qcom: pm_clk_add() in lpass_cc_sm8650_probe() swallows
  clk_get() errors
- [Medium] clk: qcom: cross-device parent_hws in lpassaudiocc-sm8650
  causes UAF
- [Medium] clk: qcom: devm_pm_runtime_enable() called before
  devm_pm_clk_create()
- [Medium] clk: qcom: wrong LUCID_OLE odd post-div encoding in
  lpasscorecc-sm8650
--

commit 537dbd5f66c150c0a9310bb9958f003c75f21dd5
Author: Neil Armstrong <neil.armstrong@linaro.org>

clk: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the SM8650 LPASS HM, core, audio, and AON clock controller
drivers so Linux can manage LPASS clocks and power domains without ADSP
firmware.

> diff --git a/drivers/clk/qcom/lpassaudiocc-sm8650.c b/drivers/clk/qcom/lp=
assaudiocc-sm8650.c
> new file mode 100644
> index 0000000000000..e853a7e742de5
> --- /dev/null
> +++ b/drivers/clk/qcom/lpassaudiocc-sm8650.c
> @@ -0,0 +1,766 @@

[ ... ]

> +static struct clk_branch lpass_audio_cc_codec_mem_clk =3D {
> +	.halt_reg =3D 0x2e000,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x2e000,
> +		.enable_mask =3D BIT(0),
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "lpass_audio_cc_codec_mem_clk",
> +			.parent_hws =3D (const struct clk_hw*[]){
> +				&lpass_aon_cc_audio_hm_h_clk.clkr.hw,
> +			},
> +			.num_parents =3D 1,
> +			.flags =3D CLK_SET_RATE_PARENT,
> +			.ops =3D &clk_branch2_ops,
> +		},
> +	},
> +};

[Severity: Medium]
Can referencing &lpass_aon_cc_audio_hm_h_clk.clkr.hw directly in parent_hws
cause a use-after-free?  The same pattern is repeated in
lpass_audio_cc_codec_mem0_clk through lpass_audio_cc_codec_mem3_clk.

lpass_aon_cc_audio_hm_h_clk is registered by the separate
lpass_aon_cc_sm8650_driver platform device, whereas parent_hws is only valid
for parents internal to the same clock controller.  If lpass_aon_cc-sm8650 =
is
unbound while lpass_audio_cc-sm8650 stays bound (for example under
fw_devlink=3Doff or fw_devlink=3Dpermissive), clk_unregister() frees
lpass_aon_cc_audio_hm_h_clk's struct clk_core without clearing hw->core.

On the next clock registration anywhere in the kernel,
clk_core_reparent_orphans_nolock() calls clk_core_fill_parent_index(), which
reloads the dangling entry->hw->core and links the orphaned codec_mem clocks
into the freed struct clk_core.  Using parent_data (via DT clocks or .name)
avoids caching hw directly so lookup goes through structures cleaned up by
clk_unregister().

[ ... ]

> +static struct clk_branch lpass_audio_cc_tx_mclk_wsa_clk =3D {
> +	.halt_reg =3D 0x2a0f4,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x2a0f4,
> +		.enable_mask =3D BIT(0),
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "lpass_audio_cc_tx_mclk_wsa_clk",
> +			.parent_hws =3D (const struct clk_hw*[]){
> +				&lpass_audio_cc_cdiv_wsa_mclk_div_clk_src.clkr.hw,
> +			},
> +			.num_parents =3D 1,
> +			.flags =3D CLK_SET_RATE_PARENT,
> +			.ops =3D &clk_branch2_ops,
> +		},
> +	},
> +};
> +
> +static struct clk_branch lpass_audio_cc_tx_mclk_rx_clk =3D {
> +	.halt_reg =3D 0x2c0e0,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x2c0e0,
> +		.enable_mask =3D BIT(0),
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "lpass_audio_cc_tx_mclk_rx_clk",
> +			.parent_hws =3D (const struct clk_hw*[]){
> +				&lpass_audio_cc_cdiv_wsa_mclk_div_clk_src.clkr.hw,
> +			},
> +			.num_parents =3D 1,
> +			.flags =3D CLK_SET_RATE_PARENT,
> +			.ops =3D &clk_branch2_ops,
> +		},
> +	},
> +};
> +
> +static struct clk_branch lpass_audio_cc_tx_mclk_wsa2_clk =3D {
> +	.halt_reg =3D 0x2d00c,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x2d00c,
> +		.enable_mask =3D BIT(0),
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "lpass_audio_cc_tx_mclk_wsa2_clk",
> +			.parent_hws =3D (const struct clk_hw*[]){
> +				&lpass_audio_cc_cdiv_wsa_mclk_div_clk_src.clkr.hw,
> +			},
> +			.num_parents =3D 1,
> +			.flags =3D CLK_SET_RATE_PARENT,
> +			.ops =3D &clk_branch2_ops,
> +		},
> +	},
> +};

[Severity: High]
Should these three TX MCLK branches be parented to
lpass_aon_cc_cdiv_tx_mclk_div_clk_src instead of
lpass_audio_cc_cdiv_wsa_mclk_div_clk_src?

Because all three set CLK_SET_RATE_PARENT and BRANCH_HALT, clk_set_rate()
reprograms lpass_audio_cc_wsa_mclk_clk_src instead of
lpass_aon_cc_tx_mclk_clk_src.  Calling clk_prepare_enable() also leaves the=
ir
TX MCLK root clock off, causing clk_branch2_enable() to time out with a WARN
and -EBUSY whenever lpass_aon_cc_tx_mclk_clk is not independently enabled.

[ ... ]

> +static struct gdsc lpass_aon_cc_lpass_audio_hm_gdsc =3D {
> +	.gdscr =3D 0x11090,
> +	.pd =3D {
> +		.name =3D "lpass_aon_cc_lpass_audio_hm_gdsc",
> +	},
> +	.pwrsts =3D PWRSTS_OFF_ON,
> +	.flags =3D RETAIN_FF_ENABLE,
> +};

[Severity: High]
Can gdsc_enable() and gdsc_disable() access lpass_aon_cc_lpass_audio_hm_gdsc
while lpass_aon_cc is runtime-suspended and unclocked?

At the end of lpass_cc_sm8650_probe(), pm_runtime_put_sync() suspends
lpass_aon_cc and calls clk_disable_unprepare() on its iface clock
(lpass_core_cc_core_clk).  Because lpass_core_cc_sm8650_desc sets .use_rpm =
=3D
true, unpreparing lpass_core_cc_core_clk suspends lpass_core_cc and collaps=
es
LPASS_CORE_HM_GDSC.

lpass_aon_cc has no power-domains property of its own, so
lpass_aon_cc_lpass_audio_hm_gdsc has no parent genpd, and neither the genpd
core nor gdsc_enable()/gdsc_disable() runtime-resumes lpass_aon_cc.  When
of_genpd_sync_state(), genpd_power_off_unused(), or codec macro teardown
toggles this GDSC, register 0x11090 is accessed without the iface clock or
LPASS_CORE_HM_GDSC active, risking a bus hang or SError.

[ ... ]

> +static int lpass_cc_sm8650_probe(struct platform_device *pdev,
> +				 const struct qcom_cc_desc *desc)
> +{
> +	int ret;
> +
> +	ret =3D devm_pm_runtime_enable(&pdev->dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_pm_clk_create(&pdev->dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does calling devm_pm_runtime_enable() before devm_pm_clk_create() open a
use-after-free on struct pm_subsys_data during unbind?

Devres actions run in LIFO order, so pm_clk_destroy() frees
dev->power.subsys_data (which has refcount 1 on lpass_aon_cc since it has no
power-domains) before pm_runtime_disable() runs __pm_runtime_barrier().  If=
 a
consumer still holds a struct clk reference and triggers runtime PM while
teardown is in that window, pm_clk_resume() reads dev->power.subsys_data
locklessly and locks freed memory:

CPU0                              CPU1
devres_release_all()
  pm_clk_destroy()
    dev_pm_put_subsys_data()
                                  clk_pm_runtime_get_all()
                                    pm_clk_resume()
                                      psd =3D dev_to_psd(dev)
    kfree(psd)
                                      pm_clk_op_lock(psd, ...)
                                        <-- use-after-free
  pm_runtime_disable()

Calling devm_pm_clk_create() and pm_clk_add() before devm_pm_runtime_enable=
()
ensures runtime PM is disabled and quiesced before pm_clk_destroy() runs.

> +
> +	ret =3D pm_clk_add(&pdev->dev, "iface");
> +	if (ret < 0) {
> +		dev_err(&pdev->dev, "failed to acquire iface clock\n");
> +		return ret;
> +	}
> +
> +	ret =3D pm_runtime_resume_and_get(&pdev->dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Will pm_clk_add() actually return an error when acquiring the "iface" clock
fails or defers?

pm_clk_add() calls pm_clk_acquire(), which records clk_get() errors
(including -EPROBE_DEFER) as PCE_STATUS_ERROR and still returns 0.
__pm_clk_enable() then silently returns 0 for PCE_STATUS_ERROR, so
lpass_cc_sm8650_probe() continues into qcom_cc_probe() without the iface
clock enabled instead of deferring probe, risking unclocked MMIO hangs and
leaving the iface clock permanently disabled.

Acquiring the clock explicitly with clk_get() and passing it to
pm_clk_add_clk() propagates lookup errors and probe deferral.

> +
> +	ret =3D qcom_cc_probe(pdev, desc);
> +
> +	pm_runtime_put_sync(&pdev->dev);
> +
> +	return ret;
> +}
> +
> +static int lpass_audio_cc_sm8650_probe(struct platform_device *pdev)
> +{
> +	return lpass_cc_sm8650_probe(pdev, &lpass_audio_cc_sm8650_desc);
> +}
> +
> +static const struct dev_pm_ops lpass_audio_cc_sm8650_pm_ops =3D {
> +	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
> +};

[Severity: High]
Is there an ABBA deadlock between prepare_lock and pm_clk here?

Both lpass_aon_cc's iface clock (lpass_core_cc_core_clk, using
clk_branch2_aon_ops) and lpass_audio_cc's iface clock
(lpass_aon_cc_main_rcg_clk_src, using clk_rcg2_ops) have no .disable op, so
clk_is_enabled_when_prepared() returns true.  pm_clk_acquire() therefore
defers clk_prepare()/clk_unprepare() into pm_clk_resume() and
pm_clk_suspend(), causing runtime PM callbacks to acquire prepare_lock.

Because runtime PM is enabled before qcom_cc_probe(), every clock registered
by these controllers also has core->rpm_enabled set.  A sleeping clock
operation that holds prepare_lock and calls clk_pm_runtime_get() can then
deadlock against a concurrent runtime PM transition such as the trailing
pm_runtime_put_sync() in lpass_cc_sm8650_probe():

CPU0                              CPU1
----                              ----
rpm_suspend()
  status =3D RPM_SUSPENDING
                                  lock(&prepare_lock)
  pm_clk_suspend()
    lock(&prepare_lock)
                                  rpm_resume()
                                    wait(RPM_SUSPENDING)

 *** DEADLOCK ***

CPU0: lpass_cc_sm8650_probe() -> pm_runtime_put_sync() -> pm_clk_suspend()
CPU1: clk_prepare_enable() -> clk_core_prepare() -> clk_pm_runtime_get()

This permanently hangs both threads and all subsequent clock operations
system-wide.

> diff --git a/drivers/clk/qcom/lpasscorecc-sm8650.c b/drivers/clk/qcom/lpa=
sscorecc-sm8650.c
> new file mode 100644
> index 0000000000000..1da080cc5074a
> --- /dev/null
> +++ b/drivers/clk/qcom/lpasscorecc-sm8650.c
> @@ -0,0 +1,506 @@

[ ... ]

> +	.user_ctl_val =3D 0x00014000,
> +	.user_ctl_hi_val =3D 0x00000005,
> +};

[ ... ]

> +static const struct clk_div_table post_div_table_lpass_core_cc_dig_pll_o=
ut_odd[] =3D {
> +	{ 0x5, 5 },
> +	{ }
> +};
> +
> +static struct clk_alpha_pll_postdiv lpass_core_cc_dig_pll_out_odd =3D {
> +	.offset =3D 0x0,
> +	.post_div_shift =3D 14,

[Severity: Medium]
Is 0x5 the right register encoding for divide-by-5 on
lpass_core_cc_dig_pll_out_odd?

Older LUCID PLLs at post_div_shift =3D 12 (such as lpasscorecc-sc7280.c) us=
ed
1-based val =3D div encoding ({ 0x5, 5 }), whereas LUCID_OLE odd post-divid=
ers
at post_div_shift =3D 14 (such as cam_cc_pll0_out_odd in camcc-sm8650.c, wh=
ich
uses { 0x2, 3 }) use 0-based div - 1 encoding.  Programming 0x5 << 14
(user_ctl_val =3D 0x00014000) and { 0x5, 5 } instead of 0x4 << 14 (0x000100=
00)
and { 0x4, 5 } configures the wrong hardware divider ratio while reporting
divide-by-5 to the clock framework.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-topic-sm86=
50-el2-clks-v3-0-04b203eaaed8@linaro.org?part=3D2
