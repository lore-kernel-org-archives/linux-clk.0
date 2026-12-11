Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976953;
	b=pl578emG3+lhED9hCIniGcoF1Gw2ky0IBxSiDbMsf14vcKVaN5QH/XuF6oVHuqRPAaq7
	 L6ZTBY8k5k2/UAfwjl+kViV4CGh9gc84aoE26KZLKf2KPxLwG5MUIincCkYqPDHhWXABS
	 u5RR6qfibIioe9TCVNoA5JLT9Z+S826z2MWEDBSVfTp0a4MXf9XBhZVfZFQXuHTiRO5IE
	 67JXUmWhjZiKtfcOTKn9QyPD0ESqi4vpv1++fehEp5c3LdyUeIk9UyGZ9XF3H+IOgz3zU
	 r6oYjqfqnG9mp5koA+N2mMtToP+3YzbkZiKxUxhmrf5T8J7Sg4ziAExUDQZBZivgurA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mD6nI4f8L6OSC1X/C6R79dV1uxtUl4KfP0IhxWCyGJk=;
	b=oMKpTZmla4w2UCBY1s7GNBCGjmLRkuStXlENJBemqEbUQqLFn6dv/f05+WXllUA0Jukk
	 3YAUXcdO0FB2YdSjA87QwgB6rtOxkLvimxKxVmFBJ2vzsv9lZAyeq45yNvBon7dBJw4Mm
	 968FhdjmHC1rZDLh9fHz1zx7kvAKQpMONcmSEVu3MQoOcpkKTG/uKzbK7h/fxUGDHBX8z
	 CpT210xTd+/Rp8zB1cX+igWpnNt2Zj2FluRMqB92lPOgy2B/BMitgoPTbBAXRtTAwbAmL
	 lpC+oE7PcKjHnf7nTtW/FX9JM5QDefMqmd9F+lOruRlJwn5tXEwZOftfc3WntXh2cUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDIN6v3C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14737606A31A;
	Fri, 11 Dec 2026 08:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDIN6v3C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C1DB1F00A04;
	Fri, 11 Dec 2026 08:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976952;
	bh=mD6nI4f8L6OSC1X/C6R79dV1uxtUl4KfP0IhxWCyGJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KDIN6v3CK2MluFujMvQROOmdNs489jhn0j7/P7RtkZ+zTJIR9WrPBAQjLQVygd4Gk
	 GbUW6ehSVZMcPZFOvbcG+WCtoCdco9K1sCLiaFuI9i8IWgVO1fPEdcp7zB4Li0VG++
	 mrwpQO2Wg7zpFmv6mHQ12J8Ad3uorwpNcPWDKPKhveWj060IMkuC+3FmckTtiwVNwY
	 ztuZc2a2XZRazAp1wGGz+5b4RTOl79gMfdw8BhVFU67HJaFAmmPSLR/sDkCLYNItlb
	 CKlpIlOsBJDNfWAWzEVbHuY88g/7395eDyL+ZI/SEso6S2Y3SdZ4Auz72q9inQ6OM5
	 DYeT+P7Ll306g==
Message-ID: <sashiko-outbox-262866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: clock: Add X1600 CGU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <1b42257e96beae7582996bfd2f379bcdcccbc6e1.1796976210.git.hns@goldelico.com>
References: <cover.1796976210.git.hns@goldelico.com>
 <1b42257e96beae7582996bfd2f379bcdcccbc6e1.1796976210.git.hns@goldelico.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:15:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: ingenic,cgu.yaml description still says only
  2 clocks
--

commit 1140e0828e740a031bcdc5be88cb53a445f08503
Author: H. Nikolaus Schaller <hns@goldelico.com>

dt-bindings: clock: Add X1600 CGU support

This commit adds the ingenic,x1600-cgu compatible and its three-clock
input configuration to the Ingenic CGU schema, along with the X1600 CGU
clock identifier header.

> diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/D=
ocumentation/devicetree/bindings/clock/ingenic,cgu.yaml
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
> =20
> +allOf:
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

[Severity: Low]
Should the top-level description in ingenic,cgu.yaml also be updated?  It
still states that clock signals are "derived from only 2 external source
clocks", which contradicts the three input clocks required for
ingenic,x1600-cgu here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796976210.gi=
t.hns@goldelico.com?part=3D1
