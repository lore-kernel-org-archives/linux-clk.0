Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384562;
	b=VUBUQmez6p24uexlANh06X9C63KRyQtFsqJnWLWqA8GDY/5Zu/HpC1/yWoNfxTZO/PM0
	 MGWKj3gWz4BfoCZRIHDndIXlVDa4B0RcahUEZDx5RP95ihfCu3HEfH56l95OKtZ8lspX9
	 t+921DVGqA/SmNbQmCC52TwZtLI/vUr+f/TvCo04y/CjK5LLE0JOATwOOqAr9rR6dlGdF
	 BSqgC25jBAksM5y4jo6PG/oCVujMtYGFC6w4/uZq4HKcYem5yuq0Scu2t97ne394Enx9V
	 OySyJGHPhzCh+krmUG05ntQju38oChP0DbZPnD0uF6fUPQzU1zcnEBr5WnqiGbmlIBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IqhG/Qni516rOT3C//rS8MRr8lFO0XRIdNplAyfpI3E=;
	b=wHzsQXUmdV33qiM+gAlJppgs0GpbuB4clK6WP9bA94QpNRTwCOBuPf98m1EYmtAQ99Vo
	 M3GohzE7RJEyotJBO0gNPmDMCbYFn/JLrrnN+fa9e8+nwceZDN+D+lXpHbSRfH5mjmTB2
	 qQ021nvATeyIxyJqvrrg5A90mBXsE5O7XfS0yZc/gkopLhyuQxSIk0xl7eLWHVGvjmmVz
	 d2pmD02J3lKayGshMiCyMh67aWK1IGXrpikaJO3I7k+j6+hIOz5RjLihbudTy2LqKQmE5
	 DuW+2WrsSztqNMsWqWXA9ZwOmD2zh73Gjg6zEiosNtOpRJs4fD7OXHWUZtecfNMMcZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJq3Y06v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F016606A31D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJq3Y06v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33E01F00936;
	Wed, 16 Dec 2026 01:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384561;
	bh=IqhG/Qni516rOT3C//rS8MRr8lFO0XRIdNplAyfpI3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FJq3Y06vouBp7HwECdgKZZVWm/gQO7VciwzpbitBE4vyavFhWWG+aQubtMbjjEe64
	 230PnxxKiJjezrFDrVl+GYGyASt2aBPk16/54kC+vZ07162NYJ/qaPnpwsA/a6a85V
	 4j+qEWPNq+MApguT5KjiISPll87AND2bdiZqiKQY2ZEyh8s+9RuAbS7DuMRi+tC3km
	 loiHt6hxfSd0OYyryTbkY1V5SutOpOY+yOb/ZLhZgVZQ9ycBgDSGeHIscUsly0CujO
	 nM3qkFlwWnd8myFO0nAAPCcSvmtObvgOeYxmT7Ix/vr4jehhdTQCs79cRhNL4YPGpQ
	 XsY7s62JRKLTA==
Message-ID: <sashiko-outbox-271789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/20] notifier: Add an SRCU call for events that
 cannot be vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-15-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
 <20261215-submit-clk-parent-abort-v1-v4-15-fbef37de800e@gmail.com>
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
Date: Wed, 16 Dec 2026 01:29:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] notifier: srcu_notifier_call_chain_all() omits locking and
  context kernel-doc
--

commit d9a89470081f9a61f39b3799e253a5626d89cb9b
Author: James Hilliard <james.hilliard1@gmail.com>

notifier: Add an SRCU call for events that cannot be vetoed

This commit adds srcu_notifier_call_chain_all(), which walks an entire
SRCU notifier chain while ignoring callback return values including
NOTIFY_STOP_MASK.  It refactors notifier_call_chain() around an internal
__notifier_call_chain() helper to share the traversal logic.

> diff --git a/kernel/notifier.c b/kernel/notifier.c
> index 55fbd2be7407b..f9a908116e2cd 100644
> --- a/kernel/notifier.c
> +++ b/kernel/notifier.c

[ ... ]

> @@ -654,6 +663,25 @@ int srcu_notifier_call_chain(struct srcu_notifier_he=
ad *nh,
>  }
>  EXPORT_SYMBOL_GPL(srcu_notifier_call_chain);
> =20
> +/**
> + * srcu_notifier_call_chain_all - Deliver an event to the entire SRCU ch=
ain
> + * @nh: notifier chain
> + * @val: event passed to each callback
> + * @v: data passed to each callback
> + *
> + * Use for completion events that cannot be vetoed. Ignore all return
> + * values, including NOTIFY_STOP_MASK, so every callback can clean up.
> + */
> +void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
> +				  unsigned long val, void *v)
> +{
> +	int idx;
> +
> +	idx =3D srcu_read_lock(&nh->srcu);
> +	__notifier_call_chain(&nh->head, val, v, -1, NULL, false);
> +	srcu_read_unlock(&nh->srcu, idx);
> +}

[Severity: Low]
Should the kernel-doc for srcu_notifier_call_chain_all() also document
its locking and calling-context requirements?  Like
srcu_notifier_call_chain(), it runs under the chain's SRCU read lock in
process context where callbacks are allowed to block, which future
callers of this public API need to know.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-clk=
-parent-abort-v1-v4-0-fbef37de800e@gmail.com?part=3D15
