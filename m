Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670541;
	b=Xl9xSVaggwHPA2q76NjE/76OBDu94Mst+4+ZeUzG5Ac5etJshfcFRrRdBjbr5P63gIQM
	 W1dfZPe3BNSCGA2WgLdvSwbwHPAaAVSIu6Lfo5fnJkGb2uvzjrysQ8ZLyZaz1ZLaHB3M/
	 PaHVxq4i2jV4bZq3lg08i8+VNniTcu3gh+P27kucV2OTmz7HIIFkzR3WTHfRXM4alZkmM
	 OWVdfMgp4k6814VD25XhBpHhAT/GaA1mQ0Iln0Ibz1gtLlcr6NfXmrKTtRQBZ8n/Zrljt
	 l1jNx5Eb4YIJIked2h35vvdH5JOq02UjkNyYs99qAk9REGO1bo8BJDq06Ori+PS/lcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NmGX97Kw16ShA9YcwTVgSvUqMjn4mLwJ418tytg7m/c=;
	b=hI6/GpH88b5yXLJx7sdmOdzxEooZCh6wfCfk4XUN7aBNNMn3vXG4lWBvJKo+TkLKnTtu
	 taui6do6467y+6axMQPtPVBIMSj7QuhOL/KlLkJL9W5CxY5KJT7V8bSt+ctmYjEnpM1/6
	 6WWPcVirCOWKSIB9WzVjlmBugVjKuQxTgm6x5Rfstqru1Sffm0QIFjeTLkDgWvuMkabSJ
	 7DfgyoKt1ENqAcLAXONaKAW6+/6weed/O4JgzOK+Q/dV3qAIg4z0kEtStyivAYNG4RreU
	 POailV6RZ+YeuKRkF4OhJh5eRenrjtNspwbeTSnxNvZUXwQFFSK+XdrLSjLr0lDpUIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnHYl8Bk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E09606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnHYl8Bk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EC81F000DA;
	Wed, 30 Dec 2026 22:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670541;
	bh=NmGX97Kw16ShA9YcwTVgSvUqMjn4mLwJ418tytg7m/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cnHYl8BkQzjSaufxoUfxGXU8oX3ZoExxAdBRyDhMwRv1q8m0paGQU99miX49cYANd
	 /KCr+pcOrpa/qDejEWpwGT4iOpfbLFpSFph8xsJ7b3uT2d7dLhQALPXztK4uhWS08k
	 idzquUjscU5d0QmlIlb7moTuZ6OP59DT9y66PUhKveGSyJx2E3ERPVmZ/49IfNDlPb
	 1FH17N4XLrP5qStOfETrPIHw4BJKd76MrywsCkpvZIC2239/rBJiLGbHQaY+BAncL8
	 qm4sh2jfwOnIEMVMSpuBsEM+hUvptDrnbBY89hn+CA4koSmUFXoZ3GUQAGxn4nZNaV
	 AFgDuSEy9w0bg==
Message-ID: <sashiko-outbox-293380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/15] clk: move the protection a clock carries when
 it is reparented
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-10-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
 <20261230-clk-ccf-range-fixups-v2-10-bfa55375deb0@baylibre.com>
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
Date: Wed, 30 Dec 2026 22:42:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: test: missing clk_rate_exclusive_put() on early abort in
  orphan test
--

commit 043c864bab3a156b0de9950511f88ccd40e21c7d
Author: Jerome Brunet <jbrunet@baylibre.com>

clk: move the protection a clock carries when it is reparented

This commit moves rate protection from the old parent to the new parent in
clk_reparent() and adds a KUnit test covering orphan adoption.

> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index 91656f3d987bf..186cc3bbce1db 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c
> @@ -1624,6 +1624,63 @@ static struct kunit_suite clk_pass_through_test_su=
ite =3D {

[ ... ]

> +static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
> +{

[ ... ]

> +	/* Protect the rate of the orphan */
> +	clk =3D clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
> +	ret =3D clk_rate_exclusive_get(clk);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	/* Register the parent. The orphan moves below it. */
> +	ctx->parent_ctx.rate =3D DUMMY_CLOCK_RATE_1;
> +	ctx->parent_ctx.hw.init =3D
> +		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
> +	ret =3D clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	/* The protection applies to the parent: its rate cannot change */
> +	parent =3D clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
> +	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY);
> +	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
> +
> +	/* Without the protection, the rate of the parent can change */
> +	clk_rate_exclusive_put(clk);

[Severity: Low]
Can an early assertion failure here leave clk protected during teardown?

If clk_hw_get_clk_kunit() fails and KUNIT_ASSERT_NOT_ERR_OR_NULL() aborts
before clk_rate_exclusive_put(clk), KUnit teardown unregisters parent-clk
first.  clk_unregister() ignores -EBUSY from clk_core_set_parent_nolock()
and frees parent-clk->core while test-clk still points to it.

Teardown then runs clk_put(clk) -> __clk_put(), hitting
WARN_ON(clk->exclusive_count) and calling clk_core_rate_unprotect(), which
follows core->parent into the freed parent-clk->core (use-after-free).

Releasing the protection before aborting on error paths avoids this (a
KUnit action registered right after clk_rate_exclusive_get() would still
run after parent-clk is unregistered).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-clk-ccf-ra=
nge-fixups-v2-0-bfa55375deb0@baylibre.com?part=3D10
