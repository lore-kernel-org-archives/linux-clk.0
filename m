Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216170;
	b=WIZ44sxOhcNW5pCRDNG46tf4qq+8G2DbFVffyCOokoiUjCxm7hb+1niWil9SAVioBnbj
	 WLOZXSbBn+HzWs9eEX5MQS0KyynRbiM8MtPlSppZd94MbOGdZUX0jMyHZBquZcg11r6Gq
	 t2+eUEhRHmY26KoCvbbGA5/u/O8AsxK7Iskt6XT/SHZZY61oX0M3sEc6oVldq2JQlnsju
	 y+ar4JESF+bBtaM6k72R7m5RyqD5CwttDnuWRY68rbLeri3h/iB7wIvw3pQj0z+BLuFJV
	 y0ZUcil5o25hr8t591neWUCNLH3+iTRctJYizjiEcqsWenu8EuXsHatQLGOjKZuaOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RVJ41T2v48CbPZoLZ1flIsgGjf7RSA4XzxMfyDZpgdg=;
	b=zyVcB9X0v9prV/H4/qoSz4NMcDS9T1/nkKDuvKy88dVSau081lFjt5hrn3ge5TBRdH58
	 3etjZT/YazUr8F8WLoRvOzK67ieiZsgdoQPdtCv9lrNxVeidonfj/vojd9ULlIOiOCaZk
	 M8CksIf2+2d5T6IxHd3tY2cNaftao/sU+Aq+oezzkzS6FEdMRjkt/WJk3M3XqqX4Jy+4E
	 UN6lNPvFMeRd4+FlX3nhcsNDDqMQr2sAWszddanJLrlIcxxozJu7UTqMf2B9CIZJVH9fn
	 dXUqSPkIcD2scfYQlAW7RZESMDFCnyKvfeOuYJiozU8uAhv90mOLQsbK8G66uSdMtEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAR2qkJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F697606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAR2qkJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBC9F1F00936;
	Mon, 14 Dec 2026 02:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216170;
	bh=RVJ41T2v48CbPZoLZ1flIsgGjf7RSA4XzxMfyDZpgdg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BAR2qkJsI+G+N2wF01dOsogKbkjDvQvhvWa3hkQUQynQvL3cTpC5L/ArY1inP37Wf
	 NSqjg+EvwysuWZQ0v1HxH2Tt9x8zLznTeRtyyKnor5tTwAQ86gKpNBuvvDwMGLkNce
	 KPWsap0DubQ2+zWdxit2mKrinyiKN90kdL48YqL1mS/ffcmZjGw1r8tqtxiUD+Gc26
	 yGkoUX1pQxx9QjhChUt9oFZQaRGnSXQm50fC7wXIUd9p/qd5SPXTO2FsaNQkaxNhGl
	 XUK/CU1qYgNFuM1x9hUVU1WpeTj9jiOxsObzUzivNL7vQ77rihmLoy7LL4Gre+qTs8
	 a4lakXvASgAyg==
Message-ID: <sashiko-outbox-267695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/19] clk: send abort notifications when a parent
 change is vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-16-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
 <20261213-submit-clk-parent-abort-v1-v3-16-c1028917ac0d@gmail.com>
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
Date: Mon, 14 Dec 2026 02:42:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: ingenic_drm_update_pixclk() unlocks unheld mutex on
  vetoed abort
- [Low] clk: contradictory GFP_NOWAIT and lock drop in
  clk_notifier_register()
--

commit 66356d40b7e4d4d7586beb33c1905037acb9e9c6
Author: James Hilliard <james.hilliard1@gmail.com>

clk: send abort notifications when a parent change is vetoed

This commit records pending clock rate notifications during parent
changes so that ABORT_RATE_CHANGE can be sent to notified clocks when a
PRE_RATE_CHANGE callback vetoes clk_set_parent(), returning -EBUSY
instead of a positive notifier code.  It also reserves the first change
record during clk_notifier_register() to avoid allocating on ordinary
parent changes.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 69872f2f9bf38..fd6f05c38af47 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> +static void clk_notifier_end_change(struct clk_notifier_context *ctx)
> +{
> +	struct clk_notifier_change *change, *tmp;
> +
> +	/* Vetoed parent changes have no provider completion. */
> +	list_for_each_entry_safe(change, tmp, &ctx->pending, node)
> +		clk_notify_complete(change->core, ABORT_RATE_CHANGE,
> +				    change->old_rate, change->new_rate);
> +
> +	clk_active_change =3D ctx->parent;
> +}

[Severity: Medium]
Can delivering ABORT_RATE_CHANGE to all notifiers on a vetoed clock
trigger an unbalanced mutex_unlock() on priv->clk_mutex in
ingenic_drm_update_pixclk()?

When an earlier notifier on the same clk_core vetoes PRE_RATE_CHANGE
during clk_set_parent(), __clk_notify() stops before calling
ingenic_drm_update_pixclk(), so priv->clk_mutex is never locked.
clk_notifier_end_change() then invokes all registered notifiers on that
clock with ABORT_RATE_CHANGE via srcu_notifier_call_chain_all(), and
ingenic_drm_update_pixclk() unlocks priv->clk_mutex unconditionally
without a clk_notifier_guard:

drivers/gpu/drm/ingenic/ingenic-drm-drv.c:ingenic_drm_update_pixclk() {
	...
	switch (action) {
	case PRE_RATE_CHANGE:
		mutex_lock(&priv->clk_mutex);
		priv->update_clk_rate =3D true;
		drm_crtc_wait_one_vblank(&priv->crtc);
		return NOTIFY_OK;
	default:
		mutex_unlock(&priv->clk_mutex);
		return NOTIFY_OK;
	}
}

This can corrupt mutex state or prematurely unlock priv->clk_mutex while
ingenic_drm_crtc_atomic_flush() holds it.  Guarding
ingenic_drm_update_pixclk() with clk_notifier_guard, like the other
stateful notifiers converted earlier in this series, would prevent the
unbalanced unlock.

[ ... ]

> @@ -4982,6 +5030,21 @@ int clk_notifier_register(struct clk *clk, struct =
notifier_block *nb)
> =20
>  	clk_prepare_lock();
> =20
> +	/*
> +	 * Allocate the first change record without holding the prepare lock
> +	 * unless the caller already owns it. A nested caller cannot sleep.
> +	 * Recheck below in case another registrant filled the slot.
> +	 */
> +	if (!clk->core->notifier_change) {
> +		gfp_t gfp =3D prepare_refcnt > 1 ? GFP_NOWAIT : GFP_KERNEL;
> +
> +		clk_prepare_unlock();
> +		change =3D kzalloc_obj(*change, gfp);
> +		if (!change)
> +			return -ENOMEM;
> +		clk_prepare_lock();
> +	}
> +
>  	/* search the list of notifiers for this clk */

[Severity: Low]
Is the prepare_lock drop and GFP_NOWAIT fallback here necessary?

The comment and commit message state that a nested caller cannot sleep,
but prepare_lock is a sleeping mutex and clk_notifier_register()
immediately performs sleeping operations under it: kzalloc_obj(*cn) with
GFP_KERNEL, srcu_init_notifier_head() (which allocates with GFP_KERNEL in
init_srcu_struct_fields()), and srcu_notifier_chain_register() (which
acquires nh->mutex).

Because non-sleeping callers cannot succeed here anyway, selecting
GFP_NOWAIT when prepare_refcnt > 1 risks spurious -ENOMEM failures under
memory pressure without keeping allocations outside prepare_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-submit-clk=
-parent-abort-v1-v3-0-c1028917ac0d@gmail.com?part=3D16
