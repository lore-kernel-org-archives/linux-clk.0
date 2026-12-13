Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161797;
	b=WXdB8p6vUUOzYNWpAEZJhEqnVNyx1KvMXTBIV5heE83u1qj3OmB7Rix811I4rRzVDOTx
	 5my9Bk2jEgd0ODagEYOaH5P7k5RolwFhuFb1IyMObB0rQN/bYyNDe9fR+J5RytfTFwb30
	 i+jGnW/exCBEW2JN0i0AtS2QUBUbOX80UQ7VPqCsKLJZw24Ki0t5vOrs0ZL/iJo+2G4NM
	 /wWps/vP/XWiBGy4tCmANGT3AI5rjClZyKHIoiqqNosvAVwARSI6gxfhth9lbCs7EfEeJ
	 HtZJ9uxqNaefcFBcg3mkOv3X3pCKPeatjLf55ixO4ylzG87QXyJJt3kOMjv1Rf4rA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lfz6GlpyKIyooEEvxFmOAGyiPQ3ctTvWHAmjTm6zIGs=;
	b=wMHYgFJBop6n5uR64kViKV2vkef3ghSNghzTFfplJgH/HLorJBpvReMfcghyeJunmfFI
	 9V1ytLpRcmF2z0PbQGuwX+3qFXriy2b3q40rsUhRoPbMrSGh+Tri0VhkKA/7uAOideTUV
	 5mNMEaLnRFTdOA4pExqV35eKvvDYtRPf09IEr8lhQEt3puP0K+bWEeBYHgM6Axdt3q2EM
	 YV2WGuyLhXMj0zr1iyaPIVD7vZ4sPIMGb2jr1HD5rY5+0Zmt+vycQ3zNJzshR//9oBnDc
	 7xw6ardQcJiKR/ESFOGuZmPiavPAmZnZQYm6Wpk6snZqmibGgpUqRsx8Da4PjLvnQ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d67Z2ExB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33422606A31D;
	Sun, 13 Dec 2026 11:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d67Z2ExB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709811F00936;
	Sun, 13 Dec 2026 11:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161796;
	bh=Lfz6GlpyKIyooEEvxFmOAGyiPQ3ctTvWHAmjTm6zIGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d67Z2ExBg65PlrKWtyvh3W6x58PHqofvjhAfxQpUmovvbLPe4if58q6dNUjLUGYNn
	 nj2NVrQN4nUCVS/ZSI8V7pyF22SMNX+Zmc0tNOV22lF37/wphpQaPoWC7XafCf96+p
	 YZpBj0UtRmVaKrrJuaPxVirn5npSyBI/fwyaX1ZzLbmxX28phZhrF2qq/OEjijYHzt
	 2uTTxQjmBa15X1r2s6SxUhltcuIhFbtmaq/ahNWCDD7EJRXj7u0lgtYPUh6qyIgKip
	 QhF3sYWOBVlc5mq2gQsZYE2VUSbro/z1KaJe5/N3Heze4NZx/Qqfblh5Uyes9vqlEG
	 Ql4O7mMyj80Cg==
Message-ID: <sashiko-outbox-266700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-5-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-5-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 11:36:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: xhci-plat: unconditional host bind to dual-role
  amlogic,t7-usb
- [Medium] usb: xhci-plat: T7 USB2 PHY not reinitialized before
  xhci_resume()
--

commit 7dd6b901cd5f2c9a25b149109398ca59337734d3
Author: Lucas Tanure <tanure@linux.com>

usb: host: xhci-plat: add Amlogic T7 support

This commit adds Amlogic T7 support to xhci-plat by matching the
"amlogic,t7-usb" compatible string and setting the XHCI_NO_64BIT_SUPPORT
and XHCI_RESET_ON_RESUME quirks.

> diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
> index 94ab45c10c168..15725e5e83228 100644
> --- a/drivers/usb/host/xhci-plat.c
> +++ b/drivers/usb/host/xhci-plat.c
> @@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell=
_armada3700 =3D {
>  	.quirks =3D XHCI_RESET_ON_RESUME,
>  };
> =20
> +static const struct xhci_plat_priv xhci_plat_amlogic_t7 =3D {
> +	.quirks =3D XHCI_NO_64BIT_SUPPORT | XHCI_RESET_ON_RESUME,
> +};

[Severity: Medium]
Can xhci_resume() reset and start the controller before the T7 USB2 PHY
is reinitialized?

During system suspend, hcd_bus_suspend() exits the PHY via
phy_meson_g12a_usb2_exit(), which pulses reset and disables its clock,
and genpd powers off PWRC_T7_USB_COMB.  On resume, the parent platform
device runs xhci_plat_resume_common() -> xhci_resume() before the child
root hub's hcd_bus_resume() calls usb_phy_roothub_resume().

With XHCI_RESET_ON_RESUME and no resume_quirk, xhci_resume() runs
xhci_reset(), xhci_init(), and xhci_run() -> xhci_start() while the PHY
is still uninitialized and unclocked.  As noted in commit "phy: amlogic:
phy-meson-g12a-usb2: add T7 support", an unready T7 USB2 PHY can cause
xhci_start() to time out with -ENODEV.

Also, if wakeup or runtime PM is enabled via sysfs, PWRC_T7_USB_COMB
still powers off (no GENPD_FLAG_ACTIVE_WAKEUP), while
usb_phy_roothub_resume() or hcd_bus_resume() skips PHY init, leaving
phy-meson-g12a-usb2 (which has no power_on op) uninitialized.

[ ... ]

> @@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] =
=3D {
>  	}, {
>  		.compatible =3D "brcm,bcm7445-xhci",
>  		.data =3D &xhci_plat_brcm,
> +	}, {
> +		.compatible =3D "amlogic,t7-usb",
> +		.data =3D &xhci_plat_amlogic_t7,
>  	},

[Severity: Medium]
Can xhci-plat bind and drive VBUS on an "amlogic,t7-usb" port configured
with dr_mode =3D "peripheral" (or defaulting to "otg")?

Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml references
usb-drd.yaml#, which allows "host", "peripheral", and "otg" (defaulting
to "otg").  Neither xhci_generic_plat_probe() nor xhci_plat_probe()
checks usb_get_dr_mode().

When probed on a peripheral port, usb_add_hcd() calls
usb_phy_roothub_init() -> phy_meson_t7_usb2_port_init(), which sets
U2P_R0_HOST_DEVICE | U2P_R0_ID_PULLUP | U2P_R0_DRV_VBUS, driving VBUS
against an upstream host and conflicting with future DRD binding.

Validating usb_get_dr_mode() before usb_add_hcd() and refusing
unsupported roles (or using a DRD glue driver) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213112510.9611=
41-1-tanure@linux.com?part=3D4
