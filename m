Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361282;
	b=kyXVv6pq98TmXkbkHmymTWnAExm/BE4sUaBNEMmrcqNecZmXNLlSaNfnjrDG741kgMY5
	 8dWrUsNMB/qpnL99SsKAOignYDOGDoG4G9qO2qVT4UoSAgXeB4F8K5XQh4+TGMHvJ+W0N
	 2PTGlrEzR6fdxSjTfVhKa34Y3oG8hCFMq5ZScKswTBQsiomGmbm1YUFlPgiX1eTGcdLrS
	 PHpwFCFuht36blsMFBIjUw/m/n4Y9lFjiiv63j4beUIZ8ogEhA/sTNYsfeFub+D6N8Egi
	 xNMCCXud/6rMH34nCK3Hc6MxTxKVcVoPd09Xu2+3RxJMcheGuMpdU2WwCW/hXaac9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5GlVuolbqrXLmN4i6eRjPUdfuoRqOi1ITDQQyNqZd2g=;
	b=y/XjvrkvaWkfjzmpFC9L4b9uff1mKcLpLYwEVrUnEbKommYr7hrkfjnbT3TuadMjvHw3
	 LGik2vYQ9ORNCTL29M8PSRIFfiS3DRJXGC2nVZDu2nnCnHspC5kclHRcDLbWh0MEDVnVd
	 CWpwzft1Y8xFKrCu6wuyabQXfOREuS7nhyHEPAsEvYXUwFhS9WwYlell39ydUGGzjSuPX
	 NaSgEQ5bxXmD7beU51nNkDOphJPi2Dq1Ej3dc107cwJCG2B1I2FPm12Q0G743079xKns2
	 9Vw8fm57MNHYz1ihXSU2KhX5J4UoAhALyu51J2IfDw5hlmCehdlYiJibDeVpzxWpSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LapPst2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7C1606A32C;
	Tue, 15 Dec 2026 19:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LapPst2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D60E1F00936;
	Tue, 15 Dec 2026 19:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361281;
	bh=5GlVuolbqrXLmN4i6eRjPUdfuoRqOi1ITDQQyNqZd2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LapPst2WEzD/h8Kcpsbwhse2ehmFcDQLRN/ulWK7WwXXbIeR5ydxutjR8ncCBxiq+
	 /deTg45HENxPH2BBLtYOzGkMqafzDirmhDVPLtIGjxCokHVOoWbzv4HC+53IBZfNFP
	 9WfZ5OoIYfgzWNepsb7SgkpTRAuTsaYiSGOwTneIzLxu0ZsoRy80sj8j0TuwnMvu+w
	 4ntRB8d/xMxpp7kZHOouvl/salPNZuD2yPjvfPGLdY0RwUD3jqLcLWKGiMRgoLy7Ak
	 XN0B62roajeRQMl4OdRDFsgOEtTLsQPok+pG8YSAraMsMDbH6RdD8wXFK9rmVgSA9F
	 W6hKEtD4OsiOQ==
Message-ID: <sashiko-outbox-271304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-5-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-5-f0ecf46d43bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 19:01:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: qcom-usb-hsic: ULPI write errors in calibrate() silently
  ignored
- [Low] phy: qcom-usb-hsic: missing Fixes trailer for HSIC mode timing
  bug fix
--

commit e3bebdb9d553b9710353961c4f7814a345133c66
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> phy: qcom-usb-hsic: engage HSIC mode from phy_calibrate()
>
> The PHY power-on sequence ends by engaging HSIC mode. With chipidea,
> power-on runs before the host is started, and the HSIC connect of an
> already-present device is latched at the moment HSIC mode is engaged:
> performed before the host runs (and before an onboard hub is taken out
> of reset), the connect is lost and the device is never seen. This is
> why the APQ8074 dragonboard USB4604 hub never enumerated on mainline
> while the vendor kernel - which performs the whole PHY sequence after
> usb_add_hcd() - sees it on every boot.
>
> Keep the calibration setup and the pad mux in power-on, and move the
> HSIC mode enable (and the auto-resume disable) into the calibrate op,
> which the chipidea host now invokes after the host is up and the
> onboard device reset has been released.
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.co=
m>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This fixes a bug where engaging HSIC mode during power-on caused
already-connected devices to miss the connect event.  Should this include:

  Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")

Any backport would also depend on commit "usb: chipidea: host: calibrate
the PHY after starting the host".

> diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualc=
omm/phy-qcom-usb-hsic.c
> index 46f3a64f728b1..a5bb386b21037 100644
> --- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
> +++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c

[ ... ]

> @@ -85,6 +74,26 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
>  	return ret;
>  }
> =20
> +static int qcom_usb_hsic_phy_calibrate(struct phy *phy)
> +{
> +	struct qcom_usb_hsic_phy *uphy =3D phy_get_drvdata(phy);
> +	struct ulpi *ulpi =3D uphy->ulpi;
> +	int ret;
> +
> +	/*
> +	 * Engage HSIC mode only now, with the host running and the
> +	 * downstream device out of reset: the connect is latched at this
> +	 * point, and a hub that has already booted asserts it right away.
> +	 */
> +	ret =3D ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
> +	if (ret)
> +		return ret;
> +
> +	/* Disable auto-resume */
> +	return ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
> +			  ULPI_IFC_CTRL_AUTORESUME);
> +}

[Severity: Medium]
Can ULPI write failures in qcom_usb_hsic_phy_calibrate() now go silently
unnoticed?

Previously, these ulpi_write() calls ran in qcom_usb_hsic_phy_power_on(),
where a timeout from ci_ulpi_wait() disabled the PHY clocks, logged an
error in phy_power_on(), and failed host_start().  Now neither
phy_calibrate() nor host_start() checks or logs the return value:

drivers/usb/chipidea/host.c:host_start() {
    ...
		phy_calibrate(ci->phy);
	}

	return ret;
}

If either write times out during host startup, host_start() still returns
0 with no log message, leaving the HCD registered, the PHY clocks enabled,
and HSIC mode or auto-resume misconfigured.

Checking the return value of phy_calibrate() in host_start() and unwinding
on error would preserve the previous error handling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com?part=3D5
