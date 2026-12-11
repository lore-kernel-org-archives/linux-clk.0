Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998942;
	b=WCH7qAkFYMcg/18m/K53fG7KGuL37xH6ZK9WkEJ2S0YWarCfJPBM03tot3Mbf1zGfNsw
	 hUgbM9MWj6a8oc7alq47ge02b5hEyZF9XlHEY5LxQDkRo6KypJGTNEt/dim53FaDiBwDz
	 Lq7AWox7gLnqyJlMJ4UmffZ8VqWUJnSVkJvC4SmVF7fqffPHXri4Tuma9Ap/ehzNJObva
	 pOKBeoz0EXGgq7Eto0Ju8GZJx8CccEIstiMJdtu1aKXdq9Kpql1vkbDIvONhTxfzGmBVx
	 AOu0YLd4PMDOazLYw0ZaeOu2pYxSL5qhxwlLPYxxR3V2VPT9JGq/V72NSzy+XrZc4rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L/Q0cLc4bLZXVMu8JEMVXiBMRz0vuiXuvikNlDX/oeQ=;
	b=tvKfllozWGvIZ6mJ9sVuorHTvm2dO9qa5X/cTZGpv+ZzFpAN3qkpdF/Dol/DAzsB3LKk
	 XuOuC1ZRqq39jJ4KNSTrvanOelMDCiBLfaq1OYn8b97yzCkukmVOpWQTnknZqx7ya/EQ+
	 +CKBNIvvif13SlF+24W1tor+6+BFBMoCZbTgN9Kt6RQgv/Kd+2AqP2v3Od3tl2QRZqPE5
	 YwWzLolWNHr/gY6s6P55scbEDU66jLUPRI3ktZGouox6bw0cronxDbpm/XvArHdGctn23
	 8IVqkhgjSRa7p2/IjC0bt/2SQvWb7rKHce+Ypnib6fRBHtLssSuxO4UX31D3qcobjCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZf0BHdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44811606A31A;
	Fri, 11 Dec 2026 14:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZf0BHdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E20761F0092B;
	Fri, 11 Dec 2026 14:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998942;
	bh=L/Q0cLc4bLZXVMu8JEMVXiBMRz0vuiXuvikNlDX/oeQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bZf0BHdto7TQCA1lYhX3Wq6cCegbE37EjLBLHQgr0oOyEwKbbqj8tUMDWSZf49rS7
	 P5ZFT5QHEE4gXDjmMDYlBbgcifPYWz/W902Y8T8EnKakJcRCGnVROuMhSIkxKr220n
	 iB4rXzbeO9ehtYLxFbpgQQWI6imrttZB8mx6zrjplhwrHQwb1dybNFY8jrNJO/82bn
	 5WIgN0Q9VNhHYSsd/jWwV3/t3X5J5y0P2D9XdEgxUwfaaSLXmPvaBsmwgd88tXaC/G
	 fafqhWhXovtKlTiq4BWao/VUwctdyWEyx2fpk/y0XLp2/+6AqZ9l9AynQhZAm1QZ6t
	 yoAJQAz0Uws7A==
Message-ID: <sashiko-outbox-263656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] ARM: dts: sigmastar: v7: Add sizes and ranges to
 sram
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211135837.1216279-9-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
 <20261211135837.1216279-9-angelo.compagnucci@gmail.com>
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
Date: Fri, 11 Dec 2026 14:22:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: sigmastar: imi SRAM ranges size mismatches SoC reg
  overrides
--

commit 53671b51e04376e3076e5ee5f8d49f076edb6ef3
Author: Daniel Palmer <daniel@0x0f.com>

ARM: dts: sigmastar: v7: Add sizes and ranges to sram

This commit adds #address-cells, #size-cells, and a ranges property to
the imi sram node in mstar-v7.dtsi to satisfy devicetree validation.

> diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dt=
s/sigmastar/mstar-v7.dtsi
> index db661e189eec4..e50e4000d1eec 100644
> --- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
> +++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
> @@ -187,6 +187,9 @@ pm_uart: serial@221000 {
>  		imi: sram@a0000000 {
>  			compatible =3D "mmio-sram";
>  			reg =3D <0xa0000000 0x10000>;
> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;
> +			ranges =3D <0 0xa0000000 0x10000>;
>  		};
>  	};
>  };

[Severity: Medium]
Should the SoC dtsi files that override the imi reg size also override
ranges to match?

Every SoC dtsi including mstar-v7.dtsi enlarges imi reg beyond 0x10000
(0x16000 in mstar-infinity.dtsi, and 0x20000 in mstar-infinity3.dtsi and
mstar-mercury5.dtsi) while inheriting this 0x10000 ranges window.

If a child node is placed at offset 0x10000 or above,
of_address_to_resource() in sram_reserve_regions() will fail address
translation and abort sram_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211135837.1216=
279-1-angelo.compagnucci@gmail.com?part=3D8
