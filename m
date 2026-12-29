Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507876;
	b=f6rt6acd704T3r2WoOZHgxIjoQ3P/ZsFFSp/Q8wYxb5shwg/g01qdYVozMkDxMeGgN80
	 5SIWaO00h8oNHbBjKcYzhOh9t+SLIP6utEIo+EdsnCzTG+LnplFZ6lmDA+Rt6dOWaInBW
	 lkamCtIPUy4F9ydDWR9AB+KlCLLsWJF5oeJy2K93q++CcqKD+ktkwZCeimGhltQkOblcq
	 5Bqn9IIeklmyTeOnOd8pTaLZb6apiPR9VSUct6rUstXa1BLj6ShBAA4URywwlukg916UG
	 y4a045t7PEVlOckURO5ts6ih78+4WYNam6YpwuVWu44UWSdmiWcmKID/RinPd9vnWng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b6o1hxyy56wPdX3OGpGbEJuNo5SqW6cmHEI+vtDjvuE=;
	b=sUPQe67LMrYUlY93baxLZ2UZF8jIeLQjkBd6gpBHMJekLMlW8URobTWr/9XjLTQdp3s7
	 LooSXUbOoiRa9PU8/7A50rbOWOIOjtSJ1gYx2u87Mlr5CHNaWb9XuEIi0EPWJVgMmeDq5
	 5WTKP+xSUZFccKlyycF/L5qZrKIZnSIKcVjPw4D3HTXV9V3xsUNhAc25nRzyirxjRoWrJ
	 a8VY5g3ADghsuNCfRCficq6T3NkclXgC52455jg32/DHEWU+m9eYqJK4DxLjPsYIkNmv8
	 Q/1YEfXuQYjT71u2BvvQzBxeRvRswHWcn3POwkAHMx7xf5K0M59qDV48HL3+qKygD/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab7zvga5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9694F606A6AC
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab7zvga5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E301F000DB;
	Tue, 29 Dec 2026 01:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507876;
	bh=b6o1hxyy56wPdX3OGpGbEJuNo5SqW6cmHEI+vtDjvuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ab7zvga52Qh5oclq8v4LY82SuQW2viPfkQrAnUTqIe+gGCoYmvJP9KjvzbASXSYWR
	 grvQtNxRudFaj6Mcq7WKIP74wzSUynJLap+QPpHMiqChqYTnpRRLS7RhNcktQjAKpZ
	 J01HgUMUED6wzPBy8WUTifJnzamF7vDpYL1A8yGfTg6DPjzjyTBvuRBq3LQ1kyGi2P
	 9bm4ZqY+pry7q1b2JDbGrlIy0k8ydUZ63de7xYTCn1FtX/MdfCDfF2/jkot90kAlyG
	 qRLJy5WtFlcixNNlt1J8U0VcUNcqDQm2QrUjWBwHzb9PJVr/WSB8IymYg7NbRY+UOu
	 hgwOsPu+4Sbdw==
Message-ID: <sashiko-outbox-291037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 21/25] clk: Propagate runtime PM errors when
 predicting clock rates
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-21-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
 <20261228-submit-clk-parent-abort-v1-v6-21-711ca1c55cfa@gmail.com>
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
Date: Tue, 29 Dec 2026 01:31:15 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] clk: unsafe child walk and unchecked clk_core_orphan() in
  clk_unregister()
- [Medium] clk: missing protect_count migration on orphan re-adoption
- [Medium] clk: duplicate change->child visits after callback
  reparenting
- [Medium] clk: per-call GFP_NOWAIT slab churn and ENOMEM risk in
  clk_rate_save()
- [Medium] clk: missing protect_count migration causes underflow in
  clk_core_orphan()
--

commit 9d4f17333be4415df064e237a386bdc222b66a25
Author: James Hilliard <james.hilliard1@gmail.com>

clk: Propagate runtime PM errors when predicting clock rates

This commit propagates runtime PM resume errors during rate prediction so
monitored clocks are not changed without accurate PRE notifications, moves
speculative rate and topology state into per-request records, and forces
remaining children onto the orphan list before unregistering a parent clock.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index c7c557152083b..7dee2e7c77114 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> +/* Stage each clock once without modifying an enclosing request's propos=
al. */
> +static int clk_rate_save(struct clk_core *core)
> +{
> +	struct clk_rate_context *rates =3D clk_active_change->rates;
> +	struct clk_rate_change_block *block =3D rates->changes;
> +	struct clk_rate_change *change;
> +
> +	if (clk_rate_change_for(core))
> +		return 0;
> +
> +	if (block->count =3D=3D CLK_RATE_INLINE_CHANGES) {
> +		block =3D kmalloc_obj(*block, GFP_NOWAIT);
> +		if (!block)
> +			return -ENOMEM;
> +		block->previous =3D rates->changes;
> +		block->count =3D 0;
> +		rates->changes =3D block;
> +	}

[ ... ]

> +static void clk_rate_restore(struct clk_rate_context *rates)
> +{
> +	struct clk_rate_change_block *block =3D rates->changes;
> +	struct clk_rate_change *change;
> +
> +	for (;;) {
> +		while (block->count) {
> +			change =3D &block->changes[--block->count];
> +			change->core->rate_change =3D change->previous;
> +		}
> +		if (block =3D=3D &rates->inline_changes)
> +			break;
> +		rates->changes =3D block->previous;
> +		kfree(block);
> +		block =3D rates->changes;
> +	}
> +}

[Severity: Medium]
Can clk_rate_save() introduce spurious -ENOMEM failures and slab churn on
ordinary non-nested clk_set_rate() calls?

Previously, speculative fields lived in struct clk_core with no dynamic
allocations.  Now any rate change whose subtree exceeds 8 clocks, such as
DVFS transitions via _opp_config_clk_single() on a shared PLL, allocates and
frees kmalloc-512 blocks with GFP_NOWAIT under prepare_lock.

Because GFP_NOWAIT skips direct reclaim, this can fail under memory pressur=
e.
Reusing a persistent prepare_lock-protected scratch buffer for non-nested
requests (or keeping non-nested storage on struct clk_core, as
clk_notify_pre() does) would avoid both churn and -ENOMEM regressions.

[ ... ]

>  	/* handle the new child who might not be in core->children yet */
> -	if (core->new_child) {
> -		ret =3D clk_pre_rate_change(core->new_child, rpm);
> +	if (change->child && change->child->parent !=3D core) {
> +		ret =3D clk_pre_rate_change(change->child, rpm, error);
>  		if (ret)
>  			err =3D ret;
>  	}

[Severity: Medium]
Can removing the new_child clearing in clk_reparent() cause change->child to
be visited twice when a callback reparents it during the children loop?

If an earlier PRE_RATE_CHANGE callback attaches change->child to core, the
children loop visits it and records it in clk_active_change->pending.  If i=
ts
own or a sibling's callback then parks it on a bypass parent, the post-loop
check runs clk_pre_rate_change() again and clk_notify_pre() returns -EBUSY.

clk_change_rate() has the same check and can re-apply set_parent()/set_rate=
()
and emit duplicate POST_RATE_CHANGE notifications if a callback reparents
change->child away after the loop visits it.  Tracking whether change->child
was already visited in the loop would avoid revisiting it.

[ ... ]

> @@ -4903,6 +5043,31 @@ static void clk_core_evict_parent_cache(struct clk=
_core *core)
> =20
>  }
> =20
> +/*
> + * The old provider is going away even if a notifier or runtime PM vetoes
> + * the normal reparent. No hardware parent switch is needed for an orpha=
n.
> + */
> +static void clk_core_orphan(struct clk_core *core)
> +{
> +	struct clk_core *parent =3D core->parent;
> +	unsigned long flags;
> +
> +	lockdep_assert_held(&prepare_lock);
> +
> +	/* Migrate the enabled reference atomically with the topology change. */
> +	flags =3D clk_enable_lock();
> +	clk_reparent(core, NULL);
> +	if (core->enable_count)
> +		clk_core_disable(parent);
> +	clk_enable_unlock(flags);
> +
> +	if (core->protect_count)
> +		clk_core_rate_unprotect(parent);
> +	if (core->prepare_count)
> +		clk_core_unprepare(parent);
> +	clk_core_recalc_reparent(core);
> +}

[Severity: Medium]
Does dropping parent's protect_count here without migrating protect_count on
orphan re-adoption leave a replacement parent unprotected and cause a later
underflow?

clk_core_orphan() moves a rate-protected child (via clk_rate_exclusive_get()
or a prepared CLK_SET_RATE_GATE clock) onto clk_orphan_list with
core->protect_count still non-zero.  When a replacement parent registers,
clk_core_reparent_orphans_nolock() never calls clk_core_rate_protect(parent=
).

The adopted parent can then undergo unprotected rate changes, and when the
child is later unprotected or unprepared, clk_core_rate_unprotect()
underflows parent->protect_count, hitting WARN or dropping another sibling's
protection.

[Severity: Medium]
Can clk_core_orphan() itself underflow parent->protect_count when
unregistering the parent of a clock that was protected before adoption?

An orphan registered with CLK_IS_CRITICAL | CLK_SET_RATE_GATE (or protected
by a consumer before its parent appears) has protect_count > 0 when
clk_core_reparent_orphans_nolock() attaches it without incrementing
parent->protect_count.

When that parent is later unregistered, clk_core_set_parent_nolock() returns
-EBUSY and clk_core_orphan() unconditionally calls
clk_core_rate_unprotect(parent), hitting WARN on underflow or stealing
another holder's protection on parent and its ancestors.

Calling clk_core_rate_protect(parent) when adopting a protected orphan in
clk_core_reparent_orphans_nolock() would restore symmetry with
clk_core_orphan().

[ ... ]

> @@ -4926,6 +5091,18 @@ void clk_unregister(struct clk *clk)
>  		clk_prepare_unlock();
>  		return;
>  	}
> +	if (!hlist_empty(&clk->core->children)) {
> +		struct clk_core *child;
> +		struct hlist_node *t;
> +
> +		/* Drop inherited references while the old provider is usable. */
> +		hlist_for_each_entry_safe(child, t, &clk->core->children,
> +					  child_node) {
> +			if (clk_core_set_parent_nolock(child, NULL))
> +				clk_core_orphan(child);
> +		}
> +	}

[Severity: Medium]
Is this child walk and unconditional clk_core_orphan(child) safe if a
reentrant notifier or runtime PM callback mutates parent/child links?

clk_prepare_lock() is reentrant for the owning task, so callbacks run by
clk_core_set_parent_nolock() and clk_core_orphan() can call clk_set_parent()
or clk_hw_set_parent() (as g12a_sys_pll_notifier_cb() does).

If a PRE_RATE_CHANGE notifier reparents child to a surviving parent P2 and
vetoes the orphan transition, clk_core_set_parent_nolock() returns -EBUSY a=
nd
clk_core_orphan(child) detaches child from P2 and drops P2's enable, protec=
t,
and prepare counts.

Also, hlist_for_each_entry_safe() caches t =3D child->child_node.next before
callbacks run, so reparenting sibling t onto another parent walks into that
parent's children list and orphans unrelated clocks (or dereferences freed
memory if t is unregistered).

Because clk->core is still in clk_hashtable and parent caches during the
loop, a callback reparenting a clock onto clk->core inserts it at the head =
of
clk->core->children behind the cursor, leaving it pointing at freed memory
after kref_put().

Draining clk->core->children with while (!hlist_empty(&clk->core->children))
taking the first entry and guarding clk_core_orphan(child) with
child->parent =3D=3D clk->core avoids these issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-submit-clk=
-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com?part=3D21
