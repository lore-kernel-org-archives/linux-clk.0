Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680322;
	b=CF8BKWdQB9c3ps6yNjfStRX2pfMUW6aHZ/D9j7JMqAVM2y6pAr372KQLvK0ymNA7tCDq
	 QpCN4LvonIISOKCpQoLLksYKYvANHYyFNDVuFIygEvfWwsVu55FvvLQ8prCuLpj14P+/h
	 YvsjKBYyD19jsBOQpwm5/6gfrX0r5SakJGe32lXHt3N38008a0B6G15bpAJfgIsBamogX
	 sEhYB+pqy539FSPzQ1XyNHTEtEZpWeHlcv2Fv5AQZzAgE01O8ISU2C7tBhNIgsWws5BTP
	 LNwQZFHPsRQahrGTPbvhq5TuMYnIHxg4KKihFV6d9QT+kKbcus0JkQjaWZldVTWGX1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XgQfpIojENY8My7b5/giI4mJk2av0/H6LH9KenUnC8E=;
	b=aYTqVvh+MaBYUfvysOkUXdmsj0XnZiUIpz2z1mJggsX7D6x1Vw2gCiiDj8s7Wb3gB1+d
	 e/6q/NdhSHHV0enROkt5vNUmGRuua3aC7hyGClBkNuDF3m9FEk7i3w0/NHQTF89WrfDN6
	 fB1gNWSeA4O98PzW29robUd7PU+qRk8VzXVFeTVYlH/gMcaRB0/t0ej94xxFcV2QgtJFC
	 AVLOR82ZImvKxx073Y0ug7wFSUn4BMSAF9TMMnqwkHGMDR5nUgTxRGCDh5yBp0Q8baUu+
	 f3k5M40Q7rsKmW0Ehb5xN10eW2Uf6NRaBG5TLdT8C8gRcVNUwjl2ory9+DcLC+u86dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYGj5QNy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A60B606A31F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 01:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYGj5QNy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D88441F000DB;
	Thu, 31 Dec 2026 01:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798680322;
	bh=XgQfpIojENY8My7b5/giI4mJk2av0/H6LH9KenUnC8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aYGj5QNy387qsUluz1gwQpkA/j7sfGZpuEMQVfVF+JipG/ym+aw4Dt2DwQVLb2tSp
	 wMeMaHXm5sYufmgE2BrRZCpUcHvYwXS/lr/Z2RnkqtXz///TOgpARNXOVxtKqkSjIJ
	 E3FaYXxKCs6GCTp0jhDMItyhttjqBfilHd7TNN7JPI22k0Ripq+zRf/7woneJD3Ysh
	 a1vbzl78tpnXTza+nAwcNPxg6jq/cWPg6DDzh5r7yKHg4rFms1iZw4+fJ8EMIPoLWz
	 NlzcPe82/QbbOPIX0IF5iUSwtk2oL1GkGKtSh1JV7ctgnwTDq6nrAndTKkAyy7ZIof
	 G4G2LmpSkIqrg==
Message-ID: <sashiko-outbox-293468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 21/25] clk: Propagate runtime PM errors when
 predicting clock rates
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-21-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
 <20261230-submit-clk-parent-abort-v1-v7-21-6d602ab83f8d@gmail.com>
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
Date: Thu, 31 Dec 2026 01:25:21 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] clk: __clk_core_init() misses topology_changed on new child
  attach
- [Medium] clk: clk_validate_rate_change() skips live parent check on
  top
- [Medium] clk: failed_parent strands orphans after parent adoption
- [Medium] clk: clk_change_rate_subtree() skips siblings moved behind
  cursor
- [Medium] clk: detached new parent leaves migrating child unrefreshed
- [Medium] clk: unpinned clk_core pointers in clk_core_set_rate_nolock()
  cause UAF
- [Medium] clk: unpinned child pointer in clk_unregister() causes UAF
- [Medium] clk: old_parent sampled after runtime PM in
  clk_core_set_parent_nolock()
--

commit dc547f6e3ea0e06a70a9ccaca72d1bd0f70041ed
Author: James Hilliard <james.hilliard1@gmail.com>

clk: Propagate runtime PM errors when predicting clock rates

This commit propagates runtime PM errors during clock rate prediction,
moves speculative rate-change state into per-request clk_rate_change
records, and adds topology validation, failed-reparent recovery, and
orphan handling during unregistration and adoption.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 76281ada4ee54..e2e2873df2290 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -2317,13 +2350,17 @@ static void clk_reparent(struct clk_core *core, s=
truct clk_core *new_parent)
>  	}
> =20
>  	core->parent =3D new_parent;
> +	for (ctx =3D clk_active_change; ctx; ctx =3D ctx->parent)
> +		if (ctx->rates)
> +			ctx->rates->topology_changed =3D true;
>  }

[Severity: Medium]
Can a new child registered during a PRE_RATE_CHANGE or runtime-resume
callback bypass clk_validate_rate_change()?

clk_reparent() is the only place that sets topology_changed, while
__clk_core_init() links a newly registered clock directly onto
parent->children without marking active rate contexts:

drivers/clk/clk.c:__clk_core_init() {
	...
	if (parent) {
		hlist_add_head(&core->child_node, &parent->children);
		core->orphan =3D parent->orphan;
	...
}

If a callback re-enters under prepare_lock and registers a child under a
planned parent behind the PRE_RATE_CHANGE cursor or during
clk_rate_pm_get(), rates.topology_changed stays false.
clk_core_set_rate_nolock() then skips clk_validate_rate_change(), and
clk_change_rate_subtree() treats the unplanned child as a POST_RATE_CHANGE
attachment, delivering POST_RATE_CHANGE without PRE_RATE_CHANGE or
pre-acquired runtime-PM references.

[ ... ]

> +/* Stage each clock once without modifying an enclosing request's propos=
al. */
> +static int clk_rate_save(struct clk_core *core)
> +{
> +	struct clk_rate_context *rates =3D clk_active_change->rates;
> +	struct clk_rate_change *change =3D core->rate_change;
> +	struct clk_rate_change *previous =3D NULL;
> +
> +	if (clk_rate_change_for(core))
> +		return 0;
> +
> +	/* Only overlap with an enclosing request needs temporary storage. */
> +	if (change->context) {
> +		previous =3D change;
> +		change =3D kmalloc_obj(*change, GFP_NOWAIT);
> +		if (!change)
> +			return -ENOMEM;
> +	}
> +
> +	*change =3D (struct clk_rate_change) {
> +		.core =3D core,
> +		.context =3D clk_active_change,
> +		.previous =3D previous,
> +		.next =3D rates->changes,
> +		.rate =3D core->rate,
> +	};
> +	rates->changes =3D change;
> +	core->rate_change =3D change;
> +	return 0;
> +}
> +
> +static void clk_rate_restore(struct clk_rate_context *rates)
> +{
> +	struct clk_rate_change *change;
> +
> +	while ((change =3D rates->changes)) {
> +		rates->changes =3D change->next;
> +		if (change->previous) {
> +			change->core->rate_change =3D change->previous;
> +			kfree(change);
> +		} else {
> +			change->context =3D NULL;
> +		}
> +	}
> +}

[Severity: Medium]
Can clk_rate_restore() and clk_rate_pm_put() hit a use-after-free if a
reentrant callback unregisters a clock in the active rate plan?

clk_rate_save() and clk_rate_pm_add() store raw struct clk_core pointers
in rates->changes and rpm->refs[] without taking kref_get(&core->ref).
Because prepare_lock is reentrant for its owner, a PRE_RATE_CHANGE or
runtime-resume callback can unregister a planned clock whose refcount is 1:

clk_core_set_rate_nolock()
  clk_rate_save(c)
  clk_pre_rate_change()
    <notifier callback>
      clk_unregister(c->hw->clk)
        kref_put(&c->ref, __clk_release)
          kfree(c->rate_change)  /* when not embedded */
          kfree(c)
  clk_rate_restore(&rates)
    change->context =3D NULL       <-- use-after-free
  clk_rate_pm_put(&rpm)
    rpm->refs[i]->rate_pm_held =3D false  <-- use-after-free

When CLK_CORE_EMBED_RATE_CHANGE is not defined and an overlaid nested
record was allocated, __clk_release() frees that temporary record via
kfree(core->rate_change), so clk_rate_restore() also double frees it and
leaks the base record.

[ ... ]

> +/* A PRE or resume callback can attach or move children behind the curso=
r. */
> +static int clk_validate_rate_change(struct clk_core *core,
> +				    struct clk_core *parent)
> +{
> +	struct clk_rate_change *change =3D clk_rate_change_for(core);
> +	struct clk_core *child;
> +	int ret;
> +
> +	if (!change || !change->pre_visited ||
> +	    (parent && change->parent !=3D parent))
> +		return -EBUSY;
> +	if (change->validation_visited)
> +		return 0;
> +	change->validation_visited =3D true;

[Severity: Medium]
Should clk_validate_rate_change() also check core->parent =3D=3D change->pa=
rent
for the top clock when !change->reparent?

clk_core_set_rate_nolock() calls clk_validate_rate_change(top, NULL), so
the parent check is skipped for top.  If a PRE_RATE_CHANGE or
runtime-resume callback reparents or orphans top, validation succeeds and
clk_change_rate_subtree() programs top->ops->set_rate() with the stale
planned change->rate against the new live parent rate (or 0 if orphaned).

[ ... ]

> +	hlist_for_each_entry(child, &core->children, child_node) {
> +		struct clk_rate_change *next =3D clk_rate_change_for(child);
> +
> +		if (next && next->reparent && next->parent !=3D core)
> +			continue;
> +		ret =3D clk_validate_rate_change(child, core);
> +		if (ret)
> +			return ret;
> +	}
> +	if (change->child && change->child->parent !=3D core)
> +		return clk_validate_rate_change(change->child, core);
> +	return 0;
> +}

[Severity: Medium]
What happens if a callback detaches a migrating clock's planned new parent
from a shared rate-changing root?

Suppose root R has children P_old and P_new, and clock M is planned to
migrate from P_old to P_new.  If a PRE_RATE_CHANGE or runtime-resume
callback reparents P_new outside R's subtree, clk_validate_rate_change(R)
never visits P_new and skips M under P_old without checking that P_new was
reached.

clk_change_rate(R) then updates R and P_old in hardware, skips M under
P_old because next->reparent is still set, and never visits detached P_new.
clk_core_set_rate_nolock() commits req_rate and returns 0, while M stays on
the rate-changed P_old with a stale cached rate and receives
ABORT_RATE_CHANGE.  Detaching P_new during R's POST_RATE_CHANGE callback
causes the same missed refresh.

[ ... ]

> +	if (!refresh_only || !change || change->rate_changed) {
> +		for (child =3D clk_rate_next_child(core, NULL); child;
> +		     child =3D clk_rate_next_child(core, child)) {
> +			/* Skip children who will be reparented to another clock */
> +			struct clk_rate_change *next =3D clk_rate_change_for(child);
> +
> +			if (next && next->reparent && next->parent !=3D core)
> +				continue;
> +			error =3D clk_change_rate_subtree(child, refresh_only);
> +			if (error)
> +				ret =3D error;
> +		}
>  	}

[Severity: Medium]
Can this loop miss a planned sibling if a POST_RATE_CHANGE callback moves
that sibling to the head of core->children?

clk_rate_next_child() only restarts from core->children.first when child
leaves core->children.  If core has planned children [A, B] and A's
POST_RATE_CHANGE callback re-inserts B at the head of core->children (for
example via clk_hw_reparent(B, core)), A stays attached with
A->child_node.next =3D=3D NULL, so the loop exits without visiting B.

Because B->rate_change->applied and refresh_only are both false,
clk_finish_deferred_refresh() skips B as well, leaving B's planned rate
and any migrating child unapplied while clk_notifier_end_change() sends
ABORT_RATE_CHANGE to B and clk_set_rate() returns 0.

[ ... ]

> +		ret =3D clk_pm_runtime_get(core);
> +		if (ret)
> +			return ret;
> +	} else {
>  		p_rate =3D parent->rate;
>  	}
> =20
> -	ret =3D clk_pm_runtime_get(core);
> -	if (ret)
> -		return ret;
> -
> +	old_parent =3D core->parent;
>  	clk_notifier_begin_change(&ctx);
> -	ret =3D clk_notify_parent_change(core, p_rate);
> +	ret =3D clk_notify_parent_change(core, p_rate, 0);
>  	if (ret)
>  		goto end_change;
> =20
> +	/* A nested change may already have moved this child or its parent. */
> +	if ((!parent && core->parent !=3D old_parent) ||
> +	    (adopt && (core->parent || parent !=3D __clk_init_parent(core)))) {
> +		ret =3D -EBUSY;
> +		goto end_change;
> +	}

[Severity: Medium]
Should old_parent be sampled before clk_pm_runtime_get(core)?

During clk_unregister(P), clk_core_set_parent_nolock(child, NULL) runs
clk_pm_runtime_get(child) before saving old_parent.  If the runtime-resume
callback reentrantly reparents child onto a surviving parent S, old_parent
captures S, the (!parent && core->parent !=3D old_parent) check passes, and
__clk_set_parent(child, NULL, p_index) forcibly orphans child off S.

[ ... ]

> @@ -4199,7 +4649,11 @@ static void clk_core_reparent_orphans_nolock(void)
>  	 * parent.
>  	 */
>  	hlist_for_each_entry_safe(orphan, tmp2, &clk_orphan_list, child_node) {
> -		struct clk_core *parent =3D __clk_init_parent(orphan);
> +		struct clk_core *parent;
> +
> +		if (orphan->failed_parent)
> +			continue;
> +		parent =3D __clk_init_parent(orphan);

[Severity: Medium]
Can recording failed_parent permanently strand an orphan when its parent
failed transiently while still orphaned itself?

Suppose child C (for example a CLK_IS_CRITICAL clock prepared during init)
registers before parent P1, and P1 registers before grandparent GP.  When
P1 registers, clk_core_adopt_orphan(C, P1) runs clk_core_prepare_enable(P1);
if that fails because P1 lacks GP, C->failed_parent is set to P1.

When GP later registers and adopts P1 in clk_core_adopt_orphan(P1, GP),
nothing clears failed_parent pointers referencing P1, so C is skipped on
every later scan.  Single-parent and CLK_IS_CRITICAL clocks typically have
no consumer calling clk_set_parent(), leaving C orphaned with rate 0 and
allowing clk_disable_unused() to disable P1 and GP.

[ ... ]

> @@ -4918,6 +5408,19 @@ void clk_unregister(struct clk *clk)
>  		clk_prepare_unlock();
>  		return;
>  	}
> +	/*
> +	 * Drop inherited references while the old provider is usable.
> +	 * Callbacks may move this child or any sibling, even on a veto.
> +	 * Take a fresh head rather than carrying a cursor across them.
> +	 */
> +	while (!hlist_empty(&clk->core->children)) {
> +		struct clk_core *child;
> +
> +		child =3D hlist_entry(clk->core->children.first, struct clk_core, chil=
d_node);
> +		if (clk_core_set_parent_nolock(child, NULL) && child->parent =3D=3D cl=
k->core)
> +			clk_core_orphan(child);
> +	}

[Severity: Medium]
Can this loop hit a use-after-free on child if a callback unregisters child
during clk_core_set_parent_nolock(child, NULL)?

child is not pinned with kref_get(&child->ref) before calling
clk_core_set_parent_nolock().  If a PRE_RATE_CHANGE notifier on a
descendant or a runtime-resume callback reentrantly calls
clk_unregister(child->hw->clk) while child->ref is 1:

clk_unregister(clk)
  child =3D hlist_entry(clk->core->children.first, ...)
  clk_core_set_parent_nolock(child, NULL)
    clk_notify_parent_change(child, ...)
      <notifier callback>
        clk_unregister(child->hw->clk)
          kref_put(&child->ref, __clk_release)
            kfree(child)
    clk_pm_runtime_put(child)            <-- use-after-free
  if (... && child->parent =3D=3D clk->core) <-- use-after-free

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-submit-clk=
-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com?part=3D21
