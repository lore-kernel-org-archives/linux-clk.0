Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636317;
	b=Ow1d9WlBgnq/4DEOWXieNPIVufaDsZF+7XhQcOUML4HRiYHeBODtHstqIsGB9rBEqTz5
	 OhhGpd2ZkjdIRElI+2BRJqxA8okdbw4HiGBgEOcodPLQBgLV4auZnJoVCUVoVXWJ0itvz
	 fQmgOGQowvBIStp+esE+voStKvTgB3V1VcE8Bie91VveM7LlNYla9as/M9LcJvqRziEgE
	 QakuQpPCFtDEQ+OgCff/eAwjRfkQYV3kqsTl3VB7Q9aFA4aF+LEQZiJmvUNpZDGCRHzX4
	 ARgA3TcWDoIzAh8wExzmjndQZ1W8w/1w4dr4XaGIvL1HkBaCpco2Bb14Lwsb1xXsK2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mRTiQbhZM4hmE6Ivdh1Tiy8INFxgEa9DBYPCFZmAhT8=;
	b=xQcUbPJRzTxbZpQvZknm9x3GKkKDTQan/KoQEW7Pi8xyAp41/HTCpbRvPmmgmqSl9xfB
	 HNDUS/qWk68uCcXXjkXtg4TLV3ltIUaDsphQMYz/UJQOVOBHon3RxwpWsbKkMKF1djo5Y
	 Br0Pihw8P1jVs9Y7pRuNGfCRJq3pGEznYDa0Y5vEaBK+NBIOL6wdCyeaa33aqf3v2EEsi
	 Cl8+FHVY4Lxme6P0REqZhpHtwIEXGwsW+oB4SZ562ypUHPo485jLV2trw6KJtPo2Awybg
	 BTi73XRJ82kjEZV9KwaHGXV6nbOwb/DIRzkHaGmYbOcaTnuj1mneKx3kxp+YVphVQHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8KZSRPH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4341B606A331;
	Fri, 18 Dec 2026 23:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8KZSRPH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0BB71F000D9;
	Fri, 18 Dec 2026 23:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636317;
	bh=mRTiQbhZM4hmE6Ivdh1Tiy8INFxgEa9DBYPCFZmAhT8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H8KZSRPH0SB5tDMTFWeuL9KbOSCBGDAAiA2J3UMzfiUosRu+oIJ2ON57ICKKMU7WZ
	 y+dJ10jRzJpN/ggqXSrQVe3iqMcASJtfpuY2Tsd4/Kc79J24UJGUzDimZQ35iU3KcA
	 QQq4gHEzm/PC4BeTnAv6ViU2Y/EKo9//zfcY4AI2OcLhhPcFiUw8ixwC6O4Gp4lvsI
	 KyJWmERoVKEPP8SOG/7adMaGx/VzyPahnX9CVz3bx+y458081OaS4RXapj9hbJfsCC
	 WK4hOGUpjchJSLk/I6aLIU41bp4Yb0xfrta5hshoErFjM5YK4Y1W4Pl19AO35LwMqy
	 NMZaZcY/r8KHA==
Message-ID: <sashiko-outbox-278771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 16/70] dt-bindings: soc: qcom: cpr3: add the GFX CPR
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-16-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-16-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:25:16 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] dt-bindings: soc: qcom: cpr3: unwieldy conditionals and dropped
  CPRh clock desc
- [Low] dt-bindings: soc: qcom: cpr3: list interrupts after clocks and
  clock-names
- [Low] dt-bindings: soc: qcom: cpr3: require clock-names for GFX CPR
  compatibles
- [Low] dt-bindings: soc: qcom: cpr3: disallow acc-syscon on CPU CPRh
  controllers
- [Low] dt-bindings: soc: qcom: cpr3: constrain nvmem-cells count per
  compatible
- [Low] dt-bindings: soc: qcom: cpr3: commit message omits MSM8996
  cpr_limitation fuse
--

commit 25525262bded75096c7dca3388e769f8140c041e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: soc: qcom: cpr3: add the GFX CPR controllers

This commit extends the Qualcomm CPR3 Device Tree binding to describe
the GPU CPR3 and CPR4 controllers on MSM8996, MSM8996Pro, MSM8998,
SDM630, and SDM660.

> - MSM8996 and MSM8996Pro use a CPR3 controller with core, iface and
>   bus clocks. They fuse the speed bin, the fusing revision, four
>   initial voltages, the initial aging sensor difference and closed-loop
>   offsets for the SVS and Turbo fuse corners.
> - MSM8998 uses a CPR4 controller with a single clock. It has no speed
>   bin, but fuses a limitation, a force-highest-corner flag and
>   closed-loop offsets for every fuse corner.

[Severity: Low]
Should the MSM8996/MSM8996Pro bullet also mention the limitation fuse?
The schema includes cpr_limitation in nvmem-cell-names for both
qcom,msm8996-cpr3-gfx and qcom,msm8996pro-cpr3-gfx, which contradicts
contrasting MSM8998 as fusing a limitation.

> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/=
Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> index cc26bddd0b01b..0c5462898a123 100644
> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml

[ ... ]

> @@ -33,14 +42,22 @@ properties:
>      maxItems: 1
> =20
>    clocks:
> -    items:
> -      - description: CPR reference clock
> +    minItems: 1
> +    maxItems: 3
> +
> +  clock-names:
> +    minItems: 1
> +    maxItems: 3

[Severity: Low]
In the top-level properties block, interrupts is still listed before
clocks and the new clock-names property.  Per DT binding conventions,
interrupts should come after clocks and clock-names.

[ ... ]

> @@ -72,6 +89,146 @@ required:
>  additionalProperties: false
> =20
>  allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8996-cpr3-gfx
> +              - qcom,msm8996pro-cpr3-gfx
> +              - qcom,msm8998-cpr4-gfx
> +              - qcom,sdm630-cpr4-gfx
> +    then:
> +      properties:
> +        '#power-domain-cells':
> +          const: 0
> +    else:
> +      properties:
> +        '#power-domain-cells':
> +          const: 1
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8996-cpr3-gfx
> +              - qcom,msm8996pro-cpr3-gfx
> +              - qcom,msm8998-cpr4-gfx
> +              - qcom,sdm630-cpr4-gfx
> +    then:
> +      properties:
> +        reg:
> +          maxItems: 1
> +    else:
> +      properties:
> +        reg:
> +          minItems: 2
> +        clocks:
> +          maxItems: 1

[Severity: Low]
Would it be cleaner to split the GFX CPR3/CPR4 bindings into a separate
schema file rather than folding them into qcom,cpr3.yaml?

Nearly every property diverges between CPU CPRh and GFX CPR3/CPR4
(#power-domain-cells, reg count, clocks/clock-names, acc-syscon,
interrupts, vdd-supply, power-domains, and disjoint nvmem-cell-names),
leaving top-level reg items describing dual CPU controllers
(controller0/controller1) even for single-controller GFX nodes.  If
kept in one file, the CPRh else branch also drops the "CPR reference
clock" item description that was previously on top-level clocks and
should restore it.

> +        clock-names: false

[Severity: Low]
Should this else branch also set acc-syscon: false?  CPU CPRh
controllers do not use ACC, so without it the schema silently accepts
an inapplicable acc-syscon property on CPRh nodes.

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8996-cpr3-gfx
> +              - qcom,msm8996pro-cpr3-gfx
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: CPR core reference clock
> +            - description: interface clock
> +            - description: bus clock
> +        clock-names:
> +          items:
> +            - const: core
> +            - const: iface
> +            - const: bus
> +        nvmem-cell-names:
> +          items:
> +            - const: cpr_speed_bin
> +            - const: cpr_fuse_revision
> +            - const: cpr_limitation
> +            - const: cpr_init_voltage1
> +            - const: cpr_init_voltage2
> +            - const: cpr_init_voltage3
> +            - const: cpr_init_voltage4
> +            - const: cpr_aging_quot_diff
> +            - const: cpr_offset_voltage2
> +            - const: cpr_offset_voltage4

[Severity: Low]
Should nvmem-cells also be constrained with minItems and maxItems to
match nvmem-cell-names here (and in the qcom,msm8998-cpr4-gfx and
qcom,sdm630-cpr4-gfx blocks)?  nvmem-consumer.yaml only checks presence,
so a node with a mismatched number of nvmem-cells phandles still passes
validation.

> +      required:
> +        - interrupts
> +        - vdd-supply
> +        - acc-syscon

[Severity: Low]
Should clock-names be required for the GFX compatibles?  None of the
three GFX then blocks list clock-names under required, so a GFX node
can omit clock-names and pass schema validation even though the driver
looks up clocks by name and fails probe with -ENODEV if "core" is
missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D16
