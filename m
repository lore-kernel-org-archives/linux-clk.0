Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656285;
	b=KQ3FoNfstfozHQjLHq5QsOafgR18lZvREueyeAgqx/4ppAcBnQxgWPRIbil1t4La9lnW
	 OXe+fbcP+q7Njkbs4ud+3fpusht7THYg+cEyjo37D87xC/qCUj9gWn7b+qITNI99YB9Je
	 uijan3rLsA+8DuF8pML39CawvpXdn139VnfqnvitfIIlRiMTns2Jf8VPprjJL9N6syILi
	 atixbefibUAp81a4gnNsTa/pliqc9er/6Fvb8L5NpJhYAMmJ2PE5zystIG6M4iuMKCvmV
	 KxJ+MDlaSY/v3irwxSalcbhtQGTKtXBHMvCZB9oztUD/gwtcaeqU2fECJq5GtQqpjbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QnyIB1kmUWGGJ27yeE8i1J5AYtEJANTJM8dsDCyb2i8=;
	b=r2Bhzm0sGkEQVOCmFbH6CV6ATf8apI84r2lCWmjgkb3RBl0Qh1DF3sDbijGDYyOHoZ+K
	 DkD35MIOXTQcpNC5NmX8vvmA0rFwmzQdOh5doB6UKyY8W+iYuKKg3hbqGe//bY9FwuM+l
	 efFVACz3NJ2B8R1YNb7C/E6G74CNwLiHHG9gFAryykdywOZm+7XZaIEocE8vq3Wa2iBjh
	 Osmfxe6CpnMe7pKWU6CR8WWq+5AE2gcR/CNkylRvrjjTjGNIofPpWYtqXYzIZAoIfAYnV
	 3zd721evB+weYccFA0mHLjn2fdaTuvw+l/uT2UoUuSEp5iV/xdj6idvYNsGwf5EK2xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Impirw1e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D540606A6A9;
	Mon,  7 Dec 2026 15:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Impirw1e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB3D31F0093B;
	Mon,  7 Dec 2026 15:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656285;
	bh=QnyIB1kmUWGGJ27yeE8i1J5AYtEJANTJM8dsDCyb2i8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Impirw1eKie5+NkG9uc+kGCkAua67cXIy7+mRqnrV2C4XJXt1YrcTgU0DIXlu3Lmj
	 WxUUzIzE4PZOyyVEArbqPl7XItE1vqbmSGxefOKeF4spDC/TEl3zvHMUNdOI7cakxs
	 Y1Xe67/F8D8Lf3dewXrzoKFUriH4fFpLiCv08B1v6zmCvyL1TX2kk3owMmD23ZLipB
	 MHZ2JpfFqdzKYdtf/Clf0wkVyEqulmubJrDbWgZoYRtJvRNkcoJJA+f/Bn+PZyfAi4
	 GCfsLc4jy4FBhQWxZbgCJZydcSuQN1scTic4EtLDgbr3GL9bKkZwO7yTF0+20pyxP4
	 /1BbL4Cai1UPw==
Date: Mon, 7 Dec 2026 09:11:22 -0600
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
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
Message-ID: <20261207151122.GA4062722-robh@kernel.org>
References: <20261124-topic-sm8650-el2-clks-v2-0-8086440e2c09@linaro.org>
 <20261124-topic-sm8650-el2-clks-v2-1-8086440e2c09@linaro.org>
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
In-Reply-To: <20261124-topic-sm8650-el2-clks-v2-1-8086440e2c09@linaro.org>

On Tue, Nov 24, 2026 at 06:01:54PM +0100, Neil Armstrong wrote:
> The SM8650 LPASS HM, core, audio and AON clock controllers need to be
> described to drive audio from Linux without the ADSP firmware.
> 
> Document these clock controllers and add their clock & power domain ids.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 178 +++++++++++++++++++++
>  .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
>  .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
>  3 files changed, 255 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
> new file mode 100644
> index 000000000000..c26d16b4ea3a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
> @@ -0,0 +1,178 @@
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
> +    maxItems: 2
> +
> +  clock-names:
> +    minItems: 1
> +    maxItems: 2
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
> +  - '#clock-cells'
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
> +          items:
> +            - description: Board XO source
> +        clock-names:
> +          items:
> +            - const: bi_tcxo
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
> +          items:
> +            - description: Board XO source
> +        clock-names:
> +          items:
> +            - const: bi_tcxo
> +        required-opps: false
> +      required:
> +        - power-domains
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,sm8650-lpassaoncc
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Board XO source
> +            - description: LPASS_CORE_CC_CORE_CLK
> +        clock-names:
> +          items:
> +            - const: bi_tcxo
> +            - const: iface

The list of names are always the same. Move to the top-level along 
with the clocks descriptions, and then just 'minItems: 2' here.

Rob
