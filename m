Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263214;
	b=A/Ou/yR26z9vpwf5qlMX3oTIuIjFCQ9/7+At4F+d79AsykRV7/l37cUffotyStI/PZa5
	 dF9s4+Ud9lrcBUOVc4GGPrrI3c+be4oi0m8B2WFWjBTmCzhzMG9+YjQdByn9XAElfc6yf
	 3EBdj0e6zz5lI7TxU+iteZn5LZIesJXtR8nTYd0uzW5AGSdH5dcgoYlAANMFlwl1/feQ0
	 Q9H4NqGvu0qK6+FLsxcJXeDggi5rqf1CJIme7Z4/GOQ09pqvvM/FOicxB82Y3wN0Nvr45
	 amlgtBhmSUZFy05PMwisaLSNxwj6TkQ7YpFdYcPemPlTiLLlUUOuiCq8XwI9pT//0Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0nurp9sXMBNnveIGd/uitSssS21VE1BzNoz/byRA9to=;
	b=dzyWDOg4b4eKaxv+XXZXO+tVjUZ89jKyq0uhFRk0dz4V5WysQycshn598B3swWst0F2h
	 yKCGSDu2dIUsT/SuxDX1xyqscigQScsv4TEfVm5qmvAe02g4plb/HRDv6y0dsPTz5a4CP
	 Cpq1p+XofqZ8e6v/vw9XkooICaD6/2501tIQ6zEcV60rJOt5nYRnr0cUnd5Wv6jG+nUvi
	 BZy6g4UWDS2+VM6iEsebSdSp+Fr3cb4AAn8H850zUOh7kPgiLUDjhBpeFy1orVDg1oQHg
	 e2xlF49h6spaxJtzciBCwyRvH4GBRiwnJ8bQBdRby/rJkeuteg6UXWDzPEwY0xkKOtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="onX2mrC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB60606A327;
	Mon, 14 Dec 2026 15:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onX2mrC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAD431F01564;
	Mon, 14 Dec 2026 15:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263213;
	bh=0nurp9sXMBNnveIGd/uitSssS21VE1BzNoz/byRA9to=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=onX2mrC/Hr+gNuqyeaxDolPC9g+feT5aVJ2TRIJBXzcGo0GDPAUkMsOet8fjqNS2h
	 S9XyZxEp2L3TqMawKQkPvJQBNbWpbmmM+U7JoNmDSZTcV7afgmd6/hiaxVNc8J66dr
	 wZptabgJg5qe2tgco7C7XtaLp5wZ/DLKteCdzdyBFdo2C2IvAUrAvKVTSnU7EeifIZ
	 Ox5OQaAyq3kpYsuz7UchVVCcMHyar580Y3uhHp5ByjkISLO+HJnFpH9C3xzI2+OhPI
	 0PA6XcMv3XqHuk1qET5iBnwhVvyuFF7xM+R35oAqX/UFOwScc1oS3JjCM6NWLOr79p
	 RSu+YYy2inmSA==
Message-ID: <sashiko-outbox-268918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] dt-bindings: clock: add Metanoia MT2824 CFG gate
 clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mt2824-clk-v2-2-ef58d51270ff@bootlin.com>
References: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
 <20261214-mt2824-clk-v2-2-ef58d51270ff@bootlin.com>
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
Date: Mon, 14 Dec 2026 15:46:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: clock: unregistered metanoia vendor prefix in
  mt2824-cfg-clk
- [Medium] dt-bindings: clock: single-register simple-mfd child node in
  mt2824-cfg-clk
--

commit 754a9b14c67767d00710acf44bae30efdbd0dad8
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: clock: add Metanoia MT2824 CFG gate clocks

This commit adds the devicetree binding schema and clock ID header for
the Metanoia MT2824 CFG clock gate provider.

> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-=
clk.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.=
yaml
> new file mode 100644
> index 0000000000000..dc6f49c75a348
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.yaml
> @@ -0,0 +1,64 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: metanoia,mt2824-cfg-clk

[Severity: Medium]
Should the "metanoia" vendor prefix be added to
Documentation/devicetree/bindings/vendor-prefixes.yaml before introducing
this binding?

There is no "^metanoia,.*" entry in vendor-prefixes.yaml, so make
dt_binding_check fails validation on this schema and checkpatch.pl warns
that the vendor prefix is undocumented for any DTS or driver referencing
metanoia,mt2824-cfg-clk.

> +
> +  reg:
> +    maxItems: 1

[ ... ]

> +    /* Child at offset 0x404 of the MT2824 CFG system controller */
> +    clock-controller@404 {
> +        compatible =3D "metanoia,mt2824-cfg-clk";
> +        reg =3D <0x404 0x4>;

[Severity: Medium]
Can the parent metanoia,mt2824-cfg system controller provide these clocks
directly instead of splitting a single 4-byte register into a separate
simple-mfd child node?

Documentation/devicetree/bindings/writing-bindings.rst advises against
creating child nodes just to instantiate drivers when one node can act as
multiple providers.

Requiring reg =3D <0x404 0x4> on the child also either overlaps the parent
syscon MMIO range when ioremapped or encodes a fixed offset already
implied by the compatible string.

The description also references a parent metanoia,mt2824-cfg binding that
does not exist in the tree, and the example omits the parent node and the
#address-cells, #size-cells, and ranges properties needed to translate reg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mt2824-clk=
-v2-0-ef58d51270ff@bootlin.com?part=3D2
