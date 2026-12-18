Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609196;
	b=bOD2sk63sOrspeALHpVtSf7AzNdz2ZqRPa0DilMdD7eJb08leGAPMNVfjZZrhvjs5sTK
	 LwdXdw8r0CAcDde5GzBwVQMkmHyL36PTrZTc5wWmBGngDxzD0VpV3nkX2171ZQQM8nEA1
	 lMgz6kzIlM3YhrvLoffrFtOwB4j7ptjmx7nXIluE7ZsAePUv1q3VJW1fh+zNrwmiVNlvT
	 zXlnZops9O0lOA0NmeXhV7hFwpQFL2nH+tDnknqyDf1NlKnYm/qn+SdgAm2ES+h8FfHBN
	 cvf5TvwHa3HCeTYsr0a0aKgy38XGQtCaxOXWdMMnJYXM+CGgACsa9KPUWH54o5hlyvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MgmO7xUsWXaXp7q7Es6s21geyhd8oVFF8up3ykU7uA8=;
	b=BAhszyJY8eJ4A1QqF65tcA5FeV+DnOM9D/FteIy7+rU6HuafABBK2bSI9u4eiDAWXMUA
	 RXI8ZZ5wsqWBCJNAoV1Y8Rk5uU5O9rY0qdwhciu2fx5zmgYRnbJKPKYos6RQbZYa8tm5s
	 kC2ZT31GqNDN/pWCfwA4gGs1TrguviRqb9xbO0NCieUVYWvi1ExOJEVTpvxQftR7Y9dDe
	 JG/XzjMimZJEKBWRBWp3VTR+eLlQ0lQXQROXxHy8TwkprPZtw1FVlovvx6jIH1adgAmJO
	 yrhflgE5Mshu2PPUoPByzFOGJo1Pi26hd4vu4wG4CvK1sKR4XsSIdA14K6V63xao+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjZCCMYx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A15606A32D;
	Fri, 18 Dec 2026 15:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjZCCMYx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8B41F000DB;
	Fri, 18 Dec 2026 15:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609195;
	bh=MgmO7xUsWXaXp7q7Es6s21geyhd8oVFF8up3ykU7uA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TjZCCMYx6IyTcQQGopREUXpneFWaHSc91oxCXaTK/8MK6gXRFlXxh9IhXrwJ3bA9R
	 N4b+909IOh9CxDDn+16mscw8HWsPGBzhSa8GPB65W1mzlPpjbXTYJ7kr3nj9u477QL
	 vqYKEwKfktUS/nHpKbsBwzfJ0TtiSV1KcnrTP1MGylGXbQVCFSaYmpDNTe6o4bpgmy
	 YMnIBVeh0sl3BiS7C1KbZlcXHFAmGyC/f+yqdkrWtZhgp5GrvYpITPM62EYBvjurPW
	 bBfagdD2KQ5RFcAzt/dLX/GqJx+yrbYDBZ/Tc7gERJjsLpEkNhpNJ9euC7u66yhnaN
	 WR0GOGbuaDM0w==
Message-ID: <sashiko-outbox-278105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] clk: qcom: gcc-nord: add support for the Seca
 GCC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 15:53:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: qcom: gcc-nord: CONFIG_CLK_SECA_GCC omits gcc-nord.o
- [Medium] clk: qcom: gcc-nord: sparse gcc_seca_resets slot 30 targets
  register 0x0
- [Medium] clk: qcom: gcc-nord: unchecked NULL match data in
  gcc_nord_probe()
--

commit cc55207185877b6e02b7cde2c9720f6e44c97848
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

clk: qcom: gcc-nord: add support for the Seca GCC

This commit adds support for the Qualcomm Seca main GCC in gcc-nord.c by
introducing a Seca descriptor that drops the QUPv3 wrapper 3 clocks and
reset and uses the Seca PCIe link clock offsets.

> diff --git a/drivers/clk/qcom/gcc-nord.c b/drivers/clk/qcom/gcc-nord.c
> index 66080f653f96e..38c8c60c65d24 100644
> --- a/drivers/clk/qcom/gcc-nord.c
> +++ b/drivers/clk/qcom/gcc-nord.c

[ ... ]

> @@ -1807,6 +1808,40 @@ static const struct qcom_reset_map gcc_nord_resets=
[] =3D {
>  	[GCC_TCSR_PCIE_BCR] =3D { 0xb901c },
>  };
> =20
> +static const struct qcom_reset_map gcc_seca_resets[] =3D {

[ ... ]

> +	[GCC_PDM_BCR] =3D { 0x1a000 },
> +	[GCC_TCSR_PCIE_BCR] =3D { 0xb901c },
> +};

[Severity: Medium]
Does omitting GCC_QUPV3_WRAPPER_3_BCR from gcc_seca_resets[] leave a
zero-initialized hole that targets register 0x0?

Because GCC_TCSR_PCIE_BCR is at index 31, ARRAY_SIZE(gcc_seca_resets) stays
32 and index 30 is zero-initialized.  qcom_cc_really_probe() relies on
fwnode_reset_simple_xlate(), so reset ID 30 is accepted, and
qcom_reset_set_assert() updates map->reg without rejecting zeroed entries.

If a consumer asserts or deasserts reset ID 30 on qcom,seca-gcc, it will
toggle bit 0 of offset 0x0, which is PLL_OUTCTRL in PLL_MODE of gcc_gpll0,
silently disabling the main GCC PLL output instead of returning an error.

[ ... ]

>  static const struct of_device_id gcc_nord_match_table[] =3D {
> -	{ .compatible =3D "qcom,nord-gcc" },
> +	{ .compatible =3D "qcom,nord-gcc", .data =3D &gcc_nord_desc },
> +	{ .compatible =3D "qcom,seca-gcc", .data =3D &gcc_seca_desc },
>  	{ }
>  };

[Severity: Medium]
Should gcc-nord.o also be added to obj-$(CONFIG_CLK_SECA_GCC) in
drivers/clk/qcom/Makefile?

Currently gcc-nord.o is only built under CONFIG_CLK_NORD_GCC, while
CONFIG_CLK_SECA_GCC only builds negcc-seca.o and nwgcc-seca.o and does not
select CLK_NORD_GCC in Kconfig.

On a Seca-only kernel with CONFIG_CLK_SECA_GCC enabled and
CONFIG_CLK_NORD_GCC disabled, qcom,seca-gcc will have no driver, breaking
peripherals that depend on the main GCC.  Likewise, with CLK_SECA_GCC=3Dy a=
nd
CLK_NORD_GCC=3Dm, gcc-nord.o is only built as a module.

[ ... ]

>  static int gcc_nord_probe(struct platform_device *pdev)
>  {
> -	return qcom_cc_probe(pdev, &gcc_nord_desc);
> +	const struct qcom_cc_desc *desc =3D of_device_get_match_data(&pdev->dev=
);
> +	unsigned int i;
> +
> +	if (desc =3D=3D &gcc_seca_desc) {
> +		for (i =3D 0; i < ARRAY_SIZE(gcc_seca_absent_clocks); i++)
> +			gcc_nord_clocks[gcc_seca_absent_clocks[i]] =3D NULL;
> +	}
> +
> +	return qcom_cc_probe(pdev, desc);
>  }

[Severity: Medium]
Can desc be NULL here if gcc-nord is bound without an OF match?

gcc_nord_driver does not set suppress_bind_attrs, so a device can be bound
via sysfs driver_override without matching gcc_nord_match_table.  In that
case of_device_get_match_data() returns NULL, and qcom_cc_probe() ->
qcom_cc_map() triggers a NULL pointer dereference on desc->config.

Checking for !desc and returning -EINVAL would avoid the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca-gcc-s=
egcc-v2-0-09f0e80870ed@oss.qualcomm.com?part=3D3
