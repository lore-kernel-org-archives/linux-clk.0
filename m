Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488912;
	b=s7goRSa+6du7DHonE8Qz7FRDf8JvfmI0GNMoUWIPhdF8fQqD7QehKZwg1t66g9KujWxM
	 N0w92SUqvGqcyOS5wPHUIIHiie9ceuxLqhRQj/LZ7jfSZkjlliyMVMcwh1R0QJf4g1pZw
	 1b9cx1rDKD5aY2s1deWaCjwO7UN1eUbfaD5a+aDdSZWWnd5tglyITlmVbemhZumf4um7B
	 5M9Pk4kl6Ep/l/Xsxr+gERsKM3dbYXVEMsA0aJ77YD5Zi4IcMeHCPicuJtv1FQ/OmRsi/
	 DIMTOFFICVJCaMFuTj4TGoyaX2ZB0XrlSmprjdiU/vrk6R8BG8X1lSN0KstbBzqKhTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UbsxxH6c+hjgNJpfnPuhl275qdrp1LIhYS/dRPxnFoM=;
	b=W5/+dew0HsYolEEqhb5Rh25KUP5tWSPKE+Z1dzRsnI5gYrE8TNuxYWlekhKof0prnblc
	 ow30IdoOEeQ1NHWD2AWZr0Jvhz6mOnj61NsUaI8uW4wgubeySjX+IOBbRb8GQeNJbNnB3
	 1nCXsyFKw8Vp7wZT93gHVBOA6unFLBX9cjrUP1Wr6LZQf4bgVhcEc/Ev6jpgGKax2vQCw
	 lWHvkeA+S5qtiKLwTX7gn4PYkXCEl4vlmkMEJC0DpQuIp+UR2+sTZzvMyYaOnEXO2k1OH
	 AM35mTTkcz5YGWWgJGK73XYfZJoiI/Klv1NyGR8D+0RjXjsnBEbaxfVDADCFWaQXSqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/lH2dWN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A202D606A32D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 06:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/lH2dWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3E91F01565;
	Thu, 17 Dec 2026 06:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797488912;
	bh=UbsxxH6c+hjgNJpfnPuhl275qdrp1LIhYS/dRPxnFoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j/lH2dWNvPUTL8eGHZkBeVGD4CfM0v4iJinIdGPcxwchwF+Yp8PWEVdJO4a/qBrD/
	 B3hEKDfwnqhjUAUwhNWmi+h+3HWCL77cgwrRio0Me3RzGJ+T6/E0MsnvCM0dLSGksl
	 +2Hq+aTtJVt5nSDDBIhFbSQZazfh+pyPayktkHe+kRMo+ZNrr+ytiqxS9aJB6JqJ2O
	 sOCA6cJZMK5l702peGx4PYb/q3+NKYegMwntCtlXwo68ySLCoy2HcdQMRYLgx7X7LH
	 WIPlPDhE/qH5Ufw2FGX8EIsHs4QNSXJN0T9YdMc74TkqjfYZdOrSBOreOiSqnrKZjZ
	 9voY970LMSEkw==
Message-ID: <sashiko-outbox-274605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a
 firmware suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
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
Date: Thu, 17 Dec 2026 06:28:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: g12a: G12B cpub clocks skipped on aborted suspend
  or hibernate
- [Medium] clk: meson: g12a: non-raw regmap spinlock in syscore
  callbacks on PREEMPT_RT
--

commit 7e1091d14d7aeb3c0f7b955fee0ee5db4f1fe8a9
Author: Igor Velkov <iav@iav.lv>

clk: meson: g12a: restore the CPU clocks after a firmware suspend

This patch saves the G12A/G12B CPU clock and sys_pll/sys1_pll control
registers on suspend and restores them after a firmware resume, using sysco=
re
callbacks for the boot cluster and noirq PM callbacks for the G12B A73
cluster.

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index beed610e4a825..0e3c01e96cece 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c

[ ... ]

> @@ -1820,8 +1827,187 @@ static int g12a_sys_pll_notifier_cb(struct notifi=
er_block *nb,

[ ... ]

> +static int g12a_cpu_clk_suspend(void *data)
> +{
> +	struct g12a_sys_pll_nb_data *nb_data =3D data;
> +	struct clk_regmap *cpu =3D to_clk_regmap(nb_data->cpu_clk);
> +	struct clk_regmap *pll =3D to_clk_regmap(nb_data->sys_pll);
> +	int ret;
> +
> +	ret =3D regmap_read(cpu->map, clk_get_regmap_mux_data(cpu)->offset,
> +			  &nb_data->saved_cpu_cntl);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_read(pll->map, clk_get_regmap_div_data(pll)->offset,
> +			   &nb_data->saved_pll_cntl);
> +}

[Severity: Medium]
Can these regmap accesses on cpu->map and pll->map sleep in syscore context
on CONFIG_PREEMPT_RT?

g12a_cpu_clk_suspend() and g12a_cpu_clk_resume() run as syscore callbacks
with hard IRQs disabled, and both access the shared HHI syscon regmap (also
used by other clocks and meson-g12a-pwrc).

Because syscon_regmap_config leaves use_raw_spinlock false, regmap_init_mmi=
o()
uses a regular spinlock_t via regmap_lock_spinlock(), which is a sleepable
rt_mutex on CONFIG_PREEMPT_RT.

If another thread is preempted while holding that lock before
arch_suspend_disable_irqs(), contention in syscore_suspend() reaches
rtlock_slowlock_locked(), re-enabling hard IRQs and sleeping in
schedule_rtlock(), which violates syscore rules and risks a hang or deadloc=
k.

[ ... ]

> +static void g12a_cpu_clk_resume(void *data)
> +{

[ ... ]

> +	/* Only the suspend firmware reprograms the CPU clocks */
> +	if (!pm_resume_via_firmware())
> +		return;

[Severity: Medium]
Can this early return leave the G12B A73 cluster on firmware-reprogrammed
clocks after an aborted suspend-to-RAM?

In suspend_enter(), dpm_suspend_noirq() saves cpub_clk and sys_pll before
pm_sleep_disable_secondary_cpus() offlines the A73 cluster.  If suspend abo=
rts
before psci_system_suspend_enter(), such as on a pending wakeup interrupt in
syscore_suspend(), pm_resume_via_firmware() stays false.

Unwinding still runs pm_sleep_enable_secondary_cpus(), so firmware reprogra=
ms
the A73 clocks on CPU_ON while g12a_clkc_resume_noirq() skips restoring the=
m.
That leaves the cluster out of sync with CCF, causing severe slowdown or a
hang on the next OPP switch if sys_pll stays disabled.

Hibernation snapshot creation in create_image() also cycles secondary CPUs =
via
PMSG_FREEZE and PMSG_THAW without setting pm_resume_via_firmware(), and
g12a_clkc_pm_ops omits freeze_noirq, thaw_noirq, poweroff_noirq, and
restore_noirq.

Since g12a_cpu_clk_resume() already compares the live registers against the
saved values, the noirq path could restore unconditionally and wire the
hibernation noirq callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-g12a-cp=
u-clk-resume-v1-1-6a48319e3514@iav.lv?part=3D1
