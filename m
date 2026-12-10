Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894097;
	b=fMb1OgwgnTZCr4C9+SPK2lV7jWVOIAqEVGNu4GjGc7P02MRT0r9YfjiKhFm+21qlixgN
	 ytLymKDmxOQaCXFW6shulB0FTAiijmOBS+77gGfn1I8mLqFuekipDIyt61s3Fan7TehRH
	 z4u9HCsylF5pOlH7LMzOwn4j5heixHm0p/6PazHxO1wD0rEDjM8QFsPmdDIP3VjjOgCzs
	 IBlSFtc+1g6XEzjq72aYtQN/qFaaI58ZYCe9Edb2JVeT7WG8XkgKRqkSb+zkhpNFzuaXH
	 Jmr6KiVvewPsrWBONeHc14JkqN6vDUwsn64SeKOUfUkHunPNfhy9dflzrG9+MeGLZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ttHZH0dr+qYxuJYIvi8EVPx+6bMS49Vbvk5lYkHO/Os=;
	b=kpDOwYULhCm6rXNDe1iDWm6FybP0ulbiJuG0U3Cl1yYTeGYGDVlyTUCt3KT1YDlHS2wV
	 tOsVCMPsM5wzz0fRWEsjMAWT7OMRHaPl9RXLBQesvF/dbmuilrAalc3ix7gCtoEsmbCUm
	 CJ8mDCHK/Jo59j1lNpKzHbwQWLBbG+7HsPpX5zKocCXaMfm1GuWfPj4+raBKceY2tu8pZ
	 zBiMKthLdwcHK/MLtpxuKy20QRYP2MfsWJOjf0DlEOpZv/67u5CKFf+U9tQasL+IHw8y+
	 ie6QiyzfJrYOaAHRBFqOE/Fz1U7ChoffYsn81WdANofLU1SYHd/60MghmLaloPt+ZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdMOZpeP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E604606A31D;
	Thu, 10 Dec 2026 09:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdMOZpeP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8D81F0092B;
	Thu, 10 Dec 2026 09:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894096;
	bh=ttHZH0dr+qYxuJYIvi8EVPx+6bMS49Vbvk5lYkHO/Os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hdMOZpePNZyHZXHAxxw/15pVlTfodtA/YcDp5JwfwXoHKlSoLXVSg9R53r14E1W6m
	 3MFzNEf88LmjI/VwRHOoj4qfn1QglxpxXJiIH3TUEdNgfG+plgbA2in789qew6wHdl
	 T+vapFVQoz9JuvxalY6SQUHrIkPD8MYiJ6TJxGFqd2pZf/O8tr2wqziMPzMzMXhhpo
	 OFsccLzWqMw1beW5EfFs4n3YqvSX3usNEwVOqbDFyEq+P2hKlZOYGrpXzpFUbS0iLK
	 3ehsqlaQkYu8Kr0RM7I9YoXuIANkrHTHz6QjvbIWWDsqH5QFSm2E/+UbBpZqbWcFeP
	 WEWMCfhdoN/LA==
Message-ID: <sashiko-outbox-260644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core
 & audio clock controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-topic-sm8650-el2-clks-v4-1-6f67aecea077@linaro.org>
References: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
 <20261210-topic-sm8650-el2-clks-v4-1-6f67aecea077@linaro.org>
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
Date: Thu, 10 Dec 2026 09:14:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: clock: split four divergent SM8650 LPASS
  controllers into schemas
- [Low] dt-bindings: clock: missing per-entry items descriptions for
  clocks
- [Low] dt-bindings: clock: duplicate required power-domains across all
  allOf branches
--

commit d9ea1b2432c748764ab395d01341a774973abe8d
Author: Neil Armstrong <neil.armstrong@linaro.org>

dt-bindings: clock: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the devicetree binding schema and clock/power-domain ID
headers for the SM8650 LPASS HM, core, audio, and AON clock controllers.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscor=
ecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.=
yaml
> new file mode 100644
> index 0000000000000..de8a621da0075
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
> @@ -0,0 +1,175 @@

[ ... ]

> +  clocks:
> +    minItems: 1
> +    maxItems: 3
> +
> +  clock-names:
> +    minItems: 1
> +    items:
> +      - const: bi_tcxo
> +      - const: iface
> +      - const: tx_mclk

[Severity: Low]
Should clocks use an items list with a per-entry description instead of
only minItems and maxItems?

Each controller takes a fixed set of clocks whose positional entries
differ across variants (iface is LPASS_AON_CC_MAIN_RCG_CLK_SRC on
lpassaudiocc and LPASS_CORE_CC_CORE_CLK on lpassaoncc), and neither the
top-level property nor the allOf branches describe them.

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - '#clock-cells'

[Severity: Low]
Can power-domains be moved into the top-level required list?  All four
compatibles in the enum list power-domains under required in their
respective allOf branches, so moving it here removes the four-way
duplication if this schema remains combined.

> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,sm8650-lpasshm
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          maxItems: 1
> +      required:
> +        - power-domains
> +        - '#power-domain-cells'
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,sm8650-lpasscorecc
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          maxItems: 1
> +        required-opps: false
> +        '#power-domain-cells': false
> +      required:
> +        - power-domains

[Severity: Low]
Should these four controllers be split into separate schema files instead
of using four per-compatible if/then blocks in one new binding?

The four blocks differ in clock counts and meanings (1, 1, 2, and 3
clocks), required-opps support (only lpasshm), and power-domain provider
cells (only lpasshm and lpassaoncc), so every compatible in the enum
needs its own allOf branch.

Splitting them (similar to qcom,aoncc-sm8250.yaml and
qcom,audiocc-sm8250.yaml) avoids the per-compatible conditionals and
property toggles and lets each schema declare its exact clocks and cells
directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-sm86=
50-el2-clks-v4-0-6f67aecea077@linaro.org?part=3D1
