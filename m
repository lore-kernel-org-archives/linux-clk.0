Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907394;
	b=RnIuTtG0CdUulgKN7JrrFiN4viKo9B422Aiu1XMu973d1lHZQNX+TASsHZuDuuAOVqv0
	 Kb7fBHv9aSJo5ge6rwoMyQHxAH1AICuIv9gJzmGVjArgnRYYUPNVoex2Di86uiHpr2W/T
	 lvbWYC3qM6OAUjQZ8zd5W8z1PS6FpVMnCjSPXPXl63wcc1L1W6APdL8nY4KEV3sRfdbgc
	 cTqlHwbvbLozZZqR35AVVHmxSqgTyAafBJ9KrLxSO9R58qhEUh5nvakVT8ianwsVUkiwG
	 qtletEW2OIuSnFC9HMCyV4Fm9PqOo6I9wtv2c9dZdBYWc7Vhr8SlPEz7EMgU2IadM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907394;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4x5X6VqoK8mLlKXPpqW/M3JYrZEibecAGvZkTsyEV7s=;
	b=PRtOe5V6HQNfHOv16IOfAfVNjQMdatll5nFyJH9xx3V9BInOya7wzEccaFycQ7sFCPoZ
	 WOovQZfPXr/2q3UgTaOTv6qRZXJqglLI6O0epzMPawozLlodA/UN7RdY4RnegMO7BD5Te
	 NTeHqLU5VYiBPK6VKLUKwXT6mZNf5X+gdLrMHi/y+/K32ZzR1tm8KNRS1WIYiRg0iWRR+
	 p/nlG9p0yffWuh+uthTVUkAuYimDdvQmpajZO9ta539Tan3KjJXL0SEZji8IBbRgCrgST
	 FfT1yFBtSbHmMS2EAfTv7Q8VCyJeaeA7Tq7CaAJ3adtaymzdTjSM98FdVZc8V0z7fBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyCTcXP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFEC606A32D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyCTcXP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A34C1F0092B
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907394;
	bh=4x5X6VqoK8mLlKXPpqW/M3JYrZEibecAGvZkTsyEV7s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jyCTcXP2GNYzRSB23QQ6ORkCzp7VwN1nOzKUZkfk5ELi63txXco9iQyqShdLtn5fI
	 GJaQ5tvbcjYqm+M4NyxEnaBvV6gIFqjSnTaDf1LWi3dEAL9RbMUs88t3C4vxc0YPxN
	 cdpOGUu5trnRJ5BqrjBvm5/82Wjt0vUiF4JojcMFAmryDzjiMNAuFRMjNEodbT4eAM
	 7kFl3J0EekbcKTOuXgTcV0OWkeq7plSvvKveXxbM9lrjK8tDJk+mSkvAzvd+uph7SR
	 lltcaMKJkNJi6Ypb77jQqhyeSCXtiHXv+JRKDuF29j91fanQiUHMj/PEYWFMp4Dnk4
	 fSByR8C2mTYjA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0082525edso5669861fa.1
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 04:56:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHSzP3PTBRZX8tR2HfIPcXjZNpCJAjK/y0AgW0RxewCHIVzNMTBBgFmxy6eis4nvZkelldG0uLzLO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrLUwPvkvQ8M1gdLRacbE945PrYByTGSwqUQfPmWf2hYGxYjaT
	ypFDMSoSVb+V+VQ9rPM2Ycx1qeWe4mbbrBpM146YS5O5TKcoB5Ql0951mmLd80XZIv8kJOz1XqE
	U8mObnGHzv37aUX0WF+e7UtBDHGROz6o=
X-Received: by 2002:a05:6512:ba1:b0:5c1:4e30:7632 with SMTP id
 2adb3069b0e04-5c3b4b621a3mr1442527e87.26.1796907393329; Thu, 10 Dec 2026
 04:56:33 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-9-jszhang@kernel.org>
 <sashiko-outbox-250237@kernel.org>
In-Reply-To: <sashiko-outbox-250237@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:56:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLnqUuTyFq8i4r3=xfeYcdDF1Mf5SRw63Jgm7VXoCA0xPg@mail.gmail.com>
X-Gm-Features: Aa3M54q4BPEiFMSEq39K2ny5Aijdo96MtpkNNLyBzZ3cvjHMfZBfVeezGzFgt-s
Message-ID: <CAD++jLnqUuTyFq8i4r3=xfeYcdDF1Mf5SRw63Jgm7VXoCA0xPg@mail.gmail.com>
Subject: Re: [PATCH v4 08/13] pinctrl: berlin: add Synaptics SL2610 pin
 controller support
To: sashiko-reviews@lists.linux.dev
Cc: Jisheng Zhang <jszhang@kernel.org>, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 5:51=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> > +static int sl2610_pinctrl_probe(struct platform_device *pdev)
> > +{
> > +     struct device *dev =3D &pdev->dev;
> > +     const struct berlin_pinctrl_desc *desc =3D
> > +             (void *)platform_get_device_id(pdev)->driver_data;
> > +     struct regmap *regmap;
> > +     int ret;
> > +
> > +     regmap =3D syscon_node_to_regmap(dev->parent->of_node);
> > +     if (IS_ERR(regmap))
> > +             return dev_err_probe(dev, PTR_ERR(regmap), "Failed to get=
 syscon regmap\n");
> > +
> > +     device_set_node(dev, dev_fwnode(dev->parent));
> > +     ret =3D devm_add_action_or_reset(dev, sl2610_pinctrl_clear_node, =
dev);
> > +     if (ret)
> > +             return ret;
>
> [Severity: Medium]
> Can reusing the parent syscon node with device_set_node() and clearing it
> in sl2610_pinctrl_clear_node() misreport the device modalias and race wit=
h
> driver binding to cause a NULL pointer dereference?

Eh seems esoteric.

> > +
> > +     return berlin_pinctrl_probe_regmap(pdev, desc, regmap);
>
> [Severity: Medium]
> When pinconf map allocation fails for these BERLIN_PINCTRLCONF_GROUP
> controllers, does berlin_pinctrl_dt_node_to_map() leak the reserved
> pinctrl_map array and any previously duplicated config arrays?

Look into this one.

> drivers/pinctrl/pinconf-generic.c:pinconf_generic_dump_one() {
>     ...
>                 if (ret =3D=3D -EINVAL || ret =3D=3D -ENOTSUPP)
>                         continue;
>                 if (ret) {
>                         seq_printf(s, "ERROR READING CONFIG SETTING %d ",=
 i);
>                         continue;
>                 }
>     ...
> }
>
> Reading the pinconf-groups debugfs file will therefore print error messag=
es
> for every unsupported generic parameter on SL2610 groups and for all
> parameters on legacy Berlin SoCs.

Who cares.

> > +static struct platform_driver sl2610_pinctrl_driver =3D {
> > +     .probe =3D sl2610_pinctrl_probe,
> > +     .id_table =3D sl2610_pinctrl_ids,
> > +     .driver =3D {
> > +             .name =3D "sl2610-pinctrl",
> > +     },
> > +};
> > +module_platform_driver(sl2610_pinctrl_driver);
>
> [Severity: High]
> Can unloading pinctrl-sl2610 or unbinding its platform device via sysfs
> cause a use-after-free in bound pinctrl consumers?

Just use .suppress_bind_attrs if the module is never meant to
be unloaded after insertion. At least Sashiko will stop
moaning about "unbinding from sysfs".

Yours,
Linus Walleij
