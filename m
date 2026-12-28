Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433329;
	b=zPccuJcVaolslQfaFAa7D03vsnxb7bLfTzwRKDMZuBi8p31FJ16Su+obqADd8LirDUqK
	 z1GP2Dt4fG4GYnkLgiC7ApTWGkjcsOOlD7cP8z3glkAPtoNphuie6C79H0SpUfteumYyP
	 Re+ktSdOFdqOqlmnsIdkPomd3Y1mGv5ydirYlx9lu4fNBSnnkaagESRMLvukZwGWvZz6K
	 gOKsrmh1sMInlLxzXpAW6W0QsI39TwsjgBbgKcWWv0bTbuhk9F/F3VKoimUW85RkEDm0m
	 mZu2uDbZlkdmKN7TCkVHyzrG/sniDzoFAPJFCVX/yjEhW32LxP9KeTq8T2pE/Npoy8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KMz5ILx35s9mkwP5ZAFk/m4407/bkn6IDIxJfN498xk=;
	b=UoIh5aAC4mTeVElfDaaivR9hzlvF0SNn5BayBU5UkOVRAQ3eG0Ok8RsqiUOATVK1VnCW
	 evcMToqcmet/H/AIiJV/RAZ+UsPdaMxeeZ2gfTAkwUvCgSST2I9bgXS+nh/Y2TecYpjCq
	 KZDxEmyCSBB4EgX08M+kzBFLbOdX/TiryU76fZXfbBnQegzOgbDh/5uQ4ep+cauy7CPWq
	 BG3mM8ge5zh50howmXeXH2V9c/chn/EDJAUJRjLfy47w3FfInNbuA4lBp1+uyYBlXZBfg
	 UbNEOq/hsPGUXmAcQo+/C6/2s1vMtg9UInL9qdvD/H/Rb8i5uPVI2TLwBo774HGWERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj5FNmoE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2190606A31F;
	Mon, 28 Dec 2026 04:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj5FNmoE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462BE1F000DA;
	Mon, 28 Dec 2026 04:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433329;
	bh=KMz5ILx35s9mkwP5ZAFk/m4407/bkn6IDIxJfN498xk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jj5FNmoEYqTc7vQsPVD8uFLOESs56w8LDlom95sOUKuQ6b2W6pebi5dw0EZ3L33nz
	 sZzioP6iK9z++HrR8T2sPGkGgq9THZaxzZTQnuMLGENPrBe/UjuiLtU4rsgKr+rrxf
	 X0bzN9fJqjqGtmVqKN+rB1Rpv1+H6vKmg625p5BAjqReqWgL9zDVHoq0vBjo29kl/N
	 jvRE66aI9xQo9KH3Tfw8xgdARRsalQniYiotNwZHZVZiMUawrDGpoOnTPwbg1FLk3M
	 J5MzfIaCBUohgpix51NXe4+9pcjoiirBaVOo6LuQp0PUrs5sgSazXJGtqDRlgY8Leq
	 U3oIyjyxSe8pw==
Message-ID: <sashiko-outbox-289982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] clk: pxa27x: use the memory clock for the card
 timing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingjian Du" <xingjian.du97@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-2-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-2-a63c1416be8d@gmail.com>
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
Date: Mon, 28 Dec 2026 04:48:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: pxa27x: stale memory clock parent halves MEMC rate at
  208 MHz
- [Low] clk: pxa27x: missing Fixes tag for pxa27x_membus parent bug fix
- [Low] clk: pxa27x: commit message contradicts lcd_base and memory
  dividers
--

commit 1ba0ff7ff36b38747a4a4b7f730aaa8e2bc25387
Author: Xingjian Du <xingjian.du97@gmail.com>

> clk: pxa27x: use the memory clock for the card timing
>
> On PXA27x, PCMCIA and CompactFlash wait states are timed in memory clock
> cycles, so the PCMCIA driver queries CLK_MEMC (pxa27x_membus) to
> calculate its strobe durations.
>
> Currently pxa27x_membus is parented to lcd_base instead of memory. Those
> two clocks only run at the same rate while CCCR[A] is clear. When
> CCCR[A] is set (the normal configuration on PXA270 systems such as the
> Sharp Zaurus SL-C3200), the memory clock runs at the system bus rate (up
> to twice as fast as lcd_base), so the PCMCIA driver underestimates
> the clock and programs wait states that are up to half as long as the
> card requires.
>
> Reparent pxa27x_membus to memory. Observed in QEMU's terrier machine:
> with CCCR =3D 0x02000210 (CCCR[A] =3D 1), MCMEM0 changes from 0x0002861f =
to
> 0x00050b3e, while timings remain unchanged when CCCR[A] is clear.

[Severity: Low]
Is this description of when lcd_base and memory match accurate?

clk_pxa27x_lcd_base_get_rate() switches dividers at l =3D 7 and l =3D 16,
whereas clk_pxa27x_memory_get_rate() switches at l =3D 10 and l =3D 20 when
CCCR[A] is clear.  Even with CCCR[A] clear, the two clocks diverge for l
in 8..10 and 17..20 (and when osc_forced and CCCR_LCD_26_BIT are set), so
timings only stayed unchanged in the QEMU test because l =3D 16.

When CCCR[A] is set with CLKCFG[B] set and l > 16, memory runs at run
while lcd_base runs at run / 4 (four times as fast, not up to twice as
fast), and when CLKCFG[B] is clear with 8 <=3D l <=3D 16 both run at run / =
2.

>
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>

[Severity: Low]
This fixes the wrong lcd_base parent for pxa27x_membus introduced when
the PXA27x clock driver was added.  Should this include:

  Fixes: d40670dc6169 ("clk: add pxa27x clock drivers")

> diff --git a/drivers/clk/pxa/clk-pxa27x.c b/drivers/clk/pxa/clk-pxa27x.c
> index 2bea89874ec16..63644cd212db3 100644
> --- a/drivers/clk/pxa/clk-pxa27x.c
> +++ b/drivers/clk/pxa/clk-pxa27x.c
> @@ -119,7 +119,7 @@ PARENTS(pxa27x_pbus) =3D { "osc_13mhz", "ppll_312mhz"=
 };
>  PARENTS(pxa27x_sbus) =3D { "system_bus", "system_bus" };
>  PARENTS(pxa27x_32Mhz_bus) =3D { "osc_32_768khz", "osc_32_768khz" };
>  PARENTS(pxa27x_lcd_bus) =3D { "lcd_base", "lcd_base" };
> -PARENTS(pxa27x_membus) =3D { "lcd_base", "lcd_base" };
> +PARENTS(pxa27x_membus) =3D { "memory", "memory" };

[Severity: Medium]
Can reparenting pxa27x_membus to memory introduce a 2x rate
underestimation regression at the 208 MHz operating point?

On systems booted with CCCR[A] =3D 1, __clk_init_parent() queries
clk_pxa27x_memory_get_parent() once at registration and attaches memory
under system_bus.  When cpufreq scales via cpll to the 208 MHz entry in
pxa27x_freqs[] (for example from 104 MHz or 156 MHz),
clk_pxa27x_cpll_set_rate() clears CCCR[A] and CLKCFG[B] with l =3D 16,
setting run to 208 MHz, system_bus to 104 MHz, and hardware memory to
run / 2 =3D 104 MHz.

Because clk_change_rate() never re-queries ops->get_parent(), it still
passes system_bus's 104 MHz rate into clk_pxa27x_memory_get_rate(), which
sees CCCR[A] =3D=3D 0 and l =3D=3D 16 <=3D 20 and divides by 2 again to rep=
ort
52 MHz.  lcd_base stayed parented to run and reported the exact 104 MHz,
so pxa2xx_pcmcia_set_timing() now programs PCMCIA/CompactFlash wait
states half as long as required at 208 MHz, risking card I/O failures or
corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-series-=
1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com?part=3D2
