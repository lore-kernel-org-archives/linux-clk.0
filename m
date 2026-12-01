Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095337;
	b=NA+8+yCYU0m+OePM1aV9RF0GlAXLhIW6CR3nRxfjoPRwFHYQDZq5O/NcsxKLarBupLhT
	 5k68hVHBBmcTTPtqefF2emUxfF0UjIrUcucrxvg/4Btob9QfN0HeeQlb8xB9Z2YFMFcA5
	 imS+DtQZcpkvJn+pJYRbwQNmKr+pf+MaQWd8NJrQQVXRVvyzBWnGiigebzs0tWTtq28Vz
	 kdlCvo6BAGLTle6s4ctyjFCEOUxo6hOla59yt9YS/Oqsjrdb1FQsAq1m5WZvKrKmiNHNc
	 5MYHM6Tpup/XwLMlBSr6loJdU9luezKN/w4TkPfUec07ucMVruyXAGbF9QTg2IdP5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZtjD4i7ilPNG5l/JPfHdpXCqb4blvJge0VmvqriGFLA=;
	b=PGrXIrMmMJyhl5LW30eWxCIzQyS+T5S+DF9fLBZKqKebfq5Y/AaQmEiydJ3H06lPrFeB
	 Mz3OqWiHeUJ/MjQw94EqjV4wc5gQgiN1GQwslWTcq1MCiMie0581dNKfybHmnQOSivUq3
	 B5fWNjsdNnoi3OcZsbv8Bk8TJxG8X5wNgLl8SgI3gK48jFjArI5BK5lfytRVUGGWwY/kt
	 3H7PvxF02vN4U5OEgQ1w+KriQKg191blvX20HO2YflYkk90rJpaZp9n7SZd2Gao+Wgxw5
	 Oz4PF9YWlSSzot7Vk5VsgZitpZw3H1fkM66ne/eXAj/ETRZT00HOB+Xf1puT7sxnGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HD7VFos2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069B5606A31A;
	Tue,  1 Dec 2026 03:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HD7VFos2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310661F00893;
	Tue,  1 Dec 2026 03:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095336;
	bh=ZtjD4i7ilPNG5l/JPfHdpXCqb4blvJge0VmvqriGFLA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HD7VFos2f0dpPkbwHgh12sbUxAzTWUztNYlN2zYOeSKgOLxpsAXvxFhxRvqOKWLQx
	 s3yMSJGqvmGQk4Rcj8l+FjtZ8nO5+Evu+qRMo/iuBgtfjshBhRrrJM7grnNDxSR+Yt
	 znsjy1WGEVZp8ayEmHLpW1aHbeYosX1gxfv8c0E0D2fyI1fnls/lKQ10xOP4YTfOLx
	 vZj+JGN3pr1n+9npFRev0U2KRaJbSIeM0MNbO+3S+2EwA6ywQ2wge16sfEGq9c3nWp
	 eN9SY1cqTJBbQvnz63remInoGzx6NwmX8c75L5S5e93Vi+6Yq794xsQRBI7OffKZJf
	 h3iKkGTlJOLdg==
Message-ID: <sashiko-outbox-242422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] dt-bindings: clock: meson: Add audio power
 domain for S4 soc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiebing Chen" <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-audio_drvier-v9-2-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
 <20261201-audio_drvier-v9-2-cab2614f3807@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:22:15 +0000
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
- [Low] dt-bindings: clock: meson: commit message omits s4-audio-clkc
  compatible
--

commit e6d5c8e6ee065035b3d4a0cc7c7313440ee76d20
Author: Jiebing Chen <jiebing.chen@amlogic.com>

dt-bindings: clock: meson: Add audio power domain for S4 soc

This commit adds the amlogic,s4-audio-clkc compatible string to the
Amlogic AXG audio clock controller binding along with its #reset-cells
and power-domains requirements.

> diff --git a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-cl=
kc.yaml b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.ya=
ml
> index fd7982dd4ceab..75ddaf8d80917 100644
> --- a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
> +++ b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
> @@ -20,6 +20,7 @@ properties:
>      enum:
>        - amlogic,axg-audio-clkc
>        - amlogic,g12a-audio-clkc
> +      - amlogic,s4-audio-clkc
>        - amlogic,sm1-audio-clkc
> =20
>    '#clock-cells':
> @@ -100,6 +101,9 @@ properties:
>    resets:
>      description: internal reset line
> =20
> +  power-domains:
> +    maxItems: 1
> +
>  required:
>    - compatible
>    - '#clock-cells'
> @@ -115,6 +119,7 @@ allOf:
>            contains:
>              enum:
>                - amlogic,g12a-audio-clkc
> +              - amlogic,s4-audio-clkc
>                - amlogic,sm1-audio-clkc
>      then:
>        required:

[Severity: Low]
The commit subject and message only describe adding the audio power
domain for S4, but this patch also introduces the amlogic,s4-audio-clkc
compatible string and its #reset-cells requirement to the binding for
the first time.  Could the commit subject and changelog be updated to
reflect that this adds the S4 audio clock controller compatible?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-audio_drvi=
er-v9-0-cab2614f3807@amlogic.com?part=3D2
