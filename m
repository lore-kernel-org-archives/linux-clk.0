Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521664;
	b=qbLHxX1dgi137ptPMpq+TW8eWf7Zuq/+cmQML0hUzigGp+EUpqxI+Q6p1wJ54xRTPk69
	 Cy5onSScLOobPtz1z+PVFQsOEgz6RK3SnSfdnuWy3x0q1YGKQYJFHO8JtnY+uyMW52/2t
	 G4h0aBYw+pA5p2GW8lBnWGQK4ckCO+SO5fzHIRpP4EwcRaXWsm5xAaXjz5b/H2MtKOvwm
	 FjETR8MmscxgWgOMaq8URwJDuZgJHLtNw+sHQXayQe60WUP4wUq9qteq8Pm4eU2DALXWt
	 a9z43NHf4nIo/Bp9znz2fQdP8iHeXAZCZELgbjH7lruDY2+6jnx0c5BqcNxlOuy5kwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521664;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=/giMXX6SZI0a01hH0NiRZlxihXX6YQoj2HcS1mVVZmU=;
	b=p4mluoZ+K80KnczKHY8ej/3yP44qNADAF02b2X2Plzsrk3IDRCzSh3q+szZP4Rleti0y
	 8bHojKJjI8/5e3vRmw2LT9oO55Cg71A0VqIWSdIV7a9+C+by2SsdqXSxJnSVCyRzkc9Jf
	 OfyFh278F4SOXs2KUqkedStHrnKTxCW0n2tP31An6tK72qeazoqAcAXxKR+Ysqc3ZM9Xc
	 /PCZAx1N5PraoXDr4hoO0Z7Zht1KjBefFkLdmxOfNY/jzeXIRa09yMoaJ8VIR+BA8Ht37
	 Nc+5OgElUzQjOwtA7cBIUlF7vrSwgnpezm0G5YpVlZaUG15drd+VefYlZT/Kca+pk4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JTPeIPT6;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DE8606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JTPeIPT6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BD2BFC072A4;
	Thu, 17 Dec 2026 15:34:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21181604ED;
	Thu, 17 Dec 2026 15:34:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D88B7103C1126;
	Thu, 17 Dec 2026 16:34:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797521659; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/giMXX6SZI0a01hH0NiRZlxihXX6YQoj2HcS1mVVZmU=;
	b=JTPeIPT6zxZhGyg3xhGrdjNW2FZH1ghCgcNx33lWYRAmnCfJU3wOwSm8a/I/J0HxXYm7dN
	KOZvMgftNW6kZqd7XUstacSQ51hejsoUwtyMqfmJsPJdyP6oJudNmpmyJ2l2rGqoXqQfu4
	NY/bAKXh8Tig3Bd9ZccvHaHJQR+v8B/ezK5Qv0Q/N4zctfBAANuN59SJ76q847uEa2xDQM
	rhcs/HKnQd7WHhiXuTYXxAAhRXjPjYAS1xcjP1Ttdf1aAEpIPUFt0odOtoQcGg6QAfyZIT
	ix9HlYPJQ+/nfG/RVKeVr08rDgEL6VCm6J7g8jj5bW8fUGomdaJg2zk59MFfiw==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: Conor Dooley <conor@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jun Chang <jun.chang@metanoia-comm.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Randolph Sheng-Kai =?UTF-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3 2/4] dt-bindings: clock: add Metanoia MT2824 CFG system
 controller
Date: Thu, 17 Dec 2026 16:34:11 +0100
Message-ID: <65xkUp-qRZaWgZjzGpzh_Q@bootlin.com>
In-Reply-To: <20261216-pretty-mockup-e56c787eaac1@spud>
References:
 <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
 <20261216-mt2824-clk-v3-2-676473df6f0c@bootlin.com>
 <20261216-pretty-mockup-e56c787eaac1@spud>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Wednesday, 16 December 2026 at 19:54:07 CET, Conor Dooley wrote:
> On Wed, Dec 16, 2026 at 11:32:42AM +0100, Beno=C3=AEt Monin wrote:
> > Add the devicetree binding for the MT2824 CFG system controller. The
> > CFG block is shared with non-clock functions, so the node is described
> > as a syscon and exposes the clock gates directly.
> >=20
> > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
> > ---
> >  .../bindings/clock/metanoia,mt2824-cfg.yaml        | 62 ++++++++++++++=
++++++++
> >  .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
> >  2 files changed, 97 insertions(+)
> >=20
> > diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cf=
g.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
> > new file mode 100644
> > index 000000000000..e77da5460de8
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
>                                           ^^^^^
>=20
> > @@ -0,0 +1,62 @@
> > +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/clock/metanoia,mt2824-cfg.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Metanoia MT2824 CFG System Controller
> > +
> > +maintainers:
> > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > +
> > +description:
> > +  The MT2824 CFG block is a shared system controller, containing system
> > +  configuration, clock gates and pin mux registers. The clock gate
>=20
> Probably should not be in clock, given all of the other things that this
> can do. More likely it's mfd.
>=20
Right, it is a multi-function device. I will move it to mfd then.

> Otherwise, looks better than before!
>=20
> pw-bot: changes-requested
>=20
> Thanks,
> Conor.
>=20
[...]

Best regards,
=2D-=20
Beno=C3=AEt


