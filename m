Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757283;
	b=m3ILkXg8OPV036vDDiuFQVNIan8nWpF0A2XQT9JD9neRvZ+A+QHg5LnTy3TqoTq6S7tK
	 2wwh9bdCIcE2apNiUj5PQVVOB66eLm/Z/VGoxIxLxu7fVDbnK9eiGNHoYoiMjs7rL33ml
	 0VtTPXqoeFWitLYO3EL9v3kxFuv+iqnm2NeAvM1MtPOJmrpjVxKXQqf+xokWhrPEvQ7t1
	 ubkzSifQcHYG4QeLTjpC8DN1l9pVV3sfFVnbREFRBoY2K82gv8Tpi+ywwJ06Je8v957id
	 qY9lCw5k/88b5JZFPX6SeUu729TG//NFtvkFk3tkBkiQX0q7sML1RVNv+DTnSc91VKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757283;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Gk8IGAm5sN3l4cmM41e8PjfHMIThEyOfssaWQf6nUmE=;
	b=EeQQwOWmmRC+sVIKWOgysP4jHK8G70AUl8V6w3YTF3HF80+tF8mWvbjk6FaGmdtKXrST
	 Wg8Zp6wLBJxXTa8T4fgeEZhezKXqvayqXBO5tEsu6SbLirgBeLpHc5UhlKxcLqNQwQTPp
	 8SjRHk6pj9pLNshRROtcb767BT67vkU3U5xdz2QdEpw1I/2TW+tzjTGASuqwcFMNvkcX0
	 wI76H4corLBC+h0VfzFO9wwEcQpD+Nby+TLB5GcI52GIxzLkP2bYu01q/VMsfvSgfbWlv
	 xGH35MyFKcaQhGNpduVj5x+cCeOaghPTmDQ+b9Jyxz4AQHy7hA+HENe76wRU4ir+WLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luaq3AZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB17E606A31D;
	Tue,  8 Dec 2026 19:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luaq3AZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696141F00A04;
	Tue,  8 Dec 2026 19:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757283;
	bh=Gk8IGAm5sN3l4cmM41e8PjfHMIThEyOfssaWQf6nUmE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=luaq3AZMLrLGwIoCP4ZHf7JENLpl0miBQwc5HvQi8MARGyvriklFWHK3AIwhH830p
	 SsdW2n32V8Oue7uNhtPTd6E8u5ey6ZVe8xTt999tPx5rl8DBaafvhbTDbY8+1bfHPh
	 FWthaPbRNqoOLbVc8Qz8KnE/c/f57Ms8nBb0I+vLqjLlw/13yueJ/KIFc8yitf7ZS/
	 I5SndLf6UMDDTcnMsSfnUSDSt62qZilQOGrzkg+OZTRWqWOLeDWChaCx5ItjL3KM3P
	 zouciyivLD6jU4Dyj7VPjRlhmzDAzcVMrpm/ta3tTsc7raChPqv0P3meVHHHY0MgUo
	 gn+0DYsH7puWQ==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: send abort notifications when a parent change is
 vetoed
From: Brian Masney <masneyb@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Mike Turquette <mturquette@linaro.org>, Thomas Gleixner <tglx@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com>
References: <20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com>
Date: Tue, 08 Dec 2026 14:14:37 -0500
Message-Id: <179675727721.189647.5393292387332810712.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=3862; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=2NToSfzqayw1SSvjsXoGmEsaSCa3LOFlFpYN8wTUSQs=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlwuXaOBcmMuZ+mbI1Paroh5332apCR6e6jffmLP97X
 fjHg9t7O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZhI5CuGv0KtDznXZj2+ec/6
 n0B90S19378nFcx/zvJgNr3+btaBQ1IM//1vBGtuWTTTI/+xp9G91trZNq5Nqw/mb29r2/lGjJ8
 9kh8A
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi James,

> clk_core_set_parent_nolock() returns directly when a PRE_RATE_CHANGE
> notifier rejects the proposed parent. Consumers notified before the veto
> do not receive ABORT_RATE_CHANGE, even though they may have stopped I/O
> or reserved resources until the transition finishes. The caller also
> receives a positive notifier return value instead of a negative errno.
> 
> Recalculate and notify the unchanged subtree with ABORT_RATE_CHANGE before
> returning -EBUSY, as for other failed parent changes. This lets prepared
> consumers unwind without changing the parent or its rate.
> 
> Extend the mux notifier tests to cover both a self-veto and a later
> notifier vetoing after the first consumer accepted the change. Check the
> abort notification, errno and unchanged parent/rate in both cases.
> 
> Fixes: b2476490ef11 ("clk: introduce the common clock framework")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  drivers/clk/clk.c      |  5 +++-
>  drivers/clk/clk_test.c | 62 +++++++++++++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 65 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f6396725057..75ad5d787013 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -2998,8 +2998,11 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
>  	ret = __clk_speculate_rates(core, p_rate);
>  
>  	/* abort if a driver objects */
> -	if (ret & NOTIFY_STOP_MASK)
> +	if (ret & NOTIFY_STOP_MASK) {
> +		__clk_recalc_rates(core, true, ABORT_RATE_CHANGE);
> +		ret = -EBUSY;

Should update_req be false here since the parent change never happened?

Also, this should go in a separate patch from the tests.

>  		goto runtime_put;
> +	}
>  
>  	/* do the re-parent */
>  	ret = __clk_set_parent(core, parent, p_index);
> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index 0505ed357b20..f7ee22b120c6 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c
> @@ -2364,6 +2364,8 @@ struct clk_mux_notifier_ctx {
>  	struct notifier_block clk_nb;
>  	struct clk_mux_notifier_rate_change pre_rate_change;
>  	struct clk_mux_notifier_rate_change post_rate_change;
> +	bool veto;
> +	bool aborted;
>  };
>  
>  #define NOTIFIER_TIMEOUT_MS 100
> @@ -2381,6 +2383,8 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
>  		ctx->pre_rate_change.new_rate = clk_data->new_rate;
>  		ctx->pre_rate_change.done = true;
>  		wake_up_interruptible(&ctx->pre_rate_change.wq);
> +		if (ctx->veto)
> +			return NOTIFY_BAD;
>  	}
>  
>  	if (action & POST_RATE_CHANGE) {
> @@ -2390,7 +2394,10 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
>  		wake_up_interruptible(&ctx->post_rate_change.wq);
>  	}
>  
> -	return 0;
> +	if (action == ABORT_RATE_CHANGE)
> +		ctx->aborted = true;
> +
> +	return NOTIFY_OK;
>  }
>  
>  static int clk_mux_notifier_test_init(struct kunit *test)
> @@ -2488,8 +2495,61 @@ static void clk_mux_notifier_set_parent_test(struct kunit *test)
>  	clk_put(clk);
>  }
>  
> +static void clk_mux_notifier_veto_parent_test(struct kunit *test)
> +{
> +	struct clk_mux_notifier_ctx *ctx = test->priv;
> +	struct clk *parent = clk_hw_get_clk(&ctx->mux_ctx.parents_ctx[1].hw, NULL);

Use clk_hw_get_clk_kunit(), and this will let you drop the clk_put().

> +	int ret;
> +
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
> +	ctx->veto = true;
> +	ret = clk_set_parent(ctx->clk, parent);
> +	clk_put(parent);
> +
> +	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
> +	KUNIT_EXPECT_TRUE(test, ctx->pre_rate_change.done);
> +	KUNIT_EXPECT_TRUE(test, ctx->aborted);

Would it be worthwhile to test the old/new rates to ensure the rate
didn't actually change?

Brian

-- 
Brian Masney <masneyb@kernel.org>
