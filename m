Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731178;
	b=BGTDrKJYu2U5pFSKFkhz5l0gYGmyqCQ3gRhAmyvlQbIHPOei+tRPDAPAYPyqqir35+jt
	 Yv/VaAv7/ntHdw7IsBRTIf+yfR46RU6jV3fz5wPUMUKy1EjjeMZGPUZ2PnBUeYqBpbl1d
	 bC2VocMmeuLYk8p6B122BmmypssqEHpMvuekksyiAZJFlJtCzyow2jVc3SINX1gYtNq5H
	 Hl///HmLlJwmQXo8VuqlaDU5Fp7+k6ybu0dKlWGNILRSndqgPJrC4CzDYqeifSv1bR1o2
	 tL9A5EgNHa6EYd0bV4OsvHkmrD2AA+CNDKTT1bmShWJWmwjrqPr/jZSQKcEKnufPIcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nyMYGRUq1l7hJl2quc8wpT3ggT3MlQNJf8I5XYoHomE=;
	b=yZtDVcWm1DYDxI7vfWt+kVt6U1HewI6uGNKLDIFr5jDW2OigyNkzY+Th5HPdFq6boWRZ
	 8yYuOVea09goVeKc7DytKx13Ox2olaVGnyYmKCjBymUGIlANW6lR+7eVyEfJUv+UuQAlf
	 4QjAWVI6x/Jw3Skou/jborfxLtkHtRNt3kzEPbxGETUM8JyTX80HHWn2ioXZwMLXG+E/m
	 vZiFzCkg4g2G720SYzOaBhXHuHDZ5nDLnyA+0Ek89/Oj237VLXDPh4WSwyfYpT33vcaNo
	 8Ek9/gffsY8tgsJwNYGP/sbf+wBQr5LvV82Guy6wCyvTnoJ12KfV3pfTT+eKxnPfjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcmjnBD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BBD606A31F;
	Thu, 31 Dec 2026 15:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcmjnBD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6BB1F000C4;
	Thu, 31 Dec 2026 15:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731178;
	bh=nyMYGRUq1l7hJl2quc8wpT3ggT3MlQNJf8I5XYoHomE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AcmjnBD4tPBLL9J4s+S9cvCRScU7T9KQtpmeZsVVSyiAjgdcKm2Oqzb3puqcAzjA9
	 ykvLHIN7wgX0v6MvlY4U5m1QMVpnebt/srmNqHnImGZdt+dkEZKUBYmJOlpKf1vywN
	 pFOOW4C55qHB6BzP6fBTpam4HvN1UsfZHoyrJ9tEFFVuRzmU7x/41zGKa4Grkm6Ssg
	 EMrx6pvqui45Ygv37cSxlBRAjAVSxlSNbINq23a/7SRgH2BS1D4R3phb9xSB0fpub6
	 Q00tUXQAyaG/xMpXnxfR1BqTrUfyZtGYshOcWT1ANvg1T2oxhP0d9u9BwUJD7SWaaS
	 oUAzK4jIjp/Cw==
Message-ID: <sashiko-outbox-294069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/7] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-msm8974-usb-hsic-v3-4-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
 <20261231-msm8974-usb-hsic-v3-4-d48dbdedb45d@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 15:32:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: qcom-usb-hsic: root hub autosuspend can halt EHCI before
  phy_calibrate()
- [Medium] phy: qcom-usb-hsic: leak PHY clocks and refcounts on
  calibrate failure
--

commit a734c600764e46729a9aa8397ff762ea2b054ab4
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

phy: qcom-usb-hsic: engage HSIC mode from phy_calibrate()

This commit moves enabling HSIC mode and disabling auto-resume out of
qcom_usb_hsic_phy_power_on() and into a new qcom_usb_hsic_phy_calibrate()
callback so they run after the chipidea host starts.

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

[Severity: Medium]
Can root hub autosuspend halt the EHCI controller before
qcom_usb_hsic_phy_calibrate() engages HSIC mode?

During usb_add_hcd(), hub_probe() sets a 0 ms autosuspend delay on the
root hub and schedules HUB_INIT2 after 20 ms (bPwrOn2PwrGood * 2).  It
then synchronously runs onboard_dev_create_pdevs(), which can sleep for
onboard device reset and power-on delays before phy_calibrate() runs.

host_start()                          kworker
usb_add_hcd()
  hub_probe()
    hub_activate(HUB_INIT)
    onboard_dev_create_pdevs()        (20 ms elapses)
                                      hub_init_func2()
                                        PORT_CONNECT =3D=3D 0
                                        usb_autopm_put_interface_async()
  pm_runtime_put_sync_autosuspend()
                                      ehci_bus_suspend()
                                        HOSTPC_PHCD =3D 1
                                        ehci_halt()  <-- host halted
phy_calibrate(ci->phy)
  ulpi_write(ULPI_HSIC_CFG, 0x01)

Because HSIC mode is not yet engaged, HUB_INIT2 sees PORT_CONNECT =3D=3D 0
and drops the HUB_INIT runtime PM reference.  ehci_bus_suspend() then
halts EHCI and, with has_tdi_phy_lpm set, gates the PHY clock via
HOSTPC_PHCD (which ehci_bus_resume() skips as bus_suspended is 0).

Engaging HSIC mode with the host halted can miss the onboard device
connect or time out the ULPI write.  Holding a runtime PM reference on
the root hub across phy_calibrate() in host_start() would prevent
autosuspend until HSIC mode is enabled.

> +	if (ret)
> +		return ret;
> +
> +	/* Disable auto-resume */
> +	return ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
> +			  ULPI_IFC_CTRL_AUTORESUME);
> +}

[Severity: Medium]
If either ulpi_write() fails here, does host_start() leak
phy->power_count, phy->init_count, uphy->phy_clk, and uphy->cal_clk?

Previously these writes ran in qcom_usb_hsic_phy_power_on(), which
unwound both clocks on error.  Now usb_add_hcd() has already sent
CI_HDRC_CONTROLLER_RESET_EVENT to ci_hdrc_msm_notify_event(), calling
phy_init() and phy_power_on(), before host_start() calls phy_calibrate():

drivers/usb/chipidea/host.c:host_start() {
	...
	ret =3D phy_calibrate(ci->phy);
	if (ret) {
		dev_err(ci->dev, "failed to calibrate the PHY: %d\n", ret);
		usb_remove_hcd(hcd);
		ci->hcd =3D NULL;
		goto disable_reg;
	}
	...
}

Unlike host_stop(), this error path never sends
CI_HDRC_CONTROLLER_STOPPED_EVENT (and does not restore pins_default if
pins_host was selected).

Because ci->hcd is cleared and ci_hdrc_msm sets
CI_HDRC_OVERRIDE_PHY_CONTROL, neither ci_hdrc_host_destroy() nor
ci_usb_phy_exit() cleans up the PHY on unwind, leaving the PHY refcounts
and both clocks leaked after ci_ulpi_exit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-msm8974-us=
b-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com?part=3D4
