Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294100;
	b=i1MrOK6W/L148tRTIISDM2IOSzp13NHZ74/eXHYTLjYFYBUYpJbtDElMxDRRMeOvCYxa
	 G7UvyCv5Dh8miIK8zcxngxAD+YhEox40prwRKjRhyVNjs2arnq3b5FiJ7fIIkwnSFGw4d
	 uH3CELA8SBAPh7+NNeS3gCl8VpaOMFJMnC/zU0/ErJxQtw2LnBg4/EE77JxdnE451l9y3
	 f+llgwlpb9CZ51jsBkSFTj+TUoH6901n0YEOiMI2OvGorh9A8W/gpanTXpqd6B9A7dzpG
	 n0OZNKhnbR3zyZb6ZyUdGYa8Tao/zZpn9lxEU49hjXnqVD+aN0ZRQpT8KsjzvSP+orQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294100;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MU0YSqFOb3lDfMqVdRcvxhwqrK2paTcdyma0ihSy63E=;
	b=c2KX3wD2iGraZLYFb8EdrqrFqXNElJVlr8aiztcsOa3EP8m9k462m6cI9QRkPtJJ0+b6
	 xUw4/7t9U4ANYtJs1kO5Lb3rJkadPLibpC+AgDeUYlpFgtoMQ496xXl0m1/8yc6ur4kGH
	 lRLC1B3iURKnPES9FSxjJp5EnWFrBZ1zGo0xrctaKZWtTQ8M+/VXMDpqLyG/7U3yEAPtd
	 mmAPcnDJY/m/z2PKsMw5+IHvSo+rKEDvEkCfKQT9QFgs2HNxBljhCHG2NS8mUn53WwUwT
	 /iXODLpNMJFIB9pR4ZqqmP/hURVdSS05fa5NWv3LfApsc0+UGZCQB8LJTm+TXitqYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8vPScXC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71384606A31F;
	Tue, 15 Dec 2026 00:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8vPScXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D470F1F00936;
	Tue, 15 Dec 2026 00:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294100;
	bh=MU0YSqFOb3lDfMqVdRcvxhwqrK2paTcdyma0ihSy63E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X8vPScXCBb4XkbUEq16mii+dHfaon/R10cm0X5nxb7sQa0eVn4N18pqvSlk6tL3dr
	 RQYp4nxUSXZZkoMQU0YjW2ABOFkBjIN8ETn5UzEfauo40BEdk+XiueRf59YNk3B+Cz
	 lFDbB55hEVTwTV3yMuhQ3R+TmDxmnANeXLsHHtJGVG3FArhUAsnsmX9pB0WhfshwZr
	 lVe9DQVgvAqtAh630vMDbR6AOfkzn1h70IfAA1ZVo75CrDRbgLpo68T5p2UiLdgNN7
	 gzawkl5nvoHY/pYr/bNuLYWX7mKQ2RTbDS6kRx40EySWZAHn4y9qLYZqYNhG4qWoqI
	 sXBuDYYFGCb/g==
Date: Tue, 15 Dec 2026 00:21:35 +0000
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
Subject: Re: [PATCH v2 2/4] dt-bindings: clock: add Metanoia MT2824 CFG gate
 clocks
Message-ID: <20261215-morbidly-work-6c7e47f96967@spud>
References: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
 <20261214-mt2824-clk-v2-2-ef58d51270ff@bootlin.com>
 <20261214-oxidizing-jujitsu-51c2ab687cef@spud>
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
	protocol="application/pgp-signature"; boundary="h7KJn+IgK94yM7s9"
Content-Disposition: inline
In-Reply-To: <20261214-oxidizing-jujitsu-51c2ab687cef@spud>

--h7KJn+IgK94yM7s9
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:38:24PM +0000, Conor Dooley wrote:
> On Mon, Dec 14, 2026 at 04:38:49PM +0100, Beno=EEt Monin wrote:
> > Document the MT2824 CFG clock gate provider. In hardware the gates are
> > a sub-block at offset 0x404 of the shared CFG system controller. The
> > gate provider consumes the platform clock pclk/2 and pclk/4 dividers
> > and exposes the peripheral gates.
> >=20
> > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> > ---
> >  .../bindings/clock/metanoia,mt2824-cfg-clk.yaml    | 64 ++++++++++++++=
++++++++
> >  .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
> >  2 files changed, 99 insertions(+)
> >=20
> > diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cf=
g-clk.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-cl=
k.yaml
> > new file mode 100644
> > index 000000000000..dc6f49c75a34
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.y=
aml
> > @@ -0,0 +1,64 @@
> > +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/clock/metanoia,mt2824-cfg-clk.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Metanoia MT2824 CFG Clock Gates
> > +
> > +maintainers:
> > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > +
> > +description:
> > +  The MT2824 CFG block is a shared system controller (syscon/simple-mf=
d).
> > +  The clock gates described here are a sub-block of the CFG register
> > +  space. The gate provider consumes the platform clock dividers and
> > +  exposes one gate clock per peripheral.
> > +
> > +  The parent "metanoia,mt2824-cfg" syscon node is described by its own
> > +  binding.
>=20
> Sashiko's comments here are correct. This ideally should be part of the
> parent syscon node, unless there's some mitigating circumstance.

I probably should have seen this on v1, but idk why I never reviewed
that binding.
Maybe my eyes passed over it...

>=20
> pw-bot: changes-requested

--h7KJn+IgK94yM7s9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCIDwAKCRB4tDGHoIJi
0qK4AQDf+8DqVChzHKJKolYDedOh0rvWA7ZQomcmCjSC4quVnQD+Pl1gSLZbO6jX
RNZIl5WRneKepIoTa2wI1euO7L2djQw=
=xHPg
-----END PGP SIGNATURE-----

--h7KJn+IgK94yM7s9--
