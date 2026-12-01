Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104060;
	b=PsRVS61UUm6g2r0Ye9hgEYM+Xsf7kr724s+JTYYV9t/bfXoGo/4Pjb1180ctkkBbKgeX
	 IEeXCLMtUgror4MgSQG2PloGn66jqono/c5QEJrjmyU/TVlKmYcUScvbLCZ+Mi4p6iax6
	 D6Wn9BtdOXCVB+0y9atziDY3FKYpP7gcJWK0crUlOmyz5nAErV36iszDO21jhUvWDER6C
	 brUHdAhAwBRiPON259jAPMdI8TTB6zhM1nBOuYygl8Dq8hpaU39KmGGFXmiDrwPXghhSJ
	 5QURTal2E6K+QojaKYU1sEBBbSd/X6o45YA4h7VbHZRMPfQTTFtpp0iDZwaSDQrTrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104060;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IXhPSdVF8nRNDoNIA2ZiHB0KEjKIDuMda2+7ID22lDQ=;
	b=V06ldQ8VEko6antCXGWhlgH25jX6ACoNe9DVsA9Xw6IGWsBONUaQWE0kVIXpxq6qvbQA
	 c/lgVVnKAgUxVTK9PSvpYQKfKykIbcDeubosxmRjADUbc1vg6xCrr1MFlcHAEUvOoNLqY
	 NVescRc2gdNPZmzhC4G6D3FuFlNWN2RiCB9BwsMz2Bbbq2PWh/j24eTr+L4Wd+yeAskOu
	 VlT7PWH7+aMatTjCGW5v81zWBfMdY7adXrmJ9e+c42tbVH+so9oiDvcpV7oQwM4PSibzd
	 IkVpM+cTUOrtq/7Iima33WUIWvNyyvxcAEk3xt48m9pDfoQndYRxd7FdLNx/JSobQKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awEGFIZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED62606A31A;
	Tue,  1 Dec 2026 05:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awEGFIZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A491F000C1;
	Tue,  1 Dec 2026 05:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104059;
	bh=IXhPSdVF8nRNDoNIA2ZiHB0KEjKIDuMda2+7ID22lDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=awEGFIZO3rean8F3uDgyJjIYqVOC0/8/Vf6ZHYnSNXN4Y43aHQ+wlR2F6T8A1Fk3T
	 alBasLTN/a/kygEBp9SHCGx5OH0Yb9ja7xhMcSOL1+xdZjI7CE9aHg5SYEngQH6oy9
	 zMOceCMo2Fl0cP2hhDMEYyXPfcatE+tN+VA1WV0KtqbBfy2OdVPtbF+5dEupeKhGoH
	 8mX5kylE5Ib8EJ/OWH2riy5/jd4UgRYsOAd+fIHiia2kC3+XNafXNHuf4P2GcIWzeI
	 xdr/CzcJziuCcMhxxwTt9xp35r3DE6RL2CMA+/gDhHIlRCqoe3HLQJGgHRnbyjN4fz
	 NP13JVgMiQXow==
Date: Tue, 1 Dec 2026 06:47:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hikmah Gumelar <hikmahgumelar@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH v5 2/7] media: dt-bindings: media: i2c: add Samsung S5K5E8
Message-ID: <20261201-ibex-of-inescapable-discourse-11794c@quoll>
References: <20261127134507.125513-1-hikmahgumelar@gmail.com>
 <20261127134507.125513-3-hikmahgumelar@gmail.com>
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
In-Reply-To: <20261127134507.125513-3-hikmahgumelar@gmail.com>

On Fri, Nov 27, 2026 at 08:45:02PM +0700, Hikmah Gumelar wrote:
> Add Devicetree binding schema for the Samsung S5K5E8 5-megapixel
> 

Drop blank line

> MIPI CSI-2 CMOS image sensor.

v1 and v2 were not even tested by you before sending. Was this tested?

subject - drop duplicated media


> 
> Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
> ---
>  .../bindings/media/i2c/samsung,s5k5e8.yaml    | 103 ++++++++++++++++++
>  1 file changed, 103 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> 
> diff --git a/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> new file mode 100644
> index 000000000000..7c538e48ca25
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> @@ -0,0 +1,103 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/i2c/samsung,s5k5e8.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Samsung S5K5E8 1/5-inch 5Mp CMOS Image Sensor
> +
> +maintainers:
> +  - Hikmah Gumelar <hikmahgumelar@gmail.com>
> +
> +description:
> +  Samsung S5K5E8 is a 1/5-inch 5-megapixel CMOS active-pixel digital image
> +  sensor with a 2-lane MIPI CSI-2 interface and I2C control bus.
> +
> +allOf:
> +  - $ref: /schemas/media/video-interface-devices.yaml#
> +
> +properties:
> +  compatible:
> +    const: samsung,s5k5e8
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  reset-gpios:
> +    description: Active-low reset GPIO.
> +    maxItems: 1
> +
> +  avdd-supply:
> +    description: Analog power supply (2.8V).
> +
> +  dvdd-supply:
> +    description: Digital core power supply (1.2V).
> +
> +  dovdd-supply:
> +    description: Digital I/O power supply (1.8V).


A lot of this looks similar to other bindings, are you sure it's not
EXACTLY the same?

Best regards,
Krzysztof

