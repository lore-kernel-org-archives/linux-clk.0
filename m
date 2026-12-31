Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679611;
	b=cfvNxuaZ2bAEuSQyQ5enfcl6MNmVoQ4KUX8b94ePiAiaFry/votgNB13QnCiQS42DZz3
	 oB+Mw72W72BPUQl3uoOrgItSxD2sXxQEHeBhg+EItf47TLFRDav7WRnhkVWmYiFmRuwLV
	 PGVUx3zgcj1/AmMpbYUF9yRyZWQeQhqsd/n6oIrYg6RhmfaWraYJz68PGTgYKQrNXa6bS
	 xhbkG6knIVzuAsiZii2QB4g12KS/cZgUwuditsXtmhkweeLRB09iYOSAc6yc+1/dlgb2z
	 RUbo+A4pgAPqKaqakp0W691o7veim4fThnFeQNZzXVh+jAClEmnheYGpIYmGP9kLYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Lz9QMdKUIhD+Sh3EAnFoXNB7m6s484La3/FLPU1ZPw=;
	b=4Fki5Lktm2zB+jkjR0ovmCcciB3W6z25Qc5DuVtAs05BGKy71DNMeZllxauS+V2uuYvC
	 sqfGLMa1+1yRcElNJV3NObOpbdzCAkdbirFF+LyRqN3s/R/ASGI23pE/yUPvuD/pHgyL7
	 QtNnjDEUQbbxCthH7o5huOcL1Z3Ie658obaW8mlByJsUr5ct3iOfbXOqwmpAiaV13WKu/
	 vpGdwaTMZJex6NXG8be6gnkrO+vhNbY3eRE5GaeL7JMl8CxUn8jd+zTXnqowW6laK6LOo
	 8odukk0ayEA1n/Jl4Kd2IRQTQcHOcnNfKuJs1o0Hrn+S5xQxqntcrmp3k1HflSba8zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCP6L+Re;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527FD606A31F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 01:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCP6L+Re
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAD731F000DA;
	Thu, 31 Dec 2026 01:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679610;
	bh=0Lz9QMdKUIhD+Sh3EAnFoXNB7m6s484La3/FLPU1ZPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCP6L+RetIF1rCNYXO4X+g/kYyURb5iVfv4KyfpEENI8/+XGKrquLNwQR52S/8PFb
	 8H0d3Na6PI2ck+2YcNQqe5ytfNPy+0G966bbErsyGTx+Ab4H5BBPWOL8O9wY953HTm
	 uSJ+7Pi8cS9hH00lGBxOIVAuIDu5Xa4+2m6L0YSvIyUCKJn9pHm1RwPvc8CYbGMONa
	 aks96KS+OKUS7P2edT5p3upRrDyWuOfIgRaY8Wm8AwX8yGTw/jcg4IXv7v5n7rOem4
	 QB37DFLQeScgiCT/xjulhjNuOPMwoLTkapKgs+pwbSbXYp/96nADD0WKFj7Pw4ughr
	 VzB17TET5KkrA==
Message-ID: <sashiko-outbox-293450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/25] clk: send abort notifications when a parent
 change is vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-19-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
 <20261230-submit-clk-parent-abort-v1-v7-19-6d602ab83f8d@gmail.com>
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
Date: Thu, 31 Dec 2026 01:13:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: unsafe child loop in clk_notify_parent_change() and
  __clk_recalc_rates()
--

commit 1cc770a5a65886e7555812d94493f4ff9507d522
Author: James Hilliard <james.hilliard1@gmail.com>

clk: send abort notifications when a parent change is vetoed

This commit records pending parent-change notifications on the active
clk_notifier_context so vetoed or failed clk_set_parent() calls unwind with
ABORT_RATE_CHANGE using the saved rates, while supporting nested changes
from notifier callbacks.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 274bb76b76fcf..74f8cf1679131 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -2092,12 +2161,9 @@ static void __clk_recalc_rates(struct clk_core *co=
re, bool update_req,
>  	if (update_req)
>  		core->req_rate =3D core->rate;
> =20
> -	/*
> -	 * ignore NOTIFY_STOP and NOTIFY_BAD return values for POST_RATE_CHANGE
> -	 * & ABORT_RATE_CHANGE notifiers
> -	 */
> +	/* ignore NOTIFY_STOP and NOTIFY_BAD for POST_RATE_CHANGE */
>  	if (core->notifier_count && msg)
> -		__clk_notify(core, msg, old_rate, core->rate);
> +		clk_notify_complete(core, msg, old_rate, core->rate);
> =20
>  	hlist_for_each_entry(child, &core->children, child_node)
>  		__clk_recalc_rates(child, update_req, msg);

[ ... ]

> +static int clk_notify_parent_change(struct clk_core *core, unsigned long=
 parent_rate)
> +	__must_hold(&prepare_lock)
>  {
>  	struct clk_core *child;
>  	unsigned long new_rate;
> -	int ret =3D NOTIFY_DONE;
> -
> -	lockdep_assert_held(&prepare_lock);
> +	int ret;
> =20
>  	new_rate =3D clk_recalc(core, parent_rate);
> =20
> -	/* abort rate change if a driver returns NOTIFY_BAD or NOTIFY_STOP */
> -	if (core->notifier_count)
> -		ret =3D __clk_notify(core, PRE_RATE_CHANGE, core->rate, new_rate);
> -
> -	if (ret & NOTIFY_STOP_MASK) {
> -		pr_debug("%s: clk notifier callback for clock %s aborted with error %d=
\n",
> -				__func__, core->name, ret);
> -		goto out;
> +	if (core->notifier_count) {
> +		ret =3D clk_notify_pre(core, new_rate);
> +		if (ret)
> +			return ret;
>  	}
> =20
>  	hlist_for_each_entry(child, &core->children, child_node) {
> -		ret =3D __clk_speculate_rates(child, new_rate);
> -		if (ret & NOTIFY_STOP_MASK)
> -			break;
> +		ret =3D clk_notify_parent_change(child, new_rate);
> +		if (ret)
> +			return ret;
>  	}
> =20
> -out:
> -	return ret;
> +	return 0;
>  }

[Severity: Medium]
Can a notifier callback that reparents child corrupt the child traversal in
clk_notify_parent_change() and __clk_recalc_rates()?

Both loops iterate &core->children with plain hlist_for_each_entry().  If a
PRE_RATE_CHANGE callback reparents child, clk_reparent() moves
child->child_node onto the new parent's list, so the loop advances into the
new parent's children instead of core->children.

Remaining siblings under core then miss PRE_RATE_CHANGE, while unrelated
clocks under the new parent receive bogus PRE_RATE_CHANGE notifications and
stay on ctx->pending until clk_notifier_end_change() sends them spurious
ABORT_RATE_CHANGE notifications.

The same happens in __clk_recalc_rates() if a POST_RATE_CHANGE callback
reparents child: skipped siblings keep stale cached rates and remain on
ctx->pending, so clk_notifier_end_change() sends them spurious
ABORT_RATE_CHANGE notifications even though the parent switch succeeded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-submit-clk=
-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com?part=3D19
