Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142736;
	b=OrvstwSHy82UsNf4+cP39OD9dIf9jFTtrZgPGoLA9rbAQg3IhFzQQnho6RfH3R5ni0kH
	 IXEicbwPDnXaQMd6ktaZiCkEpVf+0aKrzPzMFO9SxTYGUQnZDIl+U6kLCnLH7V78Ut3Oo
	 TLacIhii/e04LKcULOztgYEie7DvfZP8GUsVGGcJDy9MKJwL3Ek74y4AHEGWQJrR2E+V/
	 mPjCoPZy9SulJfqv0/f9yCe/cYXwqDpJRXQNFjEUlbDLdHqsIrh0AopKHODX4BXSQbH0K
	 zD6pStJZLMhe/tE4OVLjXY3CO24f0cZs5cFqPF+sN2rqUeFkFuKJ4ak0ZzQnlSAl0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g5Wz/YNeT7BfOwiAr4LpHunJKimSgV535l9FPsxxt24=;
	b=Axn6NWEuDJT2NvgNFoUB+U++pDP0MKWzpFjfPESP/Nja0BceNXuI+hZ6pYpOh3y/Arou
	 3mfupuPI8Z4/5ZRpT1kQpLP0IZnZWrX+U6IvpmyELxLoZKQVwJSaDzoZlaQMnrjv+8ic6
	 z6BsdTDd1F2tvmeqjVaGTkKmbH7u4ALNvWKsHHKfOprGKD8cryAmXpXn5bW/vMqWnSw+2
	 XbbwJXZD6woHD6WNfiyPNtNjRtpRT168imrZtexN1pmH+arag+c2pCxu3GUE3MiE9utuq
	 j6tXgsY2b4ggSAB+HgZj6qz0bpA30sWx4fRWRWqWVuQJgLcJjkFFTrjBOlRwiyt4/kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPmkHnGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FC9606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 06:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPmkHnGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D6B1F00936;
	Sun, 13 Dec 2026 06:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797142736;
	bh=g5Wz/YNeT7BfOwiAr4LpHunJKimSgV535l9FPsxxt24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JPmkHnGWHXOqsvJj2mkexyThMCpIBJif4dJNFpxuVbUO3TIlr1dK/XUHSVOcf/IJ0
	 VOWR8RhQeOBa0G6JRmJkVBIqqMiB0BluJl+EVIdxE96TwkE4PPvjm08drT9FbjhSnd
	 m9ijVz0jJ0XLTWUk8WtfJNYTmJ0iDsU/RdEN7xBJVwRJEmt6O6aebpBBaztFOaK/Ch
	 uBiYyfAEdTeoGmRlzDiYzFdzHpJaQ/X7M/beOkXHpZxaUbj69DJJQvKVwYZN7fbg3+
	 hizdY8/o4DkH88YdeWMQaT/KjrxKxD5BeFnZj9XePkYZ9j/P25gPaNu/PEx+x9o6gg
	 BmBD9yG91PEZg==
Message-ID: <sashiko-outbox-266343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: Add scope-based enable and prepare-enable
 guards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Fan" <peng.fan@linux.dev>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213-clk-guard-v1-2-acd60d1ce09f@nxp.com>
References: <20261213-clk-guard-v1-0-acd60d1ce09f@nxp.com>
 <20261213-clk-guard-v1-2-acd60d1ce09f@nxp.com>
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
Date: Sun, 13 Dec 2026 06:18:55 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] clk: unconditional guards swallow clk_enable() and
  clk_prepare_enable() errors
- [Low] clk: clk_prepare guard name collides with clk_prepare() API
- [Low] clk: DEFINE_CLK_GUARD directly uses private cleanup.h internals
- [Low] clk: clock guard docs omit context requirements and
  clk_prepare_enabled
--

commit b53ffdd14ce4d8d93dfa4d01508d3dda1822a425
Author: Peng Fan <peng.fan@nxp.com>

clk: Add scope-based enable and prepare-enable guards

This commit adds scope-based guard() and ACQUIRE() helpers for
clk_enable()/clk_disable() and clk_prepare_enable()/clk_disable_unprepare()
in include/linux/clk.h.

> diff --git a/include/linux/clk.h b/include/linux/clk.h
> index c4c55c91cb831..f5fdf24b6212e 100644
> --- a/include/linux/clk.h
> +++ b/include/linux/clk.h

[ ... ]

> @@ -1284,4 +1285,52 @@ static inline struct clk *of_clk_get_from_provider=
(struct of_phandle_args *clksp
>  	return of_dev_clk_get_from_provider(NULL, clkspec);
>  }
> =20
> +/*
> + * Scope-based clock enable/disable helpers.
> + *
> + *	guard(clk)(clk);
> + *		=3D> clk_enable() on entry, clk_disable() on scope exit
> + *
> + *	guard(clk_prepare)(clk);
> + *		=3D> clk_prepare_enable() on entry, clk_disable_unprepare() on exit
> + *
> + * NULL clocks are supported as successful no-ops. Cleanup only runs aft=
er a
> + * successful enable operation.
> + *
> + * The unconditional guards above do not report enable errors. Use the
> + * conditional variants together with ACQUIRE()/ACQUIRE_ERR() when the e=
nable
> + * operation may fail:
> + *
> + *	int ret;
> + *
> + *	ACQUIRE(clk_enabled, c)(clk);
> + *	ret =3D ACQUIRE_ERR(clk_enabled, &c);
> + *	if (ret)
> + *		return ret;
> + */

[Severity: Low]
Should this comment document the execution context and prepare-state
requirements for the new guards, as other consumer APIs in clk.h do?

clk and clk_enabled are atomic-safe but require a prepared clock
(otherwise clk_core_enable() warns and returns -ESHUTDOWN), while
clk_prepare and clk_prepare_enabled may sleep.  The comment also omits
the clk_prepare_enabled variant name.

> +#define DEFINE_CLK_GUARD(_name, _enable, _disable, _conditional)		\
> +	DEFINE_CLASS(_name, struct clk *,				\
> +		if (!IS_ERR_OR_NULL(_T))					\
> +			_disable(_T),					\
> +		({							\
> +			int ret =3D _enable(clk);				\
> +									\
> +			ret ? ERR_PTR(ret) : clk;				\
> +		}), struct clk *clk)					\
> +	__DEFINE_CLASS_IS_CONDITIONAL(_name, _conditional);		\
> +	static __always_inline void *					\
> +	class_##_name##_lock_ptr(struct clk **_T)				\
> +	{ return IS_ERR(*_T) ? NULL : (*_T ?: (void *)1); }			\
> +	static __always_inline int					\
> +	class_##_name##_lock_err(struct clk **_T)				\
> +	{ return PTR_ERR_OR_ZERO(*_T); }

[Severity: Low]
Does DEFINE_CLK_GUARD reach into private cleanup.h internals here?

__DEFINE_CLASS_IS_CONDITIONAL(), class_*_lock_ptr(), and class_*_lock_err()
are internal to include/linux/cleanup.h, so refactoring its guard protocol
would break clk.h.  A public nullable-resource guard helper in cleanup.h
would avoid open-coding these hooks here.

> +
> +DEFINE_CLK_GUARD(clk, clk_enable, clk_disable, false)
> +DEFINE_CLK_GUARD(clk_enabled, clk_enable, clk_disable, true)
> +DEFINE_CLK_GUARD(clk_prepare, clk_prepare_enable, clk_disable_unprepare,=
 false)
> +DEFINE_CLK_GUARD(clk_prepare_enabled, clk_prepare_enable, clk_disable_un=
prepare,
> +		 true)

[Severity: Medium]
Can the unconditional clk and clk_prepare guards silently discard
clk_enable() and clk_prepare_enable() failures?

Both can fail (for example on runtime PM resume or a provider callback).
guard() hides the stored ERR_PTR(ret) in an anonymous variable, and
setting _conditional to false makes scoped_guard() enter the body even
when class_*_lock_ptr() returns NULL.

Callers would then continue with the clock disabled, causing bus hangs or
external aborts on unclocked register accesses.  The conditional classes
can also still be passed to guard() unless wrapped behind
ACQUIRE()/ACQUIRE_ERR() macros.

[Severity: Low]
Will the clk_prepare guard name clash with the prepare-only clk_prepare()
API in this header?

clk_prepare() only prepares a clock, whereas guard(clk_prepare) calls
clk_prepare_enable() and clk_disable_unprepare().  Callers expecting
prepare-only semantics would unexpectedly ungate the clock, and the name
is occupied if a true prepare-only guard is added later.

Conversely, clk_enabled calls clk_enable() without preparing (opposite to
devm_clk_get_enabled() here), and using _enabled for conditional variants
diverges from cleanup.h's DEFINE_GUARD_COND() convention of using _try.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-clk-guard-=
v1-0-acd60d1ce09f@nxp.com?part=3D2
