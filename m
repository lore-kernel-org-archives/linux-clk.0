Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432181;
	b=NeRNzrbtOvyQmnbP0506JIRI7ZlStI4QIZ2RD+cJNwpbOMyXlwVr1fgMcRjjncjJklSY
	 iUBsRsKoG02h4RAKGQl2CiXXBx9lxecYYy0sYPuqOxS0Od2qkR99lZPz86wMh042v/gOx
	 cjGL5+uCdccoL2ewiZkbUlbZGVpO246POqUmWC7CanQU7fpHYKYIEUSTZ84/rpicTa9Ky
	 UC7V2/Vt9PnOMmNg+QdN7l5ceS1Ofi7DXrt4I9yyci6TOraAX0jztd3CpHSaIZtI9Rmyg
	 JxQSDKVFlvon8oZHOFh+dCUI8JgkHcJf8MyuNCZh/Yt4z9uMzOCpLsZWeN/Ojj7oN2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C8RyeAubnX4dNSByR4K0iLgSZGjY2nH9s7mwFJ5ZEI4=;
	b=TCNGWDL+w8wXnnNbWX/yMG3LAZawxEybbR6QQJZ5KjPG9tQF4dgT06OuXnRvspX9AlI3
	 QlbHAKpTtUCeHj8EcEes9Dp0rx1B5avqzxyhlcxOS1Ec8FkC5PLD5bzqThzsSCkNlXU1M
	 RHCYgpEhGn3Jn5OXuPu4lHVNkmMXRy65r8Ns/QHGQg6N1yWy2QWIO5mZhNb4gRbE9YlUG
	 +GwxQbgT0uA871NdyB078axViq9LYzYKeCyyrhEmHxocE6xWUahuFcVOa/3kmM4YfeHDP
	 JM8QVDXfKRcs2b3RaYmTWrWUrPJFtHZG+Ihkd/wugifLNJfCQBZH3/Mlo2+c6d+B+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxOkPBMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6087B606A31D;
	Wed, 16 Dec 2026 14:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxOkPBMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C991F00936;
	Wed, 16 Dec 2026 14:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432181;
	bh=C8RyeAubnX4dNSByR4K0iLgSZGjY2nH9s7mwFJ5ZEI4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mxOkPBMBiELKis/gB3F2ETFjiPZGOl3+TqtVBjxRjFf8L98VW1yvERRDZ2YiT1LCr
	 uxOvooGXT8UujzDyWm6Whng7KFmrqxUlpeySGslgu0nFRJp8nf7+U4nKznJooJh+HQ
	 z3vH3vhyc5Y7sij7M5nvVV9TgDm4hGEatkkIhQfyHOqLroiLNTocLUHZ9Yx6WTD/qp
	 +a2cG0Tej92vKLQlR2GKwN5Sq9QITIgu54p2Y8ihSwPahxVZIwqcHMIW24xSK7v55H
	 lSw5NMWmgva5gBN0ZcabeTSfV7kfI1A4okGnM5wy5o/PBM1g42hQ1IbuQErkxvpJPp
	 kjQz76CvqOTfQ==
Message-ID: <sashiko-outbox-273241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable
 MTU3a on PMOD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramesh Shanmugasundaram" <ramesh.shanmugasundaram.vt@renesas.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261216143034.135345-5-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261216143034.135345-5-ramesh.shanmugasundaram.vt@renesas.com>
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
Date: Wed, 16 Dec 2026 14:43:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: renesas: mtu3_pins omits power-source on 1.8V ISO
  POC domain
--

commit ef3bb323560daf9934829be9142f51ce9c1a006d
Author: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

arm64: dts: renesas: r9a08g046l48-smarc: Enable MTU3a on PMOD

This commit adds the MTU3a pinmux definitions and enables the mtu3 node on
the RZ/G3L SMARC EVK when PMOD_MTU3 is set.

> diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/ar=
m64/boot/dts/renesas/r9a08g046l48-smarc.dts
> index 21fd0b3a47b15..1c2f09eead054 100644
> --- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts

[ ... ]

> @@ -220,6 +241,17 @@ i2c3_pins: i2c3 {
>  			 <RZG3L_PORT_PINMUX(2, 1, 4)>; /* RIIC3_SDA */
>  	};
> =20
> +	mtu3_pins: mtu3 {
> +		mtu3-ext-clk-input-pin {
> +			pinmux =3D <RZG3L_PORT_PINMUX(8, 4, 14)>, /* MTU_CLK_C */
> +				 <RZG3L_PORT_PINMUX(8, 5, 14)>; /* MTU_CLK_D */
> +		};
> +
> +		mtu3-pwm {
> +			pinmux =3D <RZG3L_PORT_PINMUX(K, 0, 14)>; /* MTU4_IOC_A */
> +		};
> +	};

[Severity: Low]
Should both subnodes of mtu3_pins set power-source =3D <1800>?

Port 8 (P84, P85) and Port K (PK0) both belong to the PVDD1833_OTH_ISO_POC
domain in r9a08g046_gpio_configs.  The adjacent pin groups on the same doma=
in
(rsci2_pins, rsci3_pins, and rspi2_pins) all specify power-source =3D <1800=
>.

rzg2l_pinctrl_register() only caches the existing register state at probe a=
nd
relies on consumer pin groups to program the domain voltage.  If PMOD_MTU3 =
is
enabled without RSCI or RSPI probing first and firmware leaves the rail at
3.3V, these pins operate configured for 3.3V on a 1.8V rail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216143034.1353=
45-1-ramesh.shanmugasundaram.vt@renesas.com?part=3D4
