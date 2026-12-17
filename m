Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517804;
	b=n4t4u5WLRgiAdprZINtTNlG4B2gVUqh4FpeyOWrWxeWZrsi+aqm5Sai/0chmJQILnx9b
	 L2Ezl1KB58dZBPGKCdHA9+XSNEx9Dnoyq7swT1YlajOfkgecc/WBLNDQm8Y/KuiJuvpUK
	 AOICM6Rhu5AQjPdMOvdBh85iaOgMmw24LbCcPlBbODdwvYnNiq56t/YIjt0K7NJwOH8iZ
	 eCl3c+PWOoV1LJFv+RlRslXf4957ahiK7pyNW0B44kyMQcbG3I5IBx8Xlf8EHTWFmx3JP
	 YbowUf8IqLdGX4Gns0c5jdTTGMbcUjTwJvYJYb4ZEkY+SpT0MuzcMtjiQzhOBVTHIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4q89LPfRCEZKuvjgiNicSKC2pe1M3sw1iX6Ezx8n37A=;
	b=i47ntp4yW0u8jTaXOpnarbcjXWtL3Y3YiWG1kfHIWewC3rZyuZfHlrlBOzovCbtdemCp
	 oE8Erw10tuk3btn81H/ki3RekvBHNcK0K5zfImZquQcf/nzPLBu1ptOHEm7UKSnlskYKP
	 60fsC1JsT3h7rjz0d+uLWVuAtgb7E2h8XIDCNKTjvYn97IXXXzldcT1yS6K/n5ATgvV4f
	 /x1RNfxjlx6J8Uw71kanPjO2+6rVv/aLobbm4l1jMXy5f6qZC3JzqRp9REHLytmyOIsq5
	 qw2d8wQ/7Bc1cjhmAXfMnkI6kWOX7yZZcKSWADNZYkYIHHtMiVcQTZHWwIheN1izr7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDGVLxv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C29606A32D;
	Thu, 17 Dec 2026 14:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDGVLxv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887231F01567;
	Thu, 17 Dec 2026 14:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517803;
	bh=4q89LPfRCEZKuvjgiNicSKC2pe1M3sw1iX6Ezx8n37A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RDGVLxv7COjV7z8t4gI5e6+6zflZyuOQlML0gWTgGtlU6aYCHx2tDb2iRZUG8bWft
	 43xJtPKrr+I25DqwSgKM/rDLGoxUoL9NSgXB1vtT8OObBb6u+UfAp9acVxeu3rJ6nW
	 MKbJiR+pxSA5vvyz/kK21JVnFNaJAp4rKL5rxHsSrdnx79YKgsLFqqJxkRqXXuuoYn
	 kJZbDsOW2cz/irGiOGyh0CzXHRRMO08i/xa7xV+iBZoYJMkKqEkTAA0dmphSMIKT24
	 RHkRpMCtuT64A9YZ2IycrcvM2o+osZN0tO3cZpE/BpyMdyIBaKuyvTbgcDs/SEzzPO
	 T+uedY7hEFDrA==
Date: Thu, 17 Dec 2026 08:30:02 -0600
From: Rob Herring <robh@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
Message-ID: <20261217143002.GA4152499-robh@kernel.org>
References: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
 <20261217-topic-sm8650-el2-clks-v6-1-1007373cf031@linaro.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-topic-sm8650-el2-clks-v6-1-1007373cf031@linaro.org>

On Thu, Dec 17, 2026 at 11:02:36AM +0100, Neil Armstrong wrote:
> The SM8650 LPASS HM, core, audio and AON clock controllers need to be
> described to drive audio from Linux without the ADSP firmware.
> 
> Document these clock controllers and add their clock & power domain ids.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++++++++++++++++++
>  .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
>  .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
>  3 files changed, 251 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
> new file mode 100644
> index 000000000000..deb51ba4c7e8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
> @@ -0,0 +1,174 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm LPASS Core & Audio Clock Controllers on SM8650
> +
> +maintainers:
> +  - Neil Armstrong <neil.armstrong@linaro.org>
> +
> +description: |
> +  Qualcomm LPASS HM, core, audio and AON clock controllers provide the clocks
> +  and power domains of the Low Power Audio SubSystem (LPASS) on SM8650, used
> +  when LPASS is driven by Linux instead of the ADSP firmware.
> +
> +  See also:
> +    include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
> +    include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
> +
> +properties:
> +  compatible:
> +    enum:
> +      - qcom,sm8650-lpassaoncc
> +      - qcom,sm8650-lpassaudiocc
> +      - qcom,sm8650-lpasscorecc
> +      - qcom,sm8650-lpasshm
> +
> +  reg:
> +    maxItems: 1
> +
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
> +
> +  power-domains:
> +    maxItems: 1
> +
> +  required-opps:
> +    maxItems: 1
> +
> +  '#clock-cells':
> +    const: 1
> +
> +  '#power-domain-cells':
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - power-domains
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
> +        '#clock-cells': false
> +      required:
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
> +        - '#clock-cells'
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,sm8650-lpassaoncc
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 2
> +          maxItems: 2
> +        clock-names:
> +          minItems: 2
> +          maxItems: 2
> +        required-opps: false
> +      required:
> +        - '#clock-cells'
> +        - '#power-domain-cells'
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,sm8650-lpassaudiocc
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 3
> +        clock-names:
> +          minItems: 3
> +        required-opps: false
> +        '#power-domain-cells': false
> +      required:
> +        - '#clock-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
> +    #include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
> +    #include <dt-bindings/power/qcom,rpmhpd.h>
> +
> +    clock-controller@6bc0000 {
> +        compatible = "qcom,sm8650-lpassaudiocc";
> +        reg = <0x06bc0000 0x38000>;
> +        clocks = <&bi_tcxo_div2>, <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>,
> +                 <&lpass_aon LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC>;
> +        clock-names = "bi_tcxo", "iface", "tx_mclk";
> +        power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
> +        #clock-cells = <1>;
> +    };
> +
> +    lpass_aon: clock-controller@6e00000 {
> +        compatible = "qcom,sm8650-lpassaoncc";
> +        reg = <0x06e00000 0x30000>;
> +        clocks = <&bi_tcxo_div2>, <&lpass_core LPASS_CORE_CC_CORE_CLK>;
> +        clock-names = "bi_tcxo", "iface";
> +        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
> +        #clock-cells = <1>;
> +        #power-domain-cells = <1>;
> +    };
> +
> +    lpass_core: clock-controller@7b00000 {
> +        compatible = "qcom,sm8650-lpasscorecc";
> +        reg = <0x07b00000 0x58000>;
> +        clocks = <&bi_tcxo_div2>;
> +        clock-names = "bi_tcxo";
> +        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
> +        #clock-cells = <1>;
> +    };
> +
> +    lpass_hm: clock-controller@7e00000 {
> +        compatible = "qcom,sm8650-lpasshm";
> +        reg = <0x07e00000 0xc000>;
> +        clocks = <&bi_tcxo_div2>;
> +        clock-names = "bi_tcxo";
> +        power-domains = <&rpmhpd RPMHPD_LCX>;
> +        required-opps = <&rpmhpd_opp_nom>;
> +        #power-domain-cells = <1>;
> +    };
> +...
> diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
> new file mode 100644
> index 000000000000..1e37ea2cbef9
> --- /dev/null
> +++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
> @@ -0,0 +1,47 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Copyright (c) 2021, The Linux Foundation. All rights reserved.

Is that correct? This chip existed in 2021?

Rob
