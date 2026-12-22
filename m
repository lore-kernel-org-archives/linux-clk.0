Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922155;
	b=df5i1X4mTQZq3klTSOj+rTK/Vz5UspBApxDmhyLocBJ8s9f9aO1miRCwndHdXtrSuJ+B
	 D3lM+K1QC+Nxaaq45LHKlMQnkDBISREGopmm0fxMDQbkbVDkUt18c4Mj0+KJ9xaAzHZyW
	 vJhfyc64ClLLM6mmQQtpQUQhAO9aPMUnMB2b0hHEafFGtV7rnpAOWL8ugQCiEsDsWy3+r
	 1ZQYxmGgO08oCNUF9Xwpjqv+SqpxD+9Ss87mSlqOr9q3rXC7DBVvf/s2qA/8UeyRDIgjQ
	 SNin53RkxT0PNfVR1ka2V87Ll1s5LmGu0Fu9eHDC5E899x3Uq1L8Zvv+9RUmLKMY8/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922155;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iUAI+qeMStiAlegE+w5FTrHTdFJWEbDP1APmK4+pKCg=;
	b=GwXMNyldS89vDndhGH7HZpA7efy99zenfDAUDHNHtVBuPWI3gEwo80QPAEX3kP5+mhgX
	 AdNhYa6utcTsPDnliocr0LrVYFLOLStuIPDYfONPEweCryykyHcbfd3GB9BPjvzgoljIm
	 lf7Dm9/6m4CJzDT2iGdM/1MnKs7Jbd9oRfg2EnIXCLFZnsO3cvIX3RPz6p18OeUsZw0fI
	 uK2CP9uB0thcpdo8dbAMIBqWqr200o71DpTniZINkbsV07hi8mdITfnSHvx1ZLI38IC86
	 //SoYRH9NR+HXnH2Z99H2Ky+vc+sezPiOu0FGvBK4zSwKUIXQUq4LuMMnxWez6NAe+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnT5F6KW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D692E606A334
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 06:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnT5F6KW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3B41F000E8
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 06:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922155;
	bh=iUAI+qeMStiAlegE+w5FTrHTdFJWEbDP1APmK4+pKCg=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=PnT5F6KWzm0A8evNdznZqxvjYltAMEhVNbuXoB1yhRMowTJKViMsSYxM0fxkNCBM+
	 qD6hpcKQMA7iO9ho+Qw4pEcJLvR7YTy1Ygyzrd1mZgDjT/Pj0/ueUQxJPLhuYT+IwH
	 /DtGS7u2Z6RmVzM04Qkgn/6dmVTj0calNzfmGGG+a18O5EXBtdHtCMwyA68+tOAecW
	 OZdLRQrYiSxmwBSyuEIIffc0fhHmEmsF88vYMNn9SvM22970FYnPw+Y21W6U1DHfj4
	 MGCIlrMEMUUUL3SEvlaD80Na2zXJtXgErAgZKjJ3DfvV1BSSWhrQoMNVABSgnK6Ipi
	 CzmqEwiS40/6A==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5a49171e3so221861e87.3
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 22:49:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGox/lcoCQv54fLMbvofTUfmYbTbJ29X5yNZyJKkHLJvZD6NSMoQnY36nH3JVK2z6xaY1wHocbL0/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAPSgNBjUyx1C8YDcx+LLoXgWBff9O+EZfAkjDYeBGxoOsv3na
	C0MRSzArjmw0TjZnVZeHLX7Py/ISxnd33nIZfOsqOoZUHbXGyutCsffaWTrewo1gdY9TkhdGQaM
	JArppCtq20GVfTHtKFh8Xy8F0jrQ4vEc=
X-Received: by 2002:a05:6512:4017:b0:5c5:6d79:7a6 with SMTP id
 2adb3069b0e04-5c5a3cfdcf3mr242218e87.35.1797922153852; Mon, 21 Dec 2026
 22:49:13 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org> <ayjgGTXc-0aznhDa@monoceros>
In-Reply-To: <ayjgGTXc-0aznhDa@monoceros>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 22 Dec 2026 14:49:00 +0800
X-Gmail-Original-Message-ID: <CAGb2v64pxzWX9Rt1HY=9=g35c1H6z8q3o1YD+L3SHcrWoGpYGQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhHT4x862QejXeAOXXX3-cDDz21B2N8ZuwN6DQ1sRSWUmdC4tI6NiOSc0
Message-ID: <CAGb2v64pxzWX9Rt1HY=9=g35c1H6z8q3o1YD+L3SHcrWoGpYGQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, 
	linux-clk@vger.kernel.org, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 4:20=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> Hello,
>
> On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> > +#include <linux/mod_devicetable.h>
> > +[...]
> > +#include <linux/platform_device.h>
>
> Please don't include <linux/mod_devicetable.h> as that introduces many
> definitions (and thus build dependencies) that you don't need in this
> driver. <linux/platform_device.h> already provides of_device_id, so you
> can just drop <linux/mod_devicetable.h>.
>
> > [...]
> > +static const struct of_device_id sun60i_msi_lite_of_match[] =3D {
> > +     { .compatible =3D "allwinner,sun60i-a733-msi-lite" },
> > +     {}
>
> Most of these structs use { } instead of {}.
>
> > +};
> > +
> > +static struct platform_driver sun60i_msi_lite_driver =3D {
> > +     .probe =3D sun60i_msi_lite_probe,
> > +     .driver =3D {
> > +             .name =3D "sun60i-msi-lite",
> > +             .of_match_table =3D sun60i_msi_lite_of_match,
> > +             /* Power domains cannot be removed if in use. */
>
> Is that something that the subsystem should enforce without every driver
> having to set this flag? Is this a good enough excuse not to have a
> .remove() callback?

I imagine many of the critical subsystems could have this set by default.
clk, pinctrl, reset, pmdomain, regulators, anything that hands out a
reference to a critical resource.


ChenYu

> > +             .suppress_bind_attrs =3D true,
> > +     },
> > +};
> > +builtin_platform_driver(sun60i_msi_lite_driver);
