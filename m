Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700914;
	b=x9H2+D8tqWjCX3od5h6N6TrjQyRy4Lon/pgrGAEYsXMJq/IMMmPtCWs8RtGfMfVGlork
	 12/Awz9+NlEqXyIn32lc1QwFrBpVkfZWLu2ZtaB50MXn7rlsSvr9p+43xfi5UI8BTyEUF
	 5XTWZ8pJxdi5KmPwsSk8rSy0BaZh9eyCv1KCOVUlp7ozz5C8+tObzgHBDA6L7FPSXBF2+
	 1jXYmVaoBQowwcKGOVrXn3O+h1S4Q2BjuUwC45+f7Q04q7XYX5ECQiXfKEwrpqPVg0WBC
	 ZSgadNr3ye+bhySEZcBt1ErXqM96JdKLoe9cu/p2kWMX8V3r5teMg4X+a00lY84p8Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YLjut7p6kywR8abEijaG9O7RQefNSAggVySRn7Kgt6Y=;
	b=jQlUZLAtyTBMD3NP444oV42wmXdOzboPBIXHU+IAo9ApjEg8u+rCJ4TFKhWH92ypk2B7
	 XlCGlIWnSUquKCtCPHnZZTcaTn3jELgF+q2ZQjx9xg1XkUDuL53xpIeYVJm/JOgJiIUWf
	 kyW227aA3+OO7iDqsqkgxkyD2slO6SKmALvEeX1IVVtvkn4Xo45S4RdRWF0jWhIVew9lW
	 2kZZ2q+DsChNKMUxCDWZLjFLmbL0vZZAQ/vfvxZyH+jNQgq20pwsA+5Z60cj/OrShhCpr
	 70wYDwEu9kEZkKXkXWBROYu0zDnwHSHLOkTicj9ztL2o+fg5ZzR0cL4WHbLyhykry7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3STY8Zn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66696606A32F;
	Sat, 19 Dec 2026 17:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3STY8Zn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87131F000D9;
	Sat, 19 Dec 2026 17:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700914;
	bh=YLjut7p6kywR8abEijaG9O7RQefNSAggVySRn7Kgt6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o3STY8ZnkE0/WKzRxBom4tho6vXt0nl1va8Ppirw6krh8cyfT05V0lwEUoc+QxOGa
	 Uv6H+VzlMN0Ljbqwpi03rlby3C2YwHmLu2I1yTv67E+VrWWSMnH+3sLTfitXMnlvi0
	 9LtlSpi8zp/1UGDDGV7gGKvEzL0V8J0Kz2l2qhyZZsycvXPa/kOAhlKBP+95fxaUaI
	 2IZgpA8C0mCLmhS3BXMSeJaVLiZC0PF0P5pzP0zrkacnCCx8wiZIidbcyaUdYhi/I0
	 LnQKS0UdVr6wWkBxSN6/JX5O4tMOGsyAefGLgu5nabOydfcS8KyWv/K8KhbLomokrZ
	 AevLQcgtecaqg==
Message-ID: <sashiko-outbox-279702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL
 changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219171015.1332043-2-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
 <20261219171015.1332043-2-angelo.compagnucci@gmail.com>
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
Date: Sat, 19 Dec 2026 17:21:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: sunxi-ng: unchecked notifier registration in
  sun20i_d1_ccu_probe()
- [Medium] clk: sunxi-ng: race publishing clocks before CPU notifiers in
  d1 probe
- [Low] clk: sunxi-ng: inaccurate commit message and missing Fixes
  trailer
--

commit a3d377f5cfa89aeddae63b916c5a85fdd1257cdc
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

> clk: sunxi-ng: d1: reparent CPUX during PLL changes
>
> The cpux clock of the T113 Cortex-A7 cores runs from PLL_CPUX, but
> nothing moves it off the PLL while the PLL changes rate. Only the
> RISC-V clock of the D1 has a mux notifier.
>
> The T113 user manual (3.3.4.1, "Configuring the Frequency of
> PLL_CPUX") gives these steps to change PLL_CPUX:
> 1. Switch the CPU clock to PLL_PERI(1X).
> 2. Change N and P.
> 3. Write the Lock Enable bit (29) to 0, then to 1.
> 4. Wait for the Lock bit (28).
> 5. Switch the CPU clock back to PLL_CPUX.
>
> Add the same notifiers as the other sunxi-ng drivers:
> - a PLL notifier that re-locks PLL_CPUX after a rate change.
> - a mux notifier that moves cpux to PLL_PERI(1X) during the change.
>
> Register the PLL notifier first, so the CPUs only go back to a locked
> PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
> register CPU PLL notifier before mux notifier").
>
> No device tree has a CPU OPP table for the T113 yet, so cpufreq never
> changes PLL_CPUX today. This is needed before one is added.
>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

[Severity: Low]
Is the last paragraph accurate about cpufreq never changing PLL_CPUX today?

ccu-sun20i-d1.c is shared with D1 and D1s, and
arch/riscv/boot/dts/allwinner/sun20i-d1s.dtsi already binds cpu0 to
CLK_RISCV and opp_table_cpu, so cpufreq-dt scales PLL_CPUX on existing
D1/D1s boards today.  This change actively fixes PLL_CPUX re-locking on
D1/D1s cpufreq transitions and also runs sun20i_d1_cpux_nb during those
rate changes.

Since this fixes a bug on existing D1/D1s boards, should it carry:

  Fixes: 35b97bb94111 ("clk: sunxi-ng: Add support for the D1 SoC clocks")

> diff --git a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c b/drivers/clk/sunxi-ng/=
ccu-sun20i-d1.c
> index e83d4fd40240f..a69eaaba6c3b2 100644
> --- a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
> +++ b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c

[ ... ]

> @@ -1389,7 +1402,15 @@ static int sun20i_d1_ccu_probe(struct platform_dev=
ice *pdev)
>  	if (ret)
>  		return ret;
> =20
> -	/* Reparent CPU during PLL CPUX rate changes */
> +	/*
> +	 * Re-lock PLL CPUX after any rate changes. Must be registered before
> +	 * the mux notifiers, so the CPUs go back to a locked PLL.
> +	 */
> +	ccu_pll_notifier_register(&sun20i_d1_pll_cpux_nb);
> +
> +	/* Reparent the CPUs during PLL CPUX rate changes */
> +	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
> +				  &sun20i_d1_cpux_nb);
>  	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
>  				  &sun20i_d1_riscv_nb);

[Severity: Medium]
Should sun20i_d1_ccu_probe() check the return values of
ccu_pll_notifier_register() and ccu_mux_notifier_register()?

Both helpers forward to clk_notifier_register(), which allocates a struct
clk_notifier via kzalloc_obj() on the first registration for pll_cpux_clk
and returns -ENOMEM on failure.

If ccu_pll_notifier_register() fails and a later mux registration succeeds,
the CPUs switch back to an unlocked PLL_CPUX during cpufreq changes.
Checking the return values and unwinding earlier registrations on failure
avoids silent partial setup.

[Severity: Medium]
Can a concurrent clk_set_rate() reprogram PLL_CPUX before the mux bypass
notifiers are registered?

devm_sunxi_ccu_probe() publishes the CCU clocks via
of_clk_add_hw_provider() before sun20i_d1_ccu_probe() registers any
notifiers, and each clk_notifier_register() call drops prepare_lock
between registrations:

CPU0                              CPU1
sun20i_d1_ccu_probe()
  devm_sunxi_ccu_probe()
    of_clk_add_hw_provider()
  ccu_pll_notifier_register()
    clk_prepare_lock()
    ...
    clk_prepare_unlock()
                                  clk_set_rate(cpux_clk, ...)
                                    clk_prepare_lock()
                                    ccu_pll_notifier_cb()  <-- no mux bypass
                                    clk_prepare_unlock()
  ccu_mux_notifier_register()

On an SMP system such as dual-core T113, a consumer probing on another CPU
can change PLL_CPUX and toggle LOCK_ENABLE while CPUs are still clocked
directly from PLL_CPUX, risking a hang.

Any assigned-clock-rates for PLL_CPUX on the CCU node would also run in
of_clk_set_defaults() before any of the notifiers are registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219171015.1332=
043-1-angelo.compagnucci@gmail.com?part=3D1
