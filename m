Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636353;
	b=qnUQV+LsAELoCPhKqFyG0xt60RneEaON1oINny+EkuMlI1g1+8TRXFiZa110OMx0x1Si
	 zhRteRtXJnb65HGFkZ34yRgSBVhHvCKUuwi+VmNcDy+t1fIcaBqxoUPMzpgFL4oSnJY9Y
	 HVbuV3x6zxGC9f/ED2IKvxeA+/M7OLEYm+KBgFjbLq9KjH/cBDdd/lV1PzPIO+mBWc3K1
	 K+GtOAOxmq46KBx3n4UII6kK7942XprqSzipEltb4wrSH6oMrDe8/c35ssAxaAmYopCg/
	 Y1+NYQuMY93RfEuxRHF/kel/O65rHNEfAp0PqnSU7dJmJEufQcok2MQ+Pamh9mnSUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uBrd18K4hOSuCFT+r87zw/QAj9EP2GsOKUv9SMRYwTU=;
	b=ee41KbUA2jFzIFgFmq03cFhBzVCMOm3rcw3j6pKkgMYoaxmQs63DPcICWH/tuXr6KLO0
	 nylcxuJtoQowtW4xBhs09Fc5rF0U00RxQf4cHyz1CJPLQhE/MaPXzXeYL1//KnmU8cmjv
	 uTSzlVTWr04mdxRwMQiaoa0SVT+ebrC+ABhjc5+TWw1hX+UwGhURej5brUTyu9hapE2VH
	 5R6YI1zY7VDceChgyF0Xxcp/97aq65wCaheVO+wTMjb0m4FCRHpgy8AqdQBLWvcxSgRYD
	 UAmvUt/R7mRW4bvVGwkBhaopUKCTFWekhmbiLzT9/F610YNwzTxE4BHtQB8hp/x399A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hncFtzY4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7B5606A32D;
	Fri, 18 Dec 2026 23:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hncFtzY4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00701F000D9;
	Fri, 18 Dec 2026 23:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636353;
	bh=uBrd18K4hOSuCFT+r87zw/QAj9EP2GsOKUv9SMRYwTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hncFtzY45IIcXaH3AMGai+Q6V6SF4e9fWg9Sb4NDfQP7rL8ScvvUnNXoe4JzvtqGg
	 E4fYhDfNwLMCUgoKYoA4JuwpwnojJPvxk9jexahZpjPuKlF5KbqU78bll9u3vk53vs
	 e/Oc2g7i84GZW1yydr2L66tNl4DBHWDonddrteWehoHEn94x+EJ+HSJwpYVkkH8H2W
	 vRzGpCe7y7IbqwzZNWbybgwTRL052J86hg2KbUafV0m4B6z5UU7PtvJnCekme5/IGu
	 bJMHsWgjjkZ/8t1OLSM8uPSV8gYHWOwvBAkryGobd1yQQ0hqwSV/jE8Io9YwFa0Yqc
	 VZG45iEfQdTrg==
Message-ID: <sashiko-outbox-278772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 17/70] dt-bindings: soc: qcom: cpr3: add the MSM8996
 CPU CPR3 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-17-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-17-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:25:52 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] dt-bindings: qcom,cpr3: split unwieldy 12-branch multi-family
  schema
- [Low] dt-bindings: qcom,cpr3: undocumented #power-domain-cells values
  for CPU CPR3
- [Low] dt-bindings: qcom,cpr3: missing nvmem-cells minItems for
  msm8996-cpr3-cpu
- [Low] dt-bindings: qcom,cpr3: clock-names omitted from required for
  CPU CPR3
- [Low] dt-bindings: qcom,cpr3: interrupts listed before clocks in
  properties
--

commit 3caacd75966d1c9de2bbc7012b1d2c6bc683c473
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: soc: qcom: cpr3: add the MSM8996 CPU CPR3 controller

This commit adds the qcom,msm8996-cpr3-cpu and qcom,msm8996pro-cpr3-cpu
compatibles, optional cluster LDO supplies, and their clock, syscon, and
nvmem-cell constraints to qcom,cpr3.yaml.

> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/=
Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> index 0c5462898a123..d678c3f6a3134 100644
> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> @@ -23,6 +23,8 @@ properties:
>        - enum:
>            - qcom,msm8996-cpr3-gfx
>            - qcom,msm8996pro-cpr3-gfx
> +          - qcom,msm8996-cpr3-cpu
> +          - qcom,msm8996pro-cpr3-cpu
>            - qcom,msm8998-cpr4-gfx
>            - qcom,sdm630-cpr4-gfx
>            - qcom,msm8998-cprh

[Severity: Low]
In the top-level properties block of qcom,cpr3.yaml, interrupts is listed
before clocks and clock-names.  DT binding conventions put clocks and
clock-names before interrupts; should interrupts be moved after clock-names?

[ ... ]

> @@ -106,6 +115,18 @@ allOf:
>        properties:
>          '#power-domain-cells':
>            const: 1

[Severity: Low]
Should the binding document the #power-domain-cells index values for
qcom,msm8996-cpr3-cpu and qcom,msm8996pro-cpr3-cpu?

The top-level #power-domain-cells property has no description, and no header
under include/dt-bindings/ defines the domain indices.  Unlike the
two-cluster CPRh controllers, MSM8996 CPU CPR3 exposes three domains on
VDD_APCC: the power cluster (0), the performance cluster (1), and the CPU b=
us
fabric (2), leaving the DT ABI incomplete for consumers.

> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              enum:
> +                - qcom,msm8996-cpr3-cpu
> +                - qcom,msm8996pro-cpr3-cpu
> +    then:
> +      properties:
> +        pwrcl-ldo-supply: false
> +        perfcl-ldo-supply: false

[Severity: Low]
Would it be cleaner to split this newly introduced binding into separate
schemas instead of adding four more allOf branches here?

With this patch, qcom,cpr3.yaml combines CPRh, GFX CPR3/4, and MSM8996 CPU
CPR3 across 12 per-compatible conditionals, differing in reg count,
#power-domain-cells, clocks, supplies, and nvmem-cell-names layouts.

Piling them into one schema also leaves leaky cross-variant constraints, su=
ch
as top-level power-domains remaining allowed on CPU CPR3 and interrupts,
vdd-supply, and acc-syscon remaining allowed on CPRh.

[ ... ]

> @@ -161,6 +184,145 @@ allOf:
>          - interrupts
>          - vdd-supply
>          - acc-syscon
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8996-cpr3-cpu
> +              - qcom,msm8996pro-cpr3-cpu
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: CPR core reference clock
> +        clock-names:
> +          items:
> +            - const: core

[ ... ]

> +      required:
> +        - interrupts
> +        - vdd-supply
> +        - acc-syscon

[Severity: Low]
Is clock-names missing from the required list for qcom,msm8996-cpr3-cpu and
qcom,msm8996pro-cpr3-cpu?

Top-level required omits clock-names because CPRh forbids it, while
cpr3_cpu_cl_init() calls devm_clk_get_enabled(dev, "core").  A node without
clock-names passes dtbs_check and then fails to probe, so clock-names should
be added to required here before interrupts.

> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,msm8996-cpr3-cpu
> +    then:
> +      properties:
> +        nvmem-cells:
> +          maxItems: 78
> +        nvmem-cell-names:
> +          maxItems: 78

[Severity: Low]
Does nvmem-cells need minItems: 78 for qcom,msm8996-cpr3-cpu?

The shared CPU branch sets minItems: 78 on nvmem-cell-names only, so
nvmem-cells still inherits minItems: 6 from the top level.  Because
nvmem-consumer.yaml does not enforce equal lengths between nvmem-cells and
nvmem-cell-names, a node with 6 to 77 nvmem-cells passes dtbs_check.

Raising top-level nvmem-cells maxItems to 88 also widens the upper bound for
all GFX and CPRh compatibles that do not constrain nvmem-cells.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D17
