Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621336;
	b=y83nJof0ar3Db8JAJE7id4Jfmm3h1TNGk5Kj/VMB3imj2JCLE+yD7NCDJkp/6syIyECo
	 H4i+QSOoIyjZp2EgvA8VlrSB3jD5brgJgZ5HsbklwiZJ3eSEOBNj45C02yFsmOVRUbjIA
	 ewOg/naac5ePAUdlsUrPoR3pkkEnJZ1AADOi59ERUmhus6qivpzRjPbyJ5DNidoG4ZGhH
	 uL+XsYZdZhXbWIbE6d9ycn1ayAS+/LNy5nctqkBs2f974WJyB4KgfBdOzoW1oBuDdPrkW
	 DoyvjAUsJi+SPSW1r+Z6j/Tvbj6AjsXz081zVNzao8YCFlEROcPSvKT7yr2MDsTAePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621336;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=49J1FCS75U5SJWLuEuYKcD0lbHaMcWI8TJ3QMy1uQ18=;
	b=HwNS/2dsWbKIV9aKoE9TVG02p0OUOzU73knAyvt8zzkv/+nrDjHAvUPTPwLpZXtefN5P
	 9ViUF1YISefVYjAYfkv/OOrCaA2+PUDbKLtsjJ/4b/Ulz2GwZnk/VkwIdU2nP4xR3vT0j
	 2liDTUDe6j2URjmxpU20/AZXsj/LCvCAD/hjQ3kT1pv/TLkc8jnTQP8vL1JQLrJ+WE7B7
	 er07GYfXMui9natRaMjmN1AGiD49VDhulKPyg+uYqlVorficycCG1C8yEvu45d773ksUy
	 9pERwx5vtNZpma8XKsh7g4DrWYRsGRmpDUjK+/mcQeZR6Y+JPBKsQOhfPpPugAtybIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6j+ClbT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AC4606A332
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6j+ClbT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2B21F000E4;
	Fri, 18 Dec 2026 19:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621336;
	bh=49J1FCS75U5SJWLuEuYKcD0lbHaMcWI8TJ3QMy1uQ18=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q6j+ClbTggUSvDK1UNYjznHhWiXqOXTClvybjuCaXtq0iQI6eVgUECzBZgWSWxsfZ
	 onhai7XcvSZf0OkcgMROWm7tzBCXYp1UWYiw+dDGBDgB84nfqLc5gQYffRXbqjptr5
	 3/O012hC8u2Mr2L7NNlR8S3CMYji9MY60Aw0QGIYD2isfECf5mqb+96wzgouwJLNVp
	 7Ws9TT7Fpsbm4io4//I31gBoAwtR+3noCxXD59fTegKmqZr0qdBxxp1eGX5WaC0qqA
	 ZY6OTA1I52hSbTFYli/BnyqS8m8yeJxT3UYGHjKflyB/0EiCSdFgnnOJ9Jt7HuGM2O
	 UOfVVuBN14bHw==
Message-ID: <sashiko-outbox-278489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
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
Date: Fri, 18 Dec 2026 19:15:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: test: early assert abort in orphan test causes teardown
  WARN and UAF
--

commit c42fc9cc9a135a47bbcff3b40dea8bffe92b63d1
Author: Jerome Brunet <jbrunet@baylibre.com>

clk: move the protection a clock carries when it is reparented

This commit moves clock rate protection from the old parent to the new pare=
nt
in clk_reparent() and adds a KUnit test for an adopted orphan clock.

> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index 26fe5ab4a876e..d31ab87a5147f 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c
> @@ -1613,6 +1613,63 @@ static struct kunit_suite clk_pass_through_test_su=
ite =3D {
>  	.test_cases =3D clk_pass_through_test_cases,
>  };
> =20
> +/*
> + * Test that the protection of an orphan follows it to the parent it fin=
ds:
> + * once registered, that parent cannot change rate, and releasing the
> + * protection releases it on the parent too.
> + */
> +static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
> +{
> +	struct clk_single_parent_ctx *ctx;
> +	struct clk *clk, *parent;
> +	int ret;
> +
> +	ctx =3D kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, ctx);
> +
> +	/* The clock is an orphan: its parent is not registered */
> +	ctx->hw.init =3D CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops, =
0);
> +	ret =3D clk_hw_register_kunit(test, NULL, &ctx->hw);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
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
Can an early assertion failure here trigger a use-after-free on parent-clk's
clk_core during KUnit teardown?

If clk_hw_get_clk_kunit() fails and KUNIT_ASSERT_NOT_ERR_OR_NULL() aborts
before clk_rate_exclusive_put(clk), KUnit tears down actions in reverse
order, unregistering parent-clk before calling clk_put(clk).

In clk_unregister(), clk_core_set_parent_nolock() fails with -EBUSY because
test-clk is still protected, but the error is ignored and parent-clk's
clk_core is freed while test-clk->core->parent still points to it.

Teardown then runs clk_put(clk) -> __clk_put(), hitting
WARN_ON(clk->exclusive_count) and calling clk_core_rate_unprotect() on the
freed parent clk_core.

Note that a KUnit cleanup action registered right after
clk_rate_exclusive_get(clk) would still run after parent-clk is unregistered
due to reverse-order teardown, so clk_rate_exclusive_put(clk) needs to run
before parent-clk is unregistered on error paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-ra=
nge-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D5
