Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861243;
	b=oAklOrfhiUTijt5tUFmddy0or1VZSeNAVp4Fk37mytGeiW6mOMPVuuhB91af++4P5UJ3
	 l4JtuBxRRKlLHVptdKLVWYtg0Qvl7LnjV5MlNLq/C/OV2oxDLcFXcsdL+2qOH8ZFr70Ke
	 bgafoKwxdKWvzVz3uwgs4Ml+FaexDZpnp4JiNcwgaB9bzFyjzSdTdAhjTFxw6hHsBbIF7
	 hR8kHzCRCCiiTkwHTVIIb/L9HzDlUsp+SPaqqhPiwOBSvtA5RNTqFdOqYopxkcVBOim/r
	 Z1H7JXKCgPJNOnqe3G0ks5iq8NypV7Kad32QFiXo9gADS/LvujtAzzaB0xWdR7cBItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861243;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NrF96SIil8KGBe8nlJZBi1d2hFpMpX0j6omAtAmn58M=;
	b=E2eQc9y8lOT0YZ3nC/HrtO1UhDpWl02Zt9AGUU43AsP2O9evTMpD0xvcyBodOt8MDZFI
	 sCg6eL6foWvO64HRiSD9Mad3Dp7NCNNuAO6DdFnA5/sqBhgEeZjfb5wBA/3r2ZoHwppce
	 LBuiK5w/BOotGSaDl0s9QbODRL9+D3A6y+PwO8YwsAw0Ghb71tsNQyBYd0sVZDINCnMBo
	 ygZGaOwVVvI+kVZOG5SSCqfDX71KOEUxylxaOJdMpFPnSv3U6Avz8qXtQhTNYEIamkPyu
	 LirEWhWdPfRQ7aFDa6uJ823RDGW4X3FPAgL2zLSU2d7/fyGYhXuEne6qLdidfc5lMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCAOx58o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AF8606A31A;
	Mon, 21 Dec 2026 13:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCAOx58o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4321F000D9;
	Mon, 21 Dec 2026 13:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861243;
	bh=NrF96SIil8KGBe8nlJZBi1d2hFpMpX0j6omAtAmn58M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VCAOx58o/ev3aD5rAUuMxw5PE8gTTERgjMFdzKp6TdAMSYh0hzHNnxoh2eoEOxZXs
	 2TXHbuGxzck7Hi+slSBj2MTUxB3AU9itQrpNZoLo2XOZJsNoWFkIDVW8UyWLx2SYsX
	 JoBRPWTZE3MgKLlfoW+KpTb6UhuiTomea1dGcG8g4yxqAUfnJ6Npne2sJbXnUc5iQ9
	 OrhMRI5NXOm7inO6BqulmevgPUkB4xIAEaL0xFkaZg1Uo4qybRfvkbymkOSxf+AYYP
	 drI0encd5RlbnX1n3+psHfhxtalQym5XRjlhJ5ylG2BuWEUKwFG/ObwQFEsWaV3iql
	 IBi6bPczTz6xg==
Message-ID: <sashiko-outbox-281751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y 4/4] clk: imx: imx8mp-audiomix: use
 devm_auxiliary_device_create() to simple code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261221133056.1013075-5-liguangshuo@mail.sdu.edu.cn>
References: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
 <20261221133056.1013075-5-liguangshuo@mail.sdu.edu.cn>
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
Date: Mon, 21 Dec 2026 13:53:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: imx: devm_auxiliary_device_create() blocks pgc_audio
  runtime power-off
--

commit c98df128ab3b0d17c269b6cde6706f1be1d79429
Author: Peng Fan <peng.fan@nxp.com>

clk: imx: imx8mp-audiomix: use devm_auxiliary_device_create() to simple code

This commit replaces the manual auxiliary device allocation and
registration in clk_imx8mp_audiomix_reset_controller_register() with
devm_auxiliary_device_create().

Link: https://lore.kernel.org/r/20251024-auxiliary-v2-1-a353dc9e6b1a@nxp.com

> diff --git a/drivers/clk/imx/clk-imx8mp-audiomix.c b/drivers/clk/imx/clk-=
imx8mp-audiomix.c
> index 775f62dddb11d..131702f2c9ecf 100644
> --- a/drivers/clk/imx/clk-imx8mp-audiomix.c
> +++ b/drivers/clk/imx/clk-imx8mp-audiomix.c
> @@ -230,50 +230,19 @@ struct clk_imx8mp_audiomix_priv {

[ ... ]

>  static int clk_imx8mp_audiomix_reset_controller_register(struct device *=
dev,
>  							 struct clk_imx8mp_audiomix_priv *priv)
>  {
> -	struct auxiliary_device *adev __free(kfree) =3D NULL;
> -	int ret;
> +	struct auxiliary_device *adev;
> =20
>  	if (!of_property_present(dev->of_node, "#reset-cells"))
>  		return 0;
> =20
> -	adev =3D kzalloc(sizeof(*adev), GFP_KERNEL);
> +	adev =3D devm_auxiliary_device_create(dev, "reset", NULL);
>  	if (!adev)
> -		return -ENOMEM;
> -
> -	adev->name =3D "reset";
> -	adev->dev.parent =3D dev;
> -	adev->dev.release =3D clk_imx8mp_audiomix_reset_adev_release;

[Severity: High]
Does switching to devm_auxiliary_device_create() prevent the pgc_audio power
domain from powering off at runtime?

Previously, adev->dev.of_node was left NULL.  devm_auxiliary_device_create()
calls auxiliary_device_create() -> device_set_of_node_from_dev(), copying
the parent audio_blk_ctrl DT node (with power-domains =3D <&pgc_audio>) onto
the auxiliary device.

When imx8mp_audiomix_reset_driver binds, auxiliary_bus_probe() ->
dev_pm_domain_attach() -> genpd_dev_pm_attach() now attaches the auxiliary
device to pgc_audio, since genpd_dev_pm_attach() does not skip devices with
of_node_reused set.

In this tree, imx8mp_audiomix_reset_probe() never enables runtime PM on the
auxiliary device, so pm_runtime_suspended() stays false for it.  As a
result, genpd_power_off() always returns -EBUSY and pgc_audio stays powered
on permanently at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221133056.1013=
075-1-liguangshuo@mail.sdu.edu.cn?part=3D4
