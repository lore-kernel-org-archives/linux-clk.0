Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310682;
	b=x6jGN9Y596kLzzxU7bf7519R6kb31ym6E9DsAmw1niU1itT+MXakndWj415eOLzRRCIZ
	 227DPYyOEw1Yb4Wssk9OSqFpZP7b+4RyiY1AwLgFxyJRUfDBKN0rXrAzhPu1Nud3W7nfN
	 ZxCnVAtPIEUSY302xUq+EZ69VDMDr63F4fhhDtBuvbYXZIBrxDm3+AyA9jAqCSoNuhQE6
	 CC1JzX3mxBMbl8hisW87oHivCjTJikZRMCh6Q0vAZhIxWpuSfjUirqBShY6++kY4HNgLq
	 6tBpHS4jylwDdBCQusHOKcDw8lZhQ0Kkpw1hpdB6rBPevB+fXrvS0NC1XmWE3cvOX3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310682;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=fJXtsqJsg0KtDIgzoCv4AuoZ6pWzV62KP9/46GgGu2w=;
	b=pQOp5sMlE6I7KcCP5myULvMouAJ/Gu1PpOrbMyogmm68ZPcJu2qBZcvOBqmGOJ4DHNpQ
	 cwltxg1KV4mRv2ZOf/hpVhizK3kYzA8y0ygL7yeLbhjJnpy1n8CSgZpPuYy/C+zY2HxUB
	 q1OmNxe/Cc8qc26WEMhtT/sIQmlW1z8dI3dw2GB2z7mLAgZLwnJTL6RUOEir+1VEIWb06
	 r6ILvz4bu52gMFYhEi+HOtgT/R6RkyycaylcI+/TiBwkC4DMUkJ8Osodg6DmYAeikydOd
	 Wn0szFde2c8YDVDJhfehlLa5l9mCwWp6nIAuLjomrZLy+jInzYJkTCif15xuaH87yFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GGbXONsX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08253606A322;
	Thu,  3 Dec 2026 15:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08253606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GGbXONsX
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2804120071A;
	Thu, 03 Dec 2026 16:11:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796310674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fJXtsqJsg0KtDIgzoCv4AuoZ6pWzV62KP9/46GgGu2w=;
	b=GGbXONsXVtkDaJSK3tFmaI5d20bfCEgXleZYm+sogxfHbggtW2mU2+aHQcBw1CNtVcJADS
	QBHOVuXbDbAbf274PreWP8WCbvmhnfEc5gLZfMYlbH1iZ7fKgqqQryOsBW2zEO4pxJK6zq
	xkmFEJ4yQ+oXhMh9mNdeI8Sp7uJ+RslHVNdMeQnE7TTGCyXHvkQF1p77FPaZDe29qDJcaV
	hW6REjJ9Af+NZgE66ND6RWIXZ9VnprNp8lN+kr6tewMvBR1qCyts1ED3UPSCplxaQFGXEb
	qTfPfkAhVeCayrXQKGILjo0ACRAiS0R2Ms4TzQ7AYGXsdH6LJyCByAlP/XTqXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796310674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fJXtsqJsg0KtDIgzoCv4AuoZ6pWzV62KP9/46GgGu2w=;
	b=OU9QbArv8CAW++O6Wlgp4LNGT6qbfw+GVPElv7B/O93eTlMvxBD7VrftfyJ/S6SStugKDJ
	xS39qNvbZNNlqWkBj9109KDl3i2FodjRkxcf61WRjqHJ8ZU2ZdjvwWO89IYPjZdpJ7DpdV
	yUvFfTvrhXytUJNy72dQCppTeExLmvDfo93nMCBaKqtvmaPuuNotbVl0AQB9VLuOa6Sb5O
	I/Q8dljmYVFWo0hPHc8EC8d9t32vdhtN8f4zmu5tXCVZkv2NB2RIrmIeMnVSp7WvlZo2Xl
	desAt2zw4jDdPfQ1gkbpYAh4PRcMyc/8Hk1+sl39eXoWRwzykXIGZHoHmy9/Nw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796310674; a=rsa-sha256;
	cv=none;
	b=HZ2kI04usKe5pYw0rpT0BcYkgoDPCUH74DYPMywEJKo8JydYa5y4ZR6RC7PBrr0KkxaK7k
	/d4dpuhHm9xX3JlrcsI63XoRJd9Qx3aIxtF0LS5MQmpdrc92B57sKJTakr77BpMnlRpAWc
	5CbcM2jcgElBQNITqohzyFstWB2ojkyCDn+NZm3GNd8gQsO5qK2bmKzzd2zekBlXzhbsRj
	51sa+YhS9ENyLO+GMemlCC+d1lej9mMfHG6q2DlIVK45b9hbZ99QY97beg5cRGUsv0cODy
	f5ELhzCt8W78AzXpM1R43pMUKbOuvaZQ5+2ZtvISfvtm5fIY4oQw5nIx3aCEKQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
Message-ID: <28907f7771b114d200baca6dec48d171fe54e0cf.camel@pengutronix.de>
Subject: Re: [PATCH v3 07/13] reset: add Synaptics SL2610 reset controller
 support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jisheng Zhang <jszhang@kernel.org>, Richard GENOUD
	 <richard.genoud@posteo.net>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon	 <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Sebastian Hesselbarth	
 <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, Brian
 Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij	 <linusw@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, 	linux-gpio@vger.kernel.org
Date: Thu, 03 Dec 2026 16:11:14 +0100
In-Reply-To: <axFLENpRAYMS7omd@xhacker>
References: <20261130170352.12853-1-jszhang@kernel.org>
	 <20261130170352.12853-8-jszhang@kernel.org>
	 <cebd31b1-a246-4c58-8a97-f784a0c612dd@posteo.net>
	 <axFLENpRAYMS7omd@xhacker>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Do, 2026-12-03 at 18:57 +0800, Jisheng Zhang wrote:
> On Thu, Dec 03, 2026 at 10:29:02AM +0000, Richard GENOUD wrote:
> > Hi Jisheng,
> >=20
> > Le 30/11/2026 =C3=A0 18:03, Jisheng Zhang a =C3=A9crit=C2=A0:
> > > Support the SoC and MCU reset controls exposed by the SL2610 system
> > > controllers. Match the MFD-created platform devices, use the parent
> > > syscon regmap and register each reset provider against the parent DT =
node.
> > >=20
> > > Handle both pulse resets and sticky resets with assert/deassert contr=
ols.
> > >=20
> > > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > > ---
> > >   drivers/reset/Kconfig        |  13 ++
> > >   drivers/reset/Makefile       |   1 +
> > >   drivers/reset/reset-sl2610.c | 224 ++++++++++++++++++++++++++++++++=
+++
> > >   3 files changed, 238 insertions(+)
> > >   create mode 100644 drivers/reset/reset-sl2610.c
> > >=20
> > > diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> > > index eda9c698a95f..981d3ec29595 100644
> > > --- a/drivers/reset/Kconfig
> > > +++ b/drivers/reset/Kconfig
> > > @@ -358,6 +358,19 @@ config RESET_SUNXI
> > >   	help
> > >   	  This enables the reset driver for Allwinner SoCs.
> > > +config RESET_SL2610
> > > +	tristate "Synaptics SL2610 Reset Driver"
> > > +	depends on ARCH_BERLIN || COMPILE_TEST
> > > +	depends on OF && HAS_IOMEM
> > > +	depends on MFD_SL2610_SYSCON
> > > +	help
> > > +	  Support the reset controllers in the SoC and MCU system control
> > > +	  blocks of Synaptics SL2610 SoCs. Both pulse and sticky reset line=
s
> > > +	  are supported.
> > > +
> > > +	  To compile this driver as a module, choose M here. The module wil=
l
> > > +	  be called reset-sl2610.
> > > +
> > >   config RESET_TENSTORRENT_ATLANTIS
> > >   	tristate "Tenstorrent atlantis reset driver"
> > >   	depends on ARCH_TENSTORRENT || COMPILE_TEST
> > > diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
> > > index 489fafd6bbe3..d28276a4f2ea 100644
> > > --- a/drivers/reset/Makefile
> > > +++ b/drivers/reset/Makefile
> > > @@ -42,6 +42,7 @@ obj-$(CONFIG_RESET_SCMI) +=3D reset-scmi.o
> > >   obj-$(CONFIG_RESET_SIMPLE) +=3D reset-simple.o
> > >   obj-$(CONFIG_RESET_SKY1) +=3D reset-sky1.o
> > >   obj-$(CONFIG_RESET_SKY1_AUDSS) +=3D reset-sky1-audss.o
> > > +obj-$(CONFIG_RESET_SL2610) +=3D reset-sl2610.o
> > >   obj-$(CONFIG_RESET_SOCFPGA) +=3D reset-socfpga.o
> > >   obj-$(CONFIG_RESET_SUNPLUS) +=3D reset-sunplus.o
> > >   obj-$(CONFIG_RESET_SUNXI) +=3D reset-sunxi.o
> > > diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl261=
0.c
> > > new file mode 100644
> > > index 000000000000..dc55a05d29d8
> > > --- /dev/null
> > > +++ b/drivers/reset/reset-sl2610.c
> > > @@ -0,0 +1,224 @@
> > > +// SPDX-License-Identifier: GPL-2.0
> > > +/*
> > > + * Copyright (C) 2026 Synaptics Incorporated
> > > + *
> > > + * Synaptics SL2610 reset driver
> > > + *
> > > + * Author: Jisheng Zhang <jszhang@kernel.org>
> > > + */
> > > +
> >=20
> > [...]
> >=20
> > > +
> > > +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> > > +			       unsigned long id)
> > > +{
> > > +	struct sl2610_reset_priv *priv =3D to_sl2610_reset_priv(rcdev);
> > > +	const struct sl2610_reset_cfg *cfg =3D &priv->cfgs[id];
> > > +
> > > +	if (!cfg->sticky)
> > > +		return -ENOTSUPP;
> >=20
> > Prefer EOPNOTSUPP over ENOTSUPP
>=20
> The reset core use ENOTSUPP, so I follow its style.
>=20
> Hi Philipp,
>=20
> which do you prefer?

I'd prefer ENOTSUPP for consistency.

I'm not against transitioning to EOPNOTSUPP, but that should also
include the reset core, the reset-simple and reset-ti-syscon drivers,
and all callers that depend on the specific error code, such as i2c-
rcar and stmmac.

regards
Philipp
