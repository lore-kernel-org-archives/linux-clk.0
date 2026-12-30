Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670796;
	b=OiF5oLhJpcrQqMuiXbj3Nn2XmIGmjr5rOrgwrdXRgDtZIybHP4Imh6g9MtFUoUaf8Chv
	 1W9zg6hWcyNGbyU3aqCHOH5t8EHH7JT0uj4yNHP/e49nuvSx0gVTkeeHCZYwde/ZpW6a1
	 9bxMtDKww3D4IJnrkm50mRa1ypDo1b5CYXKfyPR7niKJl6eFUre4463qornRJb1aEKuaO
	 eW8maXxTlILoQBuiCBIdE95Q8cgbfAER3ZE5NPzYtxGbeIEVr3+MBQOPl3O8hB67d+1K9
	 xYSt/EeZqefglvDC8Y3zEIHBL3FZ9R4L9ZhWeOvY6+6R2QYw18p8BCyNgZyQALTL1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZnSWTZ+jxF+RAbsITGn2kwB5X0d7bmu5wnQIvTfinvU=;
	b=kLPUE+xB8JMbyBmvMr7E68lS5TXlhvPyTvSxP6aiEtiViIJPOx4z4o9+433qdqVaTd5i
	 PNMWY7eRi8G6jl4UgMjTgNxjF847qz8ZwUKNCQplvxmBH62T97kb9dGxcNVgwq37pMrvu
	 AwAV9d+xstYPoR6xN81uQ60goB4dSLcISEc8xZBzbrZbAzmnDDs4fkyfVUDixUhZ9nR8s
	 dgFXUS6uxokPNOUywjlFvOxDyGy1upbe5JAhQyPb3at5hRM1JRslAvMGnIud2taBpBLgi
	 7k37pUUAfYmu6+1Occb2Vn4wTtxCrLnKg+kBfAf2gZQpVtQfGOrjL47EPNUvIAyrKLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JUDzdR//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7859606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUDzdR//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF531F000DA;
	Wed, 30 Dec 2026 22:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670795;
	bh=ZnSWTZ+jxF+RAbsITGn2kwB5X0d7bmu5wnQIvTfinvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JUDzdR//e4BeqjoOJNfu0KlOu6z64gnKtIrl7WOUrCs0GX1zO9VnXD9gIL2Rb8iLT
	 eiFLBwhWJdNNf8ENMiWTVVFOeB+8Hh+XMThGMy3ziA+pirelyTx+2cvDL9/G4UPb7S
	 yG1VvJxaCXu4p3zTt88+Mw00jArz/goA1LXZyeSk4wJvRYXIU2DZ3fRjlnowqgKYni
	 UpAqRUmJKvg6x6r4k+AzUnbI0VvwDNTBqvPtoEB9GgUJMTzhMa0JVEOhTbxkhmsoHY
	 eLbJ2nYwBwO4ZnovIdQVhq0C0qW1o16ePHPLXvqlp6ujdiQgsnK6E1XaUAjBxvv5Y/
	 JVFDm2jOR3VDg==
Message-ID: <sashiko-outbox-293384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/15] clk: only record the rate requests of the
 consumers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-6-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
 <20261230-clk-ccf-range-fixups-v2-6-bfa55375deb0@baylibre.com>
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
Date: Wed, 30 Dec 2026 22:46:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: clk_core_request_rate_nolock() ignores ancestor rate
  protection
- [Low] clk: KUnit range tests leak consumer clk on KUNIT_ASSERT failure
--

commit 52dea41bde1e5946eb08f5a13dacf82f005a630e
Author: Jerome Brunet <jbrunet@baylibre.com>

clk: only record the rate requests of the consumers

This commit moves the core->req_rate update out of
clk_core_set_rate_nolock() into a new clk_core_request_rate_nolock()
helper called by consumer rate-setting entry points, skipping the update
when the clock is protected.  It also adds KUnit tests for preserving
and ignoring rate requests across range changes.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 9438e22f9c708..dd86e078c12e5 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -2643,13 +2643,28 @@ static int clk_core_set_rate_nolock(struct clk_co=
re *core,
>  	/* change the rates */
>  	clk_change_rate(top);
> =20
> -	core->req_rate =3D req_rate;
>  err:
>  	clk_pm_runtime_put(core);
> =20
>  	return ret;
>  }
> =20
> +/*
> + * Set the rate a consumer asks for, and remember it. A request that ano=
ther
> + * consumer's protection keeps from being applied is not remembered.
> + */
> +static int clk_core_request_rate_nolock(struct clk_core *core,
> +					unsigned long req_rate)
> +{
> +	int ret;
> +
> +	ret =3D clk_core_set_rate_nolock(core, req_rate);
> +	if (!ret && !clk_core_rate_is_protected(core))
> +		core->req_rate =3D req_rate;
> +
> +	return ret;
> +}

[Severity: Medium]
Can this still record an unapplied request in core->req_rate when an
ancestor clock is protected?

clk_core_rate_protect() propagates protect_count upward only, so a
CLK_SET_RATE_PARENT child under a protected parent has protect_count 0.
On clk_set_rate(), clk_core_determine_round_nolock() clamps the parent
to its current rate and clk_core_set_rate_nolock() returns 0 early.

clk_core_rate_is_protected(core) is then false on the child, so
core->req_rate is overwritten with the blocked request.  Once parent
protection is released, a later clk_set_rate_range() on the child reads
that stored rate and unexpectedly reprograms both child and parent.

A child with its own divider can still satisfy a request under a
protected parent, so the early bailout path needs to distinguish
requests satisfied locally from those clamped by ancestor protection.

[ ... ]

> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index fb474142599be..428694a9868b1 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c

[ ... ]

> @@ -1889,6 +1927,72 @@ static void clk_range_test_set_range_get_rate_lowe=
red(struct kunit *test)
>  	clk_put(clk);
>  }
> =20
> +/*
> + * Test that bringing a clock inside a new range is not taken as a reque=
st, so
> + * that widening the range again gives the clock back the rate asked of =
it.
> + */
> +static void clk_range_test_set_range_keeps_request(struct kunit *test)
> +{
> +	struct clk_dummy_context *ctx =3D test->priv;
> +	struct clk *clk =3D clk_hw_get_clk(&ctx->hw, NULL);
> +	int ret;
> +
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
> +
> +	/* The consumer requests a rate */
> +	ret =3D clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
> +	KUNIT_ASSERT_EQ(test, ret, 0);

[ ... ]

> +static void clk_range_test_set_range_protected_request(struct kunit *tes=
t)
> +{
> +	struct clk_dummy_context *ctx =3D test->priv;
> +	struct clk *owner, *other;
> +	int ret;
> +
> +	owner =3D clk_hw_get_clk(&ctx->hw, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, owner);
> +
> +	other =3D clk_hw_get_clk(&ctx->hw, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, other);

[Severity: Low]
Do clk_range_test_set_range_keeps_request() and
clk_range_test_set_range_protected_request() leak their consumer clk
handles if a KUNIT_ASSERT_* fails?

Because these tests use clk_hw_get_clk() instead of
clk_hw_get_clk_kunit(), an assertion abort skips the trailing clk_put()
calls, leaving core->ref non-zero so clk_unregister() in clk_test_exit()
never frees struct clk_core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-clk-ccf-ra=
nge-fixups-v2-0-bfa55375deb0@baylibre.com?part=3D6
