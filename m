Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557759;
	b=4S8Ys5CenTTIKfZeVeHFJ72HFHUve6KodNsuCovR1Xf3bdtwBjH/mkPe+wlnym7w9yer
	 5jy8N09wgGtZo/RSmFa8kHJJSzf/KYeZqlXz07TSV9BUSjr4oPRNfhCIge1D/qH7Xj2YE
	 ZNI0pcw0rcz288DhaPTttZ/THP3Y+KA42SiZfBp1s55SpvX0UwwqfkbWfIMZUheij73Xp
	 kICIrgIMlsW3rVZP0pL9PNAzfcgaVUMIDWn+TJHexsRjaOofD2uDruHyOEu/OgvJ/Xwtm
	 pQ5yMM8rNHrGHrCUAGOUra/ntxFTGCYA8m8F4g0hudKiD/q03/Wf3tbY7LaTVdFCsbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iHcfAverVx1LpnkK9jFCsqcS2gxqNuKLur1pEirZWj4=;
	b=HTdLdym7EphC+j7qsMhRzuFH+3me1priXiAenfqbR9dKQPkNO5xDjwtbDUW1RccdfYDG
	 qxWtkHL6mRI6ngFjslUchYlbiaYFUXv9BmagRHSFf7a8BL0l+KR0JtYQ0Vp8I1S05B40P
	 DMXSNSH9m5c4B3heXn3fMmOAbGNyxzKB2Ej7dLeVI/hN6eK9HFf1ButZeuJPyJnPgGokw
	 PhM8KEq4E2UP5iiXnwtG7IJ5vXC0npTyqJqY0XKN535dXVJPlmZJj4/L2jQEpopPo3VIJ
	 yW6cr9RA1LwlaNfCMEM68B4m2lqFdsPEJ0fKzd8Pcd5OGETSpwLasXawYIFedVyDJXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OZ/JFM9e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77DC606A31D;
	Fri, 18 Dec 2026 01:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZ/JFM9e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCA131F000D9;
	Fri, 18 Dec 2026 01:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557759;
	bh=iHcfAverVx1LpnkK9jFCsqcS2gxqNuKLur1pEirZWj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OZ/JFM9e5BY5kJtZv9QKpsxX1cPBHRP99pdNqjM/qjair+21ZeZOHLoRBZQ48i0N+
	 jd34egOZ/85Xwqfdi0rERVzhzVDZpfZD/YWKUHefezbJ+87u5+A8/5ardtRwg52zuQ
	 SLQGf9HNsqMr99FEqUWyfFVV4wwFOnQyIK9kC5erANEJQNqbqPZrDEmg6KBnu0UnzA
	 2BORY0WFXC9No634i91P7WSVSIaE4K+j8SqYc5MSZCng7v8yrl7JJ1GMKiBU7Plx7q
	 GHU8loYDMcwr1jCmrbWYOKRNQl8W+9tn/MDM1qty1mb0JcHI7ipaAFiSbx5JeTlsA3
	 /lCt16h9PQ09A==
Message-ID: <sashiko-outbox-276523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 1/2] arm64: dts: rockchip: Enable the EG25-G
 modem on the Pinephone Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rudraksha Gupta" <guptarud@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-ppp_connectivity-v2-1-4bcfd79647b2@gmail.com>
References: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
 <20261217-ppp_connectivity-v2-1-4bcfd79647b2@gmail.com>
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
Date: Fri, 18 Dec 2026 01:35:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: u2phy1_host phy-supply bypasses vcc_4g_5v
--

commit 8e065fe9aa56b89cdbcafcfc277a04114557a08c
Author: Martijn Braam <martijn@brixit.nl>

arm64: dts: rockchip: Enable the EG25-G modem on the Pinephone Pro

This patch enables u2phy1, the USB 2.0 host controller, uart3, the RK818
DCDC_BOOST supply (vcc5v0_sys), and the two switched modem rails (vcc_4g
and vcc_4g_5v) for the EG25-G modem on the PinePhone Pro.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts b/arch=
/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts
> index 8d26bd9b75003..8d2b6a46b39df 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts

[ ... ]

> @@ -827,6 +875,15 @@ &tsadc {
>  	status =3D "okay";
>  };
> =20
> +&u2phy1 {
> +	status =3D "okay";
> +};
> +
> +&u2phy1_host {
> +	phy-supply =3D <&vcc5v0_sys>;
> +	status =3D "okay";
> +};

[Severity: Low]
Should phy-supply on u2phy1_host reference vcc_4g_5v instead of vcc5v0_sys?

In rockchip,inno-usb2phy.yaml, phy-supply on the host port is the regulator
that provides VBUS power.  Pointing it at vcc5v0_sys bypasses the switched
5V modem rail vcc_4g_5v (which already has vin-supply =3D <&vcc5v0_sys>) and
leaves vcc_4g_5v with no Devicetree consumer.

Because both regulators are marked regulator-always-on, there is no
immediate impact, but u2phy1_host misses its dependency on vcc_4g_5v if
regulator-always-on is ever removed.  If VBUS is instead fed directly from
vcc5v0_sys, that contradicts the commit message's supply description.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-ppp_connec=
tivity-v2-0-4bcfd79647b2@gmail.com?part=3D1
