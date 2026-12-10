Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936307;
	b=2z6/CWsg9e0xPzMmy66dfsIDDCjY6ClEcpfobnfMFbyaSgFihQBQWx6hUAH2nNv31BHf
	 n5FBgf24s4F6iT+bkeH+TGSmw74IcUHFDHBjgXN3vhKyzYpOSFLK96fYV4JGYjgJCtYgl
	 eJkCEkRNh25D8Oy9pl7uZYuZKf3EWg2cp3sG36Vqy84T0H+nEkH/DwY/oESkw3e87bVr2
	 EG3CDv35U/3p2OlpVIeS5Tx9PNrUxifFFmnFSOrZDXQqoBKe9uQT8bAhtsnMurDucK13n
	 zj/ttMggxpcFzhIxfQItgVp5o+V1+Zg79czbX8g2G5uLCv1YcxSSUepA/fRR9XllkQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ydNzCBUQ/XqzQ+LVzuSGzzX2EIBPM8gI9OAASatMDLw=;
	b=x0gt1GrgjJroY0RnxFk4AOxyHs0KJos7d3ySU/mVGQorjWAS27RiUVimlL7GaImwRwCZ
	 W0+hogbR2yDpQ5nd/OvA+YXidBxu4xxZs8APToVWUVj8SsOsfFQx6r4RRfA4edYRYE6a0
	 z9CQ2JB90T9s+YKjL0vgHSywYVAqxQ1jb7PQLS0S25MFNSYsCpxTT19fV+UzLbk/ePsc9
	 dGOWqwTPc/BBVQO6/q54PARrB3/wS/kptaZ1vC9UX9m8bqGYStSXQNmBst3Ffx3YxlNKj
	 D0p20XEBeGrSPIi5/t+Z13gjK5zNTzSokm1NnDLrZdMDHHdNPL58G9eGYzV6I2SCF+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwrdy7hB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E56C606A329;
	Thu, 10 Dec 2026 20:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwrdy7hB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10C221F0092B;
	Thu, 10 Dec 2026 20:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936307;
	bh=ydNzCBUQ/XqzQ+LVzuSGzzX2EIBPM8gI9OAASatMDLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kwrdy7hBdBiwHkoxVBmEMZSAXMlhJs252CVdor0QJ5/Otap5TbbqW2ex7+p2TBnOk
	 Y4Elu3YVxPtDfmJRVNF0YvbqlezP02EDFLGclIxmYFO0tnaYAET0CndS+JKvQkLXEd
	 Ra1V4wBnaRFEsZbwH/p6YSj5fnb5Mz3Noi0Ow0iNinsCCHYRFt7sI2C/R+jYTjrMAQ
	 zQ7o81txrQk/oA/5+koM6AFzPiuFQo6KdmHwmgqcyI9n+w9HMG0WuaH8nAyRXSJ6L9
	 9Bdyaqr25DnRNePiuBryzHBuzRudPN8OvnZS4ayefshQZeYCiLwZAuYZb+gvEWcEwT
	 Zrp+iwk6xFegg==
Date: Thu, 10 Dec 2026 14:58:25 -0600
From: Rob Herring <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 2/6] dt-bindings: soc: Add Cortina Systems CS7542
 global controls
Message-ID: <20261210205825.GA1900678-robh@kernel.org>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-2-94bc3b586968@gmail.com>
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
In-Reply-To: <20261208-cs7542-syscon-v7-2-94bc3b586968@gmail.com>

On Tue, Dec 08, 2026 at 09:33:10PM +0300, Fil Dunsky wrote:
> Describe the CS7542 syscon, its clock and pinctrl children and the
> individual reset lines. The clock child exposes the three rates
> selected by the boot straps.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/clock/cortina,cs7542-clock.yaml       | 32 +++++++++
>  .../soc/cortina/cortina,cs7542-syscon.yaml         | 79 ++++++++++++++++++++++
>  include/dt-bindings/clock/cortina,cs7542-clock.h   |  9 +++
>  include/dt-bindings/reset/cortina,cs7542-reset.h   | 18 +++++
>  4 files changed, 138 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml b/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml
> new file mode 100644
> index 000000000000..49ac9ec7f7fe
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml
> @@ -0,0 +1,32 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/cortina,cs7542-clock.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 clocks
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description:
> +  The clock controller is part of the CS7542 global control block. It
> +  provides the APB, CPU and AXI rates selected by the boot straps.
> +  The output identifiers are defined in
> +  dt-bindings/clock/cortina,cs7542-clock.h.
> +
> +properties:
> +  $nodename:
> +    const: clock-controller
> +
> +  compatible:
> +    const: cortina,cs7542-clock
> +
> +  "#clock-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - "#clock-cells"
> +
> +additionalProperties: false
> diff --git a/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml
> new file mode 100644
> index 000000000000..427c0311974a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml
> @@ -0,0 +1,79 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/soc/cortina/cortina,cs7542-syscon.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 global control block
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description:
> +  The global control block contains the boot strap status, GPIO/peripheral
> +  mux registers, reset controls and the secondary CPU release register.
> +  It also contains controller reset lines. Individual
> +  reset lines control NI, FE, TM, scheduler, QM, NI XRAM and the entire DMA

Odd line wrapping.

> +  block (LSO and SSP). The network engine consumer must acquire all seven
> +  lines exclusively; it cannot run concurrently with a separate SSP DMA
> +  user. The flash controller has a separate reset. SDRAM is excluded.
> +  Reset specifiers are defined in dt-bindings/reset/cortina,cs7542-reset.h.
> +  The pin controller uses the same register map through its parent syscon.
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: cortina,cs7542-syscon
> +      - const: syscon
> +      - const: simple-mfd
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#reset-cells":
> +    const: 1
> +
> +  clock-controller:
> +    type: object
> +    $ref: /schemas/clock/cortina,cs7542-clock.yaml#

What sashiko said...

Rob
