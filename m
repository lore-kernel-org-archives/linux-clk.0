Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448229;
	b=1GjEVZR0YwhLWpsnGUp6lxaN8zr3V5H1RnhyPx+aJcInz4hiVMgPUFnNNCjuFauhhZn+
	 aQbQ5j2nYJkBiKntx81ls1igQ5foPKtFdrhFaTK2xZBg5G0tmoRqouz0jbs6CE9fMw+sh
	 LKc0kinfr5VfTFRK5tjkll8xQW7dE8+q3kePJIWNTRNNzCCzrrGNuH4jmKA90MygZPXJA
	 HPo/jFQTZy2+LKDstP4x6XGy39qK/HJP3m+j/keLTQKCpP+BTx4obCAH4QNZr+Ab33shH
	 VacJ4ssqdIlmVTrEXWofRbcItQn0xptx4cWyzPmcLd+q1LlXEpNxD/RIwQV6JgfR4yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448229;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QySTDW+xI/m/qoz/SiDoLT6Pfbq5NtPqfVZLZLqw+Js=;
	b=XGEqpj6aLNduVhLPOo9jBuvDtK+aZOYacbuqnO9+OACmzjCCYv6k3ay6pzxktFlPwlEA
	 GLO9XCbg3tSSbOuCDzngWTiyz6fpiYEvLUs/fzTwYItImmwb/1YlYtl8xU7LZ52/V8nyX
	 CK4RqgfmSIcnFu1mxAt+iUWcYWkI/r9EENCADSx17EbzApgbE3E69kuL4YTWEw8G6BUFW
	 6dA6P3VgjQLewqHZIxvTQrNT/r/g97qq0xhAkknH1QqvouJy2FGkZYvCpsyrgbd002VuS
	 Xd9/q2uesBvPQD77KUmUb9ebeB6ZyiMSChERkTAPzdGmLoFc7za8X8VXNgr7joebSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpXnUa5e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA82606A33B;
	Wed, 16 Dec 2026 19:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpXnUa5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2C931F01562;
	Wed, 16 Dec 2026 19:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448229;
	bh=QySTDW+xI/m/qoz/SiDoLT6Pfbq5NtPqfVZLZLqw+Js=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YpXnUa5eDBjNTGY6S4TM8/tjSUOlV9lexuN6j6WrCoD6JCt7ynjThWY1RG0m/CZTT
	 mls+lj6P4j7N9z28nthUrq5xu6yBV+FvESjX2n0cr95PEr/WxKfTDR49CyO4WZkw14
	 1xvETgXN1F25VwArKGy3e5kaPDhpRukJR2lEw6GV3LXUrSIxg5wy6cdA+NLj1hGbAS
	 OsyLfAEn4ZgYMIwd0G76+JSNOGOVrO5oPj2zst4Cq0L4LxxlUfBsgd9MsOAjfOBX+L
	 XDP7NcrYVaaritpqCXm9hKOc2P4joiIzissnM5dNeWobflzavGJREG0tgwDRgp8iD0
	 ddgcR6sheA1UA==
Date: Wed, 16 Dec 2026 19:10:21 +0000
From: Conor Dooley <conor@kernel.org>
To: Han Gao <rabenda.cn@gmail.com>
Cc: gaohan@iscas.ac.cn, Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>, Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket
 SG2042 and the Pisces board
Message-ID: <20261216-overfed-debatable-3f4f57c57dc8@spud>
References: <20261216-skimmer-blanching-56ef0d77319d@spud>
 <20261216185157.339088-1-rabenda.cn@gmail.com>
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
	protocol="application/pgp-signature"; boundary="KJFX8K4gcVpBeiw3"
Content-Disposition: inline
In-Reply-To: <20261216185157.339088-1-rabenda.cn@gmail.com>

--KJFX8K4gcVpBeiw3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 02:51:55AM +0800, Han Gao wrote:
> On Wed, 16 Dec 2026 18:16:55 +0000 Conor Dooley <conor@kernel.org> wrote:
>=20
> > On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> > > From: Han Gao <gaohan@iscas.ac.cn>
> > >=20
> > > Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> > > a dual-socket SG2042 board from Sophgo.
> > >=20
> > > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > > ---
> > >  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
> > >  1 file changed, 6 insertions(+)
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml=
 b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > > index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fede=
eec4fcc367fa1e017d8 100644
> > > --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > > +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > > @@ -50,6 +50,12 @@ properties:
> > >                - sophgo,sg2042-evb-v1
> > >                - sophgo,sg2042-evb-v2
> > >            - const: sophgo,sg2042
> > > +      - description: Boards with two SG2042 sockets
> > > +        items:
> > > +          - enum:
> > > +              - sophgo,sg2042-pisces
> >=20
> > > +          - const: sophgo,sg2042-dual
> >=20
> > Does this actually serve a purpose? What will ever consume it?
>=20
> opensbi needs to consume this node.
> In dual sockets, the time is not synchronized, so opensbi must handle mti=
me.

Please provide that explanation in the commit message.
pw-bot: changes-requested

Thanks,
Conor.

>=20
> >=20
> > > +          - const: sophgo,sg2042
> > >        - items:
> > >            - enum:
> > >                - sophgo,srd3-10
> > >=20
> > > --=20
> > > 2.47.3
> > >=20
> > >=20
> >=20
>=20
> Sent using hkml (https://github.com/sjp38/hackermail)
>=20

--KJFX8K4gcVpBeiw3
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLiHQAKCRB4tDGHoIJi
0oaoAP9SQCME03OJpFQ6TRFDa1qQb0ObV/kkCp7WyoG3ecuSngD/RW+iVn/iD1Ux
mKV3hQaPPN8XkaDEjxinamuqBUw5MQE=
=mbD9
-----END PGP SIGNATURE-----

--KJFX8K4gcVpBeiw3--
