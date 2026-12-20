Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779136;
	b=1a+o8PeXRk6H2hT3k59MgYi3D4a4I9WcRVK0AIOHzATk7g7b4FRi4Jvfg6qLpDJ+1jzJ
	 WlCNh/sB5Vo30cNoEstDdCF6qDoGQsVx9By4cqFOFjtK+poigeQ0/Z3opIAI/+fxSJLbx
	 PaBebWIm2gfjmubON8QMUmSc0exIxkaPA+j5M21xtzBwQC6wBy5vD4TMR0/Feukhg4pOx
	 u3mPz6K/jYcGwdAeK0vMpSfdWPqrG/EUkQC8pqljE9on77Nj5VmKcNH7/JFM74Qu9BH2p
	 XsuKfqWfjvDCcawMR2l1eLv2k7NQ/51ZPR86cHUvCwGu8A662S/6vMdDqiYAWIxPp+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cpn79WJuSnSGTGKk8P49wVv6W/wseJcFB8FVg8Msly0=;
	b=JjLjMcsWupm5kXfXyMyCaUI965eT4aCV9wnyofN9b0gWZbpxw4wTHe5BWf1qv0XSQlUK
	 70p7Wc1guxxD8i+jvDDN4hDDPMIzrjHseF/OSqTVU9cEqX2lz9Hdg8y0zO+w274gPEWVd
	 DKJHm7h/vtu0p/vgzcPt67v+fGQl0/arPw+4k55amXEBgaHSD7mBU8Qqm3G9vK+In478u
	 aExCoEwCCIIQFW4hodjKRb3YT2DnaEuiqSKY1d2wJ324wNPRFhvPA9TtirxvsYpFuVkdN
	 j/My4DU1eF2FuFjS3SbAW3nFF75AfQmEqTdH4LSwp+ycD/+PADL5VY9EqRpqzz4frnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmipR7Nk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95D5606A334;
	Sun, 20 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmipR7Nk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0B71F000DA;
	Sun, 20 Dec 2026 15:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779135;
	bh=Cpn79WJuSnSGTGKk8P49wVv6W/wseJcFB8FVg8Msly0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OmipR7Nksfpcq7spAmYzxUYRjKxLZ2yLW0wEYZ1wHeFjvcNKfM9c6Xt7HbB44Odd9
	 yYTKLAah22gmXKRjvuUdm+lxzRV6g4dqA6/p8LD3MyuLUoMOScAM67+3TkgVzV7zQp
	 TKVAo2kc3KYr/9WKA0TVN4yTHrYOO0n6bjOQghb4zBNf7kU2JX2d02UidxwfpW3h2W
	 +tUuuR0yImMGRU1hf9KaBXgVZkoKIbsBG6vTX0BxdrG+nYx+dQMr6Bjm5VFb5reJJI
	 PJQ4M04fAieCpObDVuiMKUDXufakbd3+eeljKYIVpNOzXWvOmMLcVyZ3OUShcG1V8f
	 Jbb0WYz/ZJsYA==
Message-ID: <sashiko-outbox-280477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-3-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v2-3-54976033741d@gmail.com>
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
Date: Sun, 20 Dec 2026 15:05:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: Exynos7420 host and bridge clocks placed on
  PHY binding
--

commit bfb46e8f408e50350384b0de80aa45195a80a3d3
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC

This commit adds the samsung,exynos7420-usb2-phy compatible to the
Samsung USB 2.0 PHY binding along with nine clocks, conditional schema
constraints, and an example node.

> diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml =
b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> index 7db7605a82e21..7889c320d091f 100644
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
> +      - const: free
> +      - const: hsic_phy

[Severity: Medium]
Should the ahb, ahb2axi, axius, and usbhost clocks belong to the USB 2.0
host controller binding instead of the PHY?

In drivers/clk/samsung/clk-exynos7.c, the USBHS AHB and AXI bridge clocks
sit alongside ACLK_AXIUS_USBDRD30X_FSYS0X in FSYS0.  In exynos7.dtsi, that
analogous AXI upsizer clock belongs to the usbdrd controller node while
usbdrd_phy takes only PHY clocks.

The Exynos EHCI and OHCI drivers already enable host clocks before
phy_power_on() and disable them only after phy_power_off(), so the PHY
node does not need to own them to keep them active across the PHY power
sequence.

Requiring host bridge and 48 MHz host clocks here encodes an inaccurate
hardware topology in the DT ABI.  Extending samsung,exynos-usb2.yaml and
the Exynos host driver to handle these clocks would keep the binding
aligned with the hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-phy-samsun=
g-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com?part=3D3
