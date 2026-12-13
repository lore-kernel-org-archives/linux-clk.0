Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201447;
	b=rkuz+oAsHpezcV9tV2jaeqm7qQrty+tZYLkNvV1drLT1Ul2839scolarwB9cza9iUFyf
	 LdEzHWeRyWCBF5xk20p6yqrbhbBSNbEaFu6yQ3m6J2GLygV6nBXiZqX56+7+/1RiL4D5s
	 CBej4bwqRxSlHutOKxxDZHWHxlTJzPGyoScVm7x08MDJtcdBWXFHdCFux5EBmmcmhmUDg
	 k5OIL2SG8MJvnNrJYvYqAkAUeDNpPKcDZLe7Jpw/O+8WddirTEkzFfItHLCGjDOB8M0Tm
	 lrK/VBxfezBcjkYIJ9Pagj0TRBCJe0MPMl71vr+RStSG3d3ifqLL8rwOVlQMcbu9HIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=puwMofXSKdgFW4SA0H977hr+SemBedv0KyvY+hrB7ns=;
	b=FHkyCys1tz06kGJ0nUoHMmSKMK/1FEDT7v9rHgO1aDkp5HKR1s4kN4YKHF9CdnluUrJQ
	 CtaFtqrwwqlmGQWxVD93waWklcFO5ETFdIusJrWoCZs0lyC8/tL9jmigzcnajhl0A35Et
	 0uDzIyP2lpxHbwxi/rNnle1/rvbjfir9QHFmjTjPfnqwOjwaaem1l2oeAW1mgBix0W/kh
	 fmA/pDadW2BT7DSh1Nc6hH3BbBr6mrTxeq3PMlTiHgr6Ox8LUSoszKG+jrBuipcrN++tt
	 QQc5Nr6LIgnMcK3EfAzVXJtw6X7WlSi21i8U1CwY8qRNIkqlwLrW5ow6KIQq0s6SD/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTLnJygG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81CF606A31D;
	Sun, 13 Dec 2026 22:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTLnJygG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 333FB1F00936;
	Sun, 13 Dec 2026 22:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201447;
	bh=puwMofXSKdgFW4SA0H977hr+SemBedv0KyvY+hrB7ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GTLnJygG6fufZVCWgp14DIWZT9cBlaU8HalilymUEbxRHxegEhynwtl3JWeqmcHjs
	 EeNszwY/YOX5hIvMRlSGgEND1JWZVVPA1EqR0b+qOAMd8V0FdAH9TurmcZdcqe+6vw
	 4LT38z4pMgZj/NEIMSb2zI6hJaUk/A4QleJDBNykXeXdNBwKCHCOW+qoF3l6sY9Hrn
	 Qc8O6YTEm/iJb0cs3jWzIJeDs8hmsqlkZPrGZZZQfeEP5ViMlvXiMaf+AlDw0M+eps
	 KMitQ8oclBKYTTAi/uVGt7g7zaUDxI085ynmJccEmTZBHCI7SVZyMl+xQw4oWc/Zj9
	 xdxHZGNEOhqNg==
Message-ID: <sashiko-outbox-267359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/7] clk: Forget the clk_core of an unregistered
 clk_hw
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-sf19a2890-sysm-v8-2-7a111a28557f@telaak.dev>
References: <20261213-sf19a2890-sysm-v8-0-7a111a28557f@telaak.dev>
 <20261213-sf19a2890-sysm-v8-2-7a111a28557f@telaak.dev>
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
Date: Sun, 13 Dec 2026 22:37:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: NULL dereference and race in
  clk_hw_set_spread_spectrum() on hw->core
- [Medium] clk: clk_unregister() clears hw->core causing NULL deref in
  clk_hw_*()
--

commit 2922a3ec16cac220d18fe32c30f031234e0421b0
Author: Joseph Telaak <joseph@telaak.dev>

clk: Forget the clk_core of an unregistered clk_hw

This commit clears hw->core under clk_prepare_lock() during
clk_unregister() so that a concurrent lookup in clk_hw_create_clk() sees
a NULL clk_core and returns -EPROBE_DEFER instead of taking a reference
on a clk_core that is about to be freed.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 76fdfb82175e5..b65dcfd2e6539 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -4710,6 +4710,13 @@ void clk_unregister(struct clk *clk)
>  	hash_del(&clk->core->hashtable_node);
>  	hlist_del_init(&clk->core->child_node);
> =20
> +	/*
> +	 * A lookup may still hold the clk_hw. Let clk_hw_create_clk() see that
> +	 * it has no clk_core any more, instead of taking a reference on one
> +	 * that is about to be freed.
> +	 */
> +	clk->core->hw->core =3D NULL;
> +
>  	if (clk->core->prepare_count)
>  		pr_warn("%s: unregistering prepared clock: %s\n",
>  					__func__, clk->core->name);

[Severity: Medium]
Can clearing hw->core here cause a data race and NULL pointer dereference
in clk_hw_set_spread_spectrum()?

When a DT consumer with assigned-clock-sscs probes concurrently with
clk_unregister(), __set_clk_spread_spectrum() passes __clk_get_hw(clk) to
clk_hw_set_spread_spectrum(), which reads hw->core outside
clk_prepare_lock() and calls clk_pm_runtime_get() without a NULL check:

CPU0                                 CPU1
of_clk_set_defaults()
  __set_clk_spread_spectrum()
    clk =3D of_clk_get_from_provider(...)
    hw =3D __clk_get_hw(clk)
                                     clk_unregister(clk)
                                       clk_prepare_lock()
                                       clk->core->hw->core =3D NULL
                                       clk_prepare_unlock()
    clk_hw_set_spread_spectrum(hw, ...)
      core =3D hw->core                <-- data race, reads NULL
      clk_prepare_lock()
      clk_pm_runtime_get(core)
        core->rpm_enabled            <-- NULL pointer dereference

Previously, hw->core stayed non-NULL pointing at the consumer-pinned
clk_core with clk_nodrv_ops, so clk_hw_set_spread_spectrum() returned 0.
Reading hw->core inside clk_prepare_lock() and checking for NULL in
clk_hw_set_spread_spectrum() would avoid this regression.

[Severity: Medium]
Does clearing hw->core while consumers still hold a struct clk also cause
NULL pointer dereferences in other clk_hw_*() helpers?

Consumers such as omap_dm_timer_set_source() and qoriq_cpufreq_cpu_init()
pass __clk_get_hw() to clk_hw_get_num_parents(), which dereferences
hw->core->num_parents unconditionally.  Helpers like clk_hw_get_name(),
clk_hw_get_parent(), and clk_hw_is_enabled() also lack a NULL check.

Before this change, hw->core remained non-NULL pointing at the refcounted
clk_core with clk_nodrv_ops after clk_unregister(), so those calls did not
oops while the provider's clk_hw was still allocated.  Should those
clk_hw_*() helpers guard against a NULL hw->core?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-sf19a2890-=
sysm-v8-0-7a111a28557f@telaak.dev?part=3D2
