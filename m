Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311592;
	b=Q1Ur22jfA6l4BI+N6LLRi9H9FNhabcC5DHw6kxNKLAbQL88MpOClMw3+gVkr2aVhjXKC
	 GC/Bc+KkB9WoJXcZyZrdZlg47KFk4jpbxgmLyCJKxEtHaXhLIJo6JyMUOppY86G4vTm1I
	 bnRaz4+gLF4CRGHSxYhAbcPaAgDubsgDSU9+X9VYnyZvdyNExF6ZtS0ImcFQTNYm1XOBe
	 g5djkSfv7LvaLM2SyigmkgDf9cYlEUsSTzuM3mEU8hZgOhMx3vKdnJTpL6Wj/WcjfZhMa
	 0UMEKxa9TCrw/wTwmMVfr8gpaXpocOspfzxTJRjx7aoxyvtaW6AFVFpDX4txjHE4blA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ei3X8Vuf9atlLXr2fXUVDxfSz1yiqXkiZL44/KSFzes=;
	b=OF9OPWUZf0hUhhyODmZLTP4TI9+pWe0vxVrRFO+lAbpVJ/6HqRsnF3a5DHv081oO17iH
	 W/VRppPi9IvozjHWAq4hOsk9Blqp+NWTXpWTrCiIf53YOFrcEj8l+JKXSvADBnlFyV7ug
	 yBkNN6EEwUZdXWqeDt1F+uZCrXiV+3PMsSCiyqRwMa9Akfz1brSjg18Y5bbYztnsn+ieW
	 7ONBkEnXdLgvpPIBd5EGVgj5MpquO8M8UEh+M6hl0hLPqyAozhMffU76F8+ezOlRPgsAw
	 geVswaSVbZ902U9MQOk2sbnCf9bXQqpoRgaMmJcRNdH3CUWjbDN42FEGgTI4o8Cqr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PFFOCwn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91E1606A322;
	Thu,  3 Dec 2026 15:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFFOCwn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7C71F00893;
	Thu,  3 Dec 2026 15:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311591;
	bh=Ei3X8Vuf9atlLXr2fXUVDxfSz1yiqXkiZL44/KSFzes=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PFFOCwn/m2rxG8jGrO/4+L6iVEzY03Gsfsf2SCh9oBl05au4Yd/zreKwsiuJy2Ewm
	 KwR07B/VPWDb29TM9CWJsZHWasLm0VafyexT0/taLzJvrTrHloRKuBEx3TNbdR3sGY
	 SMcLYEH20JMW8qceRbKuWwGcENKIGwRdABz/cgJBz0/KbEbrUl4Qpoit5ACAiuRa40
	 +z0jBR/TMbKzGaI2FTYt4GIWOTJLhRLspstvwK1whn0BqjOu5V+qwWfuIqTxbYwpNI
	 IppwF3hpYq59eRuHEevSCxMh2+5Cvse5vWCwHLZZAthUWeL8Eky4Ehlus00MeX+fRW
	 5lDK4Gz6j5xPw==
Message-ID: <sashiko-outbox-248104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/14] dt-bindings: clock: exynos8855: add top &
 peric clock definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raghav Sharma" <raghav.s@samsung.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <360067785.01796310602029.JavaMail.epsvc@epcpadp1new>
References: <20261203151046.1562399-1-raghav.s@samsung.com>
 <CGME20261203145313epcas5p3accdfc9b0ef003ebf6d609ee5d370993@epcas5p3.samsung.com>
 <360067785.01796310602029.JavaMail.epsvc@epcpadp1new>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:26:31 +0000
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
- [Low] dt-bindings: clock: exynos8855: non-canonical property order in
  schema
- [Low] dt-bindings: clock: exynos8855: double colon in YAML literal
  description
--

commit 49d89bb347644aa6372595a1ab0713bd560645b2
Author: Raghav Sharma <raghav.s@samsung.com>

dt-bindings: clock: exynos8855: add top & peric clock definitions

This commit adds the Device Tree binding schema and clock ID header for
the Samsung Exynos 8855 CMU_TOP and CMU_PERIC clock controllers.

> diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-c=
lock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-cloc=
k.yaml
> new file mode 100644
> index 0000000000000..486b7347ad440
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.ya=
ml

[ ... ]

> +description: |
> +  Exynos 8855 clock controller is comprised of several CMU units, genera=
ting
> +  clocks for different domains. Those CMU units are modeled as separate =
device
> +  tree nodes, and might depend on each other. Root clocks in that clock =
tree are
> +  two external clocks:: OSCCLK/XTCXO (76.8 MHz) and RTCCLK/XrtcXTI (3276=
8 Hz).

[Severity: Low]
This isn't a bug, but "clocks::" uses a double colon inside a literal
block where a single colon is ordinary text.  Commit b3edadcb9e30
("dt-bindings: clock: Drop incorrect usage of double '::'") removed this
pattern across clock bindings; should this be "clocks:" instead?

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - samsung,exynos8855-cmu-peric
> +      - samsung,exynos8855-cmu-top
> +
> +  clocks:
> +    minItems: 1
> +    maxItems: 4
> +
> +  clock-names:
> +    minItems: 1
> +    maxItems: 4
> +
> +  "#clock-cells":
> +    const: 1
> +
> +  reg:
> +    maxItems: 1

[ ... ]

> +required:
> +  - compatible
> +  - "#clock-cells"
> +  - clocks
> +  - clock-names
> +  - reg

[Severity: Low]
Should reg be placed right after compatible in both properties and
required, with both sections using the same order?

Per Documentation/devicetree/bindings/writing-schema.rst and
dts-coding-style.rst, compatible is followed immediately by reg, then
common properties, and properties and required should use the same order
(here "#clock-cells" also appears before clocks in required but after
clock-names in properties).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203151046.1562=
399-1-raghav.s@samsung.com?part=3D1
