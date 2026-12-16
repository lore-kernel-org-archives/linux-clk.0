Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413769;
	b=G4vEl+s5fYyy6drZzQYKeDbO+v0TrY0KL/JG44ZFHVQxjgslhjdE0gPlB93ZtRv6sDzD
	 WAYuZ5fYvz1tpOb7+H4RF+F+1arjfIKcXWrUoxPv9JSclWKvUu43KToLeClHN/KDDfUkb
	 SzwOlMkbrAPo3T9gBFMyhYwxWDBuHF8c8kEsltS+NbMnTH7ooTjngVdrr30UsuU49d7tT
	 4fkbJfu5Nbt98YxawmyAwVBjJsxC05SA6LxwDgPaOVqj5NefkCzZCHM1MpFlgDlN8gBVA
	 JeIBuC6SBWmLMdhhVWH92ZdQXpOJqGZ+vIHlmk86OHH6jIC+6KcV8FaE2s2Ur03twIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iy8f8oFh3vOkfZW4n+NIfDGThWbkx569zMAq+l0eZ9U=;
	b=rz1PS599HpqgZi/ox/b8HOHPyiYquGgsm80g8OITQCcRr3QknpiR0uINFelErToYKkO7
	 xIjAwxNOFZ6ZuWa/VZRo09C2qXi2ahLZXxcUTCuXT3kIZaZtbGE5H/7jih7j44ww02xB5
	 8jLfX4Xw+KtukI4P9gBmAcTZRRGLTuBYdOliN+8EcvZ771oqJE8GPHr+isk3ZA5QmYuCH
	 u70J3YbN6FPZq0j+owsD3judkAWOqXUM+01/ltMSC30XmZK/V5YbxHqy/3N6GLTfn7Dyt
	 Dpkj/kRj4ipw/rVjJ5bjTMYUlNEeufsbGwOvBoDdYcMqUtGrtayW167nMXyiQxa9pnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/fd7ckI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF0F606A31F;
	Wed, 16 Dec 2026 09:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/fd7ckI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 959471F00936;
	Wed, 16 Dec 2026 09:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413768;
	bh=iy8f8oFh3vOkfZW4n+NIfDGThWbkx569zMAq+l0eZ9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g/fd7ckI7/DWEO1HJc3cED2GJSIxD2rmLvd4YZ7TJ4yrWDu8MWAwpXRNfXBllPXd5
	 mO6GI7f4UQ/ehPMKBZt36DX9tsxZsrG35p54gVViUvZkOgLrDtuv8DlrjeJXpxl2YW
	 YNk8DtZWUNjw9zJq43JKUACFlcD4ZVhY3dl2tftFDSr3v/Eds3phoMWHV6SdfoUOBf
	 dCssQ43nExBUZvmJdS89PNAoOQyugZg6xyGPo6C9cGoSE6JJF9NLGnB2cRvWrdllXS
	 bRJ63vizHl04YuDhZJ8PPV4xu0o6rkZ4xTyqhx054CwwzTYk2dxYS6z69aKdtYO0SU
	 0yB+U9J7x52Qg==
Message-ID: <sashiko-outbox-272653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laurentiu Palcu" <laurentiu.palcu@oss.nxp.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
 <20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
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
Date: Wed, 16 Dec 2026 09:36:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: imx95-blk-ctl: unmanaged pm_runtime_enable() breaks
  unbind and rebind
--

commit c3cebf536e1c8e016a264d2dedad51db7b04ccec
Author: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

clk: imx95-blk-ctl: Fix runtime PM and APB clock handling on probe errors

This commit updates imx95_bc_probe() to release the APB clock on all error
paths and to mark the device active with pm_runtime_set_active() before
enabling runtime PM via pm_runtime_enable() instead of calling
devm_pm_runtime_enable() and pm_runtime_resume_and_get().

> diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-im=
x95-blk-ctl.c
> index 84b6609343b15..c81a3cc0bde3b 100644
> --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
> @@ -394,17 +394,29 @@ static int imx95_bc_probe(struct platform_device *p=
dev)

[ ... ]

>  	if (bc->pdata->rpm_enabled) {
> -		devm_pm_runtime_enable(&pdev->dev);
> -		pm_runtime_resume_and_get(&pdev->dev);
> +		/* The APB clock enabled above belongs to the active state */
> +		ret =3D pm_runtime_set_active(dev);
> +		if (ret)
> +			goto disable_apb;
> +
> +		pm_runtime_get_noresume(dev);
> +		pm_runtime_enable(dev);
>  	}

[Severity: Medium]
Does switching from devm_pm_runtime_enable() to pm_runtime_enable() leave
runtime PM enabled on device unbind?

Because imx95_bc_driver has no .remove callback and does not set
suppress_bind_attrs, unbinding the device via sysfs runs
device_unbind_cleanup() while runtime PM is still enabled, freeing bc and
unmapping bc->base while callbacks can still run:

CPU0                           CPU1
device_unbind_cleanup()
  devres_release_all()
    ... -> pm_request_idle()
    kfree(bc)
                               pm_wq: rpm_suspend()
                                 imx95_bc_runtime_suspend()
                                   bc =3D dev_get_drvdata(dev)
                                   readl(bc->base + ...)
                                     <-- use-after-free
  device_set_driver(dev, NULL)
  dev_set_drvdata(dev, NULL)

In addition, pm_runtime_reinit() returns early when pm_runtime_enabled()
is true, so any subsequent re-bind fails in pm_runtime_set_active() with
-EAGAIN.  Using devm_pm_runtime_set_active_enabled() (or setting
suppress_bind_attrs) would avoid leaving runtime PM enabled across unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-imx95-blk-=
ctl-fixes-v2-0-18223aefa39f@oss.nxp.com?part=3D1
