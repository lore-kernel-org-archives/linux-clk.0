Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720872;
	b=1r1aN0l7maBXGQ0VPv+3toYx0mwUBxTKhbuyUD7ejS9QKDMTTTPLo64AUSsIEYuUHvJ+
	 4kBXVfXmK59VaTJJLMRINRahlx/+f6n6/kcPZCPnUJzQj9JqZwBYKdh//MBiAETbkyRKr
	 Xlh7X3OMrfNceduU7XYkW4gKYeyjo4855fHEZyZVivVhJnvckh2aEsWiDecJzEirJ0aUn
	 eYp4JofKDpqvH67bmYHuGkvoNXFI7NaXKsO9HRScXYK7fKqQdpbSXjmgpzYoFy/bg0nhx
	 bLrN+mj2qOQbx26/aRZOlyhvL+yg1lOMK2VO9PhnXuabnITwJqFem02BFEFzLWuQRYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/UwSuvwtNN9NvclFrVROxpm21hDCy5IyHYz64W9XEuM=;
	b=e2/4NX/8jqJKOhQHHxrz+s0ayGKKdJRTyc+y1aVO8W2p6JCsqrkqiWdx0Neyf1GEPFCc
	 V0Ev991hSJjcUkjh8MMUJeH2aNYo+jysWL5SqduzEq8TcH8mip+IkxzdoeDawgTVNZBXV
	 NGyZxmanOK/a6x1prHVdMwTerPtgMzJBfzDo+fVnTVeKPC2E2ZGnKg6jgvFo2VSc0yHJz
	 eTLzV1sTl2DH3sW8XEa/VBlG3/0KSprnyvvIoCyKw9xWm3oTOfG2EW/a2TD6Mx+M72rqO
	 7x293rJy26H2oXmU0zwFWq1eVQpPnq0jNniPygbEdOv9l5Z+ZSFovfXZjSgcTYi9y3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpL8DkcQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7098606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpL8DkcQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE991F000D9;
	Sat, 19 Dec 2026 22:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720872;
	bh=/UwSuvwtNN9NvclFrVROxpm21hDCy5IyHYz64W9XEuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SpL8DkcQXuEKnHm/EokGKfCaLJYaVu2veCaqa/YP5bBTt6WwoKjE7O/D9mPsDwuSD
	 1GBwqz3wocW8sN0qE6iJkV20QKBeI/2tTF2417bScAD3mC2ncVa8NGeCNadaqjqVft
	 C4RsphVWq8/wJ28kKUjIYuVjzFCyicuTn+9jA6ZXUggjhdmL09sigCgkGVuozPUn+J
	 Ikn1+BouhLB98a1d95CAlfB6oYuZaFQ9DVU5uk2RmHKAmMiaViWdKDVG12HioofK9c
	 9B3IGRTHHe9DX7ozgUioIR76SFogz5d2Y6LaSoXnaFPy6tnqlOigVxJf8PFocxnYBQ
	 tMxaKROc5AKbA==
Message-ID: <sashiko-outbox-279886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/25] clocksource/drivers/arm_global_timer: Restore
 only a prepared prescaler
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-5-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
 <20261219-submit-clk-parent-abort-v1-v5-5-7134c0b13e45@gmail.com>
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
Date: Sat, 19 Dec 2026 22:54:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clocksource: arm_global_timer drops unprepared
  POST_RATE_CHANGE
--

commit db284331a46d2892141931702712502b7f88af61
Author: James Hilliard <james.hilliard1@gmail.com>

clocksource/drivers/arm_global_timer: Restore only a prepared prescaler

This commit guards ARM global timer rate change notifications with
clk_notifier_guard so ABORT_RATE_CHANGE only restores a prescaler written
during the matching PRE_RATE_CHANGE.  It also tracks the rate covered by
the prescaler so POST_RATE_CHANGE recalculates or restores the divider
when the actual rate differs from PRE_RATE_CHANGE.

> diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource=
/arm_global_timer.c
> index 5e3d6bb7e437b..0b36c43fbdda4 100644
> --- a/drivers/clocksource/arm_global_timer.c
> +++ b/drivers/clocksource/arm_global_timer.c

[ ... ]

>  static int gt_clk_rate_change_cb(struct notifier_block *nb,
>  				 unsigned long event, void *data)

[ ... ]

> +	case POST_RATE_CHANGE:
>  	case ABORT_RATE_CHANGE:
> -		/* we have to undo the adjustment in case we scale up */
> -		if (ndata->new_rate < ndata->old_rate)
> -			return NOTIFY_OK;
> +		if (!clk_notifier_complete(&gt_clk_guard, ndata))
> +			return NOTIFY_DONE;
> =20
> -		/* restore original register value */
> -		gt_write_presc(gt_psv_bck);
> +		/* POST reports the actual rate, which can differ from PRE. */
> +		rate =3D event =3D=3D POST_RATE_CHANGE ? ndata->new_rate : gt_old_rate;
> +		if (rate =3D=3D gt_prescaler_rate)
> +			break;
> +		if (rate =3D=3D gt_old_rate) {
> +			gt_write_presc(gt_psv_bck);
> +			break;
> +		}
> +
> +		psv =3D gt_calc_presc(rate);
> +		if (psv < 0) {
> +			pr_warn_ratelimited("global-timer: cannot compensate for %lu Hz\n", r=
ate);
> +			break;
> +		}
> +		gt_write_presc(psv);
>  		break;

[Severity: Medium]
Can gating POST_RATE_CHANGE on clk_notifier_complete() drop unprepared
POST_RATE_CHANGE notifications?

clk_hw_reparent() -> clk_core_reparent() emits a standalone POST_RATE_CHANGE
with no preceding PRE_RATE_CHANGE, so clk_notifier_complete() returns false
and gt_clk_rate_change_cb() skips updating the prescaler.  The global timer
clocksource and clockevents then run at the wrong rate until a later change.

Handling POST_RATE_CHANGE separately with clk_notifier_is_prepared(), as
tegra_pmc_clk_notify_cb() does, lets unprepared notifications update the
prescaler while still ignoring nested POST_RATE_CHANGE events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-clk=
-parent-abort-v1-v5-0-7134c0b13e45@gmail.com?part=3D5
