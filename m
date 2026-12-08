Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689382;
	b=S35tSWxZ0Hy88aXB1AAKO4epe/xiaJLmOzPnVrHVfObzim5awFPJTLyFE1Svi6GrWQGE
	 QcRePHnLnDJG73UTTM0c7LpE0hB3mqAnW3qGocYpI3Qc/LiQUMm1aRwo6qONvXKYiEgHt
	 25ugLErEqgi4yM8A0lG2ymz7DGE6M2QQcT+V36uinfvMd8OcT8MerWBCBseHouQlpGfcW
	 BsuqlVDc450XX8dwtNdkt7sIVaTn1zKFbmlA17mSVhsQfB9xmo6Y4lIl5/zBf8/tpdrND
	 YtLMmTVH39X7WOqng634GavNxa7/KMaylMV9DbBZKd0GPhN2AV9eQxOjGjaVnpkbz3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689382;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=p3ROdvJqMSDSp2yjAiROdO6R29D+o/3GjA1AuAuJLMk=;
	b=Dp1KzMEXYMNk4bxYr+Tb4xT8rqb2mcgGaPM0l7vOWeWPHYyxSrSJO44M74xp/igZxtdV
	 RL3fA9PgA9BcBDMjXlDv0c7fKDcjhiotzuM1HG9vXmej5FcTWdQcA1VL3akNOvvyQT4oe
	 aLdOOpdUld4AFz/CLZ52e1EgTZHVaSHPtkwf9CJ0Pus46Vvf0fljwHw+OP7bKMhiPn9v8
	 NPeNih/ZbR6uY3y4m6CFlRuoX6H85ityUuBn23EosPmRDQxy42Ua3nVHMm0MJJ0c5XIDb
	 91KdnZsILk+i0DMk/SWGr4edVU/aB6LVAppb7SQ7w8G9LrHk6I/eRkB0jT03Z/U2JPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqUd2uDY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20526606A31D;
	Tue,  8 Dec 2026 00:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqUd2uDY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 122061F00936;
	Tue,  8 Dec 2026 00:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689382;
	bh=p3ROdvJqMSDSp2yjAiROdO6R29D+o/3GjA1AuAuJLMk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OqUd2uDYfm3ChSwRCBQ2ecxn5NNiLbeBo64zbSWzxMn00zeV8u+jjFCZEvrhj4fk2
	 UIu4xsvrcCXWdgsFmkGyfYqcFL0kk/lo88ySk8YjNKVaFigXGZMX6r9zxYbhEBAWtG
	 Gu8spdGt7CJt+HuUtbElFiPrbYnMSuun7FFw/8sVrHAhq4Vezyj7nQuP2naRAMivbW
	 rfFAzNBFltajEbwXV80uSxijUePi6fGMIZd4OsItBy+YZV53YIf4qkEBkIbFPB5uxK
	 gj+Q+4fQcAuytPiD1f3T7DQj+wl76tvGUQ1wnPgY19j11rMRT4TvvuRUm6vkoIl0N8
	 VXZ5SImTr7BLg==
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
Subject: Re: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
From: Brian Masney <masneyb@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 andriy.shevchenko@linux.intel.com, lee@kernel.org, 
 mika.westerberg@linux.intel.com, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
References: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
Date: Mon, 07 Dec 2026 19:22:53 -0500
Message-Id: <179668937303.102703.17716783764338773590.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=3126; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=tt5SUBzV885XNOVX5fGgmLgQ+cD+5iTRe2UOgbCwmHs=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFfe9uXG7RYMb4fJV46pnlVTnJTe2B/G//i3mlqz2tC
 TkgtO5ORykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABPhXMfIsCOogZfN8rP25NUb
 W/6+CpIIePFgV1bf2jUVa25/DQm0jmFkuJdfJhp26+rUwpwz357wbml2FVh7QfRN/qp3/3i3R86
 N4AUA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Tian,

> Clock cleanup walks the parent chain with clk_unregister(), which
> does not free the separately allocated providers. It also misses the
> enable gate when divider registration fails before updating the chain
> head.
> 
> Track each successful registration and use its matching destructor in
> reverse order. Export the fractional-divider destructor for modular
> LPSS users.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 4b45efe85263 ("mfd: Add support for Intel Sunrisepoint LPSS devices")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/clk/clk-fractional-divider.c |  1 +
>  drivers/mfd/intel-lpss.c             | 29 ++++++++++++++++++----------
>  2 files changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/clk/clk-fractional-divider.c b/drivers/clk/clk-fractional-divider.c
> index c8e00d75cd14..c8a480d0246b 100644
> --- a/drivers/clk/clk-fractional-divider.c
> +++ b/drivers/clk/clk-fractional-divider.c
> @@ -330,3 +330,4 @@ void clk_hw_unregister_fractional_divider(struct clk_hw *hw)
>  	clk_hw_unregister(hw);
>  	kfree(fd);
>  }
> +EXPORT_SYMBOL_GPL(clk_hw_unregister_fractional_divider);

This would need to be a separate patch. Take a look at commit
39b44cff4ad4 ("clk: fractional-divider: Add hw based registration
APIs"). clk_hw_unregister_fractional_divider() was added to
include/linux/clk-provider.h, however it wasn't actually exported, and
is not used anywhere. This looks to me that the original intention was
this should be exported.

> diff --git a/drivers/mfd/intel-lpss.c b/drivers/mfd/intel-lpss.c
> index 29f30ef0da99..d703c7b85129 100644
> --- a/drivers/mfd/intel-lpss.c
> +++ b/drivers/mfd/intel-lpss.c
> @@ -81,6 +81,10 @@ struct intel_lpss {
>  	const struct intel_lpss_platform_info *info;
>  	enum intel_lpss_dev_type type;
>  	struct clk *clk;
> +	struct clk *clk_root;
> +	struct clk *clk_enable;
> +	struct clk *clk_divider;
> +	struct clk *clk_update;

The struct clk should be in the provider; these should be clk_hw.

>  	struct clk_lookup *clock;
>  	struct mfd_cell *cell;
>  	struct device *dev;
> @@ -276,15 +280,16 @@ static void intel_lpss_init_dev(const struct intel_lpss *lpss)
>  		writel(value, lpss->priv + LPSS_PRIV_SSP_REG);
>  }
>  
> -static void intel_lpss_unregister_clock_tree(struct clk *clk)
> +static void intel_lpss_unregister_clock_tree(struct intel_lpss *lpss)
>  {
> -	struct clk *parent;
> -
> -	while (clk) {
> -		parent = clk_get_parent(clk);
> -		clk_unregister(clk);
> -		clk = parent;
> -	}
> +	if (lpss->clk_update)
> +		clk_unregister_gate(lpss->clk_update);

I think a cleaner way to clean this up is to register the clocks with
devm_clk_hw_register_gate() or one of the other variants available.

> +	if (lpss->clk_divider)
> +		clk_hw_unregister_fractional_divider(__clk_get_hw(lpss->clk_divider));

It looks like you'll need a devm_ variant created for the fractional
divider, which should be a separate patch as well.

Brian

-- 
Brian Masney <masneyb@kernel.org>
