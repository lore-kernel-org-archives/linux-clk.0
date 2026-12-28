Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443034;
	b=PDC0xlK75zTLGmUVJss9Z0LuVNf8jfDhQvKSipp0wD5H0Kk0c6pKKgSSY+GgUa5GuRFE
	 bsWwN+0W6jW5xuqLuAKCeHTliOnm62AC0N4qpOzV7kYyI2geVkBM/0KV0Rp9db/1UO8es
	 OuysP4DA4UGvhDeTl4ZemAZ/z6TR844kkPVc79u2IKefLHBAjLyjMUDr7Cm5xD3t6gT+O
	 Aa5jLI2o/R7xaYh4zmGNHSC6tUe486ROW47PERQTKgCaRoH4taRAb1DVmyw7gY6WK+8Nn
	 6QpXzfMKiblyFD65h5eMOoS7XnPovr34hxtXsqwn8G7TwT6rkzNM+z5Zavk0zTEhZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443034;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NXrj5PlEI2jemNFmzq2RfTrvTzf15w/Dfy2iXx7ZAyQ=;
	b=mR8E0kbRv94nALtNn923kRM2EHuFBWTktzWaQbjPX7tFWt/i4dXxXY1wp2mrDZbwzCHW
	 3t2Kybwtk5Am0SFVdnQoudW0GuUAvwNHt7MnsBhvYMW88eJstophgFWXF9Dqd7qfdyuln
	 SMfonUmsDcfpeL+2byRwkSZRHyexmvnR3g3x6lzq2cVLQYH74KliXQVnqkMLx0NDPttT8
	 CLLA03+AlSpq14NIwvarUoK3hZnMD7xfGgXhRsFPDKZ0qo7inTBBtPhkNZOVpj+JVF0oI
	 Wb63xHzpU7rdtYL/sU2NutqsmPH21DogAuI056qMXMsdwjYQWZzBiluyFWmPNQdyThw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koY11YSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D432B606A31F;
	Mon, 28 Dec 2026 07:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koY11YSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1301F000D9;
	Mon, 28 Dec 2026 07:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798443034;
	bh=NXrj5PlEI2jemNFmzq2RfTrvTzf15w/Dfy2iXx7ZAyQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=koY11YSatnkLIZb/EJv1OvCydtcQnGluNU76jl9xtmS3tKhuIloF2rbSZF4VvRSVP
	 Re39pBYf1vR5BOMDIcu6r8CUlVuNi04GukOwyERyVVQxiLDJESv0elhdR8C5fRegWA
	 gbvXMVoh/aEAC3MgUmfgA6LekMyQ7C6Daps/LulDXz2dOsPVH+gsYBJHTo7rHktMPa
	 JKY+T28Y9DK/vPvif7r3UCcCd8rq8SN4fONSD4MPV6QKqBuJSn+QPBYxK+LSjtIQe/
	 4ZrtDJOmKBX3SHnC7h91sd4twjRhFG3ptTG5BL9x4Ymy2GSUbK66hxps9ZujRAAyMx
	 hT2irZFMhuDBQ==
Date: Mon, 28 Dec 2026 08:30:29 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>, Imran Shaik <imran.shaik@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-clk@vger.kernel.org, Maulik Shah <maulik.shah@oss.qualcomm.com>, 
	Taniya Das <taniya.das@oss.qualcomm.com>
Subject: Re: [PATCH v2 01/11] dt-bindings: soc: qcom: Add CESTA Resource
 Manager
Message-ID: <20261228-buzzard-of-satisfying-might-59d24e@quoll>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-1-236c24399aea@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-1-236c24399aea@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 09:57:37PM +0530, Jagadeesh Kona wrote:
> From: Maulik Shah <maulik.shah@oss.qualcomm.com>
> 
> Add support for the Qualcomm CESTA (Client State Aggregation) Resource
> Manager, which accepts clock performance-level and interconnect bandwidth
> requests for the display subsystem. Separate active, sleep and wake votes
> allow hardware to apply resource settings as the subsystem changes power
> state.
> 
> Describe the voter, CRMC lookup table and configuration register regions
> in address order, along with six software voter completion interrupts.
> Name the interrupts by hardware voter ID so the driver can look up
> interrupts for its selected voters. Require a target-specific compatible
> followed by qcom,crm.

Last sentence and actually half of other sentences is redundant. Explain
why, not what.

> 
> Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/soc/qcom/qcom,crm.yaml     | 97 ++++++++++++++++++++++
>  1 file changed, 97 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml
> new file mode 100644
> index 0000000000000000000000000000000000000000..cb4724a6f0c301031998d5859ca38d4149c239a0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml
> @@ -0,0 +1,97 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/soc/qcom/qcom,crm.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm CESTA Resource Manager
> +
> +maintainers:
> +  - Maulik Shah <maulik.shah@oss.qualcomm.com>
> +
> +description: |
> +  The display CESTA (Client State Aggregation) Resource Manager (CRM) accepts
> +  clock performance-level and interconnect bandwidth requests for the display
> +  subsystem. CESTA aggregates these requests and adjusts the
> +  clocks, interconnect bandwidth and associated voltage requirements.
> +
> +  Software submits requests through memory-mapped Direct Resource Voters
> +  (DRVs). Each voter stores separate requests for the active, sleep and wake
> +  states, allowing hardware to apply the appropriate resource settings as
> +  the subsystem changes power state. Each voter has a completion interrupt.
> +
> +  The CRM Clock (CRMC) register region contains lookup tables populated by
> +  firmware. Each entry describes the root clock generator configuration,
> +  PLL settings and voltage votes for a performance level in a Virtual Clock
> +  Domain (VCD).
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - qcom,sm8750-disp-crm

> +      - const: qcom,crm

I don't get why this compatible appeared, but it should not be here.

> +
> +  reg:
> +    items:
> +      - description: Resource vote and interrupt registers
> +      - description: CRMC clock frequency and voltage lookup tables
> +      - description: Hardware version, configuration and enable registers
> +
> +  reg-names:
> +    items:
> +      - const: drv

That's the name of the block in datasheet?

> +      - const: crmc
> +      - const: cfg
> +
> +  interrupts:
> +    items:
> +      - description: Completion interrupt for software voter 0
> +      - description: Completion interrupt for software voter 1
> +      - description: Completion interrupt for software voter 2
> +      - description: Completion interrupt for software voter 3
> +      - description: Completion interrupt for software voter 4
> +      - description: Completion interrupt for software voter 5
> +
> +  interrupt-names:
> +    items:
> +      - const: drv-0
> +      - const: drv-1
> +      - const: drv-2
> +      - const: drv-3
> +      - const: drv-4
> +      - const: drv-5

Pretty useless names, so drop the names and use indices only.


> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names

power-domains should be required.

Best regards,
Krzysztof

