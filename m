Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502731;
	b=lzt5xfXhDPtskqt39wrIOVKTfoHuaMroXMXMj2VSlt13XEfs7J6FobHKEl2oLyPnmsBY
	 3b705quhYAIOsBZqH1L8Lz+MbK7aN+7+Pq8FEey4Y6Ojr+vKa0iJDynQ6hGuaq6TuE+x/
	 iBFgsX6iOzAokL5fxPG78Iorb8pIgCVY7Cy7KIM8Yq8aZGNZmCpAqU3OH0m1ELUZuIXtQ
	 nO2i8fx2zzei9ZljSpBz35nvo1eZRcS0EvPfft49y2foirtShthfJuB+O6szJ2ki5OqNz
	 ZdRyjoP2HDv/vbPPczyEODXQBIuMg0Tlr6V9ow8RntdamZT3Q8q7iFXRdxGSBuzZpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6afb9+x9zI8LzFwniBTRluJg0ZOon3ZUR1bzum7gv+o=;
	b=KAWBn3bK0I5bLjLBo5ohQPZcnysQqDI2eNdiR58ZvRFCBMYkn6CXHvhtOrCjX/YTVAa2
	 HHFyLNUzxyLr7YEMJtV+yFCRcFDL0EfGuGS3rlht3iNLTB45NGcnUmqia6XNMZHYJKxKM
	 UN1M7OzdDlzyoMu+JJhGohexWUl7MDT49QTDuPA1CRFzupqGE3bvCenLSHs5uTVOqzsFv
	 AJZG0IHoBiE5QpOPIOBiHvSlX2FmasseUOl+aeT6fqPh9A2pcwhofpexOyxnzZM9ZReQj
	 IaCn1HwaBoiYWJo4q5QjlMaquuvTUqP6cP7qNYmVePW+vzohNqhZpxhIUBkydYBduSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUuHRTSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93503606A31D;
	Thu, 17 Dec 2026 10:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUuHRTSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3D811F00936;
	Thu, 17 Dec 2026 10:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502731;
	bh=6afb9+x9zI8LzFwniBTRluJg0ZOon3ZUR1bzum7gv+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BUuHRTSkmRTdjaZMu3VZ2lEsLefacKE12m/quRymUwNBd/NskDPWSEWYNfMgyRJ3H
	 IRq0aINZyzUWoK2PZmMI1tjd/xeyQqfs3LMrb5abfA6xgkMYOnktRRiWI0zuITyaBh
	 /h8wgBiQ4jBi5EJgVmrfHiAFS3EAYnUnNtFk30IJxT0EaKOjiTTYdHthvI1TmZ8lBc
	 te2v4eiHLG9PaoyC82oGFSUc6+MuzyJwlR4XAQZM0Von8tBcItTZnaJ7oM85IELax2
	 bTvstZg8a1angJzEq04+QWpfbEmEZsoyqPMjAPogsXbuRH3hmCAKdj02BGf63o+kR4
	 JqJJZow/95FGQ==
Message-ID: <sashiko-outbox-274971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-topic-sm8650-el2-clks-v6-2-1007373cf031@linaro.org>
References: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
 <20261217-topic-sm8650-el2-clks-v6-2-1007373cf031@linaro.org>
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
Date: Thu, 17 Dec 2026 10:18:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clk: qcom: AB-BA deadlock between prepare_lock and pm_clk in
  lpassaudiocc
- [Medium] clk: qcom: unclocked MMIO access to lpass_aon_cc GDSC while
  suspended
- [Medium] clk: qcom: divide by zero from sentinel in
  lpass_core_cc_dig_pll_out_odd
- [Low] clk: qcom: lockdep recursive clock_mutex in nested lpassaudiocc
  pm_clk
--

commit 98998781df612d518afe3e65de60bf2d0bd16cfb
Author: Neil Armstrong <neil.armstrong@linaro.org>

clk: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds clock and GDSC drivers for the SM8650 LPASS HM, core,
audio, and AON clock controllers so Linux can manage LPASS clocks without
ADSP firmware.  The audio and AON drivers use pm_clk and runtime PM to keep
their iface clocks enabled while in use.

> diff --git a/drivers/clk/qcom/lpassaudiocc-sm8650.c b/drivers/clk/qcom/lp=
assaudiocc-sm8650.c
> new file mode 100644
> index 0000000000000..194ca16350ae4
> --- /dev/null
> +++ b/drivers/clk/qcom/lpassaudiocc-sm8650.c

[ ... ]

> +static struct gdsc lpass_aon_cc_lpass_audio_hm_gdsc =3D {
> +	.gdscr =3D 0x11090,
> +	.pd =3D {
> +		.name =3D "lpass_aon_cc_lpass_audio_hm_gdsc",
> +	},
> +	.pwrsts =3D PWRSTS_OFF_ON,
> +	.flags =3D RETAIN_FF_ENABLE,
> +};

[Severity: Medium]
Can lpass_aon_cc_lpass_audio_hm_gdsc access register 0x11090 while
lpass_aon_cc is runtime-suspended?

lpass_cc_sm8650_probe() runtime-suspends lpass_aon_cc via
pm_runtime_put_sync() as soon as probe finishes, disabling its iface clock
in pm_clk_suspend().  gdsc_register() only links the GDSC as a subdomain of
lpass_aon_cc's parent power domain, and the default gdsc_enable() and
gdsc_disable() callbacks do not runtime-resume lpass_aon_cc before
accessing sc->gdscr.

When a consumer such as lpass_audio_cc attaches during platform_probe(),
__genpd_dev_pm_attach() calls genpd_power_on() -> gdsc_enable() while
lpass_aon_cc is suspended.  Accessing 0x11090 with the iface clock disabled
or parked risks an AHB bus hang, SError, or GDSC poll timeout.

[ ... ]

> +static int lpass_cc_sm8650_probe(struct platform_device *pdev,
> +				 const struct qcom_cc_desc *desc)
> +{
> +	struct clk *iface;
> +	int ret;
> +
> +	ret =3D devm_pm_clk_create(&pdev->dev);
> +	if (ret)
> +		return ret;
> +
> +	iface =3D clk_get(&pdev->dev, "iface");
> +	if (IS_ERR(iface))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(iface),
> +				     "failed to get iface clock\n");
> +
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

[Severity: High]
As reported by Abel Vesa on v5 [1], does this pm_clk setup still allow an
ABBA deadlock between CCF prepare_lock and runtime PM on both suspend and
resume?

Both iface clocks (lpass_core_cc_core_clk with clk_branch2_aon_ops and
lpass_aon_cc_main_rcg_clk_src with clk_rcg2_ops) lack .disable, so
clk_is_enabled_when_prepared() returns true and pm_clk_suspend() /
pm_clk_resume() call clk_disable_unprepare() / clk_prepare_enable(), taking
prepare_lock.  Because devm_pm_runtime_enable() runs before
qcom_cc_probe(), CCF enables runtime PM on all registered clocks and calls
rpm_resume() while holding prepare_lock:

CPU0                                CPU1
lpass_cc_sm8650_probe()             clk_prepare()
  qcom_cc_probe()                     clk_prepare_lock()
  pm_runtime_put_sync()               clk_core_prepare()
    rpm_suspend()                       clk_pm_runtime_get()
      runtime_status =3D                    rpm_resume()
        RPM_SUSPENDING                      wait on dev->power.wait_queue
      pm_clk_suspend()                      <-- blocks forever
        clk_disable_unprepare()
          clk_prepare_lock()
          <-- blocks forever

This permanently wedges both threads and stalls all subsequent clock
prepare, unprepare, and rate operations system-wide.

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

[Severity: Low]
Can pm_runtime_resume_and_get() on lpass_audio_cc trigger a lockdep
recursive-locking warning on psd->clock_mutex when booted without runtime
PM device links (such as fw_devlink=3Don)?

Because both lpass_audio_cc and lpass_aon_cc have enabled_when_prepared
iface clocks, pm_clk_op_lock() takes plain mutex_lock(&psd->clock_mutex)
for both devices, and pm_clk_init() gives every device's clock_mutex the
same lockdep class.  Without DL_FLAG_PM_RUNTIME links, resuming
lpass_audio_cc holds its clock_mutex while preparing
lpass_aon_cc_main_rcg_clk_src, which calls pm_runtime_resume_and_get() ->
pm_clk_resume() on lpass_aon_cc and nests a second clock_mutex acquisition,
tripping lockdep and disabling it for the rest of the boot.

[ ... ]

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
> +	.width =3D 4,
> +	.regs =3D clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE],
> +	.clkr.hw.init =3D &(struct clk_init_data){
> +		.name =3D "lpass_core_cc_dig_pll_out_odd",
> +		.parent_hws =3D (const struct clk_hw*[]){
> +			&lpass_core_cc_dig_pll.clkr.hw,
> +		},
> +		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
> +		.ops =3D &clk_alpha_pll_postdiv_lucid_ole_ops,
> +	},
> +};

[Severity: Medium]
Can setting num_post_div to ARRAY_SIZE() here cause a divide by zero in
clk_alpha_pll_postdiv_fabia_recalc_rate()?

ARRAY_SIZE() includes the trailing { 0, 0 } sentinel, and
clk_alpha_pll_postdiv_fabia_recalc_rate() loops up to pll->num_post_div
matching post_div_table[i].val without checking div !=3D 0.  If firmware
leaves lpass_core_cc_dig_pll already enabled with PLL_USER_CTL[17:14] equal
to 0, clk_lucid_ole_pll_configure() skips writing user_ctl_val, so
recalc_rate() matches the sentinel and divides parent_rate by zero,
triggering UBSAN and reporting a 0 Hz rate on arm64.

Using ARRAY_SIZE(post_div_table_lpass_core_cc_dig_pll_out_odd) - 1 avoids
matching the sentinel.

[1] https://lore.kernel.org/r/p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7s=
afpwf@o5d2zuelxetu

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-topic-sm86=
50-el2-clks-v6-0-1007373cf031@linaro.org?part=3D2
