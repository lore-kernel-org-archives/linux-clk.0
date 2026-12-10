Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885167;
	b=Xz6RrPZ5ngTL1tGWrKcQVSY+2fcN1jKS9GvD4jfp94SHT2tpozVx5g89CrrmlocO6GhI
	 saaiGcmW0+6TEcpDMH8RRc80oZJQoU0lzXqpY3yq0+1qzxxfU424H+LD8OKVRZXcOuLpb
	 aUnWcFdP1/iXwv0CBsRFr0urBsDg/oOjTs4AgMQj6XXiLjpOPvN80FH2vOWZudvm9oqqA
	 GBT9f2PEQiolFOTRwLb5VQqwZyR5U6e6iR+wuZ97VDZWRQfjY6ofEgbdFAnY1DmotWGsu
	 WAJ9hPYzWBLJ0DEwdtZnhBMcofODpInH1GR1t/CeqNY5nUB02H3a4pEAARHpMoVJzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8TG72J2idvLjWLA1+KwfjA744/afulzY2V5Y7d3mZPw=;
	b=Rbi7LKVqm4OkPP2O/alkzX1ODvzcAuTkKNsfyT1N/grmb0EfZPFBbwkClVAzagYIKPNJ
	 k7aoOvUPpEutvHUGv2T8LkkwwHjXsqkPoM/HoU5Pm2Ukcy0fXN0rmHvijIjDLrJS9EGBb
	 skus7RN4kbJhUi4tW7M74ChN2W57WHJUc5E1ihrhmqP5VW24iJvTL1kYzzh8Gpd40OSAz
	 vgJb1m2havUXtxDhNwGYGz0BjZeGQ58GsFd0lrQEGxDmvSKk5ZX9tVHMVMZGSlg9hixVW
	 AHJtiokbe5Vz1oPWCNYG3eEBR8h3ZEC/MOZIBEupSionUROHIX8wDMdxMAwG0kuuObQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiZFp4Jf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA110606A31A;
	Thu, 10 Dec 2026 06:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiZFp4Jf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0EB1F0092B;
	Thu, 10 Dec 2026 06:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885167;
	bh=8TG72J2idvLjWLA1+KwfjA744/afulzY2V5Y7d3mZPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PiZFp4JfGq7EIZ0jf6tQugO6QkUVwUVwoWbtHu5Dx2WGuzMhdG0OFAI05RVVQ2ECp
	 bwtqqnL0D2ydARBGr8pQrxqGR60nvJ4CEmKKrS9gR8s+5zetAEHimDUHF99xypKiYx
	 apskw8i3ijSdQcNzB97l26Wu26hwRBUEmLys4s1Dz/0rgPb+Cz0ebEs0UmiU7ugi5v
	 KARN0CwmkbVrXXCiXl1FcZB9p6+fZ4Q+Ccxaz4gxF8pKgcrVpCZvPVnL4JqWTIptZv
	 9+lAhfPvlVFVwTjXp1JUuxO+Me9b3Juuz9xsKARyHCKEttQ7IGGcby/VTPZJ1yIrMj
	 GJB9g7kTVNpHA==
Message-ID: <sashiko-outbox-260333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/14] dt-bindings: clock: exynos8855: add top &
 peric clock definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raghav Sharma" <raghav.s@samsung.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <1582071873.61796884503780.JavaMail.epsvc@epcpadp1new>
References: <20261210065023.3056582-1-raghav.s@samsung.com>
 <CGME20261210063247epcas5p43fa6380d728a6942b9019eaab3767ec7@epcas5p4.samsung.com>
 <1582071873.61796884503780.JavaMail.epsvc@epcpadp1new>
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
Date: Thu, 10 Dec 2026 06:46:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: exynos8855: non-canonical property order in
  schema
--

commit a00557437ac8d023debd21a562c1220d9756c724
Author: Raghav Sharma <raghav.s@samsung.com>

dt-bindings: clock: exynos8855: add top & peric clock definitions

This commit adds the Device Tree binding schema and clock ID header for
the Samsung Exynos 8855 CMU_TOP and CMU_PERIC clock controllers.

> diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-c=
lock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-cloc=
k.yaml
> new file mode 100644
> index 0000000000000..9fa1dcbdb85ee
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.ya=
ml
> @@ -0,0 +1,133 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - samsung,exynos8855-cmu-peric
> +      - samsung,exynos8855-cmu-top
> +
> +  clocks:
> +    minItems: 1
> +    maxItems: 4
> +
> +  clock-names:
> +    minItems: 1
> +    maxItems: 4
> +
> +  "#clock-cells":
> +    const: 1
> +
> +  reg:
> +    maxItems: 1

[Severity: Low]
Should reg be placed immediately after compatible in the properties
section to match the required list and example node?

DT binding conventions expect the properties, required, and examples
sections to follow the same canonical order, with reg right after
compatible and before clocks and clock-names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210065023.3056=
582-1-raghav.s@samsung.com?part=3D1
