Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310473;
	b=lbrbPazaKZoQj9nN/38/Vi426bv8B0AcvwHPLEHa2pzdTB7Ls3fltuMmTeQ/rItITc3A
	 Rl38BS5YjspSKE4j8HnXwe695jIpgxBukr8fv25z39nX+Fg2xn1+FonotfiiYvo3cLvrj
	 RXv7OjWZivGu+bW3VLeRWzmRBky66jxO/SVgMsPw4PMfPCn2eGOtmoOfUnpXvp+P7/Rwr
	 oYWMgNYOLuLHzhmAaSRgJVfGk8BPpG/C9nULsNy47vKxNaOdKpRqVvt+0NJ6rsI6bDfEW
	 stCju7i31QLxfvP37T8+WeBzwnb3NGMdP/y7wMmvCl47IIK2QHBMnF/gbT16knNg56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310473;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ulLHf3IiU3kyTw61A1JnuTZeGqOQuN0dZZ1dQxmwhB0=;
	b=Mkv6lakfTIEjfyZ//cN2EY3ZjACxAlBEvM6rtD4CO+pCtQxyGPzUpDZYuNXW7Mmer/Mc
	 /NFhfW7KfG7j56zbdiHflEZhW6Eb+t5t9mAQph/vtB3jgNEiwsTuThjmN07cMB/3u17kj
	 7CUTeVCgTXWbRbuPBzGxMZkBDnpVtPqdkF/xI4G1IWkF/kq/A/ZkZAeLLuChreNAkUIc6
	 sF3CfBXb2IfhlBaDGaZiwZuDJmKZttMjHxMs9jB4JA1j4Knw5SrKTbFXOgf9A4V0R1FwM
	 WT1GFiTFjTPYaPgp8UHIJIlXz27uZj1Lj6ub270oO0tI0obxUtLmQKBT6OKQG1q/3tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7raf1KP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C65606A31D;
	Tue, 15 Dec 2026 04:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7raf1KP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD0A1F00936;
	Tue, 15 Dec 2026 04:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310473;
	bh=ulLHf3IiU3kyTw61A1JnuTZeGqOQuN0dZZ1dQxmwhB0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M7raf1KPFPTX6VKCFK64XS7JFKCktIAuL4jsgz0M3Q7g7lxJfHhS7/poCXQFfOoAJ
	 2Io0eCk3eQ1hjWCBgZKXX852Li6/xxHQUHru7Q58VGyiJVeSfOYNMXBM7obWJ/9W7G
	 5s+oGbpXLYe4CR0d+BmjWJ7XzuOLR6wtpML1tgIegHxFIVKIIUf+d07bNhCVVvBJ7u
	 gzHeH4Qim6/EaA+Z+XL6om00sdgRlllKCqqF9/VruWbLDL+rxBwSj2NyHmxBzCuuX1
	 nf5vpmlR2Zvw1WwH8oybhB6M/g55c3bZJgYmE+Td1u8WUymqKAmiAqPgUtilUV8NW4
	 GKY3v4ObHUVVw==
Date: Tue, 15 Dec 2026 05:54:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
Message-ID: <20261215-accelerated-beautiful-nightingale-d1c59d@quoll>
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-1-02f2fde714b7@linaro.org>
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
In-Reply-To: <20261214-topic-sm8650-el2-clks-v5-1-02f2fde714b7@linaro.org>

On Mon, Dec 14, 2026 at 06:44:57PM +0100, Neil Armstrong wrote:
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
> +  - '#clock-cells'

Are you sure each device is a clock controller and needs clock-cells?
Your commit msg suggests that but lack of headers for all devices
suggests otherwise.

Best regards,
Krzysztof

