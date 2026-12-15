Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341784;
	b=UUt/QQOY+LH+64s7/3zv+eCnw72aAx9sgxKVS1S5R6iiiVHmVlogOkptLFSRwb6kn91/
	 PGJ6zk7hdecIPVN0MJhDUcVBftQL1xewX0FzCb/ZVB2ORZGIdwZ4K8KdJOj8qcgZEQpB9
	 0uejusJkmZS6M3u5eUUj3dghcHHH4rLuXFpInkD9pNyEk7afqU5bVWzEvLG3uc8cbAH9m
	 Uz9WIC0+LN9PTuVq4PglOf9ulorEuiYt2WziMEPPRZn8vSSKdOdea7xabDVxh9tYhJ/od
	 NyMBMwnpuBLFBIQbgh/gibPavvxru15JIRi4x/79w5Aga5/BVSQjWfFr1tmUmbp7DkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341784;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=2Tcwh7lVj4/f5Xzq9cYB6fXtfDyqRp0UZlvprhHARPo=;
	b=noXVCYDP76lbLj7Buqicv3llSaazV4Jtw6fOlt6MtkHX8IplrqmvflJc65txnieIaqDe
	 guoXGD2B28BZQLPa8IgljIX23tZN9COhYD0JI/SzFLGISe01cReGgW2fLXiyXkdpcE6Nv
	 nrK3fIsdlVqqy31Z6ZPO6ICCf7LZfVZoMVqzry4U/ghIrXXWXfvAaqKNds2utMMIw4GxK
	 jMoLxbK3yg2yEUUsIJQXLnh7eI5L2DjzkMNGSup3Ac7bLwt/vI6Yg9AvxrjMpHSo+LoFq
	 9j1EyMq5hIE4noj9/qb48Skaqt+xbNXUa3o0l+RuXKIope/oUneW2sgSD2wtlsMMl6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zAn8gZ8c;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338D3606A329
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338D3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zAn8gZ8c
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0A493C08CBD;
	Tue, 15 Dec 2026 13:36:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 534B960080;
	Tue, 15 Dec 2026 13:36:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 90308103C1BAB;
	Tue, 15 Dec 2026 14:36:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797341776; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2Tcwh7lVj4/f5Xzq9cYB6fXtfDyqRp0UZlvprhHARPo=;
	b=zAn8gZ8cDlRi+iprOkqiJvDGVOv5jPIX1f6CDeaKSAqn+AA+QUSOKrZY+pJN0KqAmmLEPs
	+WaoygmhiNlN6WO5JOoqo+Vqo11A6iqJDFJe/z82jJyZoKNmF3LE4iyfq2TAIe+Hvd5Aq+
	w4VqovqGgt+p9iRdkN0MMc9M2tol9N15IHL75HRrTYqdXSlwIkAHOJdRjEGQG/ao+ooPwt
	cTrF3sGfalkQPOBYn7uOTz7FAaiLxJAjCCxwRBMId6TrDP2EMImAe6xxuZC/zfZCothTiV
	9NoiIJZzw28bKa6jBxAfTOKBH8N/efOEctMFkJ4LWsvInjjttGO1m/DB8M3KMA==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject: Re: [PATCH v2 3/4] clk: metanoia: add MT2824 PLL driver
Date: Tue, 15 Dec 2026 14:36:14 +0100
Message-ID: <zW9OJuGQT2W71_DGKbjbBA@bootlin.com>
In-Reply-To: <sashiko-outbox-268931@kernel.org>
References:
 <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
 <20261214-mt2824-clk-v2-3-ef58d51270ff@bootlin.com>
 <sashiko-outbox-268931@kernel.org>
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

On Monday, 14 December 2026 at 16:50:50 CET, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] clk: metanoia/ inserted out of lexicographical order in
>   drivers/clk/Makefile
> - [Low] clk: metanoia: mt2824_pll_recalc_rate() drops remainder before
>   DSM addition
> --
>=20
> commit 1e5be472718ce7d9e9d7fcac91345ab3e69828af
> Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
>=20
> clk: metanoia: add MT2824 PLL driver
>=20
> This commit adds the read-only PLL clock provider driver for the Metanoia
> MT2824 SoC, reporting pclk, pclk/2, pclk/4, and pll-out3 rates from
> hardware registers.
>=20
> > diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> > index 52d138d4ffc88..c42ca55035cc1 100644
> > --- a/drivers/clk/Makefile
> > +++ b/drivers/clk/Makefile
> > @@ -142,6 +142,7 @@ obj-y					+=3D imx/
> >  obj-y					+=3D ingenic/
> >  obj-y					+=3D keystone/
> >  obj-y					+=3D mediatek/
> > +obj-y					+=3D metanoia/
> >  obj-$(CONFIG_ARCH_MESON)		+=3D meson/
> >  obj-y					+=3D microchip/
> >  ifeq ($(CONFIG_COMMON_CLK), y)
>=20
> [Severity: Low]
> Should metanoia/ go after meson/ here?  This section of drivers/clk/Makef=
ile
> asks to stay sorted lexicographically by directory path name.
>=20
Ok I will fix that (letters are hard...)

> [ ... ]
>=20
> > diff --git a/drivers/clk/metanoia/clk-mt2824-pll.c b/drivers/clk/metano=
ia/clk-mt2824-pll.c
> > new file mode 100644
> > index 0000000000000..108216babbb70
> > --- /dev/null
> > +++ b/drivers/clk/metanoia/clk-mt2824-pll.c
>=20
> [ ... ]
>=20
> > +static unsigned long mt2824_pll_recalc_rate(struct clk_hw *hw,
> > +					    unsigned long parent_rate)
> > +{
>=20
> [ ... ]
>=20
> > +	fvco =3D div_u64((u64)parent_rate * fbdiv, refdiv);
> > +
> > +	if (FIELD_GET(MT2824_PLL_DSMEN, cr1)) {
> > +		u32 frac =3D FIELD_GET(MT2824_PLL_FRAC_MASK, cr2);
> > +
> > +		fvco +=3D div_u64((u64)parent_rate * frac, refdiv << 24);
> > +	}
>=20
> [Severity: Low]
> Can truncating these two divisions separately under-report fvco by 1 Hz?
>=20
> When MT2824_PLL_DSMEN is enabled with refdiv > 1, the remainders dropped =
by
> the integer and fractional divisions can add up to 1 Hz, propagating into
> the output rate.  For example, parent_rate =3D 25 MHz, refdiv =3D 3,
> fbdiv =3D 100, frac =3D 0x800000 yields 837499999 Hz instead of 837500000=
 Hz.
>=20
> Capturing the first remainder with div_u64_rem() and adding (u64)rem << 24
> to the fractional dividend avoids the precision loss.
>=20
Good point, I will handle the remainder of the first division.

Best regards,
=2D-=20
Beno=C3=AEt



