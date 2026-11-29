Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955817;
	b=2lZjYE/K/w1eANdVL6cB2aOhY+cUilWpkKsbgXW6VHUEE26WUqBoztsIlqsFnI0Uoege
	 BlgYw5nYVE2XNEQo8jCLb7glTTsn+3wRYIxvXcGpFIFeESJxlsgYk4VZ/bi12e11X8anR
	 TibX1EoWCjGmDS5jO2S3EAxajW0RPq1CeD5sBrzUESm/WBc5HyO/u+sWEO+vMak8BHC7J
	 1icZOe+oYEKQNaNfUFgbBMrCNYDJ1odnJkT2MSOw0aEVYEMZYVv1q6om9LvfakgD0zgQH
	 bjdoLR+rtZWmrVENq2c0+DRL7kuFryOUyUB0OSDIwUhJxzFshBN380RM1k4rlkON9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LW61AxDTK2cTe5Z+IEjw+bBFtfw6zuNPDbJgfFgYiUo=;
	b=CE3x5nEC8zdnsubvZCyRbf8Fz5sjRTk5vGq5HGPZBDBMhJc9qrqrtptia6Hie25zF0w3
	 Uek+OjqkCKzvkzXid7oktO+k93QeOrwt3A5bYvce5lj0oVs7iFBYBWovZzyarxHkI9Lje
	 OUxe4ZH+f4D/qAp7067NqD6hqbbYbbqxrty0+S0Y1XjObl/oiiNbQn4tLnJbY46waAOCM
	 Gg196I+IDpWroc+1+efL9IJRye9ryzqryw/GI4+yfth/pJiQmqvusMF1y2oXbCuT4QScP
	 kRcVjkPWqI0TzwKJMYb/+O+CRsGkXedcIE4It3vOgiCBy1y4gqoA9ah74RuiDoIRxEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fampjbRm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AEC606A31C;
	Sun, 29 Nov 2026 12:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fampjbRm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657E51F00896;
	Sun, 29 Nov 2026 12:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955816;
	bh=LW61AxDTK2cTe5Z+IEjw+bBFtfw6zuNPDbJgfFgYiUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fampjbRmvUlUjyk+YKk5BShz/SvrS29QT57fcUPbpD51gVh3T6BXIOylliM7KULN5
	 zp7gOg+uwTInQmzSK7WWKR3JY3SkMzwR74sqELMq3ce5HjYIaKjP3tc7CTg/bYczKK
	 r7SoE6uhpaniVVzP7OH9YUn1HJpsCSk9g5Pu4pjr6vxINBQtPl5XnlYNFVNKB6cBaO
	 fgeD1CXDFkkDZ8TZlvnQEdznekmjWKQyZwY1IkkCtnsObP5ONwm7K/DD4p1wGWXpQK
	 1XPfbEliQavdDTodSPbTHykZgtKTq+tzSkn727HJlre/Tt4IzdfRAG8t5z5O13CwnF
	 Opzl+EufUY/lQ==
Message-ID: <sashiko-outbox-239590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/16] dt-bindings: display: spacemit: add K3 Saturn
 DPU controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 12:36:55 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: spacemit: interrupts ordered before clocks
  in K3 DPU
--

commit 1d1a07223b3c8334a3622cd2d38585f26ba9223d
Author: Cody Kang <codykang@vsit.ai>

dt-bindings: display: spacemit: add K3 Saturn DPU controller

This commit adds the Device Tree binding schema for the Saturn display
processing unit on the SpacemiT K3 SoC.

> diff --git a/Documentation/devicetree/bindings/display/spacemit/spacemit,=
k3-saturn-dpu.yaml b/Documentation/devicetree/bindings/display/spacemit/spa=
cemit,k3-saturn-dpu.yaml
> new file mode 100644
> index 0000000000000..97ea9da4b68e4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/spacemit/spacemit,k3-satu=
rn-dpu.yaml
> @@ -0,0 +1,132 @@
[ ... ]
> +properties:
> +  compatible:
> +    const: spacemit,k3-saturn-dpu
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: Online (live display) compose path.
> +      - description: Offline (writeback) compose path.
> +
> +  interrupt-names:
> +    items:
> +      - const: online
> +      - const: offline
> +
> +  clocks:
> +    items:
> +      - description: Pixel clock.
> +      - description: Memory clock for the compose pipeline.
> +      - description: AXI bus clock.
> +      - description: DSI escape clock.
> +      - description: DSC clock.
> +
> +  clock-names:
> +    items:
> +      - const: pxclk
> +      - const: mclk
> +      - const: aclk
> +      - const: escclk
> +      - const: dscclk
[ ... ]
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - clocks
> +  - clock-names
> +  - resets
> +  - reset-names
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/spacemit,k3-clocks.h>
> +    #include <dt-bindings/reset/spacemit,k3-resets.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    soc {
> +        #address-cells =3D <2>;
> +        #size-cells =3D <2>;
> +
> +        dpu@c0340000 {
> +            compatible =3D "spacemit,k3-saturn-dpu";
> +            reg =3D <0x0 0xc0340000 0x0 0x54000>;
> +            interrupts =3D <90 IRQ_TYPE_LEVEL_HIGH>,
> +                         <89 IRQ_TYPE_LEVEL_HIGH>;
> +            interrupt-names =3D "online", "offline";
> +            clocks =3D <&syscon_apmu CLK_APMU_LCD_PXCLK>,
> +                     <&syscon_apmu CLK_APMU_LCD_MCLK>,
> +                     <&syscon_apmu CLK_APMU_DPU_ACLK>,
> +                     <&syscon_apmu CLK_APMU_DSI_ESC>,
> +                     <&syscon_apmu CLK_APMU_LCD_DSC>;
> +            clock-names =3D "pxclk", "mclk", "aclk", "escclk", "dscclk";

[Severity: Low]
This isn't a bug, but clocks and clock-names are normally listed before
interrupts and interrupt-names in the properties, required, and examples
sections to match the canonical property order across DT bindings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-k3-display=
-v4-0-ce6cf7988202@gmail.com?part=3D1
