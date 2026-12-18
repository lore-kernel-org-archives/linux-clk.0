Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578294;
	b=nUskh8RjF1iqQdZMPgizO4UL+iwKq3ztgMvydvebibv1kpVXhceRMGPIjdVECOGFkJq5
	 /ldEeVU6CIG9Os47N+AxRK3nkCYtu2mTzkxBA9CNO/gjqWmHRb7G+oe21M0x1IoCjoB7M
	 bFsrN6W5fiP57I0qcAPe1JUhHEVUKdVxvZlooa/gYQMNLBO17DT3oMvDCBbTl8oo/9C8r
	 AWqrXywxgjD1N89WLiD+gjWruklu1LlONErFWyu0DHDTwyT+cv9OSObLGdUMmJ7SeTaGN
	 vwJge7ymIOcHiSXvAxv4eUzD2nDFm29mtv5c8iRF6dDm5o4LSYCa507nSJGPCoT8DQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578294;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+fwroxw6gtqQ4RZ1jlwXkkg9jrOSYD4GnyFFLCQB0jU=;
	b=1E+JnwmZVqC7zJ2v7+MfyD9yZTNSOuR2ZhblxQJ8Fvd3PDYRdmh4DmepOH97QcRjuaO6
	 nGHRFih134ITJ4/WeEpVAwLQnH2BkgBVPA2QeNmekeOmjeY/x/503jYP7JoF61Dyl88Ca
	 jFDmKAB0PijDDG4X6J8eB9QbHD4Ma8vD31Ce3h9NMU7449d2fbJtqUw5/QZw0e9M7VNZb
	 V7uoWSMmzjGysjWYZMPlwKhvMxhD0g2p0rgkVCho98M7xpr1PTfStgHmZ+nJZ5EywK68j
	 rF1emSSxKFuq9QUdInGAOLZkshFXzlrP3HSSn6BycR6ZeFtdzc1CpiRcZlbSokl5aPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhH1g2dR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3A6606A32E;
	Fri, 18 Dec 2026 07:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhH1g2dR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94631F000DA;
	Fri, 18 Dec 2026 07:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578294;
	bh=+fwroxw6gtqQ4RZ1jlwXkkg9jrOSYD4GnyFFLCQB0jU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HhH1g2dRpcJdvcCQE+3I16KgzySYSC/RJzG2akWvMxPFUSsvWFVcV0eFeYno2OtUO
	 TNmaFhwquYrd9p7omzW0p2tKFs2Zctf2VqV0vlbtI77b3a47u2nQ1slHvFsw3YvAcL
	 ts3YuoetiNqlV7r+haeTFn0hLepfZOvm7zq/fSfDGnEfcSHbKIRVrEhIQyrGTX0eSI
	 yQ8q5WrOtvjQ4MAlWzNjAfi9P42o/sNv00VnV+RYk4OoQh6cS4VR7UnkKi4frgterx
	 6ZV85rpEIC0M9exOPM5nfDMY3DHfgrfVD/mTDbqtk2EzcO6yKRhcWQJhdNWyeWXQTx
	 wVta9pgAn+qpQ==
Date: Fri, 18 Dec 2026 08:18:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, letux-kernel@openphoenux.org, 
	Paul Boddie <paul@boddie.org.uk>
Subject: Re: [PATCH v2 1/4] dt-bindings: clock: Add X1600 CGU support
Message-ID: <20261218-bald-antelope-of-conversion-eb9a8b@quoll>
References: <cover.1796976210.git.hns@goldelico.com>
 <1b42257e96beae7582996bfd2f379bcdcccbc6e1.1796976210.git.hns@goldelico.com>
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
In-Reply-To: <1b42257e96beae7582996bfd2f379bcdcccbc6e1.1796976210.git.hns@goldelico.com>

On Fri, Dec 11, 2026 at 09:03:27AM +0100, H. Nikolaus Schaller wrote:
>  .../bindings/clock/ingenic,cgu.yaml           | 52 +++++++++++---
>  include/dt-bindings/clock/ingenic,x1600-cgu.h | 71 +++++++++++++++++++
>  2 files changed, 115 insertions(+), 8 deletions(-)
>  create mode 100644 include/dt-bindings/clock/ingenic,x1600-cgu.h
> 
> diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
> index 509df06b9c9d8..4babab0d06321 100644
> --- a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
> +++ b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
> @@ -28,10 +28,49 @@ select:
>            - ingenic,jz4770-cgu
>            - ingenic,jz4780-cgu
>            - ingenic,x1000-cgu
> +          - ingenic,x1600-cgu
>            - ingenic,x1830-cgu
>    required:
>      - compatible
>  
> +allOf:

allOf goes to the end, before additionalProps.

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: ingenic,x1600-cgu
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: External oscillator clock
> +            - description: 32 kHz RTC clock
> +            - description: 12 MHz USB PHY reference clock
> +        clock-names:
> +          items:
> +            - const: ext
> +            - const: rtc
> +            - const: clk12m

"phyref" for example. The frequency does not matter, it's the input
name.


> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              enum:
> +                - ingenic,x1600-cgu
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: External oscillator clock
> +            - description: Internal 32 kHz RTC clock
> +        clock-names:
> +          items:
> +            - const: ext
> +            - enum:
> +                - rtc
> +                - osc32k
> +
>  properties:
>    $nodename:
>      pattern: "^clock-controller@[0-9a-f]+$"
> @@ -58,6 +97,7 @@ properties:
>            - ingenic,jz4770-cgu
>            - ingenic,jz4780-cgu
>            - ingenic,x1000-cgu
> +          - ingenic,x1600-cgu
>            - ingenic,x1830-cgu
>        - const: simple-mfd
>      minItems: 1
> @@ -66,16 +106,12 @@ properties:
>      maxItems: 1
>  
>    clocks:
> -    items:
> -      - description: External oscillator clock
> -      - description: Internal 32 kHz RTC clock
> +    minItems: 1
> +    maxItems: 5

I don't get why 5. Your devices have either 2 or 3.

>  
>    clock-names:
> -    items:
> -      - const: ext
> -      - enum:
> -          - rtc
> -          - osc32k # Different name, same clock
> +    minItems: 1
> +    maxItems: 5

Best regards,
Krzysztof

