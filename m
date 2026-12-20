Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758162;
	b=EJNWCGxt7JoO2yPDk9y+OcsM7eO6+K/FniOktAiBFzwbBUAH9Hm+XdwNWvKcND81zFrc
	 grpuSTnl/V1PUceWTv121O5shx4/QWL3HHoMR5KQOgvofb7237HF+6BIafSVDUkaPC8JV
	 QgnIbTHMhvZLCZxRNUHQt5H6XNLKnLLf1mtR17irjsdnhCCa++4WpYuWFu11OMJcOHKDK
	 XQiua17SuzmUIVkZbC59ADgnX5gR7sQHySUeLdUgeyNZ8w2YuXZQB/nkdC9YHxjvqakYc
	 3lqJur+GGrCUo2W/sDVmxXJzIeXFXe8tuyB0u2GD24I6PYBnJDnXbiPMQTi+kLEPXUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CMDfsaqLZUrG+s9rzLqBJ6UOGajD5u0YiXssKS6l9mw=;
	b=qE4wSrZAIqYOsZDxX+YtnmqTHkafwVYWHtydgV2Q7EvufiwxK3Qb10CPDVibNO7LUe3C
	 tsFpXthghN/4BMVwm9tPLbMdGuhulSXdtyQ4YwxSGkqApY/xXJLmxweuY6mQFiAtc0guv
	 xauJxnUcCRpzYGkoeVuk4TThD5MDGgbvQ69jTcP/UjQLFUA7HI3gI8fpPYIoTaxG+qg2x
	 81ED1ffkqajVv/dMCff8AEP/ZaWfeQN1TjKyD1pl1c+hZnfgF7qVypRraQomPaI6dvjXP
	 ZQqSgEr6+9ks/BXjB/0rD+lNDwX/psJjLoeh5yftxXaTf+vYFrGRfZ6/yOZJo/QTzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qarmkp6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4925606A31A;
	Sun, 20 Dec 2026 09:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qarmkp6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2372B1F000D9;
	Sun, 20 Dec 2026 09:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758162;
	bh=CMDfsaqLZUrG+s9rzLqBJ6UOGajD5u0YiXssKS6l9mw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qarmkp6xCMm6ktbNBpRHM7wBEnYo+FwZNZsVkpaHOB/bC4FtNkZ5RYPXXYDMnGHBB
	 ONNECHEwMVhq8VpEZQiQlEQNYFelO4yDx4jpj6+ToBbScfWX6I8edcCEtYUHoQA2AF
	 oezslv3RrqcFZZtjStAWIUoAWTpp8hWxKDX00S79nRHNmmoQtFjztj749aiIDspP7W
	 HZTT7G/2O2ktxu9IfolJoYHH1S4qMWT3PrGd1U2gEA+1Va55Bs+zNoi/QxtAHFWWSF
	 DXyUpmZYQ9oVaKB4cEoDs7mjS4Iipjpku0CUVWelomebCWQajvv9YRhOPHmTZFFBvU
	 0UX86kr3vl+kA==
Message-ID: <sashiko-outbox-280208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-3-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v1-3-42e5517ef001@gmail.com>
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
Date: Sun, 20 Dec 2026 09:16:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: phy: Exynos7420 USB host/bridge clocks placed on
  PHY node
- [Low] dt-bindings: phy: redundant clk suffix and ambiguous phyclk in
  clock-names
--

commit 313f7f1d0e627d4c43427c4272780a6f26cd62b0
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC

This commit adds the samsung,exynos7420-usb2-phy compatible to the Samsung
USB 2.0 PHY DT binding with nine mandatory clocks and an example node, while
keeping the two-clock interface for older SoCs.

> diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml =
b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> index 7db7605a82e21..5a6768b1e404c 100644
> --- a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml

[ ... ]

> @@ -32,17 +33,34 @@ properties:
>        - samsung,exynos4x12-usb2-phy
>        - samsung,exynos5250-usb2-phy
>        - samsung,exynos5420-usb2-phy
> +      - samsung,exynos7420-usb2-phy
>        - samsung,s5pv210-usb2-phy
> =20
>    clocks:
> +    minItems: 2
>      items:
> -      - description: PHY module gate clock.
> -      - description: Reference rate clock of PHY module.
> +      - description: PHY module gate clock
> +      - description: PHY reference clock (12 MHz on Exynos7420)
> +      - description: USB high speed AHB bus clock
> +      - description: USB high speed AHB to AXI bridge clock
> +      - description: USB high speed AXI upsizer clock
> +      - description: HSIC PLL output gate at 480 MHz
> +      - description: USB host clock at 48 MHz
> +      - description: HSIC free-running clock at 60 MHz
> +      - description: HSIC PHY clock at 60 MHz

[Severity: Medium]
Do the AHB bus, AHB-to-AXI bridge, AXI upsizer, and 48 MHz USB host clocks
belong on the USB host controller or interconnect rather than the PHY node?

The HSIC PHY is a small MMIO slave without a DMA master, so these bridge and
host clocks belong to the USB 2.0 host controller path.  In the same FSYS0
block in arch/arm64/boot/dts/exynos/exynos7.dtsi, usbdrd carries its AXI
upsizer clock on the controller node while usbdrd_phy only lists PHY clocks.

Placing host controller and bus-bridge clocks in the PHY binding to work
around the single-clock limit in samsung,exynos-usb2.yaml freezes an
inaccurate hardware topology into the DT ABI.  Should these clocks be
described on the USB host controller binding instead?

> =20
>    clock-names:
> +    minItems: 2
>      items:
>        - const: phy
>        - const: ref
> +      - const: ahb
> +      - const: ahb2axi
> +      - const: axius
> +      - const: hsic
> +      - const: usbhost
> +      - const: freeclk
> +      - const: phyclk

[Severity: Low]
Should "freeclk" and "phyclk" drop the redundant "clk" suffix?

Documentation/devicetree/bindings/writing-bindings.rst asks to omit type
suffixes in clock-names.  In addition, "phyclk" only differs from the first
entry "phy" by that suffix, which makes the new DT ABI ambiguous; suffix-fr=
ee
names such as "free" and "hsic_phy" would be clearer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-phy-samsun=
g-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com?part=3D3
