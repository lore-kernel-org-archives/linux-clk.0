Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721532;
	b=eU4vmAFAivWYuyEABs+UWzVQH1ysdIBud/r90NaU2bAzHTm0rdpWbkBh/x7+LAWPE8z5
	 ErYVGmxwfNMj5HeZEWj+W865us85JwEyOZq6k8TmiVt5PzYMlYIpCBKcuq/Qj21Nh4hAw
	 VVDpCm3BgIkfC5rVdplsWD3aKMpw22CFDo0inCC+s1whnsVPAo/wuSgvkw9njucsM0QBu
	 13EBUczaNaAUwti3q+27bOM2AzVvvRs75axhlz5HkQ6mNpuXGB0f/CbSiXdEILqsYYM4h
	 EAjzh2prTHPQ21V8Ha1VO78EHwmI6PTDFPxwAmW0HavSV83j2rVfQYqi6MaH0eTd2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LdIY0VeJBqrCpL3wI1XcYZFd5IHEsbdUGVjS8e4tg6E=;
	b=goUI0XLV51zxm5a9QrPUYXtVHMuS9CiV2HqlvyHLdibptQTW2PerPTcziDdWIhDkI9jW
	 UCaU9C02h2YnPosl5OQwwXVLUJpA7uNVYo9g9Q8uyi98O7yAbIkbU5rQjjKnAhblaJbxK
	 sBxGFoGibnFoDDWXl2CtqXC8wQ9yt0wSzA7VKSUTEvL9zGqvltHPuUHR85F+AxJVPay5Q
	 wfNP8xhtt+ZLeQ0IJofK2FJWbNOYXGrhLS0/bCwgNl5ZiUsg9e017Hf/FW634nOfi9r8Q
	 8llmitOkbi9vwmVFrAFJ63u1GgNqWV3eHX3yqPVRPXaqh/M8f89WXNyWNHsltr1NElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orGVoY8M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC0D606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 23:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orGVoY8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336E61F000D9;
	Sat, 19 Dec 2026 23:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721532;
	bh=LdIY0VeJBqrCpL3wI1XcYZFd5IHEsbdUGVjS8e4tg6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=orGVoY8MGKzCXFn65prCV0yHJflsFULVavVSARlCzY+/x5R9LCseGPYAAsUR39Rd3
	 ajx6Uhdz26zGntnQ3Wu1qCro3LIyN14EEb4b+908/le0pUAwb1QouyVtnpHA9KKj1j
	 0U4jyFg8jhm/QwG1QFmT8BvTd/5rVKGYzslwbU+K+QQt/O0zzA2SJZsVN0GmFw9g4H
	 NvgbtTXVwZE5//dQsiRWKH83WrWH/HwzAx09l3ACH3vzsgp8hTgaAnKHen7IQDkuqI
	 RqtpGXYNdxZ/X4N6Ks7hWUJ+9w2iS3jhSJ/vmzhT7S+27lPQbcJoyUtv+C8Ryq+6t+
	 Xc8Ck2r+E0tlg==
Message-ID: <sashiko-outbox-279919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 21/25] clk: Propagate runtime PM errors when
 predicting clock rates
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-21-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
 <20261219-submit-clk-parent-abort-v1-v5-21-7134c0b13e45@gmail.com>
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
Date: Sat, 19 Dec 2026 23:05:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clk: clk_recalc() PM errors on idle descendants break shared
  ancestor changes
- [High] clk: clk_notify_parent_change() PM error causes UAF in
  clk_unregister()
- [Medium] clk: clk_calc_new_rates() runs clk_calc_subtree() after
  parent returns NULL
- [Medium] clk: clk_calc_subtree() early return leaves dirty staging for
  nested changes
--

commit ba41280a203c078a06d391d2cbb0899cbc78ab43
Author: James Hilliard <james.hilliard1@gmail.com>

clk: Propagate runtime PM errors when predicting clock rates

This commit changes clk_recalc() to return runtime PM resume errors
separately from the recalculated rate, and propagates those errors in
clk_notify_parent_change() and clk_calc_subtree() so rate and parent
changes fail before modifying hardware.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index c7c557152083b..97e77c2ad3886 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -2424,7 +2431,9 @@ static int clk_notify_parent_change(struct clk_core=
 *core, unsigned long parent_
> =20
>  	lockdep_assert_held(&prepare_lock);
> =20
> -	new_rate =3D clk_recalc(core, parent_rate);
> +	ret =3D clk_recalc(core, parent_rate, &new_rate);
> +	if (ret)
> +		return ret;

[Severity: High]
Can propagating runtime PM errors here cause a use-after-free in
clk_unregister()?

clk_unregister() orphans each child by calling
clk_core_set_parent_nolock(child, NULL) and ignores the return value
before dropping the registration reference via
kref_put(&clk->core->ref, __clk_release).  If any clock in a child's
subtree has rpm_enabled and fails clk_pm_runtime_get() during teardown
(for example -EACCES after pm_runtime_disable()),
clk_notify_parent_change() now aborts before __clk_set_parent() unlinks
the child.

Because children do not hold a kref on their parent, __clk_release()
frees clk->core while child->parent and child->child_node.pprev still
point into it.  Any later clk_unregister(child) or reparent then writes
through the dangling pprev into freed slab memory.

[ ... ]

> @@ -2442,9 +2451,11 @@ static int clk_notify_parent_change(struct clk_cor=
e *core, unsigned long parent_
>  }
> =20
>  static void clk_calc_subtree(struct clk_core *core, unsigned long new_ra=
te,
> -			     struct clk_core *new_parent, u8 p_index)
> +			     struct clk_core *new_parent, u8 p_index, int *error)
>  {
>  	struct clk_core *child;
> +	unsigned long rate;
> +	int ret;
> =20
>  	core->new_rate =3D new_rate;
>  	core->new_parent =3D new_parent;
> @@ -2455,17 +2466,24 @@ static void clk_calc_subtree(struct clk_core *cor=
e, unsigned long new_rate,
>  		new_parent->new_child =3D core;
> =20
>  	hlist_for_each_entry(child, &core->children, child_node) {
> -		child->new_rate =3D clk_recalc(child, new_rate);
> -		clk_calc_subtree(child, child->new_rate, NULL, 0);
> +		ret =3D clk_recalc(child, new_rate, &rate);
> +		if (ret && error) {
> +			*error =3D ret;
> +			return;
> +		}
> +		clk_calc_subtree(child, rate, NULL, 0, error);
> +		if (error && *error)
> +			return;
>  	}
>  }

[Severity: High]
Will failing clk_calc_subtree() and clk_notify_parent_change() on every
descendant clk_recalc() error break shared ancestor rate and parent
changes during system suspend?

During suspend, device_suspend_late() disables runtime PM on every device
(and device_suspend() does so earlier for direct_complete devices), so
pm_runtime_resume_and_get() returns -EACCES for any idle,
runtime-suspended subordinate clock controller (such as exynos5_subcmu
dividers under a shared top-level CMU clock).  Aborting on that error
prevents scaling or reparenting the shared ancestor even when the idle
subtree has no notifiers and no active consumers.

clk_pre_rate_change() only enforces runtime PM on paths that actually
have pending notifications.  Should clk_recalc() errors likewise be
ignored for subtrees with no registered notifiers?

[Severity: Medium]
If a nested clk_set_rate() aborts here, do the staged new_parent,
new_child, and partial new_rate values stay visible to the enclosing
rate change?

Because prepare_lock allows reentrant clk_set_rate() calls from
PRE_RATE_CHANGE notifiers (for example c910_clk_notifier_cb()), a nested
call that aborts mid-subtree leaves its staging fields behind:

clk_core_set_rate_nolock(A, ...)
  clk_calc_new_rates(A, ...)
  clk_pre_rate_change(A, ...)
    <PRE_RATE_CHANGE notifier>
      clk_set_rate(X, ...)
        clk_calc_subtree(X, ..., B, ...)
          B->new_child =3D X
          clk_recalc(Y, ...) -> -EACCES  <-- aborts without rollback
  clk_pre_rate_change(B, ...)
    clk_pre_rate_change(B->new_child)    <-- uses dirty B->new_child
  clk_change_rate(A)
    clk_change_rate(B->new_child)        <-- applies failed reparent

When control returns to the outer walk, clk_pre_rate_change() and
clk_change_rate() can follow the dirty B->new_child to apply the failed
reparent with unupdated descendant rates, or skip a child whose
new_parent was overwritten.

[ ... ]

> @@ -2513,7 +2531,7 @@ static struct clk_core *clk_calc_new_rates(struct c=
lk_core *core,
>  		return NULL;
>  	} else {
>  		/* pass-through clock with adjustable parent */
> -		top =3D clk_calc_new_rates(parent, rate);
> +		top =3D clk_calc_new_rates(parent, rate, error);
>  		new_rate =3D parent->new_rate;
>  		goto out;
>  	}
> @@ -2538,10 +2556,11 @@ static struct clk_core *clk_calc_new_rates(struct=
 clk_core *core,
> =20
>  	if ((core->flags & CLK_SET_RATE_PARENT) && parent &&
>  	    best_parent_rate !=3D parent->rate)
> -		top =3D clk_calc_new_rates(parent, best_parent_rate);
> +		top =3D clk_calc_new_rates(parent, best_parent_rate, error);
> =20
>  out:
> -	clk_calc_subtree(core, new_rate, parent, p_index);
> +	if (!error || !*error)
> +		clk_calc_subtree(core, new_rate, parent, p_index, error);
> =20
>  	return top;
>  }

[Severity: Medium]
Should the guard at out: also check top when error is non-NULL?

If the recursive clk_calc_new_rates(parent, ...) returns NULL with *error
still 0 (for example when a prepared parent has CLK_SET_PARENT_GATE or
the rounded rate is out of bounds), clk_calc_subtree() still runs on an
already-failed request.  On the pass-through path it passes a stale or
zero parent->new_rate to child recalc_rate() callbacks, and if any child
fails clk_pm_runtime_get(), *error is set and masks the -EINVAL return
because clk_core_set_rate_nolock() checks ret before !top.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-clk=
-parent-abort-v1-v5-0-7134c0b13e45@gmail.com?part=3D21
