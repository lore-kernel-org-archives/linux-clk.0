Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291362;
	b=UOjrRpD+doHFh2blgwiq11ZdnisEcgEl6FqPqhycPNxcP0qhIpRq5DOZBdSmafE3wV3T
	 Ht/Pct3Pd1Mrwg95CLEQsaKMagtlgXoUVhRHF8SrGIX55eDggCZ4GZE61hNuPqZHok/5q
	 9aEvv7QMxdPunYtgW6y14QnYPSm+t130ExN3xmxtX4Un7eH30adPbEebPMl47ZRzS+P/z
	 FjrUPCMRKN2L7KN9cRFvN9t7/GO6sgCsdY9q/hMxmN7/NYaBPPT62cuEDF6Ro+nEaEi+E
	 7P108Ly4ZN/+RjQWg6OFF4AFQDRdId7RHbLIX7tkjNWmi6GEnTCKmJUNHW2gfXc9CbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291362;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iTSBnLCvplIO5s+Sv/G1Uhm1YuIW/ehoQCZmC8RYD2E=;
	b=5dSKNuv/XGCA+wD1pryjLAig4sFAbPR6CkxM++n2Kjd+KXW+kLKkvyHbtPTytt3fInoi
	 g8PzjnWSUm2M7VKhtKQzmVhqQwn9ll9tloA18nAavThoHV3ojL1LGzlbe3Zqswsfex/uW
	 RCrftJHDE6wjgbAu2UDiBCaDl6/VPUHYI9GeNLNbWUX9vo7S0vG0N8jacVYjdXKWuVqUu
	 D8LOHOakxcS/sCoSfp9wsVCCDuzBfEQ9b7Em7+py9tEUk/3E7ifHvVU6fw+OD99kMuaMZ
	 6MCnYQBluRRlCiw9wUJmusb+pBws0tKcNfP3XN1MbtCpHpkEzWYK9vl9yQ/YPZG6xJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP7pOsJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01466606A327;
	Mon, 14 Dec 2026 23:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP7pOsJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3A51F01564;
	Mon, 14 Dec 2026 23:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291361;
	bh=iTSBnLCvplIO5s+Sv/G1Uhm1YuIW/ehoQCZmC8RYD2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DP7pOsJ0i+COXnSrrCJqRCn0TYZnJWFtBaoYV7jNMZ6NMEqDvIb/77dc647XCL4tb
	 F20pzdECNB9rf3Bp5hFZ39axP1zrssLuJDsFXJthsEwxJmOyrwfLOFSLKtgMfCIgZw
	 izKOIPME1/ecN3/DxwJAEC+9BKlBE/DKAe8zq5YtfV0JcPhpZSbL14hPjNlVcAeu0G
	 CzxwNDh0vrSzDv4mYoEcxuH3MChi0ByFJFapTHZwGLTxxbApgSm1AJu7xZ3h8FEkAM
	 aRQrKEDTEvgCwJqxfNxRHSCUhRZfpt+ly9DMx3d2FqDhn2WjDKTYxUvAFhX7ufItEV
	 D+ivKwqQEVg1g==
Date: Mon, 14 Dec 2026 23:35:56 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jun Chang <jun.chang@metanoia-comm.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
Message-ID: <20261214-jarring-federal-89dc5d105998@spud>
References: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
 <20261214-mt2824-clk-v2-1-ef58d51270ff@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="Gww2/I9SgbXUs9dA"
Content-Disposition: inline
In-Reply-To: <20261214-mt2824-clk-v2-1-ef58d51270ff@bootlin.com>

--Gww2/I9SgbXUs9dA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Gww2/I9SgbXUs9dA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayB9XAAKCRB4tDGHoIJi
0lwvAQDsgCwwWWsugq1Q18+/BSHRorMURL0JSxZI3J/Y9dj3aQD9G0Njv0dtqt4J
hg0ClVjboENozu3QD1pjkADNn0mX5w0=
=4R/3
-----END PGP SIGNATURE-----

--Gww2/I9SgbXUs9dA--
