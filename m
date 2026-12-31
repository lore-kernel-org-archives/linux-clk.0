Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679291;
	b=vFGrdzTiQ0y/l8es6b7ktsVbn6T2Ox02zfPdLeM6fWeaelaDvowsn4+cMXc9sJKXTTam
	 ZsKMrZ+A72LC2nq0Z2K6ci8B/+XN3+lE2YHoFLCwJMm1nyyYsyVPGGqcZW1lQuXA9lR2l
	 Fic3tpapQ8yRq0+o1x7PKYr1NCLRY0+31GjBEtNAAcJBf8ZYIJ4K9IxLGpNLNFiho1i3s
	 QoxLtmhONT9SwkYJl0CzIHKiE0i3UFb4nneVt0q75Mrmwui6mzUEjCaTx5Gi6yRywuzC3
	 aFfULXUsEDxcNhaVLM0ltCoLz1zC00mMP5XuqSnW2PPuyCcOjyZHuTKADYf4Pv9NRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DoOWUUAdhYWwrtcgMfJG2+K0IJ5geQWghZSDDr0+C/Q=;
	b=TJGmHB1z9qIFZe6GcpmhnDnfZDGgYTG3meiQNnh+V7/JyHBreweDDOPCJWyxD/Zs9i1R
	 HJbO+JEquEStgqJ1fk1L13sNTxveWbzzi+evMqn9yae2KmoUTVYhm2BFqZe6Y0GM+9kVe
	 9ORhoG64a0RCtW1V8UdXMCjafk3KnHy3ZQRuTz9EUj5reZmcidO6WrB/XgOUXlE7VAGya
	 ypCMWOnPf/8cBdEOXd9HEZo0PNA9c862wk19E2tNGbvaCOHAry2Kz+TLrxF93mXzZRWDr
	 jDy5kyX5wbH4xhcA33dIrFs1duRKfSsKRYTYQQeUFuJ/of/avUVC52q8GvOg9zSjnxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ke/lr6fK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2514606A31F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 01:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke/lr6fK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F0A1F000DA;
	Thu, 31 Dec 2026 01:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679290;
	bh=DoOWUUAdhYWwrtcgMfJG2+K0IJ5geQWghZSDDr0+C/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ke/lr6fKfUAUqaeuFY38OIBEfDIP924K4tkis0MnaRcVCY4dUoPXhCIWMlZO38k+R
	 YY7iPdIcpS5Bhn2L7mLyQp0LV/pejhmfNOSaErhKkHBi5DpM0f8JkxYop0Ng7016dw
	 zugtBFfCOe//FswGYjXXxzeP+fL1b2VvZ1eFO6C1LN3I+jpHL3AEMqbcKLnmpLaFm1
	 gYWIYgdFY+wjftzc6i5ZRvHQe8sFGJPZOfGmn/mzVu8jY8bcdgmbNUQv0rOydbVrCF
	 pE7r+9qzjEuzkp5ymTsoV4P8FHSfTPX5gMWgaWn7z4oymKVxj8JJ+XXbvoLx+n1VFe
	 mj5ovgEq+WGLg==
Message-ID: <sashiko-outbox-293442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/25] clocksource/drivers/cadence-ttc: Pair
 prescaler writes with their clock change
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-6-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
 <20261230-submit-clk-parent-abort-v1-v7-6-6d602ab83f8d@gmail.com>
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
Date: Thu, 31 Dec 2026 01:08:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clocksource/cadence-ttc: failed POST leaves speculative PRE
  prescaler active
--

commit 8bee0fe269d7af2bcf028ca95ccb323c8e52a526
Author: James Hilliard <james.hilliard1@gmail.com>

clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock cha=
nge

This commit pairs cadence-ttc clocksource prescaler updates with their
corresponding clock notifier events using clk_notifier_guard, validates
rate changes locally before updating state, and handles mismatched or
standalone POST_RATE_CHANGE notifications.

> diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksourc=
e/timer-cadence-ttc.c
> index 3c50d6892849d..d8873b598ac49 100644
> --- a/drivers/clocksource/timer-cadence-ttc.c
> +++ b/drivers/clocksource/timer-cadence-ttc.c

[ ... ]

> @@ -241,88 +271,54 @@ static int ttc_rate_change_clocksource_cb(struct no=
tifier_block *nb,

[ ... ]

> +		ttccs->old_rate =3D ndata->old_rate;
> +		ttccs->scale_clk_ctrl_reg_old =3D ctrl;
> +		ttccs->prescaler_rate =3D max(ndata->old_rate, ndata->new_rate);
> +		/* Increase the divisor before the clock speeds up. */
> +		if (ttccs->prescaler_rate !=3D ttccs->old_rate)
> +			writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
>  		break;
> -	}
> +
>  	case POST_RATE_CHANGE:
> -		/* scale up: pre-change notification did the adjustment */
> -		if (ndata->new_rate > ndata->old_rate)
> -			return NOTIFY_OK;
> +		if (clk_notifier_complete(&ttccs->clk_guard, ndata)) {
> +			if (ndata->new_rate =3D=3D ttccs->prescaler_rate)
> +				break;
> =20
> -		/* scale down: adjust divider now - after frequency change */
> -		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
> -			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
> -		break;
> +			/* Scale from the original prescaler, not PRE's temporary one. */
> +			rate =3D ttccs->old_rate;
> +			ctrl =3D ttccs->scale_clk_ctrl_reg_old;
> +		} else {
> +			if (clk_notifier_is_prepared(&ttccs->clk_guard, ndata))
> +				return NOTIFY_DONE;
> +			/* Hardware reparenting can also send POST without PRE. */
> +			rate =3D ndata->old_rate;
> +			ctrl =3D readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
> +		}
> =20
> +		if (ndata->new_rate =3D=3D rate) {
> +			new_ctrl =3D ctrl;
> +		} else if (ttc_calc_clk_ctrl(rate, ndata->new_rate, ctrl, &new_ctrl)) {
> +			pr_warn_ratelimited("TTC: cannot compensate for %lu Hz\n", ndata->new=
_rate);
> +			break;
> +		}

[Severity: Medium]
When ttc_calc_clk_ctrl() fails on a matching POST_RATE_CHANGE, does this
break leave the speculative prescaler from PRE_RATE_CHANGE programmed in
TTC_CLK_CNTRL_OFFSET?

If PRE_RATE_CHANGE raises the prescaler for a proposed speed-up and the
actual post-change rate settles near old_rate (outside MAX_F_ERR) or
below it, ttc_calc_clk_ctrl() returns -EINVAL and this path returns
without restoring ttccs->scale_clk_ctrl_reg_old.

Because later notifications compute prescaler adjustments relatively from
the live TTC_CLK_CNTRL_OFFSET register, that extra divisor step stays
baked into the clocksource and sched_clock across all subsequent valid
rate changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-submit-clk=
-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com?part=3D6
