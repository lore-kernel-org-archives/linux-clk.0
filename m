Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751173;
	b=YvS5bIVDzoPRAMe+4ZyDJiRGS+3cEaVRHNI0gnwq6+ZYXlcakZSbYj7PhcRIEro9bkv1
	 6K/oYcgK/LuJCdgtlNfVcRMK9yNVsGe9wbpJOXNvfaeUqeMS9PfRjSenCk0Xo8wapfd0v
	 9yL33pPw0gCDEq8hh1Pd9EDn2ledTnezPWn/e/xjWGEY1/jXk/RWoZx0xZgAdxbe2BdA0
	 6gEQ5cq2PFZO19O8QAsVD5Fxs0ZhVJ9pl+OToKouN11anj6Kq+P0vxAALCMuOrK+G4fW0
	 Tz9mebO7O/OludSWsoGehRQOJug6BuoHSx/BitTkCgCS/X04l8zJiA+l1Ry+Fo9K+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BwQ0AGFaAnjUewmeD6lRUWoj+iwLERLN3H6WfsfTmvQ=;
	b=Mauk/ozLQH+pwiMC2Y7kwljZrUsF3nRFeRjLMHSLb9HCAu14PVUGg59IRKGoSk2WzjCu
	 7yE929idVTwTt8xhFGIP4OuD1DFnPddUfqgv8EthrVCSGS1iy7zYu8JmQ32codpsWJ4fO
	 ljDV/rMceSgG3dUv8/ZyN0NDEmrZPh7KRa300DLis9sGfpaznrgE/r/5t5fuw5ddUoktP
	 j9hdmsUep1JucLGYEKIKEUBKakUAsV+ehrU+sEgJJ4woPO3xiH+e8ruRa20RRU/K7upVk
	 8OucByrT8uGhzDm7soa7LYChtYeRR7VByhrVr8DKyY7kjqRowrKlJT+/MhOhZT6geQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3EMVDqu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E10C606A31D;
	Tue,  8 Dec 2026 17:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3EMVDqu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C221F00936;
	Tue,  8 Dec 2026 17:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751173;
	bh=BwQ0AGFaAnjUewmeD6lRUWoj+iwLERLN3H6WfsfTmvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e3EMVDquMdUp4TvzftpPvtyZzEaTeGidh6gFTNZizrEwMv2Yk5QsKBw99hAUdgpOk
	 U9hmjGiH8nD59f/a0hZyYGyiTnS9Y/QuosNCj0jXYX1kiLIzdZIIdkRBFI2gmEE1jq
	 kUfskPL5GkAnxs0Gppz/L3iaM2NIEVZ+CzfiTO9rjBqFYN1FsYOVRjyLAx91P2u+Jy
	 6Rf3nlS2zK4rStS18mc3PJhc0so79LsjHExpaUOWLnrjU8BiPpW/4uftLbrRuk7LBg
	 G2oig+nrCkIbPu7WhtojAn1+om1+JQyXpUGmtVmeYbASHZbFvE40tBcu5XgTexsEUg
	 08k7xogoJcdRw==
Message-ID: <sashiko-outbox-257180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] dt-bindings: clock: Add JZ4730 CGU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <38c7edd955371b63018a2797135c1bd4232c466a.1796750490.git.hns@goldelico.com>
References: <cover.1796750490.git.hns@goldelico.com>
 <38c7edd955371b63018a2797135c1bd4232c466a.1796750490.git.hns@goldelico.com>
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
Date: Tue, 08 Dec 2026 17:32:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: clock: ingenic,jz4730-cgu requires internal
  clocks as DT inputs
--

commit bcbcf0d16c0160c16301069b21ce7127a2e9abc3
Author: H. Nikolaus Schaller <hns@goldelico.com>

dt-bindings: clock: Add JZ4730 CGU support

This patch documents the Ingenic JZ4730 CGU in ingenic,cgu.yaml and adds
the JZ4730 clock ID header include/dt-bindings/clock/ingenic,jz4730-cgu.h.

> diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/D=
ocumentation/devicetree/bindings/clock/ingenic,cgu.yaml
> index 76acc1d3c378c..e939e155782a8 100644
> --- a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
> +++ b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml

[ ... ]

> @@ -67,6 +68,27 @@ allOf:
>          clock-names:
>            items:
>              - const: ext
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: ingenic,jz4730-cgu
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: External oscillator clock
> +            - description: 32 kHz RTC clock
> +            - description: 16 MHz MSC clock
> +            - description: 24 MHz MSC clock
> +            - description: 48 MHz USB clock
> +        clock-names:
> +          items:
> +            - const: ext
> +            - const: rtc
> +            - const: msc16m
> +            - const: msc24m
> +            - const: usb48m

[Severity: Medium]
Should msc16m, msc24m, and usb48m be mandatory external DT input clocks
here?

The JZ4730 has no external 16 MHz or 24 MHz oscillator pins for MSC;
those are internal CGU clocks divided from 48 MHz (/3 and /2).  The
48 MHz USB clock can also be derived internally from the main PLL rather
than always coming from an external oscillator.

Requiring them in clocks and clock-names bakes synthetic fixed-clock
nodes into the permanent DT ABI and breaks parent-child rate propagation
and enable refcounting from the 48 MHz source.  The internal MSC dividers
can be modeled with CGU_CLK_FIXDIV in the driver like other Ingenic SoCs.

In include/dt-bindings/clock/ingenic,jz4730-cgu.h, JZ4730_CLK_MSC16M and
JZ4730_CLK_MSC24M are also numbered before JZ4730_CLK_USB48M and
JZ4730_CLK_PLL.  Since ingenic_cgu_register_clocks() registers clocks in
index order, derived clocks need higher indices than their parent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796750490.gi=
t.hns@goldelico.com?part=3D4
