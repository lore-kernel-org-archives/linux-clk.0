Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894412;
	b=UPca0kcQbGn2kuwvob7dk40LJoBc2Ut5BVtAD6MVm443rlJxxjqDRJpJWC0JGHA/2tbO
	 llISKb9rpKnc5v6UevlkUcsFwWORhOFwho2iCF8eb19zQWoZiN+hgcm88wfcuXJl5j32m
	 IuHJsPosEFQl5iAAqItJYfKVvptax1EGDv/zSClSrydL5OWWbGgB8oSeaw399l+u/+L54
	 Nxf3LGGreqY1DbQoPwROl2B+NIW04+oHNR0AnOgfd+ef+C5UEMivMRW/YCkXRW9KT1d8l
	 Ho9RcZlNHAZdhyW/Phv14FeIfQAqW7uSfZ8Sn+Sk3CUA2XQfZYCBKMS9xawthgeEDrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PqlDSGVsZe2rNrm8Kpqs6JJ2bTuvZSPRi+EhV/SlWEI=;
	b=feOpUN+URx1fK83ZpkCmlo/c6kwTu6twIF39IGuzq4ajmR6pfNrMP/t8zCDSaknm5Vla
	 e29Zvnf/Z/lpDrI5SbFCsiZicz1YBlCNFd/CGE4Ih1dt08/WkdOGP9C1eErRiVomkG3t6
	 OkQpMr3p/2dsx4hZQYEr9ic3T6bWd+sqn724TRPrF3DqmxSNo07NbMkoadZM1x/Bs/4Dc
	 VUeGDtAXvUEueLfhiaIvPTymz4wIdfTAieY4pEcAOGQQ/eh5MM77qTc0Z3dLGasTjDU5X
	 7sm4cqQQ90tLtcs3Yg1pi93ZH5VStt5b++jfoaPrGIUjjne99vAyvWQHFaGsnjjg1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS22suqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B35606A31A;
	Thu, 10 Dec 2026 09:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS22suqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5391E1F00936;
	Thu, 10 Dec 2026 09:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894411;
	bh=PqlDSGVsZe2rNrm8Kpqs6JJ2bTuvZSPRi+EhV/SlWEI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fS22suqRRFq50e1wjKlqGCcv/7LAH6oz2JX1ojeIkcPBWnTmuM4A/Xs0TsHPrb9fZ
	 jtypAjyOg8pe3iHtcpWgPsHc9J23ey6YSoW/VR9oEG6ovdaCMUMXbb54hscxer7CI9
	 vcJ1K8G8vt8Ueb4WiXwrer/dbjKW0gGZsdSR5r6MUrsMHuAKGLRrKlvhZjTSVHzf42
	 3ksA5/FJYYTr8s9v5qdPKyS3JCYAuwVgfXhujbKC0l8UCxQkVc2Pyhp5ztl4T4UNbH
	 y1WwzpC07RJF0aMIqV8frfl9iqwxxKZ2dFIpe2w6114PH69vmTr+GG06ACwPVP5wt0
	 ZTiaXUKg4lAug==
Message-ID: <sashiko-outbox-260652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-topic-sm8650-el2-clks-v4-2-6f67aecea077@linaro.org>
References: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
 <20261210-topic-sm8650-el2-clks-v4-2-6f67aecea077@linaro.org>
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
Date: Thu, 10 Dec 2026 09:20:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: qcom: AB-BA deadlock between prepare_lock and pm_clk in
  lpassaudiocc
- [Low] clk: qcom: lockdep recursive clock_mutex in nested lpassaudiocc
  pm_clk
- [Low] clk: qcom: SM_LPASS_CORECC_8650 missing PM_CLK Kconfig
  dependency
--

commit 703e9913c9e36accd9f3bee9b6176594ec8c610e
Author: Neil Armstrong <neil.armstrong@linaro.org>

clk: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the SM8650 LPASS HM, core, audio, and AON clock
controller drivers, using pm_clk runtime PM to manage the iface clock
for the audio and AON controllers.

> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 44bc5241b1596..c626a705a92d4 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -2034,6 +2034,18 @@ config SM_GPUCC_8750
>  	  Say Y if you want to support graphics controller devices and
>  	  functionality such as 3D graphics.
> =20
> +config SM_LPASS_CORECC_8650
> +	tristate "SM8650 LPASS Core & Audio Clock Controller"
> +	depends on ARM64 || COMPILE_TEST
> +	select SM_GCC_8650
> +	select QCOM_GDSC
> +	default m if ARCH_QCOM

[Severity: Low]
Should SM_LPASS_CORECC_8650 depend on PM_CLK (or PM)?

lpass_cc_sm8650_probe() unconditionally calls devm_pm_clk_create(),
which compiles to a stub returning -EINVAL when CONFIG_PM_CLK is
disabled.  Since none of ARM64, ARCH_QCOM, QCOM_GDSC, or SM_GCC_8650
select PM, building with CONFIG_PM disabled leaves both lpassaoncc and
lpassaudiocc unable to probe.

[ ... ]

> diff --git a/drivers/clk/qcom/lpassaudiocc-sm8650.c b/drivers/clk/qcom/lp=
assaudiocc-sm8650.c
> new file mode 100644
> index 0000000000000..935e2779a7b74
> --- /dev/null
> +++ b/drivers/clk/qcom/lpassaudiocc-sm8650.c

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

[Severity: Low]
Can chaining lpassaudiocc's iface clock onto lpassaoncc trigger a
lockdep recursive-locking warning on psd->clock_mutex?

lpassaudiocc's iface clock (lpass_aon_cc_main_rcg_clk_src) is supplied
by lpassaoncc, and both iface clocks omit .disable, so
clk_is_enabled_when_prepared() returns true and both devices acquire
psd->clock_mutex in pm_clk_resume() and pm_clk_suspend().

Because pm_clk_init() initializes every device's psd->clock_mutex with
the same static lockdep class, booting without DL_FLAG_PM_RUNTIME device
links (such as fw_devlink=3Don, permissive, or off) causes
pm_clk_resume(lpassaudiocc) -> clk_prepare_enable() ->
clk_pm_runtime_get() -> pm_clk_resume(lpassaoncc) to nest two
psd->clock_mutex locks of the same class, disabling lockdep for the rest
of the boot.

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
Can this cause an ABBA deadlock between prepare_lock and runtime PM on
lpassaoncc and lpassaudiocc?

Unlike pm_clk controllers whose iface clock uses clk_branch2_ops, both
iface clocks here omit .disable (lpass_core_cc_core_clk uses
clk_branch2_aon_ops and lpass_aon_cc_main_rcg_clk_src uses
clk_rcg2_ops).  clk_is_enabled_when_prepared() therefore returns true,
so pm_clk_suspend() and pm_clk_resume() acquire psd->clock_mutex and
call clk_disable_unprepare() / clk_prepare_enable(), taking
prepare_lock.

Meanwhile, devm_pm_runtime_enable() runs before qcom_cc_probe(), so
every registered clock has core->rpm_enabled set and acquires
prepare_lock before calling clk_pm_runtime_get() -> rpm_resume().

CPU0                              CPU1
----                              ----
lpass_cc_sm8650_probe()
  qcom_cc_probe()
  pm_runtime_put_sync()
    rpm_suspend()
      status =3D RPM_SUSPENDING
      pm_clk_suspend()
        lock(&psd->clock_mutex)
                                  clk_prepare()
                                    lock(&prepare_lock)
                                    clk_pm_runtime_get()
                                      rpm_resume()
                                        wait on wait_queue
        clk_disable_unprepare()
          lock(&prepare_lock)  <-- blocks on CPU1

 *** DEADLOCK ***

This wedges both threads uninterruptibly and stalls all subsequent clock
prepare, unprepare, rate change, and reparent operations system-wide, in
addition to a lockdep circular dependency between psd->clock_mutex and
prepare_lock.  The TOFIX comment notes the hazard, but it can trigger
during normal boot (such as probe's trailing pm_runtime_put_sync() or
clk_disable_unused()) and normal audio runtime activity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-sm86=
50-el2-clks-v4-0-6f67aecea077@linaro.org?part=3D2
