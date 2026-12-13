Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151508;
	b=nTjKsghs12Vk4JgOF5SbqjLX6/JwSsIa/ckY5yYZsBJg0Xr5gcyv+Z3tCMndoRKTgx+1
	 RDp/ItGebOLWJPkDljkSB2a2RmlT8UdG1k9eOmXkV7ByyLw/YTi8rRZg4nD09jRHqxWN4
	 5kbWRgnpvi0QGlRD3e3+Q5918IEPi+yGLkwkV9AfvBQ1M55GOG/KamyzcWSM24ymQWUQu
	 nasfGFpwgU2WZBfWKd/vkjVsu6+2UY8Qkn5iRKP9A8sritCgtsCgMNnNPt94nI8049gU2
	 0UPPFm/A5qKQuN4uuO3cQkOFqwG4nCp/0Zp5AbFbDk7WI2d8I4yIvV7THloh38/Aayw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1YYShojcQPvniOIdpDat2jblpw/hzWig0YnMnEWsuLo=;
	b=BW3svgaBG/Bpn6597L46q6A4VvYoEV5Z2biJHE7fmABk19E17QEZiGTVBlXSD0SXUG6y
	 h1Cu6RCUqmPy6Zy62O3ro5s+cS5KmgSKN6pVOeuJuhsJv8lXEUhwiZelqmcTTfjZXoT0j
	 6d8On+4rj0kQ6ED0++JP7vUGAssPdUvFmr9ELkSCoilkmOJoJ0elWkcM/yJRc4BvYwXBP
	 8Ncc9D2A5Qhgap9gcLTOulWejnsvCKvNsRCST7Eo4+ApfP12TBS5g4oElXRI9coIcDLlK
	 y17ORyrtZTLj5yqWBc0nDXtVCLJNPcP5oyO2S5SKxzv5xqrbJtz3qw1juzYP7OWq41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c8T/uJ7f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0516D606A32C;
	Sun, 13 Dec 2026 08:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8T/uJ7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5804F1F00936;
	Sun, 13 Dec 2026 08:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151507;
	bh=1YYShojcQPvniOIdpDat2jblpw/hzWig0YnMnEWsuLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c8T/uJ7fxzmF+21PcUZz/OwaoHSuGMBZ4Hl2hbldx2IgWD8ahkMYoQxnd826O7bYx
	 w0lHozjzDfy+5GpldssDvOKBV0+QacctOOAKnfQZ5h9N0EIwQA2Ks0a6ZWPTNZYRVE
	 C39L5Vs9tevDhARyq++Q7Hv1VFPfD+Nis1Oma4xD/Jevo8Z43w+0wkYtXThN+YHn5X
	 qaSNt1LQ/+/jUEP9nrw64gSo1109kJYQLg0S2ee2B1/mlJ8Jd1mX8hiZg6R8iBBE/Q
	 IashMJa/R2a5Bvc9Nnahre4pDpI4MWUvIhS4Sbz++WIzE7sicGltlEB5mqo3XyAvJd
	 AdtavAkHW33gA==
Message-ID: <sashiko-outbox-266458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: mediatek: Add MT6983 clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-clk-v1-1-040b3aa93f07@yahoo.com>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-1-040b3aa93f07@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:45:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: clock: mediatek: MT6983 ufscfg clock IDs missing
  despite schema
- [Low] dt-bindings: clock: mediatek: undocumented MT6983
  dispsys0/dispsys1 clock IDs
- [Low] dt-bindings: clock: mediatek: missing examples and schema issues
  in MT6983 YAML
- [Low] dt-bindings: reset: mediatek: misplaced UFSCFG_AO comment in
  MT6983 resets
--

commit 1ad2e324c939e1819e99f23a48e40dcaa8086fd5
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: clock: mediatek: Add MT6983 clock controllers

This patch adds Device Tree bindings for the MediaTek MT6983 clock
controllers, including new schemas for camsys, vdecsys, and vencsys,
compatible additions to existing MediaTek clock bindings, and the MT6983
clock and reset ID headers.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/clock/mediatek,mt6983-cams=
ys.yaml b/Documentation/devicetree/bindings/clock/mediatek,mt6983-camsys.ya=
ml
> new file mode 100644
> index 0000000000000..98bc5622192d0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/mediatek,mt6983-camsys.yaml

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - const: mediatek,mt6983-camsys
> +      - const: syscon
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#clock-cells':
> +    const: 1
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - '#clock-cells'
> +  - power-domains
> +
> +additionalProperties: false
> diff --git a/Documentation/devicetree/bindings/clock/mediatek,mt6983-vdec=
sys.yaml b/Documentation/devicetree/bindings/clock/mediatek,mt6983-vdecsys.=
yaml
> new file mode 100644
> index 0000000000000..c22d823c31df7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/mediatek,mt6983-vdecsys.yaml

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - mediatek,mt6983-vdecsys
> +      - mediatek,mt6983-vdecsys-soc
> +
> +  reg:
> +    maxItems: 1
> +
> +  power-domains:
> +    maxItems: 1
> +
> +  '#clock-cells':
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - power-domains
> +  - '#clock-cells'
> +
> +additionalProperties: false

[Severity: Low]
Should mediatek,mt6983-camsys.yaml and mediatek,mt6983-vdecsys.yaml include
examples sections?  Standalone device bindings are expected to provide
examples so dt_binding_check can validate sample nodes against the schema.

Does mediatek,mt6983-camsys.yaml need the syscon fallback compatible?  The
camsys driver in commit "clk: mediatek: Add MT6983 multimedia clock
controllers" uses mtk_clk_simple_probe() and device_node_to_regmap(), which
do not require syscon.  mediatek,mt6983-camsys.yaml also omits description
and orders #clock-cells before power-domains, reversing the order used in
vdecsys and vencsys.

In addition, mediatek,mt6983-vdecsys.yaml and mediatek,mt6983-vencsys.yaml
define identical properties and requirements differing only in their
compatible enums, so they could share a single schema.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/clock/mediatek,mt8186-cloc=
k.yaml b/Documentation/devicetree/bindings/clock/mediatek,mt8186-clock.yaml
> index f5d97aa9ec16a..cf5ecaf1e5442 100644
> --- a/Documentation/devicetree/bindings/clock/mediatek,mt8186-clock.yaml
> +++ b/Documentation/devicetree/bindings/clock/mediatek,mt8186-clock.yaml
> @@ -23,6 +23,11 @@ properties:
>    compatible:
>      items:
>        - enum:
> +          - mediatek,mt6983-imp-iic-wrap-c
> +          - mediatek,mt6983-imp-iic-wrap-s
> +          - mediatek,mt6983-imp-iic-wrap-w
> +          - mediatek,mt6983-ufscfg-ao
> +          - mediatek,mt6983-ufscfg-pdn
>            - mediatek,mt8186-camsys
>            - mediatek,mt8186-camsys_rawa
>            - mediatek,mt8186-camsys_rawb
> @@ -137,6 +142,8 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - mediatek,mt6983-ufscfg-ao
> +              - mediatek,mt6983-ufscfg-pdn
>                - mediatek,mt8188-camsys-rawa
>                - mediatek,mt8188-camsys-rawb
>                - mediatek,mt8188-camsys-yuva

[Severity: Medium]
Are clock IDs missing for mediatek,mt6983-ufscfg-ao and
mediatek,mt6983-ufscfg-pdn, or are these blocks reset-only?

mediatek,mt8186-clock.yaml requires #clock-cells =3D <1>, and the commit
message says they gate the UFS host controller.  Yet mediatek,mt6983-clk.h
has no UFSCFG clock IDs, and clk-mt6983-ufs.c in commit "clk: mediatek: Add
MT6983 I2C, UFS and audio clock controllers" registers only resets.

If these blocks gate UFS clocks, their clock IDs need to be added to
mediatek,mt6983-clk.h; otherwise the commit message and schema should not
require #clock-cells on reset-only nodes.

[ ... ]

> diff --git a/include/dt-bindings/clock/mediatek,mt6983-clk.h b/include/dt=
-bindings/clock/mediatek,mt6983-clk.h
> new file mode 100644
> index 0000000000000..f317957fe5a75
> --- /dev/null
> +++ b/include/dt-bindings/clock/mediatek,mt6983-clk.h

[ ... ]

> +/* DISPSYS0_CONFIG (0x14000000) */
> +#define CLK_DISP0_DISP_MUTEX                    0

[ ... ]

> +/* DISPSYS1_CONFIG (0x14400000) */
> +#define CLK_DISP1_DISP_MUTEX                    0

[Severity: Low]
Should these DISPSYS0_CONFIG and DISPSYS1_CONFIG clock IDs be accompanied by
a DT binding update (for example in mediatek,mmsys.yaml) and mentioned in
the commit message?

This header adds 96 display clock IDs consumed by clk-mt6983-disp.c in
commit "clk: mediatek: Add MT6983 multimedia clock controllers", but neither
the commit message nor any binding schema in the series documents an MT6983
mmsys or display clock controller.

[ ... ]

> diff --git a/include/dt-bindings/reset/mediatek,mt6983-resets.h b/include=
/dt-bindings/reset/mediatek,mt6983-resets.h
> new file mode 100644
> index 0000000000000..51b1d085f8bae
> --- /dev/null
> +++ b/include/dt-bindings/reset/mediatek,mt6983-resets.h

[ ... ]

> +/* UFSCFG_AO */
> +/* INFRACFG_AO */
> +#define MT6983_INFRA_RST0_THERM_CTRL_SWRST	0
> +#define MT6983_INFRA_RST4_THERM_CTRL_MCU_SWRST	1
> +
> +#define MT6983_UFSAO_RST_UNIPRO		0

[Severity: Low]
Should the /* UFSCFG_AO */ comment be moved above MT6983_UFSAO_RST_UNIPRO?
As written, MT6983_UFSAO_RST_UNIPRO (index 0) sits under the INFRACFG_AO
section alongside MT6983_INFRA_RST0_THERM_CTRL_SWRST (also index 0).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-clk-=
v1-0-040b3aa93f07@yahoo.com?part=3D1
