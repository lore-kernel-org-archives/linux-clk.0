Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979459;
	b=16drR+s/uEQLVSHLBMDK2aQS6IG1THSP2XBrtwcuzFvxl53vmmWLUhamUUoj7PeHi8F2
	 gtDTzHFuz6AYl6aVnXTXRZlmLOHpn82rwcTOPKl8vXdbd7dQptEd6xPq/UF3N9NUENXWu
	 i8WIIk/pGwh6p6CNQMAopcXOBkOxiHQRnbOwpEC9v0pkeSX3F7jo8Ms68xYfbDveIqddY
	 yFb3ssmXMueOEyQZ/HOw+lzrb857Uc8nE0QNnVOCopNm8Hews0LuJR0ZKxueb0SOeFcX/
	 hfyG1gBmZy3lsPxpLLPFXUfNcA438qMrF+qcbveX48LNa5d7BvUdfQMkHr85UAvkiCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979459;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e6/TciI94wKdkn0VktxM/Cwf2ltZckJLcHNhbzJUAhM=;
	b=zRB3r0dqYP3WQGADGONFERW45laLFc9rEHb7ULwk9vP3ygq98e8liRLQCXbRq1w6Larn
	 3aH0E3pTXXI8j57OWN6dFOVFQQh+OPFbDiQRjQ4Wo8/8U6DCI4BFhPsD4UvBQ5A4YyA7M
	 nMwKaB2DwsFexMscvAjN1adVK8GiPXttwj6bw4dGI1vFGtucG6Aq1KtyS5tDzzcmPvXgX
	 5GqmQJyd1Zl+1JAlyzAAO2T3Sk31E9rbp+MyfzRASd+g5oAAfIpXDJ5RPuz+Imo86ljAZ
	 l5VAdZpVQxWUwOQjHnmG3upvuLopyaK/iWhLwSX7KyuFiDEQIBTlNt8dAPVb0xF1A5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxkbeW16;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B37606A681;
	Fri, 11 Dec 2026 08:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxkbeW16
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80C21F0092B;
	Fri, 11 Dec 2026 08:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979459;
	bh=e6/TciI94wKdkn0VktxM/Cwf2ltZckJLcHNhbzJUAhM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lxkbeW16gzO1OUUF6vFbtMgvUJ/nMFXbnAsS8aXeY8PoCfabp267KPXRvX+SQRcbb
	 oNLMizNL4v3GDcue19V7pQcIBiguHkvtCAbBhkUUBZ4AHgYUcmp8qJr2mbSiFKZf97
	 K+FZVEEC2/wfd0pLVC6gLSjKlCEPGW0O4fAxINKRn2Fml6/r4PTjOut0KEbF4cjzAA
	 ocEF6TC+35567jrjqXcRV8msIH5/ZbFzrOJt8+E6dBOCowQBNOpRBO9OKg5sU25T/i
	 S3ptmEe5XYZsZjPHFg28m6niJptmLp0HFtVBRWQWV0ERCyh/J/Uv+9kQ2cTgN2Ty3z
	 4a34bvfIID9bw==
Date: Fri, 11 Dec 2026 09:57:37 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Felix Fietkau <nbd@nbd.name>, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	lei.dong@airoha.com, Linqi.zhang@airoha.com,
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH v3 1/6] dt-bindings: arm: airoha: add AN7589 chip SCU
Message-ID: <axu7AfA02O7rFR15@lore-desk>
References: <20261211074444.1685895-1-john@phrozen.org>
 <20261211074444.1685895-2-john@phrozen.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="16UBHQdcNzju5Dtj"
Content-Disposition: inline
In-Reply-To: <20261211074444.1685895-2-john@phrozen.org>

--16UBHQdcNzju5Dtj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Add the compatible for the AN7589 chip SCU. As on the EN7581 and AN7583
> it carries the clock source and divider registers used by the SCU clock
> controller.
>=20
> Signed-off-by: John Crispin <john@phrozen.org>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
> v3: added the Acked-by of Rob
> v2: fixed the commit message, the chip SCU has the clock source and
>     divider registers, not the PCIe ones
>=20
>  .../devicetree/bindings/arm/airoha,en7581-chip-scu.yaml          | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu=
=2Eyaml b/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
> index 4a10d024f5fa..a0b9c426a595 100644
> --- a/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
> +++ b/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
> @@ -20,6 +20,7 @@ properties:
>        - enum:
>            - airoha,en7581-chip-scu
>            - airoha,an7583-chip-scu
> +          - airoha,an7589-chip-scu
>        - const: syscon
> =20
>    reg:
> --=20
> 2.34.1
>=20

--16UBHQdcNzju5Dtj
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu7AQAKCRA6cBh0uS2t
rJPEAQDopp9vLPnSwK2Sq4vdwWEuPsFHVMscwjqZHB+tSTtqPgEAzlTUfyYmBW6J
PpLENRffQzzRNdtynQMZsrKF+MaXJgQ=
=2XhN
-----END PGP SIGNATURE-----

--16UBHQdcNzju5Dtj--
