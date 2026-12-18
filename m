Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578375;
	b=XQU7gRZ6TGB0xlTA7jepPi7GGXjsVHAC8MVJ0/g6VSCY9KGkrJXqBAqngoGg8kjpOmGx
	 dEwrDmYknFW+F1/QysbsZ+45waUpHZE7Xr1P8GViKntjX0Ril+dlWC76a0ewesf25fAfn
	 xWyAfC/0NkpVo1nnEpV/SvPdjVlyljSMseVIiGi86lkgsCQD9TrNZ6YYaKDHMREOm34qa
	 np4QKatt01wlI6QLv4+Ar0ZyCu0EAcqVR9JketcixW6uvQ7xLIAWoWWMSl6gziXPKhDg7
	 Y9TzWTVCDpUPEj3TF8SNv0nQwA5vU7MwOFAvKKaaVhyNj6aywvb1q0jhTD4e80eGspw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578375;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Lx8GCoKU8jmIuGy9FH4eg9QxFifkJRRCW6nUkrNE9Rs=;
	b=Zm7rZzxL94oJVwXDQIdtlSXzdPYhzme2PfHBgPnypHfAIxWSOu3D9PBd6tA7fccWugOG
	 R6deay3h5W/zNkdszx5u4t8WgpTbJxWz5ciKo4JtMg6Gfq+6URrNlG8qoVX7ethDbir73
	 4TH3i9Al8xXARcYbROZ4xS1w8cuJCCsT6R8enDd+kPZV/CiEm/39GDGIJuOfH7kxYTZnt
	 MiIjfPazoMSBOGOqpgAtwqT9TA1TJrtuxhZmxeJbx7DGdW7o8SGbQoW2o480ipOQUT8S9
	 GFdRKqnEfGpb+2luRbxY83lhE8csztINWEiCIV4d1Dco70x7BscBoMyUmYySWqtTkxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kROAK6q3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E67606A32D;
	Fri, 18 Dec 2026 07:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kROAK6q3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8EFF1F000D9;
	Fri, 18 Dec 2026 07:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578374;
	bh=Lx8GCoKU8jmIuGy9FH4eg9QxFifkJRRCW6nUkrNE9Rs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kROAK6q3A1hfixEvvnBgbPSz2nNJ5dE/GAEkw3FT4RBhrapY5CVEMqtmZeaWgvHli
	 mU8EB47TRmoqZ2aLk+HckqvnNCa0mEM+7lTxktcUVWJLrEnULHEpcSeGTzEjVI3wgj
	 Bp3HLaZSm6fxlS+hYw9SjVE47qouruDNq482MOVoWcM53bbTVPvcK5aPlodpccKxvi
	 OlRqyfu3UH0dB20imF5BwvOoTj3BEgYr9+igOTQ/cQvuOBxDQQVb6oWqFrS7gKlNVm
	 q/d+MZdpm6j6dy3PuM+Lm9XiOK6cisuoz8cT52IVlknvjS/WVJ18ReeH9m+Lu2W4TT
	 zM2b29K7dIfyQ==
Date: Fri, 18 Dec 2026 08:19:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, letux-kernel@openphoenux.org
Subject: Re: [PATCH v2 4/4] dt-bindings: clock: Add JZ4730 CGU support
Message-ID: <20261218-granite-whippet-of-painting-a446ee@quoll>
References: <cover.1796976210.git.hns@goldelico.com>
 <ae64218f686d47d47f5d0f378e68e112b6dfa2ab.1796976210.git.hns@goldelico.com>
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
In-Reply-To: <ae64218f686d47d47f5d0f378e68e112b6dfa2ab.1796976210.git.hns@goldelico.com>

On Fri, Dec 11, 2026 at 09:03:30AM +0100, H. Nikolaus Schaller wrote:
> Document the Ingenic JZ4730 Clock Generation Unit, its input clock
> requirements and clock identifiers.
> 
> The device tree bindings and clock identifiers have been developed
> and reviewed against the JZ4730 Ingenic SoC programming manual.
> 
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
> ---
> 
> Notes:
>     Changes in V2:
>     - Remove the synthetic MSC and USB clock inputs. The JZ4730
>       programming manual, Clock/Reset and Power, sections 1.2.3,
>       1.2.4 (CFCR) and 1.2.9.1, describes the USB source selector
>       and the internal MSC /3 and /2 dividers.
>     - Describe the optional external USB_CLK input separately from
>       the internal 48 MHz USB clock.
>     - Order the clock IDs so that the PLL and USB divider precede
>       the USB mux, and the USB mux precedes the MSC dividers.
>     - Tighten the common maximum number of clock inputs to three.
>     - Address the Sashiko review:
>       https://lore.kernel.org/r/sashiko-outbox-257180@kernel.org
>     
>     ChatGPT assisted with review against the programming manual,
>     the binding and clock ID changes, and editing these notes.
> 
>  .../bindings/clock/ingenic,cgu.yaml           | 26 +++++++++-
>  .../dt-bindings/clock/ingenic,jz4730-cgu.h    | 50 +++++++++++++++++++
>  2 files changed, 74 insertions(+), 2 deletions(-)
>  create mode 100644 include/dt-bindings/clock/ingenic,jz4730-cgu.h
> 
> diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
> index 76acc1d3c378c..931fd2e6ac58f 100644
> --- a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
> +++ b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
> @@ -20,6 +20,7 @@ select:
>      compatible:
>        contains:
>          enum:
> +          - ingenic,jz4730-cgu
>            - ingenic,jz4740-cgu
>            - ingenic,jz4725b-cgu
>            - ingenic,jz4755-cgu
> @@ -67,6 +68,25 @@ allOf:
>          clock-names:
>            items:
>              - const: ext
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: ingenic,jz4730-cgu
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 2
> +          items:
> +            - description: External oscillator clock
> +            - description: 32 kHz RTC clock
> +            - description: External 48 MHz USB clock (USB_CLK)
> +        clock-names:
> +          minItems: 2
> +          items:
> +            - const: ext
> +            - const: rtc
> +            - const: usb_ext

So just usb and then it fits the same name as earlier variant?

>    - if:
>        properties:
>          compatible:
> @@ -76,6 +96,7 @@ allOf:
>                  - ingenic,x1600-cgu
>                  - ingenic,x2000-cgu
>                  - ingenic,x2600-cgu
> +                - ingenic,jz4730-cgu
>      then:
>        properties:
>          clocks:
> @@ -107,6 +128,7 @@ properties:
>    compatible:
>      items:
>        - enum:
> +          - ingenic,jz4730-cgu
>            - ingenic,jz4740-cgu
>            - ingenic,jz4725b-cgu
>            - ingenic,jz4755-cgu
> @@ -127,11 +149,11 @@ properties:
>  
>    clocks:
>      minItems: 1
> -    maxItems: 5
> +    maxItems: 3

You just made it 5 in earlier patch!

Best regards,
Krzysztof

