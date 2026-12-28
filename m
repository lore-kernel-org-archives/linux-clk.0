Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469474;
	b=xVW31LdQbkezuSooPts8YtFViWWehw10R43CoCCbDVqccw0x8SHGv3Eu9LbIQaaQTy02
	 8u7jBo5a6wkZJITVZnxdbPq08bjThGuiGA0c0mlliwoYuJiboV6JMv69BIoZdMCPACp+5
	 VX9Twsr2dwi7oAMBfsQbQr7lB57ooiJxEfhhL+S3ntK05Tlybidol7sR2tNpQWjmGNCbP
	 cIkrCZfnkZgfpsTGODkOZqOtWAdGYxfN93ukWiKwBpWQU2B5S/yJS6U7XAcyA/o04OfNi
	 P7xHR+EylRN9t7ZymfwlgakLTRLh8XZ05YTZxdi1cmfA2MMLeRxpvAGuEYgcoXsOiiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469474;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FDHW3gcBwWByTTVrfyCgIWWPxH3c+c+CI4EFac4jUeI=;
	b=dcbh1U+/c6g+eq228IJIAookYRc7muGHD8/KBpZu12kEMCuIihILKZkA2zux/V90H8pX
	 i+SaYgPE4gjeYXe5gsYJnFPONOz1hg02EmYEA3uBnptNiEgFQK7l/Ur/MsD9zV8VIZVew
	 VKHRgJcyLOTNgJ+Al3CtHnoVqGmE241iORoTULci4epEw+8VvtIGZR9dBG2R4IWOfF9lx
	 I/j39kfxdTeWvmR2X7rycISrE3JUymD40vZL8HHI0FhmwRN90U0EqojgtoVeX82T4rKxY
	 fr88NRGex30OkkW+4pr7SyWu1/B4qsNZ2Z5/6IQ1M7ccqGlZR3dd2IYXig3GODrxtYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQq0Ds8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B51606A31F;
	Mon, 28 Dec 2026 14:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQq0Ds8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8221F000D9;
	Mon, 28 Dec 2026 14:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469474;
	bh=FDHW3gcBwWByTTVrfyCgIWWPxH3c+c+CI4EFac4jUeI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EQq0Ds8gn/bwmC6KsO7GzkvCGjZ9x5+C2hHG46OZq0lEGJ7rKw0H/QXkVgxl2FWWn
	 TVsxuj4ilI/3VU48h+MgN7N0g/loD8TFg+foMfNEZ8aOrRiZuqlWtCd+4xbZX6iVSB
	 wAEAqcX51qH+IiKWVslxUqKnh69Fmb9KdVNwEGD3eDCIA3LmFyrIbusobFZSwqc69+
	 YF3EefvNBlmpem/beMHKOz6m7b7jkinJOOj0EsYmlMl1IDVrimaAGHPt39hV/9qmhr
	 CspGUOVl9oBJsMPrbB2EbhvhI1aMqy3YxaqiOS9mULUmr1aV/o8n2b0sckdY5MehkX
	 Ffw/PDm2Aqklg==
Date: Mon, 28 Dec 2026 08:51:12 -0600
From: Rob Herring <robh@kernel.org>
To: Biju Das <biju.das.au@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH 1/6] dt-bindings: memory: renesas,rzg3e-xspi: Document
 RZ/G3L support
Message-ID: <20261228145112.GA4148257-robh@kernel.org>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
 <20261222-xspi_rzg3l-v1-1-0dce0df2eb7d@bp.renesas.com>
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
In-Reply-To: <20261222-xspi_rzg3l-v1-1-0dce0df2eb7d@bp.renesas.com>

On Tue, Dec 22, 2026 at 11:28:51AM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
> 
> Document the xSPI controller found on the Renesas RZ/G3L SoC. It is
> identical to the one on the RZ/G3E SoC, except that its interrupts are
> level-triggered rather than pulse (edge) signals. The trigger type is
> described by the interrupt specifier, so keep the existing
> interrupt-names and use RZ/G3E as the fallback compatible.
> 
> Drop "pulse" from the interrupt descriptions, as it does not apply to
> all supported SoCs.
> 
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
>  .../memory-controllers/renesas,rzg3e-xspi.yaml     | 87 +++++++++++++---------
>  1 file changed, 53 insertions(+), 34 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml b/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
> index cdeca4c795f3..eaf5ee9a0fda 100644
> --- a/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
> +++ b/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
> @@ -18,9 +18,6 @@ description: |
>    subnode:
>    -  "jedec,spi-nor";
>  
> -allOf:
> -  - $ref: /schemas/spi/spi-controller.yaml#
> -
>  properties:
>    compatible:
>      oneOf:
> @@ -28,6 +25,7 @@ properties:
>  
>        - items:
>            - enum:
> +              - renesas,r9a08g046-xspi  # RZ/G3L
>                - renesas,r9a09g056-xspi  # RZ/V2N
>                - renesas,r9a09g057-xspi  # RZ/V2H(P)
>                - renesas,r9a09g077-xspi  # RZ/T2H
> @@ -46,13 +44,13 @@ properties:
>  
>    interrupts:
>      items:
> -      - description: Interrupt pulse signal by factors excluding errors
> -      - description: Interrupt pulse signal by error factors
> +      - description: Interrupt signal by factors excluding errors
> +      - description: Interrupt signal by error factors
>  
>    interrupt-names:
>      items:
> -      - const: pulse
> -      - const: err_pulse
> +      - enum: [pulse, level]
> +      - enum: [err_pulse, err_level]

Let's not extend this bad pattern of encoding the trigger type in 
interrupt names.

Rob

