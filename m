Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609515;
	b=2eZ4sGvuQSgYEmOrsaVkinKiLcdUBbDx8K+jvp60dlKzOtspMG4xSRt8aB+ZSpfkangh
	 hvWD3HHgffxg2gLIg+s1w68xeHAMAmWHZljurIJEUMOwnQ6Dhm9CMdtPjC3RHWPgPA9nP
	 TWwFrxG+NxXcEX9mRTWJtSUwTnP9kKiVQKxagrdt0vGAcT2YYk2gFnRDp2v/rZAiV+NFg
	 Ohd9uDvknnFVYLaeJynutsutEZmblyPM/NG/WJQgY1RVK093qt4cuOzCt650DRX7XqvLg
	 Rwb0A4/7HVtJWy2Rs4rQI6hrBucAB4gqfz2bD2c3Gi1FK29EeAew7JLeaxkeuzct+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Le3UhLDed3YDEabh7W6T73ZLi3kDZdsxISlUbJeOGHo=;
	b=tc8+ukSpcWWT+l/YvGThIzETj3bVYbToeHvSLmsYqjD08ewQSb1x966IbPMwYTMB2LpA
	 Z2BpHLeiFfIJdmneuawl87o9ueKMaXLFWMn+DQlUHomkQn+igd7HRhgcRjctGW7C2TIg9
	 nEOGK5sNyohQ7gF2sL6PBvUu3AMsDNscClmdvj3I67InueYl0zmAtEJ8CNWn1TNUS3TXd
	 asz540HdYkRFHzsk1be2WgDT1kBtwpP0eTCgd8SjyW0qqRM1rQFcvvSXWyvVDMQjxQzqg
	 IRBExUozyExghHBnTu8KpA4E3kPnolICw74MjqPIFjSW4FnmK4CcG4EXbzySzkm2qXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feOX8+RB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1401C606A31F;
	Mon,  7 Dec 2026 02:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feOX8+RB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4B281F00936;
	Mon,  7 Dec 2026 02:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609514;
	bh=Le3UhLDed3YDEabh7W6T73ZLi3kDZdsxISlUbJeOGHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=feOX8+RBsutQA0A8M0D6VE6fGUPxxh6EDx191xL2saBDcTt23k21wryhh/8m0FJ0+
	 nR9CBEL0kX9e3aqipT0l+pZCKz0XVTiP95R/PJ9ELSRT//YmqQxEUA8UjJeVlXdwnD
	 qIvySOXYBuOIp89NDn5QeNW53JQRzRrpl16+zB+8aCm32/DDJdE082euD7Ieyz+1l8
	 xL8zFT2bHvHi8318zWYyIC/xethoEl1A6dzs0RJWAPPJdMHShnjskn4aYNgLxjhN+2
	 GQRA+1D4Mul1vCvPNSB/hlGKHJSLq3TBZhxjCuSdm2RK58vjfC8KhcMgk0KkJPJLN6
	 eFDtbt9p6BvUQ==
Message-ID: <sashiko-outbox-253110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state
 instead of genpd_sync_state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:11:54 +0000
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
- [High] pmdomain: undefined genpd_sync_state() when
  PM_GENERIC_DOMAINS=3Dy and OF=3Dn
--

commit e362e2a3e463b8cf491884e7976cf47092234934
Author: Brian Masney <bmasney@redhat.com>

pmdomain: core: use dev_shared_sync_state instead of genpd_sync_state

This commit updates of_genpd_add_provider_simple() and
of_genpd_add_provider_onecell() to register dev_shared_sync_state() as the
driver sync_state callback instead of genpd_sync_state().

> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df5..737ee89f849bf 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>  		genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>  		device_set_node(&genpd->dev, fwnode);
>  	} else {
> -		dev_set_drv_sync_state(dev, genpd_sync_state);
> +		dev_set_drv_sync_state(dev, dev_shared_sync_state);
>  	}
> =20
>  	put_device(dev);

[Severity: High]
Does dev_shared_sync_state() cause a link failure for genpd_sync_state()
when CONFIG_PM_GENERIC_DOMAINS=3Dy and CONFIG_OF=3Dn?

In drivers/base/core.c, dev_shared_sync_state() calls genpd_sync_state()
under CONFIG_PM_GENERIC_DOMAINS, matching the prototype in
include/linux/pm_domain.h.  However, genpd_sync_state() in
drivers/pmdomain/core.c is only compiled under CONFIG_PM_GENERIC_DOMAINS_OF.

On non-OF builds that select PM_GENERIC_DOMAINS (such as x86_64 with
CONFIG_DRM_AMD_ISP=3Dy), vmlinux fails to link with an undefined reference
to genpd_sync_state.

This was introduced earlier in this series by commit "pmdomain: core:
export genpd_sync_state()" and commit "driver: core: add
dev_shared_sync_state()".

Guarding the prototype in include/linux/pm_domain.h and the call in
dev_shared_sync_state() with CONFIG_PM_GENERIC_DOMAINS_OF should fix the
build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D7
