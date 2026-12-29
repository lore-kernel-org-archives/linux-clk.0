Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588047;
	b=nlRnFeM3a0NIbqAPXwjsPK0C2ZSJg9ZDJSNNltLemmBEH5mEtvoMwMPAqDwgxWvIxNKf
	 E58jMBU+zYehM8MOkUJHkVi8LkXgpu6wLDMU5FXRd6EHk7PQAKZWgnEvd4o0dv09GPhm9
	 QCGR36gTHMy+W2QL6p/r/71SGD1HsRoq+CIJOzUpZWXHZdcT4LekwnWOCRnlFEVyc74Qe
	 /LlF/AgRcAS6+2g5E2IBDMvhF2i1t8jxR4jh0Zyt1epbovT8q9Yz1k2UUDF8YxB/1zKCL
	 J7VtmaNe/FKCI7VpffNbeinsj8MRK67npgE3WGf3TBh8Ff2lEEuYejJexJPrGP0nkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x7t4Lgs5FL6IRHr/bba3l0l+uxyRqlgoFP0RW7VgkNM=;
	b=aU+E8l6u2YCMVIOJY09fRb5Zp4y1pCH2noTUEx5ADqqF6GS4rnqgRlOlgkBptxyqMMrt
	 oMYRq1u9hc5nWu2ru9I2jZjDyDvL4GmTzr31dhM7yyWpcJiY8cY4N3lvwJVlpUp8sukVO
	 1uWRwZ6XNkhC8UNwBnXeSsKQzqkLUmX5fdvEiEwvwVU1MLcNFQq7pHCf/j0WyN764ZQLb
	 IgZ0c4dTWbU2zjLq7X+Rdax1kPyQn5TuCLwVld4YyTgaVvkrB12PdWTkzcnmjg0KqeOY2
	 1z7FlZ+q7icny3BHHtCBgJ40IIQ8xS7XgSJqh8WEBj+oxJABYBl8l3RzsAulCxq61wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvKvHbE5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F389606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 23:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvKvHbE5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045D81F000D9;
	Tue, 29 Dec 2026 23:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588047;
	bh=x7t4Lgs5FL6IRHr/bba3l0l+uxyRqlgoFP0RW7VgkNM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JvKvHbE5hoDCETRAJmrn5ze17ZwnNcaa0O0fpv44cLfFS5wWeM6qfA1jFOvOXWP5u
	 PwugLsjRctraYKGQp6HesY92Pwk9xZDqcDDUCqAFz95k1oNsgjJjOQcW5J53irhqOK
	 6Woum49yX10cfgisTyiRXA38MjP02zvK+oy23qYUgfcd1k37ccvY1zSY/NjTp8fS5t
	 ROnBv48A/3+YL6lIWG9sQ2RB/mNwv1MD/zk1w/wHJgEJqSGIDcdDd5/WGfGVmpBLkK
	 X96mh+kwrIjSK7KgCcvOkX/wlS87yWnTXkWOX5KjtZEvV0TOVaioU2/L7SyePWsSpA
	 qGkBRWWwBbrXQ==
Message-ID: <sashiko-outbox-292181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: tests: Add tests for critical clks that fail
 to enable
Reply-To: sashiko-reviews@lists.linux.dev
To: Dra <oss@bydra.dev>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261229234005.41505-3-oss@bydra.dev>
References: <20261229234005.41505-1-oss@bydra.dev>
 <20261229234005.41505-3-oss@bydra.dev>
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
Date: Tue, 29 Dec 2026 23:47:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: clk_test: unbalanced clk_prepare_enable() on assert abort
--

commit 9e107ca69d9f1feb4755eaa921ccc398b2587400
Author: Dra <oss@bydra.dev>

clk: tests: Add tests for critical clks that fail to enable

This commit adds a KUnit test suite verifying that a failed registration of=
 a
CLK_IS_CRITICAL clk leaves no prepared clks, rate protection, or runtime PM
references behind.

> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index 0505ed357b20f..f22f0114a7147 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c

[ ... ]

> @@ -3876,9 +3878,190 @@ static struct kunit_suite clk_parse_clkspec_test_=
suite =3D {

[ ... ]

> +/* Test that a parent stays on until its other consumer is done with it =
*/
> +static void clk_critical_enable_fails_keeps_used_parent(struct kunit *te=
st)
> +{
> +	struct clk_critical_enable_fails_ctx *ctx =3D test->priv;
> +	struct clk *user;
> +
> +	user =3D clk_hw_get_clk_kunit(test, &ctx->parent.hw, "user");
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, user);
> +	KUNIT_ASSERT_EQ(test, clk_prepare_enable(user), 0);
> +
> +	clk_critical_enable_fails_register(test, &ctx->parent.hw, 0);
> +
> +	KUNIT_EXPECT_TRUE(test, clk_hw_is_prepared(&ctx->parent.hw));
> +	KUNIT_EXPECT_TRUE(test, clk_hw_is_enabled(&ctx->parent.hw));
> +
> +	clk_disable_unprepare(user);
> +
> +	KUNIT_EXPECT_FALSE(test, clk_hw_is_enabled(&ctx->parent.hw));
> +	KUNIT_EXPECT_FALSE(test, clk_hw_is_prepared(&ctx->parent.hw));
> +}

[Severity: Low]
Can clk_prepare_enable(user) remain unbalanced if the assertion in
clk_critical_enable_fails_register() aborts the test?

clk_critical_enable_fails_register() uses KUNIT_ASSERT_EQ_MSG(), so on
failure the test aborts before clk_disable_unprepare(user) runs.  KUnit
teardown then calls clk_unregister() on ctx->parent.hw with prepare_count
still 1, warning about unregistering a prepared clock.

Tracking clk_disable_unprepare(user) with kunit_add_action_or_reset() and
releasing it early via kunit_release_action() where clk_disable_unprepare()
currently runs avoids leaving the clock prepared on abort.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229234005.4150=
5-1-oss@bydra.dev?part=3D2
