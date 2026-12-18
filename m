Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621603;
	b=uC3jSO2pFnRbCfopbAuD/DU+Tcsnb5U8/Vq8xsvEQMxa8AZtoQmceAooFgkiTVKFtO7G
	 iFR//DNVhsD+U8klfSRmu6n0Di67ND/lizR9RETz43O94BXCQ4uDQeS/K+BIr8yw/iiKx
	 63hz/Wvr/nx0KmPrlz1UHLDXcmds7ykHYWfeH/soa7oOBvHAYYcgoHDufDYXOcch2x3uu
	 aTrKhz//6CTlovM6sy2KmwRZ+vo3H2exR2f3nuij8VKe5LhNTR52ODTB/u5C5crL7YoND
	 RFO1p7eisQHja9anzXAtPbq5YescsBW25D7hwq80UnmetaPJjml6fSClNKgfC4pZDlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LdSL0D+wPJl8c39eb8UABiOUXUp63rRykJXhLKCj1rI=;
	b=v9yQxP6LLqvnU5ZXCBBLqTSwDSH76svj3Bj816oMFcJEMN5b/zRnAsH3vlLnh/wGzv6c
	 Kr73+uh2aRd6/+EQdKIG7vP3sS05ydbBeoqEM+iacBVSRoCxbUDaj98MucwNghivyqs1s
	 idckb5ChFZcdV6sP5bhYiRbFgWbRLzCbuGCGEYW3zU/C9EgLmGntmWD//J42HFVa9EhWi
	 K2juqed5TaVTcIDLFO7iHOfAW2tXQ+FXLfYvwtgtl34IsSE2OKJ7LSYsvD2xfTt/Q1o56
	 DRLHQjTt1RKMBwfMmW0yuqzqhkVCVoNMlfQj2aezl60rz+0Jicz0fkbsKj+CekTdWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7O613G3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3898260A380A
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7O613G3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD811F000DB;
	Fri, 18 Dec 2026 19:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621602;
	bh=LdSL0D+wPJl8c39eb8UABiOUXUp63rRykJXhLKCj1rI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7O613G3rX2uYSQ/gbzuXg2b+fh1oOGLPuaEHjgmNVGdc22o3dkLWyngSuU0kBw5F
	 JuOQXIknq+OzibphPaoZlYD53T4UaKPXqVQgl6r/aI7lreAfaAdyyPxfop6stEahHc
	 H15OGIMKLILcOzAgBk4JkC30Ozr2zl+zy8oxBrIKpMEag7TlBMx0sbHpY+hUZo5aLA
	 uTJM4uoX/0DrHElMLMW+nPaL6XWWyU+u3IIdkCE5JEKxAjQykm/9qwbYYsumekaDON
	 +S7aUE9NtpvAL6w7drcap1NJyybn8lITSNDqOP9RQCOeGDep57l7eBVh2bllM1haiv
	 BrDnvSSsagyyw==
Message-ID: <sashiko-outbox-278499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] clk: apply the range of pass-through clocks in
 clk_set_rate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-1-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-1-3c515a04a7f4@baylibre.com>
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
Date: Fri, 18 Dec 2026 19:20:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] clk: missing Fixes trailer for pass-through rate range bug fix
- [Low] clk: unchecked ERR_PTR from clk_hw_get_clk_kunit() in
  pass-through tests
--

commit e650d81538f5cb44c8407e7b3bf7830c31dec26e
Author: Jerome Brunet <jbrunet@baylibre.com>

> clk: apply the range of pass-through clocks in clk_set_rate()
>
> A pass-through clock has no determine_rate() and propagates rate
> requests to its parent. The framework expects such a clock to run at the
> rate of its parent. Thus the rate range of the clock also applies to the
> parent.
>
> clk_round_rate() sends this range to the parent with
> clk_core_forward_rate_req(). clk_calc_new_rates() sends only the rate.
> As a result, clk_set_rate() can set a rate that is not in the range of
> the pass-through clock. clk_round_rate() never returns such a rate.
>
> Forward the rate request through pass-through clocks in clk_set_rate(),
> as clk_round_rate() does. The first clock that can round the rate then
> gets the accumulated range.
>
> clk_set_rate() now returns -EINVAL if that clock cannot round to a rate
> in this range.
>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

[Severity: Low]
This fixes a bug where clk_set_rate() ignored rate constraints on
pass-through clocks.  Should this include:

  Fixes: 1c8e600440c7 ("clk: Add rate constraints to clocks")

[ ... ]

> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index 0505ed357b20f..69e0b38aa8f03 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c

[ ... ]

> +static void clk_pass_through_test_set_rate_range(struct kunit *test)
> +{
> +	struct clk_single_parent_two_lvl_ctx *ctx =3D test->priv;
> +	struct clk *clk =3D clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NUL=
L);
> +	long rounded;
> +	int ret;
> +
> +	/* Only the pass-through clock has a range, the root has none */
> +	ret =3D clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, DUMMY_CLOCK_RATE=
_1);

[ ... ]

> +static void clk_pass_through_test_set_rate_range_below(struct kunit *tes=
t)
> +{
> +	struct clk_single_parent_two_lvl_ctx *ctx =3D test->priv;
> +	struct clk *parent =3D clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, =
NULL);
> +	struct clk *clk =3D clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
> +	int ret;
> +
> +	/* The range is on the middle clock, between the leaf and the root */
> +	ret =3D clk_set_rate_range(parent, DUMMY_CLOCK_INIT_RATE,
> +				 DUMMY_CLOCK_RATE_1);

[Severity: Low]
Can clk_hw_get_clk_kunit() return an ERR_PTR here?  If clk_hw_create_clk()
or kunit_add_action_or_reset() fails with -ENOMEM, it returns an ERR_PTR
instead of asserting.

Neither clk_set_rate_range() nor clk_set_rate() checks IS_ERR(clk), so
passing an error pointer dereferences clk->core or clk->exclusive_count
and triggers a kernel oops instead of a KUnit failure.  Checking each
returned clk with KUNIT_ASSERT_NOT_ERR_OR_NULL() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-ra=
nge-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D1
