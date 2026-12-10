Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900194;
	b=0hcZ2b7y8UWAleNAprQynKRFKhpLKK0DEXGCk/jdB5StxU52+bcu+La2E829uEUYgvZb
	 5rrlWIweCRyDnr0r+L5soOhFLQEvHLO95eAad98OH0B8WrmVOEE1g1nImHyHpgHZvx9PO
	 c8BHqSNDWv1A9o98i+1QDpRlUqoStSWYnu1w/ME34I0WDzCf/t4x/AJlv9Ur4a9XclCte
	 Wv8Hgt6UKjvhc+DeOXBNVLTrA+hqrRcOEYsYxGyoUGPBtWG6Ifv3gYHFNforL+Rz2dk2x
	 2FB3pyZZNi+SOpynDcf/s/q7ego66pbyMLZJ/R4mkyo/ubv07JYh0hlC536VFIdTMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jByqwF7g841IxyKnpSb2q+QAwCNmV9jfhOUYyOLnSAo=;
	b=nQTXk9P3EvSNApx4tsTVawR9RNdzxtSP7EU9m7OFjNHeZWD4Puksk+PNLeriUf4qZWop
	 /btsPsqBqhZNECwg8OeG1nFPxOzgejjm2I4O8xAlNISPiCO8U4JxqSGazTdif0DsX7ke3
	 vtc+TUBN3Dc5MwiaBWEjG+8uw3KgJ7xDdg204Iyr7nSrDVVDOabHUgwXKi9u3EIYts2n8
	 rkFnw4ARv72Bwa71rdEWSZlj2t7dprNvYwsPfK0hb2zIhtIhN/TERBOJVrCsr6FzymG92
	 PR+wh9xssv/Ua/MiLE6J//boSHRR2qxqx9GZX6RrnomBLVh47rFV5a5WJNcVTpDxtpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8DG7rwx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D29606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 10:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8DG7rwx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE4BA1F00936;
	Thu, 10 Dec 2026 10:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900193;
	bh=jByqwF7g841IxyKnpSb2q+QAwCNmV9jfhOUYyOLnSAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G8DG7rwxhKKbfyspANsHR4BBjQpUIua0kqYi9ft8cbiigvVMmpGTJ2LfkTgLLfl5I
	 rnKLjf4mrmlvmVHW+oiHf55J7y/cFzi0SAwv2GwR7VVIE5FDUduF8hqkJJZExCaZSd
	 /lNq9W2ogvaWSeoVJj6nPHYmilMS81GA4E3t+t3UPtW5a1ornsoQuLQQu8tjV4lzoI
	 6bAIYqL39ACjzr1nyluUCALkpPzc8xk/UyDSbG7k2hZymFPzh/nXkGphQ18ADpUyCl
	 C5chcgy01YJhLy0HTh/wqCeKQGNatD353So9OkbFfOeayIaL2iuwGdKhMryW6QLnbG
	 2TiruUYjOL8pg==
Message-ID: <sashiko-outbox-260858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] clk: send abort notifications when a parent
 change is vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261210-submit-clk-parent-abort-v1-v2-1-5f2e80614941@gmail.com>
References: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
 <20261210-submit-clk-parent-abort-v1-v2-1-5f2e80614941@gmail.com>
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
Date: Thu, 10 Dec 2026 10:56:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: unpaired or skipped ABORT_RATE_CHANGE within a clk_core
  on veto
- [Medium] clk: ABORT_RATE_CHANGE in __clk_speculate_rates() re-runs
  clk_recalc()
--

commit a11953997aa78cb24713b9023c4f9d088a33aabf
Author: James Hilliard <james.hilliard1@gmail.com>

clk: send abort notifications when a parent change is vetoed

This commit changes __clk_speculate_rates() to walk the entire subtree even
after a veto and updates clk_core_set_parent_nolock() to send
ABORT_RATE_CHANGE and return -EBUSY when a PRE_RATE_CHANGE notifier objects.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f63967250573..4f9daffa4edca 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -2287,21 +2292,19 @@ static int __clk_speculate_rates(struct clk_core =
*core,
> =20
>  	/* abort rate change if a driver returns NOTIFY_BAD or NOTIFY_STOP */
>  	if (core->notifier_count)
> -		ret =3D __clk_notify(core, PRE_RATE_CHANGE, core->rate, new_rate);
> +		ret =3D __clk_notify(core, msg, core->rate, new_rate);
> =20
> -	if (ret & NOTIFY_STOP_MASK) {
> +	if (ret & NOTIFY_STOP_MASK)
>  		pr_debug("%s: clk notifier callback for clock %s aborted with error %d=
\n",
>  				__func__, core->name, ret);
> -		goto out;
> -	}
> =20
>  	hlist_for_each_entry(child, &core->children, child_node) {
> -		ret =3D __clk_speculate_rates(child, new_rate);
> -		if (ret & NOTIFY_STOP_MASK)
> -			break;
> +		int child_ret =3D __clk_speculate_rates(child, new_rate, msg);
> +
> +		if (child_ret & NOTIFY_STOP_MASK)
> +			ret =3D child_ret;
>  	}
> =20
> -out:
>  	return ret;
>  }

[Severity: Medium]
Can a clk_core with multiple notifiers still receive unpaired
ABORT_RATE_CHANGE callbacks here?

__clk_speculate_rates() now continues across child clk_core nodes, but
__clk_notify() and notifier_call_chain() still stop on NOTIFY_STOP_MASK.
When an earlier notifier vetoes PRE_RATE_CHANGE, later peers on the same
clk_core never see PRE_RATE_CHANGE yet are called on ABORT_RATE_CHANGE.

Stateful notifiers like tegra_pmc_clk_notify_cb() then perform an unbalanced
mutex_unlock() on pmc->powergates_lock.

Conversely, if an earlier notifier returns a NOTIFY_STOP_MASK error on
ABORT_RATE_CHANGE (as tegra_clock_change_notify() does), __clk_notify()
returns early and leaves remaining peers on that clk_core uncleaned.

The vetoing notifier itself also gets ABORT_RATE_CHANGE, causing callbacks
like gt_clk_rate_change_cb() that return NOTIFY_BAD before saving gt_psv_bck
to write a zero or stale prescaler value to hardware.

[ ... ]

> @@ -2995,11 +2998,14 @@ static int clk_core_set_parent_nolock(struct clk_=
core *core,
>  		return ret;
> =20
>  	/* propagate PRE_RATE_CHANGE notifications */
> -	ret =3D __clk_speculate_rates(core, p_rate);
> +	ret =3D __clk_speculate_rates(core, p_rate, PRE_RATE_CHANGE);
> =20
>  	/* abort if a driver objects */
> -	if (ret & NOTIFY_STOP_MASK)
> +	if (ret & NOTIFY_STOP_MASK) {
> +		__clk_speculate_rates(core, p_rate, ABORT_RATE_CHANGE);
> +		ret =3D -EBUSY;
>  		goto runtime_put;
> +	}

[Severity: Medium]
Will calling __clk_speculate_rates() again for ABORT_RATE_CHANGE deliver a
different new_rate than PRE_RATE_CHANGE did?

Each pass calls clk_recalc() before notifying children.  PRE_RATE_CHANGE
notifiers such as clk_master_div_notifier_fn() switch to a safe divider that
.recalc_rate reads, so the ABORT_RATE_CHANGE pass computes a smaller
new_rate for that clock and its descendants.

Direction-sensitive notifiers like cdns_i2c_clk_notifier_cb() that only
revert when new_rate > old_rate can then see new_rate <=3D old_rate and skip
rolling back their divider changes, leaving hardware misconfigured.

Caching the speculated rates before PRE_RATE_CHANGE, as
clk_core_set_rate_nolock() does with core->new_rate, would keep both passes
consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-clk=
-parent-abort-v1-v2-0-5f2e80614941@gmail.com?part=3D1
