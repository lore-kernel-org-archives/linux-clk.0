Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896333;
	b=lP3DL5aAQqLzUz685clYpalwdbSmOoX/oeSsS1IaogyeTQgDtsnnAvqUTZj6akroRorL
	 wdr6PW5KK6TbaP7nCUH37/HUflgyYEpjtt+JrYl7MF5FUrvgedHV4i4LaRwIIdQtrnBUz
	 7D83gtK5+kxePhi1xRG6ScsMeIGAv/GGFnrtqU2KQcDA9k/w7HhiNmyhX15jAuOPaQzt1
	 3i/FzletaX2svu8MBSHMdcClh8IDW4CDaPIAXfrsk+QPtf1ZoG8L+U74z1Y68YVisbpy1
	 lfdqwpqZ1BmVPQak+8kUAeUPwmKRbq1WVG+ttZHRZ1sYxhzEPihDScpnnUmMA/aWTIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896333;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ls7gA04dmpMjJWq5gDzGFTLRhLd0nGVz64t4QbrKdYw=;
	b=wOcWV06Tsz8nqmE+CSbu9PerdkZfv1cJOa17FoaVIUiMwCVjBpHadCXLPgUMGfQBdaKF
	 n6iDdWIlXehlAbv9/FhMxMD7fcF3bLaT+9qKQqrceCBBEUIOKv0F1wfZCyht+1rhgBOfO
	 8westVAXarPZP6QrbNnbXOvvtBpN7Wew9qCxfpmcQ3rH9i2ygQBHGo1os4r7X4L/6FQof
	 NMxLs3ikCUMGVNdwllqW66gLXIwhb33tYKbnsVXuXNueXgCrABqYNpewDfpzbvXy1j6rh
	 4jsreDE8TxENcLk1ZkFs/RH3M5RKqHl6Qzb/ZXNna7XCnaMtl55aYX8Hzd6W8PBOqjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Lc+Sqg1L;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2296606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 09:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2296606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Lc+Sqg1L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=ls7g
	A04dmpMjJWq5gDzGFTLRhLd0nGVz64t4QbrKdYw=; b=Lc+Sqg1LpZNf2Np+wOFq
	ATnZdepF1oF6wsrx4J97LmCB/w7TGR1a1D7dF1TFJNPffioa5Y0F438ugJfCgMEo
	AKYZyF8KIfFLYMNnaTjeqIJwgplK0ituBMRmritIiMfwSxYBfQ+7bV2EI9SXwZmH
	NQVxRKARCVrZ4cmEAuHlG2DAOrPd1dBFiLAhqPS3CcIXhcI/CMnsYhwRnJDKGVFC
	UUqI5W8HPw3DNQQR/So6XixreZ4Rc+CdaH8WnPNAT3UjIgdZPJbNcP0/WYMRbWWS
	N0gnY+xTbwCnAiT7ndQWlStoRB9uf9BhdQjYR7ALdhrkOHE1OJBx418lU6P9dhvV
	IQ==
Received: (qmail 688659 invoked from network); 10 Dec 2026 10:52:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 10:52:01 +0100
X-UD-Smtp-Session: l3s3148p1@9fjphkRiYqsujnuq
Date: Thu, 10 Dec 2026 10:52:00 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: khendry@reliablecontrols.com
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/3] dt-bindings: clock: r9a06g032-sysctrl: Document
 reset cells
Message-ID: <axp2POETkj0_Xg20@ninjato>
References: <20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com>
 <20261208-rzn1-miic-resets-v5-1-ed858a6ece8f@reliablecontrols.com>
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
	protocol="application/pgp-signature"; boundary="1t9hFhvsvh2op8nQ"
Content-Disposition: inline
In-Reply-To: <20261208-rzn1-miic-resets-v5-1-ed858a6ece8f@reliablecontrols.com>

--1t9hFhvsvh2op8nQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 08:35:59AM -0800, Kyle Hendry via B4 Relay wrote:
> From: Kyle Hendry <khendry@reliablecontrols.com>
>=20
> Update the rzn1 system controller to indicate it can be a reset controller
> and add defines for miic resets
>=20
> Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--1t9hFhvsvh2op8nQ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsadjwACgkQFA3kzBSg
KbZfCxAAl233JWjyvGfiTHmw7bRJ6g6IR2G2fofJfHTkXe614+pKOrzVSoabg0xx
GX+1Z2z+mFKIbXRjDRfqnfzpP3FHvfkrpyTHemU6IpsoEuLNYY43gQzUE4UwKByJ
5exb+RcK9hytj5G69Ic2ZT60sl4x6mUiixLfM6wMLYAfmpDZmx0dG1PhpsnM+NCn
IGTtwV2Po2IPc2O9hAfiJjad/Rgq1RuJBkdbgFoTdU4OYHA0IlY/yG/bkaYsnjyR
VEMG0ute04U91Wj8bopMWjkwu1qahC383M1HeKF5wZ1G9P1HrU8NMDAR6gNaBRkv
67itflJN/FjlIiRq821S3QF0FUU11JuNOt3cxRPdWpAaHCoQLwiBHvqRiLMPfGa1
+hpD4T18nq92ATNN5gVZM+4cw0sd/FaOocIqqwAfJnsrXixRWZ3lj2QSZT0QofmF
lSOtTemE7nfFXmmUJFvU76K2RwWot+jvlDDYbONdOONmuhS0yF2JKbtiCVqdaedG
dxBWTvZcfslp5oWoMJmFmFKDBHr7c8BWSDsyzFB8p/2x6L0MAPVxGN9Ac4b3AzA0
IFe8QkUz0mc1baNv18iGDPV5LS07QJ3UFCxDTBQuWxKYjf+UMOHcQV20+c0ZU78M
6o6x/dC4KhM6rfuK1tfrhmoD2GlvkGZ+DAq3uJoduXm/UbzduuU=
=v+Ru
-----END PGP SIGNATURE-----

--1t9hFhvsvh2op8nQ--
