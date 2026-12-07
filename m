Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610382;
	b=yOMhraFuvJlae3fh8RwZzXTWnOxSSOgypzVDyC/+jSvJ4tIZxSCq1p7vg8bK6gyl8pNt
	 5tXH00Naa0W/JHa7HREJKoJCo5yczG0wlgz0uWrGLH7wwWmjCWs3lMVwP93h1MF0Xr6jO
	 cttZOazVINoghcWHw8r2szKyB2EN9E8V2g5Yd8Cm/UsMaAUnI0KsPVWwzDs0KoXRMACnu
	 DVSkyRRQwL+bY7a6xfDeUaLOX1nDRh0YEHrR1WqSzzsRFAkwgcrL9nI9M0YC57W1aNVl7
	 Kdhylfq9uGivb0f7alKpo8OHcrqxhcWtN0gwBo8Rz1fxTfN1b2wnyTOhRvEmqr7rysQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aIWw717vS57/rrrnnhgPPTrAus7sQ3YEugW41BypqeQ=;
	b=sKor+2At4UDj/X3aqLe8WOtK7WOGhG+3dNfKqEIUxwKTTlii9gyxIBPgExryfD4n63SZ
	 rTYB3obzltHqyx06EeVfrBk3xn6UkKb4WxHThQc1f3cqRygShy9AR6PdkHIKc9MecIje4
	 Mg/r4PlsGMHvBwdJoteEXoAhGemjCvfrGjV8mzfAjJnlCbs8IrbCI44LQ+OofBfvotk0/
	 lOEoKdRKxeVVcizHWua+Vwd7jRdGwh8aNeVY1s0yWFqwIXu4j8/IPbyUmAa2KbItxGXXN
	 xOE1dl8QCSraOR16VLJvFjtS3hMo4YQ1jXpMhQebvKkviLpuYM51b8c4kVh77EQaNRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3LIgxAk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA2D606A31F;
	Mon,  7 Dec 2026 02:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3LIgxAk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DA01F0093B;
	Mon,  7 Dec 2026 02:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610381;
	bh=aIWw717vS57/rrrnnhgPPTrAus7sQ3YEugW41BypqeQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3LIgxAklCFEnue/0jMVoIuOzVHpP1mQq5lQSJC8Aee6APcnNfvmz9YcFLo6BB86X
	 6ExfEnUlletatqOLgXSM3ZA5LS9CJ+adb+pX8kiB+VLNhfDCt8xnh6SXt89RMLhzHZ
	 zBTiedGCCagQ/Uj/t5+F8n3p/NotO/TZGXQTVp2fGy812nxRyL9afhRT3XO6CC1leb
	 cdLWdo07ncnSVTyIT8yhfnTsEPawAcE+qDqIWkVoa2gwuKUbNCdS0wyvlxa6FGlpa0
	 s7UVzpdnpXzOqOGasV3KwYzeV78tDTxj2ceEDN9B36gQiAG2Xwl4lHesZ9ZlHk+bhO
	 yzlFHUkjagKmA==
Message-ID: <sashiko-outbox-253126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 9/9] interconnect: remove icc_sync_state() callback
 from all drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-9-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-9-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:26:21 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] interconnect: removing sync_state breaks child exynos and
  imx8mq providers
- [Low] interconnect: data race on drv->sync_state via
  dev_set_drv_sync_state()
--

commit 15bd43fa953bef94731727cb85073a0a1d5d8d7f
Author: Brian Masney <bmasney@redhat.com>

interconnect: remove icc_sync_state() callback from all drivers

This commit removes the .sync_state =3D icc_sync_state callback from 45
interconnect platform drivers, relying on icc_provider_register() to
configure dev_shared_sync_state() for all providers.

> diff --git a/drivers/interconnect/imx/imx8mq.c b/drivers/interconnect/imx=
/imx8mq.c
> index 6aa4f06b46764..280dc05565c85 100644
> --- a/drivers/interconnect/imx/imx8mq.c
> +++ b/drivers/interconnect/imx/imx8mq.c
> @@ -90,7 +90,6 @@ static struct platform_driver imx8mq_icc_driver =3D {
>  	.remove =3D imx_icc_unregister,
>  	.driver =3D {
>  		.name =3D "imx8mq-interconnect",
> -		.sync_state =3D icc_sync_state,
>  	},
>  };
> =20

[Severity: High]
Does removing .sync_state here (and in drivers/interconnect/samsung/exynos.=
c)
prevent icc_sync_state() from ever running on i.MX8MQ and Exynos4x12?

Unlike the Qualcomm and MediaTek drivers, imx_icc_register() and
exynos_generic_icc_probe() bind to child platform devices while setting
provider->dev to the parent devfreq device (imx-bus or exynos-bus).

Neither imx_bus_platdrv nor exynos_bus_platdrv sets .driver.sync_state
statically, and drivers/devfreq/ initializes before drivers/interconnect/ in
drivers/Makefile.  The parent devfreq devices therefore finish really_probe=
()
and device_links_driver_bound() before the child interconnect drivers probe.

Because dev_has_sync_state() is false at parent bind time, really_probe()
skips creating state_synced and __device_links_supplier_defer_sync() skips
adding the parent to deferred_sync.  dev_set_drv_sync_state() in
icc_provider_register() only mutates driver->sync_state retroactively.

When all DT consumers are disabled or already bound (such as bus_leftbus on
Exynos4x12 or noc on i.MX8MQ), dev_shared_sync_state() is never called for
that provider.  The global synced_state stays false permanently, which on
Exynos4x12 leaves bus devfreq minimum-frequency votes pinned at INT_MAX.

[ ... ]

> diff --git a/drivers/interconnect/qcom/sm8550.c b/drivers/interconnect/qc=
om/sm8550.c
> index 535097eab5377..a2aa2ed61bbcb 100644
> --- a/drivers/interconnect/qcom/sm8550.c
> +++ b/drivers/interconnect/qcom/sm8550.c
> @@ -1593,7 +1593,6 @@ static struct platform_driver qnoc_driver =3D {
>  	.driver =3D {
>  		.name =3D "qnoc-sm8550",
>  		.of_match_table =3D qnoc_of_match,
> -		.sync_state =3D icc_sync_state,
>  	},
>  };
> =20

[Severity: Low]
Does removing the static .sync_state initializer across these drivers expose
a data race on drv->sync_state in dev_set_drv_sync_state()?

Before this patch, drv->sync_state was statically initialized to
icc_sync_state, so dev_set_drv_sync_state() returned -EBUSY without writing.
Now drv->sync_state starts as NULL and icc_provider_register() writes it
with a plain store during probe, holding only device_lock(dev):

CPU0                            CPU1
really_probe(dev1)
  device_set_driver(dev1, drv)
  qcom_icc_rpmh_probe(dev1)
    icc_provider_register()
      dev_set_drv_sync_state()
        drv->sync_state =3D fn;   device_links_driver_bound(consumer)
                                  ...
                                    dev_has_sync_state(dev1)
                                      if (drv && drv->sync_state)
                                        <-- data race

A similar race happens between concurrent sibling probes sharing qnoc_driver
(or with dev_sync_state() on an already-probed sibling), triggering KCSAN
reports and permitting compiler load/store tearing on drv->sync_state.

Updating drv->sync_state with try_cmpxchg() in dev_set_drv_sync_state() and
pairing it with READ_ONCE(drv->sync_state) in dev_has_sync_state() and
dev_sync_state() would fix the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D9
