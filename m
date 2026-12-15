Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354192;
	b=o8XQtUVw4h8wOnEtv5/DmZRxfRXgMS5uaMOl8DzWxYsRL8c4jLV2ZUxlIWhy8juAz13d
	 qzWAeIPYcvMMjGNn0kRsZUUP+CjBjxzsCmoRoiGRa7eKUYeKnfuD/R0XfHJYvcEdvo0zf
	 xnJQogvAa4UW3ks/Mlmv11Ii3aPgftVmRHVH6QsOHQ+i48tjOl4JEF2DpxzdE+jVoAioZ
	 tzji0o7UQkMJWva0tC9g1S9VkLulfHtk5j5/Rp9fO/DHrRTu0uVlTTq4MBHcHYxTtrLHR
	 /UlUfzP3+xJkrN8QB7TQOOyytR3npx8bTIdN8BBW8F7ONDIomx5Apol4pSFbSags2aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JbzM2IrsxUMZFkOo5TqaZcXAa/HzqJO0QLDZcYtwIa0=;
	b=rCJqn6xQXSd6GxCewCzN8XsI9nF1QW51r7wOzZvU3kyRoiwsb9f5NH8U8cHaX4kTS63W
	 XHDrJE8lfaUyxViwD3QzQAsFUNdbZUYgUSn09wFmyy+Q2PokmubW/p5GsozAGeOQF5i26
	 ebziqIwtuYVPqgY/wK6bAjSpKxe0J8UOe198hrceAuqJqYUFFFmrjsDmibS31ne5jPj8t
	 LzodmxjbOPewPe+CGdCmBrzY6UrdilbjCmiE/f/L4bCcHVpRFb8rQVqCt/6wVsE3Ce2T4
	 9FWHogSg/6/sWlaE4K8GBv372QBsHKqOQwrb25r5MOG7NPRdUCiFquc8mEfx/hJAZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWLOKrMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21A4606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWLOKrMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94B61F00936;
	Tue, 15 Dec 2026 17:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354191;
	bh=JbzM2IrsxUMZFkOo5TqaZcXAa/HzqJO0QLDZcYtwIa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kWLOKrMItPkWvPQqsw5+49pzBoLHv7iOed1JftLuhQtEqFRm7tbKS/MlOufg/VNMe
	 Rr+VBFYMG9uzem1xm0u3aXu8Ahvlycvfxg/L+EePVniQaPNw+Nno14EMWyK2vBUV7p
	 0W41W3mukCPmxyakcZd7q8N2VWhqtgOE+AyFeFuoGY2p7FDWirKbajUE3Naf7NutUv
	 BhQkcnsYNONP5p9pRWuQHbUSNk1gS9tJN6w+g/zpoY02KhwSyeSXd3RZbmpELlOQan
	 1zah6kTumop9wjlrqU9BsFe8vcv2mgiFFM7cBMaOsw7GEBAADuN2HNyTfyqCXTbvaQ
	 JWXzHXDalCS5g==
Message-ID: <sashiko-outbox-271128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: ti: omap5: Put the clocks used for the DPLL setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261215165546.3025356-1-oss.patchbox@gmail.com>
References: <20261215165546.3025356-1-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:03:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: ti: omap5xxx_dt_clk_init() passes unchecked ERR_PTR to
  clk_put()
--

commit ce3900f7a89cd9d8470e0cd2a97ea266d921984c
Author: Yuho Choi <oss.patchbox@gmail.com>

clk: ti: omap5: Put the clocks used for the DPLL setup

This commit adds clk_put() calls in omap5xxx_dt_clk_init() to release the
seven clocks obtained via clk_get_sys() during ABE and USB DPLL setup.

> diff --git a/drivers/clk/ti/clk-54xx.c b/drivers/clk/ti/clk-54xx.c
> index 74dfd5823f835..06e884d31b5b2 100644
> --- a/drivers/clk/ti/clk-54xx.c
> +++ b/drivers/clk/ti/clk-54xx.c

[ ... ]

> @@ -631,26 +632,32 @@ int __init omap5xxx_dt_clk_init(void)
>  	abe_dpll_byp =3D clk_get_sys(NULL, "abe_dpll_bypass_clk_mux");
>  	if (!rc)
>  		rc =3D clk_set_parent(abe_dpll_byp, sys_32k_ck);
> +	clk_put(abe_dpll_byp);
> +	clk_put(sys_32k_ck);
> =20
>  	abe_dpll =3D clk_get_sys(NULL, "dpll_abe_ck");
>  	if (!rc)
>  		rc =3D clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ);
> +	clk_put(abe_dpll);
>  	if (rc)
>  		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
> =20
>  	abe_dpll =3D clk_get_sys(NULL, "dpll_abe_m2x2_ck");
>  	if (!rc)
>  		rc =3D clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ * 2);
> +	clk_put(abe_dpll);

[Severity: Low]
Can these clk_put() calls pass an ERR_PTR to __clk_put()?

clk_get_sys() returns ERR_PTR(-ENOENT) if a clock is not registered.  When
an earlier step fails (rc !=3D 0), clk_set_parent() and clk_set_rate() are
skipped, so an error pointer from clk_get_sys() flows straight into
clk_put() and triggers WARN_ON_ONCE(IS_ERR(clk)) in __clk_put().

Checking IS_ERR() on each clk_get_sys() return value before using or putting
it (and only doing the rc-gated lookups when !rc) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215165546.3025=
356-1-oss.patchbox@gmail.com?part=3D1
