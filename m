Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938356;
	b=htmgJ5ysFbjs0cqxepWGTjpVXQbviq4SU1PjsVAFmS2LOp5SxNx3tgH/42+vRD6whdA3
	 UO70fjBHFsVKTXQ2pmyKLJW4zwG8vm6kW9ccMi3BdLaT4g0aNvtz0r6yOqb8sTywwc0Xk
	 bnDzE9JYw+J6ee1TQsW0EzUJEr5dA4cOkafveEqPBTnfOChP0MEqxO8ANiZFW8CMhIh7w
	 F/C/sARplqINvS48f5zUBOIRf+y3edBAFWwxxNefTg6geF3z3MYF5PhmIGK1rq4bUFO6H
	 phr15d/yW5ZVDLLA+juBtKqAP10vCTe6ungEU8IRCQTkTXpp/X1FQF3Czp3gVJyyduA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
	b=k5nbYI8qJORCm7p7t7eMoJ25hNmWrstoY2Uq6A5lCTC7l5pVBdeG2PJr+blB4HZcUtbZ
	 8lVhePptJ4u7GewG6eCeHoX6f3dqg5J80wAstzxxip58GHqXXOVeNX5iywuvMLeg4gxb8
	 ABV3aKxs5MBEu3I8jqlO/QOLMDF1aW41EqhZZbfvZ0IbUGZWcN2SRDRmEGvzzqaN1oU7R
	 7kERANYDg6Xejb7cV+I/6O7FHm0I0qgsiBJkL5fJIdN5ime8TEmsmHU8QsUTIzzCEB5SA
	 laYtkntqeYQc5KigRWXMxgZWrNQ2wKe4pV0WoOrlAjPcncpcrmozC9YlGQZvaXI/bvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t67r6p31;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FA0606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 21:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t67r6p31
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so250023a12.2
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:32:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938354; cv=none;
        d=google.com; s=arc-20260327;
        b=YNKQGPtsgdv2cWVDmZ4py+9hOi2YcP1fJ5iDtrOFRWXcsJY3NXq/+HnY5uVm5YYvqZ
         z+qlrJexKhSmSZ0n125nbU5yVWSKA6FQfU/W5r3CkwqsP5EE4TntaHlp97cZbxm1Gjiz
         BqGPn5XOW52qbbtq/jrSUSTRsS0vyi8eSLrYgQXrOsvZX48vyiwA8mnA9K4mpQQ2n93T
         dcqkKBvM0j/djZQwzgsXsxOEnwW9z/C5KlmFIPKQhyFbawzoB6UQ+c4oGnvJEZtQRohr
         MQxQVwOpgvshn1hPap4Pmi8I7BGltJ/uDPLe0LCcU2Rg3IjnTj1NqtomocYrvvLVV81L
         S3/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        fh=3vEt61QNJOheRnm9fd3Av6wBGJCAISb+cqsY1Q+5YgY=;
        b=czy7+nUu9iNcuIMhnqUSYx2B1EYDCT/1my4fVBIqFX78Cd3PMKtba+rcRvFhhEwGk6
         h+XnENrF62hJodkawtqow2Wbj1NPSxheupgGPC12aNI1+sUe6xVEi5PslV3jCy1fzMx5
         PjaKuifsQZB/gRbBwSSkkhsPs4ZVT8Tk0uu++0scK2gRX+aKiG8sUtrMqPMlLYBhmUIf
         Rt26KNZ+awjTHJiduuFJiLy20FGhF++vMvm8vWbA+//EIeV2wK9qctaf/k+/Y0eehIZx
         eRXAUSKO+g5NwSOWjH8k+lzTxwma9Si6+LJKR3jmoC6lbC9A29eTXyoV6NjBiM9vjIKU
         3iEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938354; x=1797543154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        b=t67r6p31jVHgsFsg6cII6QATXXfG+AI21d5diBoc7J5Fu3bt/KPDZEKyWkG4QnCyny
         xyj4BYcZWuajKINkcbLItaIUWCcKE9zxxWUy33GOhbHtYE52oDzWfn2B9CYG/tjRtIrc
         feaYwIwn9GujHVDrMyG9lQHYScFh3m/iIgCqWQn+bu17sxnMJIoDapkwzP/KGckeqJmU
         4qM7jMh13a/9OYfgpdsLB/Qpox91nVvNCgypYoQej3IuQJ8Vm2vsQt4zgqXrS3jr5pGK
         V75ljit7UY4F75+nMp5hjgazJFmDvCozYAtF8pbATTcOk3+Cn7z0ohP2Vv09UVm/0qpR
         tQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938354; x=1797543154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        b=KU35XCYYSU7czrE4zX6rmTLK6cc+KlE4wNKEObWK7SeaaMjM8MVFn1y6mghG12SifY
         qnaOcJFG49FmI4RZN1h9oU43NJ1Rpvkws84RUNmWujcawS6bddwy/gJrTXCNQkg4x0rf
         E9Hvb53cc+fM1jJWgfr5MrVR85rtLcKWcLikdBKbLiT6S/TYYHC0oMx2Y3hqtJImwAZv
         QJUYCJH99cLJjacE7w35lyt4DGnUgcUbRhQCCk1PZp2KRBjJb3TEU+4i/BNCBuMFyuLr
         HM/QBBciKdLD71juw0prUhgfmsyJo5NDc2ZRCKrpaszsy/yz7WEbPWfeKxFsNze119Ml
         pHsg==
X-Gm-Message-State: AB4q+uFed2JwKMd3QFnXASx8RRVKsy/Uto3jC8WcN1kApNGeUALlJ4SF
	8au061c/46EJles56apBf0PFgVnD20iBh4dc6sZSHbAcAc3mmmqph1Qs2QmXHkxGtZA+XhdFEpM
	Iq8rn0WFbPjZKS4hD646O1Z+Cmrx//Sbf8g==
X-Gm-Gg: AZFdTZeH69bqmNxQ5s4k6r+TFinYHes/8LWgpnUaoHhSdZmhHOySdKd4JmVxnY7bept
	0/0N4PycfL5mAr3m84MqxTlMEHIxKatrqlpyuvWbsrDyawmiVs6hHTcpYo9qjxrm7JgM/Mn3oYf
	e5o2D3XOgVLcmBw3hfNDFhNw48gX6HzSlyVcQ9R4iWRRltPPvSVMfMd2IBHH1lbulCbNIDcEYIg
	h8oTIAOy2kY07fpg5Vk1LmDU0TJmaYOh3ABlxhWc9bUEVgh0xs2R4Yt1q7zUis4ih8dcHEmkIOx
	JNZJvD4g+kKevhJ8YgFErFi5sjGY0Hejy0vIEiBEYJ/heLla7oJo4cTWoH81hseYjUU0L61F1Ak
	ZqP6a2/NYl08VJrlkYXR986rPGTV7YImOIAQuqemX7O52Jk2I/nFon3uM4Ow/gHWr6IKrtOYJP7
	k/udBSRVOCk+btVdPDl35T1e4uAGuZa9AtvgFN5BWZP9ppdtnFfsllv/1nuNgyq4jdfrqhxNtua
	KzhHKwrENxRQbpgN9c16pT46n9IxSoqyyJybg0T6iZM9tjif1lutRTBvWHx66KHZfXTXkWmtUmr
	+KU7CyNGSg==
X-Received: by 2002:a05:6402:4283:b0:6bb:aaf:5d94 with SMTP id
 4fb4d7f45d1cf-6c16c2e5970mr420212a12.25.1796938354050; Thu, 10 Dec 2026
 13:32:34 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210201648.76083-1-rosenp@gmail.com> <20261210201648.76083-7-rosenp@gmail.com>
 <sashiko-outbox-262039@kernel.org>
In-Reply-To: <sashiko-outbox-262039@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Thu, 10 Dec 2026 13:32:22 -0800
X-Gm-Features: Aa3M54rWSKcCVx0L5KT-XaZbG5I1fjIJlJ_odM4tNRMzie9N8-0RAmLYezaQvgE
Message-ID: <CAKxU2N8Re1oTz45zBo5jzeaBATN65_gN5wf46pg5Hdn1pbQgDg@mail.gmail.com>
Subject: Re: [PATCH v7 6/7] clk: add a driver for the Atheros/Qualcomm ath79
 PLL controller
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: ath79: async probe can cause permanent -EBUSY in
>   ath79_wdt_probe()
yep, and as stated in the commit message, this is already fixed in linux-ne=
xt.
> --
>
> commit 7696ddbdba503334dc3c8d17e7f24d916e900d0a
> Author: Rosen Penev <rosenp@gmail.com>
>
> clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
>
> This commit adds a clock driver in drivers/clk to replace
> arch/mips/ath79/clock.c.  It registers the reference and CPU clocks early
> via CLK_OF_DECLARE_DRIVER(), and registers the remaining clocks from a
> platform driver at arch_initcall.
>
> > diff --git a/drivers/clk/clk-ath79.c b/drivers/clk/clk-ath79.c
> > new file mode 100644
> > index 0000000000000..95a2c4302832a
> > --- /dev/null
> > +++ b/drivers/clk/clk-ath79.c
>
> [ ... ]
>
> > +static struct platform_driver ath79_clk_driver =3D {
> > +     .probe =3D ath79_clk_probe,
> > +     .driver =3D {
> > +             .name =3D "ath79-clk",
> > +             .of_match_table =3D ath79_clk_of_match,
> > +             .suppress_bind_attrs =3D true,
> > +     },
> > +};
> > +
> > +/*
> > + * Register early, so that the DDR and AHB clocks are there before the
> > + * device_initcall drivers that use them probe.
> > + */
> > +static int __init ath79_clk_driver_init(void)
> > +{
> > +     return platform_driver_register(&ath79_clk_driver);
> > +}
> > +arch_initcall(ath79_clk_driver_init);
>
> [Severity: Medium]
> Should ath79_clk_driver set .probe_type =3D PROBE_FORCE_SYNCHRONOUS to av=
oid
> a regression in ath79_wdt_probe() when asynchronous probing is enabled?
>
> ath79_clk_early_init() calls of_clk_add_hw_provider(), which marks the PL=
L
> fwnode initialized (FWNODE_FLAG_INITIALIZED) while no driver is bound yet=
.
> fw_devlink_create_devlink() then skips creating a supplier device link fr=
om
> the watchdog node to the PLL.
>
> With driver_async_probe=3D*, ath79_clk_probe() runs asynchronously and
> ath79_wdt_probe() can execute before ATH79_CLK_AHB is registered:
>
> drivers/watchdog/ath79_wdt.c:ath79_wdt_probe() {
>         if (wdt_base)
>                 return -EBUSY;
>
>         wdt_base =3D devm_platform_ioremap_resource(pdev, 0);
>         if (IS_ERR(wdt_base))
>                 return PTR_ERR(wdt_base);
>
>         wdt_clk =3D devm_clk_get_enabled(&pdev->dev, "wdt");
>         if (IS_ERR(wdt_clk))
>                 return PTR_ERR(wdt_clk);
> }
>
> Previously arch/mips/ath79/clock.c registered ATH79_CLK_AHB early, so
> devm_clk_get_enabled() never returned -EPROBE_DEFER.  When it does, devre=
s
> unmaps the region while leaving the static wdt_base non-NULL, so every
> deferred-probe retry fails permanently with -EBUSY.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201648.76=
083-1-rosenp@gmail.com?part=3D6
