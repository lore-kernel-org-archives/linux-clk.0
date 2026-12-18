Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589411;
	b=Ci5rb6V78+SM6F1iyLA/lzHQ03X9/q6uceYz2VEAhT8K7/RDLEWjJat4XgUBeMBZX1ld
	 t1f5Z3pzhhrYLEn91D4KPVc/v3C8ns7IWUV8wtzcv2jG4nxq1ql02GyCmbVPQazgsM6Bl
	 rE6zDrJe1EE/o8X2BX6HUm7HNiZ1OakNFQ5A7leQDAZJE/QLQtxCMiHRSv/rr0IJ83oq0
	 HAzOH5ZoLl1/d+9L0OSiNP5kHNWHzWrCAxZwifsy9cJ6lIKcQBGGM5OliQmLsJBWNxsug
	 rccFL7szOAf9bQMyG0ztupRzLrrRuxE89RtTxjHQwmFjigrzWLlXJR+XvWw2p589sgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OY05fj22sGYQiFejcSuEWTan4stGXvHAMlwD3NhzfP8=;
	b=R5TlNLGWGJKMTE41NEQ4p7oFBcMYrHp+qdy+01DWrjagpH4/8d8h1/XaecuaEGM64Uu7
	 dKERu/dL0EaGGlzEQhzACpP2AbSKcMo9ByV3SJlJ+J2hi9nTzeq1psI/Dflhlz+iYjDqf
	 55ttP+73EN7cSwOJfxw7CWhIobhSqEN9Wy10Hg0AlNQIPX0FKmBRdatH/8Axr52FIdIf4
	 kB3l0JerMvPVcx4zm+y8ngjGb30jacyypGjb5ZEK0f3wapH6mQ8v4yhPZRCCfE1yS/5vf
	 Ktvns/socjDKfFtvRX6w79AfYHiHnuODoWu6p/zviRXRECcLR5pAf06ixVTEy+irefw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+p9ao28;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5109606A692;
	Fri, 18 Dec 2026 10:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+p9ao28
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250901F000D9;
	Fri, 18 Dec 2026 10:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589411;
	bh=OY05fj22sGYQiFejcSuEWTan4stGXvHAMlwD3NhzfP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D+p9ao28NyYNPshVpqUzUh/B6qZyRIt6iJr0uxsF0ptiTRWVspyeZUjDLtAtNwS0F
	 jQcTcxhxbZQRGs5R+VE3ipYnbiqNFQ1EVPdZFNxUccTpkENCaDXwb2mNpHDNL9hkzy
	 Q9yBHOlOLjuWesTv4+YlKgftwtS3ycxx+ODIhFoT4CHkxDXNftY1UmHo1ccjMtpeXW
	 yJRpzGv0HK49PIjPu7GaFMI/FvxktMAiMsH+I17ApuyFIxUZDxEn04A7CKqfVs2kIz
	 qp5f+uCqxxY0eNFLkGuZ3FfmBd9Ny2gIfTQSWSY8B/pLSaCdG1Dt/L3LIFGsE2og+1
	 kE60A439iNXvA==
Message-ID: <sashiko-outbox-277299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-topic-sm8650-el2-clks-v7-2-c1dd880dabb6@linaro.org>
References: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
 <20261218-topic-sm8650-el2-clks-v7-2-c1dd880dabb6@linaro.org>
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
Date: Fri, 18 Dec 2026 10:23:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: qcom: AB-BA deadlock between prepare_lock and pm_clk in
  lpassaudiocc
- [Medium] clk: qcom: divide by zero from sentinel in
  lpass_core_cc_dig_pll_out_odd
- [Low] clk: qcom: lockdep recursive clock_mutex in nested lpassaudiocc
  pm_clk
--

commit 81d7e32f748e50153051b76e088c341ccdec4b2e
Author: Neil Armstrong <neil.armstrong@linaro.org>

clk: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the SM8650 LPASS HM, core, audio, and AON clock controller
drivers, using runtime PM with pm_clk on the audio and AON controllers to
keep their iface clocks enabled while in use.

> diff --git a/drivers/clk/qcom/lpassaudiocc-sm8650.c b/drivers/clk/qcom/lp=
assaudiocc-sm8650.c
> new file mode 100644
> index 0000000000000..194ca16350ae4
> --- /dev/null
> +++ b/drivers/clk/qcom/lpassaudiocc-sm8650.c

[ ... ]

> +	ret =3D pm_clk_add_clk(&pdev->dev, iface);
> +	if (ret) {
> +		clk_put(iface);
> +		return ret;
> +	}
> +
> +	/*
> +	 * TOFIX: the clk core calls clk_pm_runtime_get() with prepare_lock
> +	 * held, while pm_clk_suspend() takes prepare_lock to unprepare the
> +	 * iface clock, which can deadlock against a concurrent runtime
> +	 * suspend. Same issue as the other pm_clk based clock controllers.
> +	 */
> +	ret =3D devm_pm_runtime_enable(&pdev->dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D pm_runtime_resume_and_get(&pdev->dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D qcom_cc_probe(pdev, desc);
> +
> +	pm_runtime_put_sync(&pdev->dev);
> +
> +	return ret;
> +}

[Severity: High]
As reported by Abel Vesa on v5 [1], can using pm_clk with runtime PM here
still trigger an ABBA deadlock with the CCF prepare_lock on both runtime
suspend and resume?

Both iface clocks (lpass_core_cc_core_clk using clk_branch2_aon_ops and
lpass_aon_cc_main_rcg_clk_src using clk_rcg2_ops) lack paired .enable and
.disable callbacks, so clk_is_enabled_when_prepared() returns true.  As a
result, pm_clk_suspend() and pm_clk_resume() call clk_disable_unprepare()
and clk_prepare_enable(), which acquire prepare_lock while the device is in
RPM_SUSPENDING or RPM_RESUMING.

Because devm_pm_runtime_enable() runs before qcom_cc_probe(), every clock
registered by these controllers gets core->rpm_enabled =3D true.  Any CCF
operation holding prepare_lock calls clk_pm_runtime_get() -> rpm_resume()
and sleeps uninterruptibly on dev->power.wait_queue while the concurrent
transition waits on prepare_lock, for example right after probe exposes the
clocks:

CPU0                              CPU1
----                              ----
pm_runtime_put_sync()
  status =3D RPM_SUSPENDING
  pm_clk_suspend()
    clk_disable_unprepare(iface)
                                  clk_core_prepare()
                                    lock(&prepare_lock)
                                    clk_pm_runtime_get()
                                      rpm_resume()
                                        wait(wait_queue)
      lock(&prepare_lock)

 *** DEADLOCK ***

Both threads wedge permanently in TASK_UNINTERRUPTIBLE, stalling all
subsequent clock prepare, unprepare, rate change, and reparent operations
system-wide.

[ ... ]

> +static const struct dev_pm_ops lpass_cc_sm8650_pm_ops =3D {
> +	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
> +};

[Severity: Low]
Can nesting pm_clk_resume() and pm_clk_suspend() between lpass_audio_cc and
lpass_aon_cc trigger a lockdep recursive-locking warning on
psd->clock_mutex?

Because both controllers attach enabled-when-prepared iface clocks,
pm_clk_op_lock() acquires psd->clock_mutex with plain mutex_lock() on both
devices, and pm_clk_init() gives every device's clock_mutex the same
lockdep class.  When booted without DL_FLAG_PM_RUNTIME device links (such
as with fw_devlink=3Don or fw_devlink=3Doff), resuming lpass_audio_cc holds=
 its
psd->clock_mutex while preparing lpass_aon_cc_main_rcg_clk_src, which calls
clk_pm_runtime_get() -> pm_clk_resume(lpass_aon_cc) and nests a second
mutex_lock(&psd->clock_mutex).

Under CONFIG_LOCKDEP, this triggers a possible-recursive-locking splat
during lpass_audio_cc_sm8650_probe() and disables lockdep for the rest of
the boot.

> diff --git a/drivers/clk/qcom/lpasscorecc-sm8650.c b/drivers/clk/qcom/lpa=
sscorecc-sm8650.c
> new file mode 100644
> index 0000000000000..20258d05f1fb5
> --- /dev/null
> +++ b/drivers/clk/qcom/lpasscorecc-sm8650.c

[ ... ]

> +static const struct clk_div_table post_div_table_lpass_core_cc_dig_pll_o=
ut_odd[] =3D {
> +	{ 0x4, 5 },
> +	{ }
> +};
> +
> +static struct clk_alpha_pll_postdiv lpass_core_cc_dig_pll_out_odd =3D {
> +	.offset =3D 0x0,
> +	.post_div_shift =3D 14,
> +	.post_div_table =3D post_div_table_lpass_core_cc_dig_pll_out_odd,
> +	.num_post_div =3D ARRAY_SIZE(post_div_table_lpass_core_cc_dig_pll_out_o=
dd),

[Severity: Medium]
Can counting the trailing { } sentinel in num_post_div cause a division by
zero in clk_alpha_pll_postdiv_fabia_recalc_rate()?

drivers/clk/qcom/clk-alpha-pll.c:clk_alpha_pll_postdiv_fabia_recalc_rate() {
    ...
	for (i =3D 0; i < pll->num_post_div; i++) {
		if (pll->post_div_table[i].val =3D=3D val) {
			div =3D pll->post_div_table[i].div;
			break;
		}
	}

	return (parent_rate / div);
}

post_div_table_lpass_core_cc_dig_pll_out_odd has no val =3D=3D 0 entry befo=
re
the { 0, 0 } sentinel.  If firmware leaves lpass_core_cc_dig_pll enabled
(so clk_lucid_ole_pll_configure() skips writing user_ctl_val) with
PLL_USER_CTL[17:14] reading 0, the loop matches the sentinel, sets div =3D =
0,
and executes parent_rate / 0.

This triggers UBSAN divide-by-zero splats and returns a corrupted 0 Hz rate
on arm64.  Setting num_post_div to
ARRAY_SIZE(post_div_table_lpass_core_cc_dig_pll_out_odd) - 1 avoids
matching the sentinel.

[1] https://lore.kernel.org/r/p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7s=
afpwf@o5d2zuelxetu

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-topic-sm86=
50-el2-clks-v7-0-c1dd880dabb6@linaro.org?part=3D2
