Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748423;
	b=IV2Qz7/d2ggLbIy5pCJaRvPKFqHFASuog/TuHbgnLL6lf8VPVv2BfE0sZN4Pm4NJHvmH
	 6IVTWHTabYl7AmpO4wYcNtJ3EFNBNGArYYYxP53oA0qI0nO/Fy08JoaeOrij8Sbmd0Yi8
	 DDpgnLTlwPqt9D4ZdIFMGm8YD+nJugjYo04QX1dDR7nfYYyhL1SQ9AjGYSh9MLZGpFroO
	 +q8WDsE/bUxv0s0uhbFVgvup8V+0t+b+EgkwgJMDM44tXWvV3cSiGBOGlRKaGxnqnJ28w
	 p9W3cuBmWVym0DF0d9UUiR7FMuL8hN7Jrlyd5ScZlDGIk93yGLRBEb/EGK29OhruU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EBbB9QjY1EKZKn8ZNfrAZqM+lVCArRW31hPaKWY9DnU=;
	b=rehZjLaKa4vOvxVovzeWtqQdd4Oj1SFcI3elyWep0Ut9//Cqyn0S1jkI5X6tmCuxdOqK
	 GXuGOSxYuEIjV8Zba5WxccdCqEL4pJY7ZxEUyULqOvHdQF9tsNKgZoBCUcLcVyniAuo1e
	 fURXGLDAB3b9C0Ymsqi2YDo0Mdi0HbrAJ1iO9SrjVSJkMTlyYbgmTWZZuROjCvfim+lcn
	 6GhyNR5Bqyw8PSkQrvghqWiGqzlxOApnH2DNkstx7OzoBtn3uQ8Q+q5PCq9xU3eaE6rdO
	 2kVddCtWAGKPnZEWDgrhrnhvxAob1XubEpCdhQuXD2ulZpMKnZqLc6NEV0gTYVel6bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2xKFKZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD49F606A68F;
	Tue,  8 Dec 2026 16:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2xKFKZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43BE41F00A07;
	Tue,  8 Dec 2026 16:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748423;
	bh=EBbB9QjY1EKZKn8ZNfrAZqM+lVCArRW31hPaKWY9DnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l2xKFKZYEqdgBLC6x8YiL60dX+hczxjUot2WGjvHrvv8w9DeTkNnVx0hW0tmvVpAF
	 Oz+A6ytNUHwEpGCcZ5xtjzA6s20CJSCnp8sNfH2lfsPQ5A+7G2VFxnux5+BRlhYtbx
	 KRgGmGFQJgSmh/zYul14XITK+iRFa++usXm1dUNa3DnUNrWPViOAWfj0zZ7pRPX4RE
	 qyhkW/mfbwfJDbnEEO7yCGJNfoaaSLFGTlyRc4jf5bgbx6eCfnxxIVT6jhHDXGNG5z
	 6BJiTC7QMi877wUJXSjAjfpJdr8XRaiAfK9yuqvKJlhFoAyfQvS5BZ8qZ/y69UBM8x
	 lFDzpGaRZFuUA==
Message-ID: <sashiko-outbox-257075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ACPI: LPSS: passing &adev->dev does not enable clock runtime
  PM tracking
- [Medium] ACPI: LPSS: dangling core->dev pointer in
  register_device_clock()
--

commit b166c553b8a969792905ae42491f0e09df0c44b6
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

ACPI: LPSS: Pass struct device * in clock registration

This commit passes &adev->dev instead of NULL to the clock registration
helpers in register_device_clock() so the clocks are associated with the
ACPI companion device.

> diff --git a/drivers/acpi/x86/lpss.c b/drivers/acpi/x86/lpss.c
> index fa0f1b61614d1..b5cbcdeb45d77 100644
> --- a/drivers/acpi/x86/lpss.c
> +++ b/drivers/acpi/x86/lpss.c
> @@ -431,13 +431,13 @@ static int register_device_clock(struct acpi_device=
 *adev,
>  	prv_base =3D pdata->mmio_base + dev_desc->prv_offset;
> =20
>  	if (pdata->fixed_clk_rate) {
> -		clk =3D clk_register_fixed_rate(NULL, devname, parent, 0,
> +		clk =3D clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>  					      pdata->fixed_clk_rate);
>  		goto out;
>  	}

[Severity: Medium]
Does passing &adev->dev actually enable runtime PM tracking for these clock=
s?

clk_pm_runtime_init() only enables runtime PM tracking when
pm_runtime_enabled(dev) is true at registration time, but
acpi_init_device_object() calls device_set_pm_not_required() and never enab=
les
runtime PM on struct acpi_device.  core->rpm_enabled therefore stays false.

The LPSS power domain (acpi_lpss_pm_domain) lives on the physical platform
device attached in acpi_lpss_platform_notify(), not on &adev->dev.  Binding
clock runtime PM to that platform device would also risk deadlock, since
drivers like 8250_dw call clk_prepare_enable() in dw8250_runtime_resume().

>  	if (dev_desc->flags & LPSS_CLK_GATE) {
> -		clk =3D clk_register_gate(NULL, devname, parent, 0,
> +		clk =3D clk_register_gate(&adev->dev, devname, parent, 0,
>  					prv_base, 0, 0, NULL);
>  		parent =3D devname;
>  	}
> @@ -450,7 +450,7 @@ static int register_device_clock(struct acpi_device *=
adev,
>  		clk_name =3D kasprintf(GFP_KERNEL, "%s-div", devname);
>  		if (!clk_name)
>  			return -ENOMEM;
> -		clk =3D clk_register_fractional_divider(NULL, clk_name, parent,
> +		clk =3D clk_register_fractional_divider(&adev->dev, clk_name, parent,
>  						      0, prv_base, 1, 15, 16, 15,
>  						      CLK_FRAC_DIVIDER_POWER_OF_TWO_PS,
>  						      NULL);

[Severity: Medium]
Can passing &adev->dev here leave a dangling core->dev pointer and cause a
use-after-free in clk_core_get()?

__clk_register() stores core->dev without taking a reference, and lpss.c ne=
ver
unregisters these clocks (lpss_handler has no .detach callback).  On dynamic
SSDT unload, acpi_device_del_work_fn() unregisters the companion platform
device and frees adev in acpi_device_release(), leaving core->dev dangling.

Because clk_register_gate() and clk_register_fractional_divider() errors are
unchecked, a failure in one leaves the child clock on clk_orphan_list with
core->dev pointing to the freed adev.  Any later clock registration then ru=
ns
clk_core_reparent_orphans_nolock() -> clk_core_get() -> dev_name(core->dev).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D1
