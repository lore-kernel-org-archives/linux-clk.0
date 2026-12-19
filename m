Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691880;
	b=EDTxNEixy8xGMrHaC6W+w0iHbyYAe8wUuFO8oarNnlUM0LOREIKq6OexF80TOD6m6iHC
	 5TIPY1tkoFIOiPDBlzdXFhb7YfH15RSohNi5+yLCNoTGIm2Nde2ioxy/k0I+nqtCk7ILs
	 dFg9Z1uST5MWhc7f8shjz9xrb+/uqSlpIz5iLPxhBxT9Nx+lVhAwyurL6sI5SjfsP6Rlm
	 AA/s/CYV3ZC/rps/apG/uqiuiwBlGQKAU4mQzfpDYAPpRK3d3pbTAc/OAaW5RNyoJMs66
	 0QHbK5nllnM0KgAZIeTEU+sPI9P0qc5QYKnyDgCIKLb6WhFM133Dk9IGbiSHWv4zEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/ja3jNfrHDygMWfQHvGG9UCaUBYiuc3m/b5WsCe9Wnc=;
	b=0PbDZHGRz3HnvMa+KHZ/Rft8JDxlPyPfaGHz7Rpco+QVIsv2Y6G+zRyZYE963CD9Yhot
	 MbU1Uz89LGH/oWjjoT1Qz+lXCzLG4snt0F3gkbo/I+ODSEbWGiOAzBIBXxEOaeWrcnWmO
	 37bHLLyFVJIqPx0uWZYU8oDdQ2BOYWYMdufLnTuGy5OkOzKo97iZxps0Ia5q+SsDRZQRA
	 NZWclMGT6IiVM1+jh/W6CoiVk1Hg7bYQQ3DFhKio7Zl3Kdo5Lb3cN2X0kcx6ULuQYk0ol
	 6gzUFdO/nAP0AlgpUfnv7WM3QVzxlxN423cnQnkSzAKCHT4xuwAoIKJKcI6kjdRYvOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDxl4NAy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAA0606A32F;
	Sat, 19 Dec 2026 14:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDxl4NAy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E721F000D9;
	Sat, 19 Dec 2026 14:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691880;
	bh=/ja3jNfrHDygMWfQHvGG9UCaUBYiuc3m/b5WsCe9Wnc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GDxl4NAy3WLG0Bex/U33/IScnxnR2K29LcrIBK+tSJKTe0LE77ijGJ31PbjE562B4
	 ZAD56vf9DgkwpnvvHFBOLgSQypIUyOgjvbftIzx4eGS18n7qJAijegSTT+B/iPug8L
	 I/DOhic88S8PKZ8jBq56doPsPsrXFq7VF48SzoP+ssgB14pxgTBnC50zzmqzI+sI9P
	 beZI+ZrZq9b5KvbdZbRb4mIwgXY1F4u0ClUj0GB9A6t6eiGJsJMFkgEs4xnVYJWELM
	 F5Sa8XLDKH3LhPICGeSRbqb9631RxmERZ0DOuJRx9drUPNeLW7J+4CX8cMKTVP2Fro
	 3qNygTqQ+xY2A==
Message-ID: <sashiko-outbox-279548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/4] dt-bindings: clock: Add TI CDCE6214 binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sen Wang" <sen@ti.com>
Cc: mfd@lists.linux.dev, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219144030.1613133-2-sen@ti.com>
References: <20261219144030.1613133-1-sen@ti.com>
 <20261219144030.1613133-2-sen@ti.com>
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
Date: Sat, 19 Dec 2026 14:51:19 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] dt-bindings: clock: ti,cdce6214 omits clock-names from
  required and allows duplicates
- [Medium] dt-bindings: clock: ti,cdce6214 references pincfg-node under
  additionalProperties: false
- [Low] dt-bindings: clock: redundant word binding in commit subject
- [Low] dt-bindings: clock: ti,cdce6214 omits minimum/maximum bounds on
  XO properties
- [Low] dt-bindings: clock: ti,cdce6214 allOf allows XO and CMOS props
  on invalid pins
- [Low] dt-bindings: clock: ti,cdce6214 example declares priref clock
  but configures secref XTAL
--

commit a9da93d9be8b00e007bb998f2a5b8f23366a7d1b
Author: Sascha Hauer <s.hauer@pengutronix.de>

dt-bindings: clock: Add TI CDCE6214 binding

This commit adds the devicetree binding schema and header definitions for
the TI CDCE6214 programmable clock generator.

> dt-bindings: clock: Add TI CDCE6214 binding

[Severity: Low]
This isn't a bug, but the word "binding" in the subject is redundant with
the dt-bindings: prefix and can be dropped (for example,
"dt-bindings: clock: Add TI CDCE6214").

> diff --git a/Documentation/devicetree/bindings/clock/ti,cdce6214.yaml b/D=
ocumentation/devicetree/bindings/clock/ti,cdce6214.yaml
> new file mode 100644
> index 0000000000000..395941964367d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/ti,cdce6214.yaml
> @@ -0,0 +1,200 @@

[ ... ]

> +  clocks:
> +    minItems: 1
> +    maxItems: 2
> +
> +  clock-names:
> +    minItems: 1
> +    items:
> +      - enum: [ priref, secref ]
> +      - const: secref

[Severity: Medium]
Should clock-names be listed in required and disallow duplicate entries?

Because clocks accepts 1 or 2 selectable reference inputs (priref and
secref, which have different hardware capabilities), omitting clock-names
from required leaves a single-clock node ambiguous and breaks input
selection in the clock driver.  In addition, without uniqueItems: true (or
a oneOf separating the 1-item and 2-item forms), an invalid
clock-names =3D "secref", "secref" passes schema validation.

[ ... ]

> +    patternProperties:
> +      '^conf-':
> +        type: object
> +        additionalProperties: false
> +        $ref: /schemas/pinctrl/pincfg-node.yaml#
> +
> +        properties:
> +          pins:
> +            items:
> +              enum: [ priref, secref, out0, out1, out2, out3, out4 ]

[Severity: Medium]
Is the $ref to pincfg-node.yaml ineffective here, and does pins lack a
type definition?

Combining additionalProperties: false with $ref to pincfg-node.yaml without
listing any pincfg-node properties locally rejects every property from that
referenced schema.  Meanwhile, pins is defined in pinmux-node.yaml rather
than pincfg-node.yaml, so without referencing pinmux-node.yaml or giving
pins a $ref to /schemas/types.yaml#/definitions/string-array, pins has no
schema type definition.

[ ... ]

> +          ti,xo-cload-femtofarads:
> +            description: Load capacity for XO in Femtofarad. Rounded up =
to the
> +              nearest supported setting between 3000 and 9000. Values ab=
ove
> +              9000 select 9000.
> +
> +          ti,xo-bias-microamp:
> +            description: Bias current setting of the XO. Rounded up to t=
he
> +              nearest supported setting between 0 and 1758. Values above=
 1758
> +              select 1758.

[Severity: Low]
Should ti,xo-cload-femtofarads and ti,xo-bias-microamp specify minimum and
maximum constraints in the schema?

Right now their supported hardware ranges (3000 to 9000 fF and 0 to 1758
uA) are only described in prose, allowing arbitrary out-of-range uint32
values to pass dtbs_check.

[ ... ]

> +        allOf:
> +          - if:
> +              properties:
> +                pins:
> +                  contains:
> +                    const: priref
> +            then:
> +              properties:
> +                ti,io-standard:
> +                  enum: [ 1, 5 ]

[Severity: Low]
Can the per-pin allOf rules also disallow XO and CMOS mode properties on
incompatible pins?

The hardware only supports ti,xo-cload-femtofarads and ti,xo-bias-microamp
on secref, and ti,cmosp-mode and ti,cmosn-mode on out1 and out4.  Because
the allOf blocks only constrain ti,io-standard, configurations setting
those properties on other pins pass dtbs_check even though the pinctrl
driver rejects them with -EINVAL.

[ ... ]

> +            clocks =3D <&clock_ref25m>;
> +            clock-names =3D "priref";
> +            pinctrl-0 =3D <&cdce6214_pins>;
> +            pinctrl-names =3D "default";
> +
> +            cdce6214_pins: cdce6214-pins {
> +                conf-1 {
> +                    pins =3D "secref";
> +                    ti,io-standard =3D <CDCE6214_IOSTD_XTAL>;
> +                    ti,xo-bias-microamp =3D <100>;
> +                    ti,xo-cload-femtofarads =3D <8100>;
> +                };

[Severity: Low]
Does this example have a mismatch between its clock input and pin
configuration?

The node only declares clock-names =3D "priref", while conf-1 configures the
secref pin in XTAL mode with no secref input clock declared.  Either
changing clock-names to "secref" or declaring both inputs would keep the
example consistent with the clock driver's input selection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219144030.1613=
133-1-sen@ti.com?part=3D1
