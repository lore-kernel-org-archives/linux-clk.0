Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621697;
	b=pJk1ywfe2/9toXgfttHE0rvCCO1bd9AJsZW0mTpiGS7QBjMoB3rD7NUruynTOHW/sine
	 H0eQSkqwQC8W+TUWr6kQf4wtyjfU6Z+h4vjmDVGq8Zpf0V87p2W12kdikHeCaQNKxl9y2
	 CLhqTaGN5KQOzn37+I1HATqZxK5t7ENYS8ND4mN/hNATmae529p0ytIgR50BQAa3TKXDa
	 o5lDllhACatJSE4lz3gZ0RgtsPe47OihoACqI7eREHmvyD44dI9KVIbIrRzuOfOmoVH6J
	 0EIrnJbOrXWWwXoZ0Et+D7AvV4n8GA3tzOtqurHigOchuFCtO3RkTypXS2je/Ovlt3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/GmyTUeU3+Cs3FcBQGsTWpdd12IjLy16fXOETgrxp4Q=;
	b=aGtJbPLAXSPPxPpRFuz9EcK1edoIiMaAcJ4taC4ePDyhFee+huocpguppi/PLVm6EUSc
	 2aBP4C7hO0cIVWrbQKobE1QgYuGzZZ3xKw2IMqzpKVckwYHK/vYVGofZIPPdQiSrPJ4CF
	 9QsMVFAYUzW0IYXozx6HdHg+wFYMmNhfMxOPw8Gl+LmbUvKwh/K2VudDudWY+vlqrZwR6
	 SlAnw0HT8ghjnuekPUt+VkjFQPFXkvnBDXcQe97K10NShGjvMsuSku33w4KPnyDjLZCYa
	 oRHW0azDPi/WtqHBb6gNW1j5j8gaqEfh/DWELPaNRcAfCJlhcou3tTydPoAcgVvYbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrDguOiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE4F60720B5
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrDguOiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C051F000E4;
	Fri, 18 Dec 2026 19:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621696;
	bh=/GmyTUeU3+Cs3FcBQGsTWpdd12IjLy16fXOETgrxp4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NrDguOiH7HrJcTqRA3KG67CBtb0QnuMAPzmf9WIQsUoR6JPdLIOwp6wPZIacg2X93
	 zhk7CaYleX2wLtj0ngyqVpMR7FiEDfR11rs8DylQoH8DDTd4AG7bK6V6TdYhTeT7az
	 D0HRmYIyZww5T/RE4Iu/XDXiwWJPP94A6FfYWdRHXWNxjzpnceHhK+Urr6svLLyzbS
	 mqc+EM7w0GNgmPM9IiouYZeIsUu8V7vA/QXlinV9+IcoJklqhg57wgyhUd32kfoDde
	 Bq9u/4cH7iE0cDjURT+J1SH923jn9ZkJdHwkEoJLN6CWcaO9YXUatyW9tV0Br81204
	 nEzGQFWoPrXBg==
Message-ID: <sashiko-outbox-278501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] clk: only set req_rate when a consumer asks for a
 rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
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
Date: Fri, 18 Dec 2026 19:21:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: clk_core_request_rate_nolock() overwrites req_rate on
  early 0 return
- [Medium] clk: clk_hw_get_clk_kunit() with clk_test_exit() triggers UAF
  on teardown
- [Low] clk: kunit: missing error check on clk_hw_get_clk_kunit()
--

commit c0aeef736268bd9427ee852e4277960a880830dd
Author: Jerome Brunet <jbrunet@baylibre.com>

clk: only set req_rate when a consumer asks for a rate

This commit changes req_rate tracking so that req_rate is only recorded
when a consumer explicitly requests a rate (via clk_set_rate(),
clk_set_rate_exclusive(), or debugfs), uses zero to mean no request, and
drops req_rate on reparenting.  It also adds KUnit tests covering range
changes with and without prior rate requests.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4feffd45244cc..c8ab47762194a 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -2631,13 +2631,25 @@ static int clk_core_set_rate_nolock(struct clk_co=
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
> +/* Set the rate a consumer asks for, and remember it */
> +static int clk_core_request_rate_nolock(struct clk_core *core,
> +					unsigned long req_rate)
> +{
> +	int ret;
> +
> +	ret =3D clk_core_set_rate_nolock(core, req_rate);
> +	if (!ret)
> +		core->req_rate =3D req_rate;
> +
> +	return ret;
> +}

[Severity: Medium]
Can a non-exclusive consumer overwrite core->req_rate on a rate-protected
clock here?

clk_core_set_rate_nolock() returns 0 early before checking whether the
clock is protected:

drivers/clk/clk.c:clk_core_set_rate_nolock() {
    ...
	rate =3D clk_core_req_round_rate_nolock(core, req_rate);

	/* bail early if nothing to do */
	if (rate =3D=3D clk_core_get_rate_nolock(core))
		return 0;

	/* fail on a direct rate set of a protected provider */
	if (clk_core_rate_is_protected(core))
		return -EBUSY;
    ...
}

If consumer A holds exclusive protection on core with a range such as
[1000, 2000] at 1000 Hz, and non-exclusive consumer B calls
clk_set_rate(clk_b, 500), clk_core_req_round_rate_nolock() clamps 500 to
1000, clk_core_set_rate_nolock() returns 0, and core->req_rate is
overwritten with 500.  When consumer A later widens its range,
clk_set_rate_range_nolock() temporarily unprotects the clock and switches
it to 500 Hz.

The same early 0 return also records req_rate when
clk_core_req_round_rate_nolock() fails (returning 0) on a 0 Hz clock.

[ ... ]

> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index 69e0b38aa8f03..2f0a4b2882641 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c
> @@ -1202,11 +1202,73 @@ clk_test_single_parent_mux_set_range_round_rate_p=
arent_smaller(struct kunit *tes
>  	clk_put(clk);
>  }
> =20
> +/*
> + * Test that a range set on a clock no consumer asked a rate of keeps the
> + * clock at its current rate when that rate is within the range.
> + */
> +static void
> +clk_test_single_parent_mux_set_range_no_request(struct kunit *test)
> +{
> +	struct clk_single_parent_ctx *ctx =3D test->priv;
> +	struct clk *clk =3D clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
> +	struct clk *parent =3D clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw,
> +						  NULL);
> +	int ret;
> +
> +	/* The parent changes the rate of the clock. No consumer requests it. */
> +	ret =3D clk_set_rate(parent, DUMMY_CLOCK_RATE_2);

[Severity: Low]
Can clk or parent be an ERR_PTR here if clk_hw_get_clk_kunit() fails?

clk_hw_get_clk_kunit() returns an ERR_PTR on allocation or action
registration failure, while clk_set_rate() and clk_set_rate_range() only
guard against NULL, so an error pointer would be dereferenced instead of
failing a KUnit assertion.  Checking the returned pointers with
KUNIT_ASSERT_NOT_ERR_OR_NULL() here, in
clk_test_single_parent_mux_set_range_request_current_rate(), and in
clk_range_test_set_range_keeps_request() avoids this.

[ ... ]

> @@ -1854,6 +1916,33 @@ static void clk_range_test_set_range_get_rate_lowe=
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
> +	struct clk *clk =3D clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
> +	int ret;

[Severity: Medium]
Does using clk_hw_get_clk_kunit() in clk_range_test_suite trigger a
use-after-free on teardown?

clk_range_test_suite registers ctx->hw with clk_hw_register() in
clk_test_init() and unregisters it with clk_hw_unregister() in
clk_test_exit().  On teardown, kunit_run_case_cleanup() runs suite->exit()
before kunit_case_internal_cleanup(), so clk_unregister() frees hw->clk
without calling clk_core_unlink_consumer() while the consumer clk is still
linked ahead of it on core->clks.

When the KUnit cleanup action then runs clk_put() -> __clk_put() ->
clk_core_unlink_consumer(), __hlist_del() writes next->pprev into the
already-freed hw->clk on every run of this test.  Using clk_hw_get_clk()
and clk_put() like the other tests in clk_range_test_suite (or converting
clk_test_init()/clk_test_exit() to clk_hw_register_kunit()) avoids this
ordering mismatch, alongside unlinking clk in clk_unregister().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-ra=
nge-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D2
