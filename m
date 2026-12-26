Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286287;
	b=lxsEBpjAc6ejW7Kmwqexad5j9gc5BwPgUoAOh7WFIIqht94phn6iXBsokIQjWDjUN8nT
	 N+FgEZBub1GPU/J3KJa+3IxV1gfum/IiHJyUbDUlz63vAHegTv9bg0+jDUynv/S76djvN
	 fTCq9SkBo/v4bzO+ZtingCm7WZ8dZ1LkooTK9O0LRcOmEf76TihnW3XjoWNN9RH5gzipN
	 mjlUmbSkxz5wGUxHOafzEYIb617EXA5zoH/zExEKSSRqsInN0AynaNJkGXuSnV51lv5h/
	 SjSAWA4xUEoKeY1Cgx0vDQi2XM9DWiV+JyeVABcD8QoJDVwdSn1jh8y7TjAs1W9HdpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1q+HXbdcV62+ekrFerV8f4XOP8TRhnAgcjUkcTuRvP0=;
	b=C0XXMLty6Ee6gcYM1ts/whZnjybdSKHLL93aKOUM8rKfXqMDNVsYWezoHzONtRXLsNga
	 cmAJoa/XDHQYYe+/o2yJi2fk8956Jt417Wmra0P6mX4nYttOf/KUMm1sZ4r+RKFfKpcc8
	 E9L9FKFff7CQIj4KFGDYqvXv7ignKegU43kUs2kux268n+fgulamwb5+tupRttbOm8d+v
	 2bJUIo5TTFhC+3nKY/HDC3ROSidZQYW3QrCcEJwoMr2ArR9sYojtzD+hF9Y0kSK7d/sGY
	 e6KQGQNX2bJxqg7TmmBqpJ1KWMXQleWoxiGL+77k0NK5Yh+umtW7u4bd3zM8lRO6tKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpQwy0EM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07090606A329
	for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 11:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpQwy0EM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797791F000D9;
	Sat, 26 Dec 2026 11:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286286;
	bh=1q+HXbdcV62+ekrFerV8f4XOP8TRhnAgcjUkcTuRvP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IpQwy0EMeaHrZwKE3gBjynrip4PNLLYodkhin3BkBiaiuGyzwdli8vwdeGhKX0Epx
	 +fYrgxr0QpI/alxIyiwtc6G4mCezCWNf+FTrselmPcqvUsrbV3V3XCS20yNCO9JE58
	 EnCugTFFUVEFmF45bNHuLtL2coHwphpiuent3zzFLwZoYANXKvEFKe48GO1HzBZkwL
	 nJEQumFuDL1jpyxsp44d3AfAkJJXnMj1xJ1VjFSrBZL65qe8tSAzbph8Zg/wNtxwhN
	 DfdH5SV2mrDKKsaBl8OduDDtuDVMpMbnGOtrpQbkAPjyPFKbzzR7y83E30NYrnKXHz
	 ihT1kX4p7rW/Q==
Message-ID: <sashiko-outbox-288880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: samsung: Fix 1000x timeout inflation in
 samsung_pll_lock_wait()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261226-clk-samsung-pll-lock-timeout-v1-1-7a9036e8666c@gmail.com>
References: <20261226-clk-samsung-pll-lock-timeout-v1-1-7a9036e8666c@gmail.com>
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
Date: Sat, 26 Dec 2026 11:58:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: samsung: PLL_TIMEOUT_LOOPS 20000U shrinks lock wait
  below 20 ms target
- [Low] clk: samsung: missing Fixes trailer for commit d669ec6be0b1
--

commit 642b85e6f45038618fdf074059ebccf2005e9285
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> clk: samsung: Fix 1000x timeout inflation in samsung_pll_lock_wait()
>
> samsung_pll_lock_wait() calls readl_relaxed_poll_timeout_atomic() with
> delay_us =3D 0 and timeout_us =3D PLL_TIMEOUT_LOOPS (20000).
>
> In include/linux/iopoll.h, poll_timeout_us_atomic() initializes
> __left_ns =3D timeout_us * NSEC_PER_USEC (20,000,000). When delay_us is
> zero, the udelay() branch is skipped and each loop iteration only
> decrements __left_ns by 1 rather than NSEC_PER_USEC. Because
> __expired =3D __timeout_us && __left_ns < 0 is evaluated before each read
> and checked after it, a PLL that fails to lock causes 20,000,002 MMIO
> reads (~8-30 seconds of atomic spinning given the 0.4-1.5 us single-read
> range documented in the comment) instead of the intended 20,000
> iterations (~8-30 ms derived from that range).
>
> Replace the misleading readl_relaxed_poll_timeout_atomic() call with an
> explicit bounded loop of PLL_TIMEOUT_LOOPS iterations using
> readl_relaxed() and cpu_relax(), returning -ETIMEDOUT on expiry, and
> drop the now-unused <linux/iopoll.h> include.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes the inflated loop count introduced by commit d669ec6be0b1
("clk: samsung: clk-pll: simplify samsung_pll_lock_wait()").  Should
this include:

  Fixes: d669ec6be0b1 ("clk: samsung: clk-pll: simplify samsung_pll_lock_wa=
it()")

> diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
> index 3d837bd743558..85793ac58ea12 100644
> --- a/drivers/clk/samsung/clk-pll.c
> +++ b/drivers/clk/samsung/clk-pll.c

[ ... ]

> @@ -73,8 +73,7 @@ static int samsung_pll_determine_rate(struct clk_hw *hw,
>  static int samsung_pll_lock_wait(struct samsung_clk_pll *pll,
>  				 unsigned int reg_mask)
>  {
> -	int ret;
> -	u32 val;
> +	unsigned int loops =3D PLL_TIMEOUT_LOOPS;
> =20
>  	/*
>  	 * This function might be called when the timekeeping API can't be used
> @@ -88,13 +87,15 @@ static int samsung_pll_lock_wait(struct samsung_clk_p=
ll *pll,
>  	 * register read time was usually in range 0.4...1.5 us, never less than
>  	 * 0.4 us.
>  	 */
> -	ret =3D readl_relaxed_poll_timeout_atomic(pll->con_reg, val,
> -						val & reg_mask, 0,
> -						PLL_TIMEOUT_LOOPS);
> -	if (ret < 0)
> -		pr_err("Could not lock PLL %s\n", clk_hw_get_name(&pll->hw));
> +	while (loops--) {
> +		if (readl_relaxed(pll->con_reg) & reg_mask)
> +			return 0;
> +		cpu_relax();
> +	}
> +
> +	pr_err("Could not lock PLL %s\n", clk_hw_get_name(&pll->hw));
> =20
> -	return ret;
> +	return -ETIMEDOUT;
>  }

[Severity: Medium]
Does keeping PLL_TIMEOUT_LOOPS at 20000U shrink the lock wait below the
20 ms design target and risk spurious -ETIMEDOUT failures?

Commit 44a9e78f9242 ("clk: samsung: Prevent potential endless loop in
the PLL ops") used 20000 us for ktime polling and 1000000U for the busy
loop; commit d669ec6be0b1 ("clk: samsung: clk-pll: simplify
samsung_pll_lock_wait()") lowered PLL_TIMEOUT_LOOPS to 20000U.

At the documented 0.4 us minimum register read time, 20,000 reads take
only 8 ms, leaving no margin over the ~8 ms worst-case lock time (e.g.
PLL36XX_LOCK_FACTOR of 3000 with PDIV up to 63 at 24 MHz) and less on
newer SoCs with faster MMIO reads.

The commit message also conflates the 20,000 us wall-clock timeout with
the busy-loop limit when describing 20,000 iterations as intended.

Restoring PLL_TIMEOUT_LOOPS (e.g., to 1000000U or enough iterations to
preserve the 20 ms margin) and updating the commit message would avoid
regressing valid PLL enables and rate changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-clk-samsun=
g-pll-lock-timeout-v1-1-7a9036e8666c@gmail.com?part=3D1
