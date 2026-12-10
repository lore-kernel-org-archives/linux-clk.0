Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928904;
	b=WLN3DZjty7kQlN8WRq1FJ0IJDBCPlaVgEIGbNVt6VJOwA0h5PA//VpisAX28ptOihMwQ
	 Mo2ScB8K2LWN7DQuD6cNbjUPKpSD+AuBR+12czw1HQ0IYYoPfoGU9uDW/sJDjXj7VkPVB
	 RmgdQfQJHyQ53mNMQVRp6lc+jErMtAW2Xup2puCtFZEKRlNZ/nkLFL4uENjSnKkeZrAYE
	 HcLu57qobOtRaQjtPvnODA7s3rxWtI7Sae0B4icX30loGAvoRFwhA8Uoje9cKFE1eHBeF
	 MUQsaYRa04UEAaEA1s7r9e9aG1L4cBPyHLm6sXoxN4np/I8NVDULqjWGIiOtdYh/zZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928904;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xpkJKulisotn9smnQt7bVBO96n6sohHULi6AtGsVbwc=;
	b=r7lHNfsj1mn1ZDkxdRRTA1091Bq5GmHKL1RSWaCAR45Sm7nItQ1lBZaOqymHnjFg0aqd
	 k1zIIeM5IGngwNHaZNuGcBriySRCeYRmOw+7FvSvbHpFU5bWo5NNhY28INEyHOUXSzOtj
	 DP+Riu0++YuR1C9b6Sg7E0IToJI+NNatX4/LxMibnZevvWVWFzd98C2oZplPawlSVvM+y
	 GiOObxt2bINlsxDrBnNQ2y2pE6i9jgO/udNQOSDeLnhhuxXprsiTs+jV114cYU7TJ71Z1
	 O+XBDcBHvnqiZpEKYOb4vOeU3kMt57I+I9gf5mhT/phKNBFJhOJ/iJ6+ZsANeXj50Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YdG2N/cM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D76606A335;
	Thu, 10 Dec 2026 18:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdG2N/cM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22B711F0092B;
	Thu, 10 Dec 2026 18:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928904;
	bh=xpkJKulisotn9smnQt7bVBO96n6sohHULi6AtGsVbwc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YdG2N/cM9gmYEogT14EySnHsakXkBrtXqqkgQsof5oQT8QBLG3ahgeK9YKa3dk5lU
	 HYPfAoZtVJWxcLzJQvArZ3tU5Qd7okHYCNmIs9+bxeFjS8R10J+ad5rgPVlVYuTL4R
	 cHslGyUcIPbEWJv/ylth7lzY5zT4S5Ov3eYX71rlW/GEDa6xwgQolPT5NwtBDFPMAH
	 Kmg70pPoH41ICr62sTzd3N06h3NEoLEytrS9KlZoemC3GGnE0ukszU+Ec9Az+xJFzO
	 a+GhM+1kvrn/8/QsC5p2WgLwIxsdex+OGVD1DZ/iSv2yM7Jyo9smmd1VljftRGEaOL
	 sN105UYGuxITQ==
Date: Thu, 10 Dec 2026 18:55:00 +0000
From: Conor Dooley <conor@kernel.org>
To: Biju Das <biju.das.au@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH 1/4] dt-bindings: clock: renesas,r9a07g076: Add Ethernet
 clock IDs
Message-ID: <20261210-grandson-squeak-ae6a36b481a8@spud>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
 <20261210-eth_t2n-v1-1-9ff9eaf34098@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="AgN5jULIeQTU0hEQ"
Content-Disposition: inline
In-Reply-To: <20261210-eth_t2n-v1-1-9ff9eaf34098@bp.renesas.com>

--AgN5jULIeQTU0hEQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--AgN5jULIeQTU0hEQ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr1hAAKCRB4tDGHoIJi
0gpFAQCv9MAZN37lbre/UoZXrqoSp26t4892QWVB5+iwdnPZMgD9FQG8ie4Wx4xx
5KcFQ1CVHfo2YwMQdQeAyfIjprD1DQ0=
=9xPM
-----END PGP SIGNATURE-----

--AgN5jULIeQTU0hEQ--
