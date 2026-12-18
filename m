Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619266;
	b=v7PCzV6xVMybg6BlAU9sclxIyXxSJEbJ5YxRO/1xeAsfcngw2wAr0DQomzVNjotfBdvg
	 FLwYCSN1YXGVLvCMeUOsIOHytXLHh8E03t8ADKNH8bulOpK27iG4abRWyyP0P6BQPaoC9
	 xTYiIxTLZc8sAPikzEBaoiEGAmop0OdV/rVV7Fwd02ZjDnDPY3XCswS6NfdpNddTus99p
	 06tAzlH4timQGd8ue9xqJDg4fQjluoHupofeRBd8njQ0GMT+VPOC/7824ppExIx1K+Zum
	 zCkAga4XCobga+EdjtZcEgOpVzQac1dr0B1cWKjrVq9OwmJHDonlZItG1mRmVsFgVBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619266;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z3GxqH/58aNu3fwXHvujlDvKv4ymCWAtQzg7dbff6jg=;
	b=2B8jA4V6RgozLf5Ya2v5Q9UOco0G5M6JzBRIdI2H4bgrcs+iBMWv+KMGbaKpOByXImtL
	 Q1/rvkG+/P10h4r75MaR+7MLpJcWP5br2U8Do0BvAqPUGDShcGkLv6ixWbSQbebKmXNz5
	 irqVvo94WAx00KrU4CscImJaNDnoCwbZtuLo2WLeS/PTJhknpbwD318QJVuu+Mu3SZU+i
	 mYjtBmjHOMTzY6AWbx0+tQ5PkU3Wl57Umruy4RyZj1CbkaPla89LS8TDH3JKowd8rehSi
	 WR/1Af8d8v6ByjYmSE4CQDFPsbJtFeuPL8k0c9wR++zgZ48Y+qQin9UeIUDiMzx1mQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3KQgQTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02539606A32D;
	Fri, 18 Dec 2026 18:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3KQgQTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4D31F000D9;
	Fri, 18 Dec 2026 18:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619265;
	bh=Z3GxqH/58aNu3fwXHvujlDvKv4ymCWAtQzg7dbff6jg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m3KQgQTv9GEJRlcv9tQx+z1JNajrs9GD92LTKg8gsjoJGt+4SDxjcgNovfjh4nUAa
	 pSqnJvBIB2zR+fFh1QeUTMHPknoWbZFt0E8rY7Zvnz7LhhZNYF+RxwCZA3LVgZhN98
	 0zdiFcoPq+mzSmwl8GXLTMjjCH8IZhu0CsAp/wGmIIZp6v/8wq8nyVLoc3j8dGuP6h
	 aKe53SzlJR8U4O6pJCNIaMjALZ2CqLzuwuepBIsGzLP/DzjOp7Dp+8Abq/fOd/MWif
	 6EVpJzoEpafaEYk/8gojZv/jMTWoGZVtloAjoMHTZplwmmhT5rkMFXV6n0glU/FVrF
	 50v5D3CZ33w4g==
Date: Fri, 18 Dec 2026 18:41:00 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jun Chang <jun.chang@metanoia-comm.com>, Lee Jones <lee@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v4 2/4] dt-bindings: mfd: add Metanoia MT2824 CFG system
 controller
Message-ID: <20261218-prepay-decorator-4f986c48552d@spud>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
 <20261218-mt2824-clk-v4-2-e0b6d7f79c2f@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="Xa8P5EEikJUsLIU3"
Content-Disposition: inline
In-Reply-To: <20261218-mt2824-clk-v4-2-e0b6d7f79c2f@bootlin.com>

--Xa8P5EEikJUsLIU3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Xa8P5EEikJUsLIU3
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV+PAAKCRB4tDGHoIJi
0mYQAQCluSATF2cZqlBviKIjUeKcJyqAYfAekADuI6FH0fHDDQEAruseKDacNIpe
QpN8xmzT58jn8/cx58yqOg4xBikBYwk=
=J9ar
-----END PGP SIGNATURE-----

--Xa8P5EEikJUsLIU3--
