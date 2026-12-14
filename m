Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260660;
	b=mV3yxNKwGU1C7oqASIXAgExuEIxPPIZU0YG3PqLIjbs/cxSIe7FzSk+2QimwY9mO7jDa
	 AChb+3hgM7z/8ewf1s4C3YaM7XEBbMK2z6tjq6XMpB9hhO9LUG+lcidrWSLIMVjwu08i2
	 8m5n//2C3OtEHvx3TPc4QTbIrqiTLx3vIOmH6zYN3nRvMBHhN4rJmf3vTMFT7A1ZYg5R0
	 +B7Uv4idzhSSliuRtoyB5FuMvGA4oZJVN3h1tP3PEqSMiaDzPvGD7O2GcEqf0pIj55eH1
	 DtNPOZbepTjy0whajpN5VhPpwsyoTtfk8Fb4CU7k6gi4wTD/QLm8OIO+KIprimfbTFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zjSpzP9mEECaN2QeiL5Sbvu/75m/PGkYWGb5s879dl4=;
	b=N8Oa9VJT6VIUdhiv2kaVKQBt3cCI4GMADOTQLaDrr2BITERaE0g8LAhoqjxXyFKQxZ+6
	 sAJSzFa7iXD0mHSkfuk+zsa4wZNw21gvykKcBkGFx0EbkGoXcYoE2RuYyD+kYaLG/1pSi
	 gIGi374dcD3rM37Z/UfLTGeA1AIREMaTfFBacq0KOM9zTCYTRfo6LFZP2XyAODPfFf/mG
	 joP+SPsTfiRWnVyQ2xtIWumPpQ5w/2m90S+9pTPwzmrsa9xEdz04sEUlsjWZ28aVYd8p6
	 PWEjMFzmacKBR02mUQSs5yJrc47r/Aa9k7IcygT/BQiO3HbCvdX65oClUPBOG+j4C5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmkdQO0I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3897606A6B0;
	Mon, 14 Dec 2026 15:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmkdQO0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314571F01565;
	Mon, 14 Dec 2026 15:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260660;
	bh=zjSpzP9mEECaN2QeiL5Sbvu/75m/PGkYWGb5s879dl4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QmkdQO0Ih8ZGkL4Rj6NqYTAaahqZZVLNTZUwSjSmgSVKfJHBfg51b2Q1/6vL5ZQmg
	 5YHJGTUaodiwz+NQj4Tgg7uaf5HxGjxGr3Ol0rV2Nu0zzYPE42l5CXHByNVS9DwuCS
	 J+DB83lT4xIKri4fGuVQTxJTnYhax/lPRJGQpNLKGeJErvWjtrilIs9FSx96gJzVAQ
	 p2jCl5uhkh8avTEWKta2Td1zUID3IsZr5RFIKSKooNkCE2oE5C29dORPgzDPXr1d5C
	 mkY+E9jSv/NayDpANK643s8zSQa9skWIMRO98X7UkIvYvS4n+noIpKya1VlizlO+2i
	 MJaaWgfZCzMIA==
Message-ID: <sashiko-outbox-268804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: imx95-blk-ctl: Don't take prepare_lock in
 runtime PM callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laurentiu Palcu" <laurentiu.palcu@oss.nxp.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261214-imx95-blk-ctl-fixes-v1-2-7470d3fd7879@oss.nxp.com>
References: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
 <20261214-imx95-blk-ctl-fixes-v1-2-7470d3fd7879@oss.nxp.com>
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
Date: Mon, 14 Dec 2026 15:04:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: imx95-blk-ctl: unpreparing enabled clk_apb in
  imx95_bc_probe() error path
- [Low] clk: imx95-blk-ctl: missing pm_ptr() and pm_sleep_ptr() for new
  PM sleep ops
--

commit b5865fbd9da7d75f3f85df839d4e62f71ab58aee
Author: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

clk: imx95-blk-ctl: Don't take prepare_lock in runtime PM callbacks

This commit prepares the APB clock once during probe and switches the
runtime PM callbacks to clk_enable()/clk_disable() to avoid taking
prepare_lock during runtime PM transitions.  For runtime-PM-enabled
instances, it moves clk_unprepare()/clk_prepare() to new .suspend_late and
.resume_early callbacks.

> diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-im=
x95-blk-ctl.c
> index d377273f2b6d2..8b859930c0849 100644
> --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c

[ ... ]

> @@ -497,7 +504,10 @@ static int imx95_bc_runtime_resume(struct device *de=
v)
>  	struct imx95_blk_ctl *bc =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> -	ret =3D clk_prepare_enable(bc->clk_apb);
> +	if (!bc->apb_prepared)
> +		return -EAGAIN;
> +
> +	ret =3D clk_enable(bc->clk_apb);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can this leave bc->clk_apb unprepared while still enabled on the
imx95_bc_probe() error path?

During probe of an rpm_enabled device, clk_prepare_enable() followed by
pm_runtime_resume_and_get() -> imx95_bc_runtime_resume() leaves
bc->clk_apb with prepare_count 1 and enable_count 2.

If a later step in imx95_bc_probe() fails and jumps to cleanup:,
pm_runtime_put_sync() may not runtime-suspend the device (for example if
power/control is set to "on" before bind), so the extra clk_enable() is
not dropped before disable_apb:

drivers/clk/imx/clk-imx95-blk-ctl.c:imx95_bc_probe() {
    ...
	if (pm_runtime_enabled(bc->dev))
		pm_runtime_put_sync(&pdev->dev);
disable_apb:
	clk_disable_unprepare(bc->clk_apb);
}

clk_disable_unprepare() then drops prepare_count to 0 while enable_count
is still 1, triggering the WARN in clk_core_unprepare() and leaking an
enable reference on bc->clk_apb once devres disables runtime PM.

[ ... ]

>  static const struct dev_pm_ops imx95_bc_pm_ops =3D {
>  	SET_RUNTIME_PM_OPS(imx95_bc_runtime_suspend, imx95_bc_runtime_resume, N=
ULL)
>  	SET_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend, imx95_bc_resume)
> +	SET_LATE_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend_late, imx95_bc_resume_ear=
ly)
>  };

[Severity: Low]
Should imx95_bc_pm_ops use RUNTIME_PM_OPS(), SYSTEM_SLEEP_PM_OPS(), and
LATE_SYSTEM_SLEEP_PM_OPS() (which use pm_sleep_ptr()) without the #ifdef
guards, along with .pm =3D pm_ptr(&imx95_bc_pm_ops) in imx95_bc_driver?

That keeps the callbacks compile-tested in all configs while letting the
compiler drop imx95_bc_pm_ops and the callbacks when CONFIG_PM is
disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-imx95-blk-=
ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com?part=3D2
