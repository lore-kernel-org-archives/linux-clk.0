Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408371;
	b=LOoCTzTrioCXHpgFetRneVH4oSaBFE4kCapzw6Ee1YwUulYOqxU4wtqUi5ninGosPMEC
	 536g9Nr8BJLBthqosfo4iaQmCQdA075K3xvGLlYj77NmUrVNPmmXWyJd4FsyKYqlBSzN7
	 qndwKoo7WNQ02Fnb9uY62wKDrN2+PKrtQo0+sesoiKIk4r7KOnu1TVOngisnEDi+/2thB
	 /0E/wkU3TXWBvcHGZ0cQAZGMaENuT+g3+UoPYQU2RPQP42voEmW3YxFpKD53h9cI06ok/
	 9eK6+G8CFWayBS9r4BPWiDNu84HvoH7qZjJOeJB0/jVayYE2CA1duPRRBEqB8so9e6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408371;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IiQ62WX42rUrPds1WidHacCyI5xTWy9IkhaqqAvT8kA=;
	b=jkhcbxlzCeRhmTMf/4JtFeYVzaWtDoEtbkGNfFBcuKHpN4E/uQ/FjOQWuVyVgUtPUwtd
	 3xe4klHrCU2ynagbaKZTe5O9vrANdE/vhUOMoMiu7sR4OZ5HM347z52H5pZ56K1GyWL15
	 /pOuta+6+PRHLAxO6ZX5tceRcpDZnA76CjvsTx5+nhxUix7Dxmd3z4sqJUaY5NG9iuLCM
	 zI06Ia7zquS1UgJt7vrASEe9x90xpjjjg7RVTHLtT5wqZGXpT/bcKEteMHsCPCIwehhTI
	 6NL+/N4HTN0eJkfeyNwkLtB9znACnyTnOS5I8rMOvMhXdv2sZGmtqSgf+DHeGG/DPHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP+Nm0Lj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21290606A32C;
	Fri,  4 Dec 2026 18:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP+Nm0Lj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594C21F00936;
	Fri,  4 Dec 2026 18:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408370;
	bh=IiQ62WX42rUrPds1WidHacCyI5xTWy9IkhaqqAvT8kA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HP+Nm0LjY1ZzS5i0xXv8jsjn1vdqPKsurT0sKaQceV/5OSNXK0/RX7Qj6lyVWbdMc
	 6w5SytyMCnROZsoXPm18TtPf1Wr0b6stTZkfO9TkK1btZ18Qr+sqd0yjxIgGp1/XcP
	 55eSVSBXStjSQ8tSLXL3DvBU/m/NOdeOrtVSwnw3pvppMnie17zCOskv0PdAear62s
	 yvoVOoa+EFg8Zm/RMEiVX3UNjY1mXrpM3pWfnivXLsNRfztOnXMj70gHInFaVHmw5K
	 cHch++UEcVRvSmqGqnK7Brhxwu7+oDv5oqyVWTkbB3c/iJ9pJOnwYdoOQScX1qq4vw
	 ZHcccLM2G3azg==
Message-ID: <sashiko-outbox-250403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/13] arm64: dts: synaptics: add SL2610 family RDK
 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204140732.31223-14-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
 <20261204140732.31223-14-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:19:29 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: synaptics: sl261x-rdk omits reserved-memory for
  TrustZone RAM
- [Low] arm64: dts: synaptics: deprecated cpu0-supply used in
  sl261x-rdk-common.dtsi
- [Low] arm64: dts: synaptics: unused linux-event-codes.h include in
  sl261x-rdk-common.dtsi
--

commit e756e60b82640c39699865a0df9714da4784bfde
Author: Jisheng Zhang <jszhang@kernel.org>

arm64: dts: synaptics: add SL2610 family RDK boards

This commit adds devicetree files for the SL2611, SL2613, SL2615, SL2617
and SL2619 RDK boards along with a shared sl261x-rdk-common.dtsi describing
their common memory, console, pinctrl, regulator and peripheral setup.

> diff --git a/arch/arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi b/arch/=
arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi
> new file mode 100644
> index 0000000000000..bad11a9066ccb
> --- /dev/null
> +++ b/arch/arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi
> @@ -0,0 +1,150 @@
> +// SPDX-License-Identifier: (GPL-2.0 OR MIT)
> +/*
> + * Copyright (C) 2025 Synaptics Incorporated
> + *
> + * Author: Jisheng Zhang <jszhang@kernel.org>
> + */
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/input/linux-event-codes.h>

[Severity: Low]
Is dt-bindings/input/linux-event-codes.h needed here?  Neither
sl261x-rdk-common.dtsi nor any of the board dts files that include it
defines input devices or uses symbols from this header.

[ ... ]

> +	cpus {
> +		cpu@0 {
> +			cpu0-supply =3D <&vcore>;
> +		};
> +	};

[Severity: Low]
Should this use cpu-supply instead of cpu0-supply?

Documentation/devicetree/bindings/arm/cpus.yaml marks cpu0-supply as
deprecated in favor of cpu-supply.  drivers/cpufreq/cpufreq-dt.c only
checks cpu0-supply on CPU 0 as a legacy fallback, and dual-core variants
(SL2615, SL2617, SL2619) define cpu1 where only cpu-supply is recognized.

> +
> +	memory@0 {
> +		device_type =3D "memory";
> +		reg =3D <0x0 0x00000000 0x0 0x80000000>;
> +	};

[Severity: Medium]
As reported by Richard GENOUD on v2 [1], should TrustZone secure RAM be
excluded here via a reserved-memory no-map node, or is the bootloader
expected to fix up memory@0 at runtime?

sl2611.dtsi declares an optee node (linaro,optee-tz), and existing
Synaptics boards like berlin4ct-dmp.dts statically exclude firmware memory.
If the bootloader passes this DTB without trimming memory@0 or adding a
reserved-memory no-map node, Linux can map secure RAM and abort at boot.

[1] https://lore.kernel.org/r/53f65c05-1c09-410d-8f49-9175f46a0609@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204140732.3122=
3-1-jszhang@kernel.org?part=3D13
