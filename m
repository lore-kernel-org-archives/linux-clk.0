Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748430;
	b=vVABTmoABHG3KaQmvjP7Iss1MOKPAv4+Y4WbJvMBQrp5sj8eoKg57cbeidhiShMuAt+w
	 AmAgzRkBL+B/l9K5E82E1rkYtHjEu0S0gYLGj4A4D3SOZh0zvp4j9J/Inh3DYypn9stq+
	 8g9rjTmDlx6oLJvFAFvjjjyP8WfqmTzvgcujSj796ZN1IW0t/a6xhe3X+PXXsON3BguM7
	 Q8k4TBrEAGPEaQRHwHgJSNpPKFV/J+90/FL7kqyfgk66q3xEGnft9PEPRiITNkVqEe0dD
	 GumyQTH1ZJRPBkekmbovfOUlA6xN/aL4Fi2HCpBHII89ovtLd8lsBZ37R4MkF3mt9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OV23nVIQ4OZfmtMeMlUdxSkmK4Fa6UGuiHsPjzCloEk=;
	b=Cr+Pxc0RmlDaYZBr6bDDefunnUpr+cxbPcu+UUj3+Ui1FVAwK6yiV1hPicoNcjr80rne
	 Pq2eXP0MTneV8KJbVGC8s8yIfSluXULeTs9RJhhBCr/ldlujfQvky4TCG8AnFn9fJzXxP
	 xDfQganKSGa1+RL2vdqKo3jivPzZAi+sh9Xd4XhDrSQHxMZi5TbGBiy1NXeh4QRPfkg+P
	 45fo6kEvPe9BnsdqO8yobq/8UT2r4uZg5J3FgCc2nmrFoGAERCXdouTa1OosBRyQFHpxq
	 db4KrAC/l9mK7bK6DBa+QhTjO9LhtdmDU2jTzc4NwXB2nebJZwz9/+2Lw1VSXMaiApg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXHxE18Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18397606A31D;
	Tue,  8 Dec 2026 16:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXHxE18Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CED71F00A07;
	Tue,  8 Dec 2026 16:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748429;
	bh=OV23nVIQ4OZfmtMeMlUdxSkmK4Fa6UGuiHsPjzCloEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXHxE18YNwDpE7z+JoQ0to6c4w/gp2rChKfEUnQ3kzmhUjq/6dol6wdgdVQavz1+A
	 DUfixoFj40LYF26adBkrtUU6rMvpnNOqGu+j/MZhPHMAP2VTnNRmaAr84rBM5djfCU
	 CjP2UJeNaVLlHZsJNr3BJh5JMfsg41rlSDm/nu0zU5JVab2Bbv/9X/EMPuNTx7YeJk
	 dxqvNO+KSSX3PshmQzW6oU6s8LLG+nDAbrGPnxdtdCNQF0psuyjsKRn1ZrTYrB+rzU
	 ce3tAr1vX39upbDcvPDYPJ8tE0KFciAxvy3LvqXb9bUKuVS9vSF9RZmcq0Ep4vnrIG
	 +Uga0Uy7E6KmQ==
Message-ID: <sashiko-outbox-257087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 13/19] mfd: intel-lpss: Pass struct device * in
 clock registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-13-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-13-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mfd: intel-lpss: ACPI runtime PM enabled too late for clock
  tracking
- [Medium] mfd: intel-lpss: passing lpss->dev to clk_register_*() pins
  parent module
--

commit 0ea6a5d3872c03fc1511848bba039a152f997b75
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

mfd: intel-lpss: Pass struct device * in clock registration

This commit passes lpss->dev instead of NULL when registering the LPSS
root, gate, and fractional divider clocks so the clock framework can
associate them with the LPSS device.

> diff --git a/drivers/mfd/intel-lpss.c b/drivers/mfd/intel-lpss.c
> index 4e5fd6302c39a..29dca4a4c26a2 100644
> --- a/drivers/mfd/intel-lpss.c
> +++ b/drivers/mfd/intel-lpss.c
> @@ -296,14 +296,15 @@ static int intel_lpss_register_clock_divider(struct=
 intel_lpss *lpss,
>  	int ret;
> =20
>  	snprintf(name, sizeof(name), "%s-enable", devname);
> -	tmp =3D clk_register_gate(NULL, name, __clk_get_name(tmp), 0,
> +	tmp =3D clk_register_gate(lpss->dev, name, __clk_get_name(tmp), 0,
>  				lpss->priv, 0, 0, NULL);
>  	if (IS_ERR(tmp))
>  		return PTR_ERR(tmp);

[Severity: Medium]
Does runtime PM tracking actually get enabled for clocks on ACPI-enumerated
LPSS devices?

__clk_register() -> clk_pm_runtime_init() checks pm_runtime_enabled(dev)
only once at registration time, so core->rpm_enabled stays false if runtime
PM is not yet enabled on lpss->dev.  On the ACPI path, runtime PM is
enabled only after intel_lpss_probe() returns:

drivers/mfd/intel-lpss-acpi.c:intel_lpss_acpi_probe() {
	...
	ret =3D intel_lpss_probe(&pdev->dev, info);
	if (ret)
		return ret;

	pm_runtime_set_active(&pdev->dev);
	pm_runtime_enable(&pdev->dev);
	...
}

Because of this ordering, clock runtime PM tracking remains disabled on
intel-lpss-acpi, so clk_disable_unused() or clk_summary reads can still
access lpss->priv registers while the device is runtime-suspended.  Enabling
runtime PM before intel_lpss_probe() would match the PCI path.

[ ... ]

> @@ -337,7 +338,7 @@ static int intel_lpss_register_clock(struct intel_lps=
s *lpss)
>  		return 0;
> =20
>  	/* Root clock */
> -	clk =3D clk_register_fixed_rate(NULL, dev_name(lpss->dev), NULL, 0,
> +	clk =3D clk_register_fixed_rate(lpss->dev, dev_name(lpss->dev), NULL, 0,
>  				      lpss->info->clk_rate);
>  	if (IS_ERR(clk))
>  		return PTR_ERR(clk);

[Severity: Medium]
Does passing lpss->dev here and in intel_lpss_register_clock_divider() cause
a regression where rmmod intel_lpss_pci or rmmod intel_lpss_acpi fails with
-EWOULDBLOCK?

Passing a bound device causes __clk_register() to set core->owner to
dev->driver->owner (intel_lpss_pci or intel_lpss_acpi).  When MFD child
devices acquire the clock via devm_clk_get*() -> clk_get_sys(),
clk_hw_create_clk() pins that parent module with try_module_get().

Because intel_lpss_remove() -> mfd_remove_devices() is what unbinds those
children and releases their clocks, delete_module() -> try_stop_module()
rejects unloading the parent module while any child device is bound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D13
