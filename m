Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659457;
	b=Hxhs1/JX6smC4yShSVxFntRG2Kyx2w2u7t71HctP4M/uzSB+PMXIKkVOIV6CvPH3zokJ
	 PS3kmvhs2GeykRUR6LXpw+3swkskEvDRQtQX+3/JTFWb1j4jC3GCs6FyIKV8DqH+/H8bQ
	 DLcbK3U+pumhvKeIWIo5rNlsMtd+93/Os/2ELhNcazeXfUxkfqCGg5Ncr8H/jsRzIGXJX
	 XkRnJk34Ha1AAJAspotdVtWVRjfFzfBH/Fnsu354BNGSYnCNRxi5TnY5vtKzbNZz6LCVT
	 pBMgyWfVb9/o+CeQdQyIrvTBFUrTasnSEDS+z30ysGLc1Ry5HaSkeTopXo7rLO4UTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zn564A1eDm+5CKaR8REkL8DJfMZnuhdWG9QPvLlo42M=;
	b=0BWYJfc4+0yrL0Ft37tFBVx3BaG3POMSATTnei5uB10uKC+A7etDxhUSydayVbn9TxHs
	 3Q2+Pl2uk/vfTMWlam3OLg7iA7hydeTK7ZTlOerylWwgsKLnVB1C/VhKuZIMziDCA3nqB
	 F8FuyB71dEFMaN59hU3gYS+zoSX+KlA7f33jhrRlFjpTgIGo5oaGefS6C26yrVf/BcYaN
	 3SCY9H1lowfkSjGlQKFgXK7af6Viga104tERbDbTtDJtyMsPQI8E2hL9D+iBmDxXFW3Kb
	 /8vE4LfiERa8ELiAkgOBod4ppzG2qVC4K6TQiJf5wsWvkKpgaVQ1cZ04nQZ8MVy6FlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=id9+WObX;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC70A606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 19:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC70A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=id9+WObX
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2027271f8f.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 11:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659455; x=1799264255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn564A1eDm+5CKaR8REkL8DJfMZnuhdWG9QPvLlo42M=;
        b=id9+WObXWPs+ledAQwDEoR2pALKrxhlHGQwqhKXf57q24HTjS7Yy5ffUlpdTn6DB1T
         cOs/PX7hK3EqMMnVRQwX08smlAR4WigLZwc704nHX2xa+EVqqV6hPjrQCGh4ovMRtiwO
         xjFHF0JM5yW6eBF/BMY6KtvgP/5n7sZQdeW+ZgE3IzOEEYtdD8JGJ1fyO/SWETeMqMmh
         D8iIaM+TVzXdQl2ACqBSB+hO/CnRXU45beLQlxJ7ODqAiaf+lLipMN/rcvxeRDkdcHmk
         S1e29pAl6THyYaLLkdZvRjh7Q1Es0i8JlEtzSPL229/KmyHdBKtrWqZYRyMQ4zZp4AvZ
         Yalw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659455; x=1799264255;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zn564A1eDm+5CKaR8REkL8DJfMZnuhdWG9QPvLlo42M=;
        b=MCWNhG2nrh46KwRXPTGPoAz1RsELYtb5epftrhmzbA09CSxAZk4L6HJRFe8guBqyU3
         Zkg+vPHuyKigHaA1wOeP+w3zhufYV9alOKmMN1hfXMRU9kNtZYIE0hAQszTn/4PHYhbG
         BR5bk6dYbeYDNcxWxGh5Np5LGhvYLuhky70surWcFrilZfYDbFSiesD/MJmXFwNfM2n2
         C6QFVfqQaIwVylDfZzID0QXAsBIo1drpv4D/tU1YRdYEgzEfGaGZBZCfAvT7NeaZPRtY
         oxfWoPZYYYq7qGEAtUA+55E+DqQcMeAQvOD9kQOgY27xIeYBX/CHQvvYmC9/1CL/5tiU
         v1+w==
X-Gm-Message-State: AB4q+uHfZVs1/mumdnKAJCGJC9vs2oE4mi7fdBpxFEFdxpxPr3HzCPCA
	6kcIqmdXaMWLjT1Ql4JCSP9ESh2udRRDV1aPUwbXqeLhdLBGPpsi8aNkr03Q+rVa+KY=
X-Gm-Gg: AZFdTZd8jhkEvdhR0k5GxmePQOpebqWYLl9ff8Xja0v5HSi9/6ExMIofA516ut5xMw9
	+zOG8dGCMRwsy03FJVWdNLF9MW4boBO3AcejVGEZfVIhYGDwoK9nJvs9GqUSiEL3JrAurvXZwsB
	JdKmMSBQbRsn8tPls4PyfQ8r/CeSbB1oqaAT1hvqom52exga6A1ldrjRoHyTQgwGrp2kHUmWSHv
	J7boZcV5jAjoaUcjJ/YgLBSDBA+lTBv2mokhSd+d4E+77twC4Ak7iW3pflSd9MPjloxBTbEAkbT
	vYonCAVqQBCULfJHUkRvx1OkNFVaoI02lqXKm5D5gwPQlPeGPI06gWKsl0hZpBn6yB6uSBoDto3
	G9OptUmndwxOAblqTv7clXpDaTRmh2nND0g0rxt9H33BICzXHGHs+klMrAangrMx++wjdX8jlkJ
	iOKD2SQRo6QwBcQ34R02B5bXGa4hCgpU+AB338YNUN5xMOhS2q44OaqD07Ap9dqrCIOtMubOsQr
	oAwwWZhScmNqHmW0kF1W7qPXHuZVd7y8Fm77MwUgivFB34B21TWi6n94gpviMv/+IMsHOciA896
	sm2jCsGd86CziLI8mHN33rUGaTmfcZ6uQrpfoS6AwfL1XfGvllzB0PS9+VxqHIXX1bYkfQ==
X-Received: by 2002:a5d:5f88:0:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4effe8b891emr43285611f8f.52.1798659455110;
        Wed, 30 Dec 2026 11:37:35 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm32275700f8f.4.2026.12.30.11.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:37:34 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 4/9] clk: report a refused parent switch from
 clk_set_rate()
In-Reply-To: <sashiko-outbox-278496@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278496@kernel.org>
Date: Wed, 30 Dec 2026 20:37:33 +0100
Message-ID: <1j1p6ysgoy.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri 18 Dec 2026 at 19:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] clk: wrong ABORT_RATE_CHANGE and silent rate update on
>   partial failure
> - [Medium] clk: __clk_recalc_rates() corrupts cached rate on runtime PM
>   failure
> - [Low] clk: wrong Fixes trailer for runtime PM failure in
>   clk_change_rate()
> --
>
> commit 2125a02a46c8d3066f3c34b829513c68aa52b026
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
>> clk: report a refused parent switch from clk_set_rate()
>>
>> The hardware can refuse a parent switch during a rate change. In this
>> case, clk_change_rate() continues as if the clock has the new parent,
>> and clk_set_rate() returns 0. A failure of clk_pm_runtime_get() is also
>> silent. In the two cases, the notifiers that got PRE_RATE_CHANGE get
>> POST_RATE_CHANGE for a change that did not occur, or get no other event.
>>
>> Return the first error from clk_change_rate(). The clock that cannot
>> change and the clocks below it get ABORT_RATE_CHANGE. The remaining part
>> of the plan is still applied, and the rates are then recalculated.
>>
>> The parent that CLK_OPS_PARENT_ENABLE enables is now released before the
>> clock is gated again. This has no effect on the hardware, because an
>> enabled clock keeps its parent enabled.
>>
>> Fixes: 71472c0c06cf ("clk: add support for clock reparent on set_rate")
>> Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
>> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>
> [Severity: Low]
> Commit 9a34b45397e5 ("clk: Add support for runtime PM") did not touch
> clk_change_rate().  The silent clk_pm_runtime_get() return in
> clk_change_rate() was introduced later, so should the second Fixes tag be:
>
>   Fixes: 588fb54b0cc5 ("clk: Manage proper runtime PM state in clk_change=
_rate()")
>
>> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
>> index 16ca51eae7507..816a1d4dac6fc 100644
>> --- a/drivers/clk/clk.c
>> +++ b/drivers/clk/clk.c
>
> [ ... ]
>
>> @@ -2549,14 +2574,27 @@ static void clk_change_rate(struct clk_core *cor=
e)
>
> [ ... ]
>
>> +abort:
>> +	clk_propagate_rate_change(core, ABORT_RATE_CHANGE);
>> +
>> +	return ret;
>>  }
>
> [Severity: Medium]
> Can this send ABORT_RATE_CHANGE to clocks whose rate actually changed,
> leaving their notifiers out of sync with the hardware?

Yes, but this is a limit of the notifiers. They have no event for a
change that is aborted while the rate still moves. A POST_RATE_CHANGE
after the ABORT_RATE_CHANGE would be a second answer to a single
PRE_RATE_CHANGE, which some drivers would not support. A new
PRE_RATE_CHANGE would offer a veto on a change that is already done.

We don't have a proper way to execute a rollback, especially with some
driver hacking the topology during the walk (like in notifiers).
This is a pre-existing problem unfortunately.

>
> If an ancestor under top has already been reprogrammed and a descendant
> fails clk_pm_runtime_get(), that descendant subtree is now running at a
> new rate.  This path sends ABORT_RATE_CHANGE to it, and
> clk_core_set_rate_nolock() then calls __clk_recalc_rates(top, false, 0).
>
> Because msg is 0, __clk_recalc_rates() updates core->rate without firing
> POST_RATE_CHANGE.  Notifier consumers such as peripheral drivers then keep
> timings configured for the old rate while the clock runs at the new one.
>
>> @@ -2629,7 +2667,14 @@ static int clk_core_set_rate_nolock(struct clk_co=
re *core,
>>  	}
>>=20=20
>>  	/* change the rates */
>> -	clk_change_rate(top);
>> +	ret =3D clk_change_rate(top);
>> +
>> +	/*
>> +	 * A clock that refused to move sits below a parent this change may
>> +	 * have reprogrammed, so its rate is not the one cached anymore.
>> +	 */
>> +	if (ret)
>> +		__clk_recalc_rates(top, false, 0);
>>=20=20
>>  err:
>>  	clk_pm_runtime_put(core);
>
> [Severity: Medium]
> Does __clk_recalc_rates() corrupt cached rates when clk_change_rate()
> fails in clk_pm_runtime_get()?
>
> Inside __clk_recalc_rates(), clk_recalc() falls back to parent_rate (or 0
> for a root clock) if runtime PM resume fails:
>
> drivers/clk/clk.c:clk_recalc() {
> 	unsigned long rate =3D parent_rate;
>
> 	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
> 		rate =3D core->ops->recalc_rate(core->hw, parent_rate);
> 		clk_pm_runtime_put(core);
> 	}
> 	return rate;
> }
>
> When a runtime-PM-backed clock fails clk_pm_runtime_get() in
> clk_change_rate(), clk_recalc() fails the same check, skips recalc_rate(),
> and overwrites core->rate with raw parent_rate or 0, propagating that bog=
us
> rate to all descendants.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-=
range-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D4
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
