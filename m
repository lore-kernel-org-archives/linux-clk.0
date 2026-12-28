Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433345;
	b=HMQV8htja3++aZbRXKFOoXv6Fdvdz2zwEyZwXEK+Kxl1KrezIH2vgTjlVVx1Jg2cz5O+
	 uUIFikb0i193fHO3KIQJjeCvjuR1nIeGKPMf2xEKoxSykvJED+KBeTOhStPg/jnkBB8kY
	 ZmCT8q5UuOE2O9hvKjTVBlaFcYrli/T+3XCUrKjEwbKODuFvhZxcA91d+5rTYRhM3M4Zv
	 1hWPpaznaejI1jCeRFnTQgpmSlKAHKfHz+tvmWSZiKYe5bLCkflG/7hKuSjTTIul1zwPj
	 CwJprM3IIoL4YmVsMiM++Iy3AVhMt4fuzpXbZcmHjMW21RwV+X3bmJ9aefsYkHsya2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YTlpUQu7gwWYhyXnQ0ISa7bke1VzkIwSrGcAeR6K3wo=;
	b=EzbUH0rLjgiN2P01wy+LE8QphlhL8wmwxpTCngRwhnWjECUQbVlK/E5WQQIzmIZGTbUo
	 9alG4XEziX+R0cT6NkJ+jm4LdrwNz+w/45Hj9AOMa0pUse62ze0CI8tgraTugKmYTWuUN
	 IB5HIg61lGXqmVhTu8KxS7KrNZZhgx4hH0/Fl5/ypXlyp03ZU34w0bIy5pEVbi/nPLrwc
	 4UMs7UaIQy/dA7QvS/iI4JC4Mxa+DPNSFvYxPuxRBUzCz4icHZccVo6mWP3wqb52WJsf+
	 Cf5lLV9s9vC2ZZrsRCwGBcGLX8maWwI4hTb9OYo5e4tU6hiu7TS5YY2xr98fkr6yp/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOTbnpkn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DFF606A31F;
	Mon, 28 Dec 2026 04:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOTbnpkn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95A71F000D9;
	Mon, 28 Dec 2026 04:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433345;
	bh=YTlpUQu7gwWYhyXnQ0ISa7bke1VzkIwSrGcAeR6K3wo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DOTbnpkn3TQJpR8Mo8/CAlfW+YhzM2N0Vpqw/XCbe4Lphho7Fxt83tTkTZTeEPmjd
	 IDEybD0YaREP+FRFV01tV5IpbHxIwaCQfU8oJjJftEpLYNUYU1E9gUpPGq/MECbQ/p
	 yaRkhz0XgWMMm15UQUK3gr/hmqtxgrCqVxtOt8LX9zt0dP4WtAHVhF6iyh3BoLZWNx
	 HNWqXmnVQ35K4g55gFGm/IQwRGf1d1HAJaym6t+83NcKdsAYpIufl74ZYArZWePr93
	 qgXtZA76/wtAmk0Rhvs+/tAZms7VW15K9RqQ0PUchn8f4VEBJMPp1nRANx9ctq9NP2
	 DehMqzVJDHCdw==
Message-ID: <sashiko-outbox-289983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every
 CPU frequency change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingjian Du" <xingjian.du97@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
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
Date: Mon, 28 Dec 2026 04:49:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pcmcia: pxa2xx: halved PXA27x memory clock rate at 208 MHz OPP
- [Medium] pcmcia: pxa2xx: timing violation window on CPU frequency
  scale-up
- [Low] pcmcia: pxa2xx: missing Fixes trailer for commit d344a21a9a8c
--

commit 8bd52163cbda2702c4679d5c982b9caab2f42a9d
Author: Xingjian Du <xingjian.du97@gmail.com>

> pcmcia: pxa2xx: update socket timing after every CPU frequency change
>
> pxa2xx_pcmcia_frequency_change() currently updates socket timings on
> CPUFREQ_PRECHANGE when speeding up and on CPUFREQ_POSTCHANGE when
> slowing down.
>
> However, pxa2xx_pcmcia_set_timing() obtains the bus clock by calling
> clk_get_rate(skt->clk). During CPUFREQ_PRECHANGE, the clock transition
> has not happened yet, so clk_get_rate() still returns the old, slower
> frequency. That leaves the socket programmed with wait states calculated
> for the old clock, making the strobes too short once the faster clock
> takes effect.
>
> Update the socket timings on CPUFREQ_POSTCHANGE for all frequency
> transitions so clk_get_rate() always reports the actual post-change
> memory clock rate.
>
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>

[Severity: Low]
This fixes the bug introduced when pxa2xx_pcmcia_frequency_change()
switched to pxa2xx_pcmcia_set_timing().  Should this include:

  Fixes: d344a21a9a8c ("[ARM] pxa: fix frequency scaling for pcmcia/pxa2xx_=
base")

> diff --git a/drivers/pcmcia/pxa2xx_base.c b/drivers/pcmcia/pxa2xx_base.c
> index 370a8e16dc817..eb879461e3dfb 100644
> --- a/drivers/pcmcia/pxa2xx_base.c
> +++ b/drivers/pcmcia/pxa2xx_base.c
> @@ -179,26 +179,15 @@ pxa2xx_pcmcia_frequency_change(struct soc_pcmcia_so=
cket *skt,
>  			       unsigned long val,
>  			       struct cpufreq_freqs *freqs)
>  {
> -	switch (val) {
> -	case CPUFREQ_PRECHANGE:
> -		if (freqs->new > freqs->old) {
> -			debug(skt, 2, "new frequency %u.%uMHz > %u.%uMHz, "
> -			       "pre-updating\n",
> -			       freqs->new / 1000, (freqs->new / 100) % 10,
> -			       freqs->old / 1000, (freqs->old / 100) % 10);
> -			pxa2xx_pcmcia_set_timing(skt);
> -		}
> -		break;
> -
> -	case CPUFREQ_POSTCHANGE:
> -		if (freqs->new < freqs->old) {
> -			debug(skt, 2, "new frequency %u.%uMHz < %u.%uMHz, "
> -			       "post-updating\n",
> -			       freqs->new / 1000, (freqs->new / 100) % 10,
> -			       freqs->old / 1000, (freqs->old / 100) % 10);
> -			pxa2xx_pcmcia_set_timing(skt);
> -		}
> -		break;
> +	/*
> +	 * clk_get_rate() reports the updated memory clock only after the
> +	 * transition completes; refresh PCMCIA wait states on POSTCHANGE.
> +	 */
> +	if (val =3D=3D CPUFREQ_POSTCHANGE) {
> +		debug(skt, 2, "frequency %u.%uMHz -> %u.%uMHz, updating\n",
> +		      freqs->old / 1000, (freqs->old / 100) % 10,
> +		      freqs->new / 1000, (freqs->new / 100) % 10);
> +		pxa2xx_pcmcia_set_timing(skt);
>  	}
>  	return 0;
>  }

[Severity: Medium]
Does dropping CPUFREQ_PRECHANGE leave a timing violation window when the
memory bus clock scales up?

In __target_index(), target_index() -> pxa2xx_cpll_change() raises the
memory bus clock and re-enables interrupts before
cpufreq_freq_transition_end() invokes the CPUFREQ_POSTCHANGE notifiers.

A PCMCIA interrupt handler or preempting task accessing the card in that
window runs with wait states for the slower clock, risking data corruption
or bus hangs.

Setting conservative wait states on CPUFREQ_PRECHANGE when
freqs->new > freqs->old and refining them on CPUFREQ_POSTCHANGE would
keep strobes within spec across the transition.

[Severity: High]
Can calling pxa2xx_pcmcia_set_timing() on CPUFREQ_POSTCHANGE program
halved wait states on PXA27x when scaling up to the 208 MHz OPP?

Commit "clk: pxa27x: use the memory clock for the card timing" earlier in
this series reparented pxa27x_membus (skt->clk) to memory.  Every PXA27x
OPP except 208 MHz sets CCCR[A]=3D1 with memory parented to system_bus.

At 208 MHz (A=3D0, L=3D16, B=3D0), hardware switches memory to run / 2
(104 MHz), but clk_change_rate() recalculates child rates without
re-checking memory's parent:

drivers/clk/pxa/clk-pxa27x.c:clk_pxa27x_memory_get_rate() {
    ...
	if (osc_forced || a)
		return parent_rate;
	if (l <=3D 10)
		return parent_rate;
	if (l <=3D 20)
		return parent_rate / 2;
    ...
}

Because memory stays parented to system_bus (104 MHz),
clk_pxa27x_memory_get_rate() divides parent_rate by 2 again and reports
52 MHz for skt->clk.

Moving upward transitions (such as 104 MHz to 208 MHz) from
CPUFREQ_PRECHANGE to CPUFREQ_POSTCHANGE causes pxa2xx_pcmcia_set_timing()
to program 52 MHz wait states, halving PCMCIA strobe durations for the
entire time spent at 208 MHz and risking bus corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-series-=
1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com?part=3D5
