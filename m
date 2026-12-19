Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685741;
	b=G61LYRmoIeD7eZtKoCSPnCxj3Bf8+GFCz3+PxVOv9ZOthA23y6pEYjSF7epHoHZuVEPO
	 QotR16RGPFrHz/X9Bx4btBJFEjbJbm/uNge9s5zHgiWyPRroS9x5Ihn06vjimCZPGq6Wz
	 72pn/Pk/u/pBnIlBH/8HDChR/4H0cdwwa6+7vetgWFv8MaGElJ7yTjKx/zB0PwE7ZeAz+
	 9BHr4FpiCdjpxsJN20k2oPhwRfyHiHB+K8qHOD2vM7Su/N78lGjnO6Z0Opp/ZA168FmBj
	 gwjORo71FUaa4SVUfuLfU6DE1ec0xqAsuYXXCoXqF5vsERfX7MsQYYDGcVcsaDD4nzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RmbqE1eAhFA2i+kJv3bogPlQJ7E1oSroLmO/j05aFyc=;
	b=vbCKigJEeOYnFMhbAf03g++h+f2soUCCrC0ULo8dIRYp/2MKxu4HQg2GJkchR2zX0jnH
	 wVa24Rv8IKZA5oNNaAaFPhvAFX4cxFPQyYTvERzVD7QjAAAvD4GEz6LVjg04m75v9xb79
	 mxvRobQ0u+Yga8uITAGhku/iVymCS2b5F7XolQlyQk8iTHwruVqqX9+ovVBEbz2jyLveu
	 25anceIUzFPBsFQsACU79H1yrTMtag/hva5u3wtYioUjltysrkY3S5Leo5EflAR2473Lt
	 Rxqr35oQ6hgOgEPmy1u5oOcsmzvAm1hkaJZvZhHBCyXpoGhw6n+GK+rX9Y5QsmPktBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtFO4a7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215B0606A332;
	Sat, 19 Dec 2026 13:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtFO4a7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC1D1F000D9;
	Sat, 19 Dec 2026 13:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685740;
	bh=RmbqE1eAhFA2i+kJv3bogPlQJ7E1oSroLmO/j05aFyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtFO4a7zTXc9adMh4CkaamVBC94VA3W6bapVLTEnMi1NsFAC5YYzqfzDlQ1RtBqbH
	 U+rqAAw1K+JBSdsCfGsPG9+cw3vL6goUwJBukABUDDln+5BiFQ3jTCxxWiwHKcS7mp
	 tsAlA6kgXLhufyAC+k3SYG/M5Ohv36hDBgEL3Zi+23XCUlcd42e6YCo7nXwnMxvR7W
	 EXN0TTV5SwfTEK8SRxSRolVZ0gEWyv9grreJXqddjm0q8rZW18UNspFpf/HD0QKJCv
	 iN43D8I1+AKtLN1CHCDitXxJERw79BP3bYpYmlCaSAhh8T91g13ZSFiHrwY4e1dZae
	 c/9vOhVIdfRZw==
Message-ID: <sashiko-outbox-279464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/6] dt-bindings: soc: cix: Describe the Sky1 AUDSS
 DMA IRQ controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113319.2901444-2-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
 <20261219113319.2901444-2-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 13:08:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: soc: cix: interrupts listed before clocks in schema
  properties
--

commit 1bba694756cdc364242434bebfbb4464ee8a8616
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dt-bindings: soc: cix: Describe the Sky1 AUDSS DMA IRQ controller

This commit updates the Cix Sky1 AUDSS CRU DT binding to describe its
DMA-350 channel interrupt gates as an interrupt controller.

> diff --git a/Documentation/devicetree/bindings/soc/cix/cix,sky1-audss-cru=
.yaml b/Documentation/devicetree/bindings/soc/cix/cix,sky1-audss-cru.yaml
> index 50dd0593e1d9c..01fa22a5dd722 100644
> --- a/Documentation/devicetree/bindings/soc/cix/cix,sky1-audss-cru.yaml
> +++ b/Documentation/devicetree/bindings/soc/cix/cix,sky1-audss-cru.yaml

[ ... ]

> @@ -45,6 +51,18 @@ properties:
>      description:
>        Reset indices are defined in include/dt-bindings/reset/cix,sky1-au=
dss-cru.h.
> =20
> +  interrupt-controller: true
> +
> +  '#interrupt-cells':
> +    const: 1
> +    description:
> +      The cell is the DMA-350 channel index, 0 through 7.
> +
> +  interrupts:
> +    maxItems: 1
> +    description:
> +      Combined DMA-350 channel interrupt after the CRU gates.
> +
>    clocks:
>      items:
>        - description: I2S parent clock for sampling rates multiple of 8kH=
z.

[Severity: Low]
Should interrupt-controller, #interrupt-cells, and interrupts be moved after
clock-names and before power-domains in properties?

DT binding schemas follow the canonical property order (clocks and
clock-names before interrupts, then power-domains), which the updated
example node already uses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113319.2901=
444-1-Jelly.Jia@cixtech.com?part=3D1
