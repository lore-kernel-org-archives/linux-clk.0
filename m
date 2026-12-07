Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646961;
	b=FO1OEGayMkpKgz2BmpxEoqQbgMCHBnwVemXxUowy3DO5mJXdzxD7+t7QjWtfGGCn7VKg
	 KGb1Fnu9832hkttt63+dEAT2ZXrew8qY6y8UVy4WJcFGM3PpBHRtbVtk3aB/EKy0X9iLh
	 KA9w/Fy5QRXtAxu65FwYR+/rTbyTUT4Sm2n/tAaCHavKfiyGyJFC+3Qd6Mu4MlG/jhP0u
	 5yNG0tGkafWAjuXSJWATrc1W3We4vdJX9a3Ezcds2tgPV8yjLd++XUb/p6Wf6+CyqfTs8
	 Icr93RnrPVNEdQBc/q4Nh4OHWXtBZHowRNRntOmB6EnakFQx22kDaa2A0AmaoOhoHfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qxFqnBYRuLPNsUT3gHFtY6f8/RDIT1sjULaIMwER48Q=;
	b=Tl97OUXBBX3D8/HQlxtbvjmVDfXmqoxgArUiaE8clDrNF4z9ov89ULzrAcxtWn3HTz2v
	 icnV5PxWjKIJC/y+iux0G2ZgFWBg2SUCS0HKAzt1IUjkzKuEfIOJlCDTyg/WUSj2DrKUq
	 PT+AOUpXYYscf2z2GrI+YizTPE4yYZQZOTCQxn6trjR+h/DgpJqAqrbdLj0o8c4053iuY
	 wA8W9jucOPYj5l85F9e553G+Nv+Fhym5zxLcDqcFPRLZP2UP/6HEIIhxNxh4wvT6Pjv6q
	 2pkBfs6CZvWJj9dW5O3xZ32GUvitqllSNxlfkBoXpBjWREJ54E5nKGyB2jjFXvaffWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tav3irKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA29C606A31D;
	Mon,  7 Dec 2026 12:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tav3irKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8101F0093B;
	Mon,  7 Dec 2026 12:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646961;
	bh=qxFqnBYRuLPNsUT3gHFtY6f8/RDIT1sjULaIMwER48Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tav3irKlgJLUr9S/dUOskCQXq2KQpyRZBa4cZ/+cspUpunJsuaND8ZWBD1GcW924Q
	 pWYbfkWS4m8jW5gfDLGlyi3fl7baqKqqFAU6iGpcteXUPugcdBEsJ0SDK4IImR2f4G
	 1x5uUbVwLE91rD5RESfH8XQz7cPam/zoLWCRj6E+AmfVdP6iaM690sLmt+DdtW7dqk
	 Gmyxb2MxOi0e2d+JvLSrw18nNq4gCXzqS/qf81pNo4A9ZcpzWRUC6olpdZAz5xAQ8c
	 M39QmU6gosvhTJxZj39kc0J/UY7F0uXsvdSaGON1ySNZK/d25vwJim7QHMcMSVsKJP
	 MP0EZ2poDTHoQ==
Message-ID: <sashiko-outbox-254030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/16] dt-bindings: clock: at91: Split up per SoC
 partially
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Dahl" <ada@thorsis.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJ?=
 =?utf-8?b?Q0UgVFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0OlVTQiBTVUJTWVNURU0=?= <linux-usb@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0OkNPTU1PTiBDTEsgRlJBTUVXT1JL?= <linux-clk@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207091603.37152-3-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-3-ada@thorsis.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:36:01 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: usb: at91sam9rl-udc: SAM9RL PMC macro in SAM9G45
  example
- [Low] dt-bindings: clock: at91: PMC schema omits new per-SoC clock
  headers
--

commit d51f73f64e836eaf099a70e2bf2dcf9fdb967376
Author: Alexander Dahl <ada@thorsis.com>

dt-bindings: clock: at91: Split up per SoC partially

This commit splits the core clock IDs from dt-bindings/clock/at91.h into
13 per-SoC PMC clock binding headers and updates two DT binding examples
to use the new headers.

Link: https://lore.kernel.org/linux-devicetree/20250207-jailbird-circus-bcc=
04ee90e05@thorsis.com/T/#u

> diff --git a/Documentation/devicetree/bindings/usb/atmel,at91sam9rl-udc.y=
aml b/Documentation/devicetree/bindings/usb/atmel,at91sam9rl-udc.yaml
> index cdbbd17f80363..1830de139129c 100644
> --- a/Documentation/devicetree/bindings/usb/atmel,at91sam9rl-udc.yaml
> +++ b/Documentation/devicetree/bindings/usb/atmel,at91sam9rl-udc.yaml
> @@ -61,13 +61,14 @@ examples:
>    - |
>      #include <dt-bindings/interrupt-controller/irq.h>
>      #include <dt-bindings/clock/at91.h>
> +    #include <dt-bindings/clock/atmel,at91sam9rl-pmc.h>
>      #include <dt-bindings/gpio/gpio.h>
>      gadget@fff78000 {
>          compatible =3D "atmel,at91sam9g45-udc";
>          reg =3D <0x00600000 0x80000
>                 0xfff78000 0x400>;
>          interrupts =3D <27 IRQ_TYPE_LEVEL_HIGH 0>;
> -        clocks =3D <&pmc PMC_TYPE_PERIPHERAL 27>, <&pmc PMC_TYPE_CORE PM=
C_UTMI>;
> +        clocks =3D <&pmc PMC_TYPE_PERIPHERAL 27>, <&pmc PMC_TYPE_CORE AT=
91SAM9RL_PMC_UPLLCK>;
>          clock-names =3D "pclk", "hclk";
>          atmel,vbus-gpio =3D <&pioC 15 GPIO_ACTIVE_HIGH>;
>      };

[Severity: Low]
Should this example include dt-bindings/clock/atmel,at91sam9g45-pmc.h
and use AT91SAM9G45_PMC_UPLLCK instead?

The example node describes an atmel,at91sam9g45-udc device (matching
usb2 in arch/arm/boot/dts/microchip/at91sam9g45.dtsi), so pulling in
the AT91SAM9RL PMC header mixes two different SoCs in the same node.

> diff --git a/include/dt-bindings/clock/atmel,at91rm9200-pmc.h b/include/d=
t-bindings/clock/atmel,at91rm9200-pmc.h
> new file mode 100644
> index 0000000000000..ab0d0d7a3b655
> --- /dev/null
> +++ b/include/dt-bindings/clock/atmel,at91rm9200-pmc.h
> @@ -0,0 +1,15 @@
> +/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
> +/*
> + * The constants defined in this header are being used in dts and in
> + * at91rm9200 clock driver.
> + */
> +
> +#ifndef _DT_BINDINGS_CLOCK_ATMEL_AT91RM9200_PMC_H
> +#define _DT_BINDINGS_CLOCK_ATMEL_AT91RM9200_PMC_H
> +
> +#define AT91RM9200_PMC_MCK	1
> +#define AT91RM9200_PMC_MAIN	3
> +#define AT91RM9200_PMC_PLLACK	7
> +#define AT91RM9200_PMC_PLLBCK	8
> +
> +#endif

[Severity: Low]
Should Documentation/devicetree/bindings/clock/atmel,at91rm9200-pmc.yaml
also be updated to reference the new per-SoC PMC headers?

Its #clock-cells description still states that core clock IDs are
defined in dt-bindings/clock/at91.h, which leaves the provider schema
stale once those IDs move out of at91.h and does not document which
header applies to compatibles sharing a family header.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207091603.3715=
2-1-ada@thorsis.com?part=3D2
