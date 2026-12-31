Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684290;
	b=EmQ75klXmq12nRvmLkix7pISVqxitOaX1ZEA+W5hQXfMpxtZ9qL3vqNA2ta+x/MdmY9c
	 YgTagJFo2X9Fvj52NJBeKvTWCYqNjzxEyB/Ajk3jCQm+rVzjwX5+NajQQJMAWp/rarN6j
	 tX5Vr5/vPjznc3B+zirfe9ZPUnW/8NvEf8fNoCMdsvGJlMecutMwZKw5469nOAXqIYA1w
	 fnwxpH0EfYFFR2ZUtuQWj9Et5Rt2NsOTSwEpCBxHnEWbSpE/BdiM92/k+ymlx/v6aBIPO
	 2YPX0r+R9fMKYKpea3M5f6sZ3FiJMpANQno1BMrCtJnxtkH/ncEQQvPstQDdpU9h3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XP1qOFJ/HaJ0KKjTPT7YOXUYWUjOXnatBp+4f3vQO9w=;
	b=Cuj7Fif/k465/p2Akgzr0wwG8HrJw3YB7W9pjlE/hAr+fpMt9cb6stTQFnxRdJlPs5xD
	 fTE+fEkQlEukQfDry7E2HaYK0AEdY4MQjbnJsatIXiw31br7hj2CRhFrHBvLYtsAhkbMR
	 HxOwPbnerQ6fOarBvfuo8h0wOhPnZFXT7ewpenWn5a8aTCqsVfBnEuK6+/jQaKh3lGlx3
	 xg1qtw2fOhwCohbjGcjHCl4fmaUUDJGRj5lQwI1QOJZE5yAlBrlnzAkXCXAUWjsLVYqUJ
	 CiBOX+6XS8ykDQD0b9X2cmdUiFObaQGTez9O9qGLe5l+OvHDOhasUqGUzrUIhe7toow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMGGu4EN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26937606A31F;
	Thu, 31 Dec 2026 02:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMGGu4EN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84DD61F000DA;
	Thu, 31 Dec 2026 02:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798684289;
	bh=XP1qOFJ/HaJ0KKjTPT7YOXUYWUjOXnatBp+4f3vQO9w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BMGGu4ENXOBGXqg9Et8Bmbv/jIkmRU5eHNGRPZiOn/kCnuhWcFQt67f3U+3mwzlAN
	 gWFlBq6P15ggPIGGLLCqWmUSNVYCWD5/m62ZtgK5NMx4mFZqJRbdWHnpcYasIs62Xi
	 ZjeH6LhLt20BjvamMgGwUvZMQl0Wpri424Fo9yhwS8uOCzz30XSDwgd3SxJIIvhXMq
	 +ELN+mdJJn+tqgkEqH3XbrIjQ/yphQi6Tahzjy5C9tTOCW4XEGcyfWK4rVePeM+bzY
	 xwixJ+mR+mf8PLM2h+kI7U1D44Nu+VyPTyk3PHPkbqwh1JASK6EJH7GikkgbnsGZiU
	 vNJvjjF5Yi3qQ==
Message-ID: <sashiko-outbox-293497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: power: Describe the Exynos modem PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231021553.365721-3-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
 <20261231021553.365721-3-trijalsaha2012@gmail.com>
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
Date: Thu, 31 Dec 2026 02:31:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: power: inverted GPIO_ACTIVE_HIGH polarity for
  pmic-reset-gpios
--

commit 12a976ff2c434c09e0aec2db7ffcc53808d81424
Author: Trijal Saha <trijalsaha2012@gmail.com>

dt-bindings: power: Describe the Exynos modem PMU

This commit adds a devicetree binding schema for the Exynos Modem 5300 and
5400 power management unit, describing its supply, control and reset GPIOs,
optional clock buffer phandle, and PCIe root port connection.

> diff --git a/Documentation/devicetree/bindings/power/samsung,s5300-pmu.ya=
ml b/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
> new file mode 100644
> index 0000000000000..867fc100dba4a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml

[ ... ]

> +  pmic-reset-gpios:
> +    maxItems: 1
> +    description:
> +      PM_WRST_N of the modem's PMIC. The host sets it high before it tur=
ns
> +      the modem on, and low after it has turned the modem off. For a warm
> +      reset it is set low while the modem has power, before CP_WRST_N is
> +      released, and stays low until the next power cycle.

[ ... ]

> +        reset-gpios =3D <&gpp12 3 GPIO_ACTIVE_LOW>;
> +        warm-reset-gpios =3D <&gpp16 3 GPIO_ACTIVE_LOW>;
> +        pmic-reset-gpios =3D <&gpp8 3 GPIO_ACTIVE_HIGH>;

[Severity: Medium]
Should pmic-reset-gpios use GPIO_ACTIVE_LOW in the example and define
logical assert/deassert semantics in its description?

PM_WRST_N is an active-low reset signal: it is held high during normal
operation and driven low after power-off or during a warm reset, matching
reset-gpios (CP_NRESET_N) and warm-reset-gpios (CP_WRST_N), which both use
GPIO_ACTIVE_LOW.

Per Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml and
gpio.txt, inverted reset signals should use GPIO_ACTIVE_LOW so the polarity
flag matches logical assertion at the device.

Because this binding sets permanent ABI, specifying GPIO_ACTIVE_HIGH and
raw physical high/low levels here will cause DTS authors following standard
active-low reset conventions to invert PM_WRST_N, breaking modem power-on,
power-off, and warm reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231021553.3657=
21-1-trijalsaha2012@gmail.com?part=3D2
