Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271397;
	b=T9YwedQep/PCW/f6MAQ5uFGrTccOsDZABMEgIcABQVqTRykDllMMMLb24suWUh+bD1HM
	 xxGGwAS49zPDfD14jUqsy/uOcMj4wCz/BNh/3VuxU1MkqYbpWmdxADFKanibtY2nIAdLP
	 38UBjNWVAGz41Dz1+A3HUvuWpgVoi9Z5a3PcOo8JuaOtcp7QF62doqh9zj7lfT76hW/pe
	 9oBBHHF9BrNF4Q+VZgiqvNTacsUW+5obsIo9LSqfSIGsFMbomxT6NvDn5A41AGj4lrpCF
	 rql8Lp4O8e3gNZMmNwxHBdrdF8K1BH/Ss4UCV3KMwiK9Eb7liOCt1o9C1EolH3UfEwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=frECFAb29tJtYU2J1DUjstLAXYwE+cyMWXYdE/BjTPQ=;
	b=g/ORI8yy2RuSJZki0cHoWWYe7774nlcP2EXRZHCFnkuDFAlNsGWQX+sINmeJADPd37FO
	 P6F9x91CInkHqaM6nhGCMcNoupEUrMLb3u0e7cQ8ajnV/kGzezyOSpQA9gnKPKXTxy5Zc
	 /bpeOM2HRgtqnA+i2IVNKTUL7Mfk+ozjttzXwpXJRqyZOZXN41anIGLtZe4o6TqTlZ6/E
	 D2pA6oC+66cu03DyPcn2u1gQzsnoDjA+7UK9t5SMzW4NIyJtBD2ucJLV2rnhpKqtMbAx+
	 HTPRXHBx0difywQhPOmGXyDFhkNnWgXWGY0htJfx+DlHsnJ5zRTVXg0CPLcV5/3S1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmnYakHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C03606A31D;
	Mon, 14 Dec 2026 18:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmnYakHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A971F01565;
	Mon, 14 Dec 2026 18:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271396;
	bh=frECFAb29tJtYU2J1DUjstLAXYwE+cyMWXYdE/BjTPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TmnYakHz0+xQxLUiLC0vuOB24AwDuhx5Oeno8fiCL99ug6tGA6LYrFbPXyC636kW9
	 Z7DouUsdiQDrLCI3nI6+QqVAHy4Hv+V3ZybkI4eJVSE/ndop2lAMMpWzfluj1nsJw1
	 fh0B7829DdnpUay6VwUAptuzEFD3YG5e5I+SM4Z3fIVMSd1CjtmSDa5L1jkBS74Jkx
	 IXy4Jb/gNn2JKwnSnRuPfWLFoWm7FNvgD+uNV36EAE6oMw5KpouUxl1Ugibr7sB/TN
	 +LDGsoeF6w8ncxQ2f09Q6RpwA6db4WzhJD3dB1NuGZY/ywOa6O4C76kaqlRLMLtAxT
	 TUI72PHYcibEw==
Message-ID: <sashiko-outbox-269221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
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
Date: Mon, 14 Dec 2026 18:03:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: qcom: AB-BA deadlock between prepare_lock and pm_clk in
  lpassaudiocc
- [Low] clk: qcom: lockdep recursive clock_mutex in nested lpassaudiocc
  pm_clk
--

commit 36bd1beeb6444923f2b48518faf1a6d6749df337
Author: Neil Armstrong <neil.armstrong@linaro.org>

clk: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the SM8650 LPASS HM, core, audio, and AON clock controller
drivers, using pm_clk runtime PM to manage the iface clocks for the audio a=
nd
AON controllers.

> diff --git a/drivers/clk/qcom/lpassaudiocc-sm8650.c b/drivers/clk/qcom/lp=
assaudiocc-sm8650.c
> new file mode 100644
> index 0000000000000..194ca16350ae4
> --- /dev/null
> +++ b/drivers/clk/qcom/lpassaudiocc-sm8650.c
> @@ -0,0 +1,762 @@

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
Can this wiring of pm_clk and runtime PM cause an ABBA deadlock with the
clock framework's global prepare_lock?

Both iface clocks lack a .disable op (lpass_core_cc_core_clk uses
clk_branch2_aon_ops and lpass_aon_cc_main_rcg_clk_src uses clk_rcg2_ops), so
clk_is_enabled_when_prepared() returns true.  pm_clk_acquire() therefore
marks them enabled_when_prepared, causing both pm_clk_suspend() and
pm_clk_resume() to take psd->clock_mutex and call clk_disable_unprepare() or
clk_prepare_enable(), which acquire prepare_lock.

Because devm_pm_runtime_enable() runs before qcom_cc_probe(), every clock
registered by these controllers gets core->rpm_enabled =3D true and calls
clk_pm_runtime_get() under prepare_lock.  A runtime suspend (such as the
trailing pm_runtime_put_sync() after qcom_cc_probe() publishes the provider)
or resume racing with a clock operation then deadlocks:

CPU0                                CPU1
----                                ----
rpm_suspend() [RPM_SUSPENDING]
  pm_clk_suspend()
    mutex_lock(&psd->clock_mutex)
                                    clk_prepare()
                                      clk_prepare_lock()
                                      clk_pm_runtime_get()
                                        rpm_resume()
                                          wait(dev->power.wait_queue)
    clk_disable_unprepare(iface)
      clk_prepare_lock()

 *** DEADLOCK ***

Even though the TOFIX comment notes this for suspend, both pm_clk_suspend()
and pm_clk_resume() hit this deadlock on a newly added driver, permanently
wedging both threads and stalling all subsequent clock prepare, unprepare,
and rate changes system-wide.

> +
> +static int lpass_audio_cc_sm8650_probe(struct platform_device *pdev)
> +{
> +	return lpass_cc_sm8650_probe(pdev, &lpass_audio_cc_sm8650_desc);
> +}
> +
> +static const struct dev_pm_ops lpass_cc_sm8650_pm_ops =3D {
> +	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
> +};

[Severity: Low]
Will lpass_audio_cc_sm8650_probe() trigger a lockdep recursive-locking splat
on psd->clock_mutex when booted without DL_FLAG_PM_RUNTIME device links?

When booted with CONFIG_LOCKDEP and fw_devlink=3Don, permissive, or off,
rpm_get_suppliers() does not pre-resume lpass_aon_cc before
pm_clk_resume(lpass_audio_cc) runs.  Because both controllers' iface clocks
are enabled_when_prepared, pm_runtime_resume_and_get() in
lpass_cc_sm8650_probe() nests both devices' psd->clock_mutex acquisitions:
pm_clk_resume(lpass_audio_cc) -> mutex_lock(&audio_psd->clock_mutex) ->
clk_prepare_enable(lpass_aon_cc_main_rcg_clk_src) -> clk_pm_runtime_get() ->
pm_clk_resume(lpass_aon_cc) -> mutex_lock(&aon_psd->clock_mutex).

Since pm_clk_init() gives every device's psd->clock_mutex the same lockdep
class and pm_clk_op_lock() uses plain mutex_lock(), this triggers a lockdep
possible-recursive-locking warning and disables lockdep for the rest of the
boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-topic-sm86=
50-el2-clks-v5-0-02f2fde714b7@linaro.org?part=3D2
