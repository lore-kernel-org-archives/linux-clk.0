Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134357;
	b=Q9qxHDfyVHs8QHXQyQ9F+KOjmC5/BuQUNOtWR9dM8exXbUpzFmqRXAg+HPJLevXfn3I4
	 krlErW8lXlkgwM9nel8GF+3syDGgoszHzyshNCIzWJJYvjOLC5uR4zJstPsS7SqjC0qKt
	 GWc+Ch2Y92tgskJ3Q2Mjda3YjVAV6l3DU7dXCqyPChFp26A8kEwB8EK0eXxWYQEtqfe+f
	 M1bujfFoXDcIzHmUFvyPMq4NemzNn6H5XX8qG5OQouUn5vrKFmo/5cvGI1vEi0UIDoSj/
	 hLWunhGV/iQJ1oqoZgkfMFThgjD91A5RozvIzBPXmoWbllxHrH6mkN0gbkhExzTofQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wfZ05tcCbdkE2bIP+Bfvj6bXq/wPd3dinx9TXGZE+2s=;
	b=z+/Lc+TJW7AKv+aHGpyltYoe9dCFe8T9hWxAdhhobyv7zwKU+5QYaLIkOkeMpiVn23oi
	 FLeo7vFxsHmfc1mz6pc6T2Ln//EongDV+Rv0ntmjKvpAG43LFMFNpCawWfGgQmCX8rNDc
	 xlZXs19LgpawqftxBwVRO1Ij6plGM7Awyq6VgRGhuV9MqMdFPdY2Zy6LwQBgEzOX72NKn
	 DvuBr+u3k3UokerzbsJL+ibKHokZdZ21eoXP5Aqcyb9GLC3p9zX0MbRIUOd6WY/G0D4d5
	 VP6iREHRX3I6BO78GW6slOSGMlcKUtWH0X06cJZXzFpf3vGKtLemkdcOXjqGM2Rmc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n600WI4r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA188606A32F
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 14:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n600WI4r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E4D1F000C1;
	Tue,  1 Dec 2026 14:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134357;
	bh=wfZ05tcCbdkE2bIP+Bfvj6bXq/wPd3dinx9TXGZE+2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n600WI4rdgA8KwzmXBIhxe1h18jgXXx9qf/AXQFcSMB14MfCHd93LFFsoVttU9oVr
	 1PMkf3VOLXXaHcSVI+Vbs3agMrw2WutE+1b1avlKciWR3R1FMz2Yjtik/gtGqLAYNf
	 6OmDuOm6TFcC3uC/u/79VWUx5gRJVzRqMvUYLU/RtEkbnGCM4bgpva/6A52uPSPW4p
	 8DK5fvhLVwYQ19WBST/a6XP758RklKlIzqgZxnFDp2mx3fK1ky7Wi9AGE4s81vMwcE
	 /PnL8F3q5KcoMP4YTsKlgLG2GlIlRP4vJF0yrENM/Vg6cJwSOxtkFhCT413WnzRNU8
	 BZ+n7xDlPfVrQ==
Message-ID: <sashiko-outbox-243457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] clk: renesas: cpg-mssr: Fix potential stale
 power-domain provider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Xuechen" <202300460064@mail.sdu.edu.cn>
Cc: linux-clk@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261201140209.3318099-2-202300460064@mail.sdu.edu.cn>
References: <20261201140209.3318099-1-202300460064@mail.sdu.edu.cn>
 <20261201140209.3318099-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 14:12:37 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: renesas: cpg-mssr: dangling cpg_mssr_clk_domain on probe
  failure
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [Critical] clk: renesas: cpg-mssr: use-after-free in
  cpg_mssr_genpd_remove() [1]
--

commit 588c002575bfe98f535dae02a9e0a7095b12b576
Author: Tian Xuechen <202300460064@mail.sdu.edu.cn>

clk: renesas: cpg-mssr: Fix potential stale power-domain provider

This commit registers a devres action to remove the OF power-domain
provider on probe failure before the managed PM domain is removed and
freed.

> diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas=
/renesas-cpg-mssr.c
> index 1ed11ce4a04c8..d3b8d9b0387c7 100644
> --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> @@ -670,6 +670,11 @@ void cpg_mssr_detach_dev(struct generic_pm_domain *u=
nused, struct device *dev)
>  		pm_clk_destroy(dev);
>  }
> =20
> +static void cpg_mssr_genpd_del_provider(void *data)
> +{
> +	of_genpd_del_provider(data);
> +}
> +
>  static void cpg_mssr_genpd_remove(void *data)
>  {
>  	pm_genpd_remove(data);

[Severity: Critical]
This problem wasn't introduced by this patch, but can ignoring the return
value of pm_genpd_remove() in cpg_mssr_genpd_remove() [1] cause a
use-after-free on probe failure?

pd is allocated with devm_kzalloc_flex().  If a concurrent consumer has
already attached to the domain before a later step in cpg_mssr_probe()
fails, pm_genpd_remove() returns -EBUSY and leaves genpd linked in
gpd_list and attached to the consumer, while devres proceeds to free pd.

> @@ -708,7 +713,11 @@ static int __init cpg_mssr_add_clk_domain(struct dev=
ice *dev,
> =20
>  	cpg_mssr_clk_domain =3D pd;
> =20
> -	return of_genpd_add_provider_simple(np, genpd);
> +	ret =3D of_genpd_add_provider_simple(np, genpd);
> +	if (ret)
> +		return ret;
> +
> +	return devm_add_action_or_reset(dev, cpg_mssr_genpd_del_provider, np);
>  }

[Severity: Medium]
Does a failure after setting cpg_mssr_clk_domain leave
cpg_mssr_clk_domain pointing to freed memory once devres cleans up pd?

Neither the error paths here nor cpg_mssr_genpd_remove() reset
cpg_mssr_clk_domain to NULL.  On R-Car SoCs, SYSC power domains register
cpg_mssr_attach_dev() as their attach_dev callback independently of the
CPG OF provider:

drivers/pmdomain/renesas/rcar-sysc.c:rcar_sysc_pd_setup() {
	...
		} else {
			genpd->attach_dev =3D cpg_mssr_attach_dev;
			genpd->detach_dev =3D cpg_mssr_detach_dev;
		}
	...
}

When a device in a SYSC power domain probes after cpg_mssr_probe() fails
(for example in cpg_mssr_reset_controller_register()),
cpg_mssr_attach_dev() sees a non-NULL cpg_mssr_clk_domain, skips the
-EPROBE_DEFER check, and dereferences the freed pd in
cpg_mssr_is_pm_clk():

drivers/clk/renesas/renesas-cpg-mssr.c:cpg_mssr_attach_dev() {
	struct cpg_mssr_clk_domain *pd =3D cpg_mssr_clk_domain;
	...
	if (!pd) {
		dev_dbg(dev, "CPG/MSSR clock domain not yet available\n");
		return -EPROBE_DEFER;
	}

	while (!of_parse_phandle_with_args(np, "clocks", "#clock-cells", i,
					   &clkspec)) {
		if (cpg_mssr_is_pm_clk(&clkspec, pd))
			goto found;
	...
}

Resetting cpg_mssr_clk_domain to NULL in cpg_mssr_genpd_remove(), and
assigning cpg_mssr_clk_domain =3D pd only after
of_genpd_add_provider_simple() has initialized pd->genpd.dev.of_node,
would avoid exposing an uninitialized or freed domain.

[1] https://sashiko.dev/#/bug/linux-ce947c8f-8c21-42fe-99aa-b65e21eced3d

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201140209.3318=
099-1-202300460064@mail.sdu.edu.cn?part=3D1
