Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275482;
	b=Iuys5ttMZLumAa7oQwJm6uKd3q9how8GH17B3/8u/kPqBTvKOeIhDQxtk+97QIPvh15P
	 dZ3pggZ57dFH7UXOh7YS3siyPGI4pwBPoAzMArikEPHpKk4CANM6BV/26Z6zSc6DSouNl
	 Mp46javtH6OTCyaWlsuMi84gCMLrU43wkB3SwsvLXLVKdUHwLjnaQ/KKOuALwrq+Hzgxd
	 +AnUJpuDMXhhvTDcT1H0pZ7vo1Q8JnP/3iur+0zhhZ1fRh2YcOSBA4VUZa1fUxZjMzmFK
	 sqykf+PwGi7aQqQdPnCBJNlZRar6tiDqgvPqtL007UFrRmAWAq1jXnOUnYmQyHN2wBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pgYyOVZ6ddL4shKXE5raWLNSjo19tx3/5bDx42p+72Y=;
	b=kYbiQB53I98W+c+lF3CqlgsosfZJ3kyjiQ8JspoMmPosyyvc2YWD3WeqAkTvkD3xqHfy
	 ZDpLtTFIwejmaelNRnfIY6Pgu2JXX/tc8G7secLCHugdmHCm+KGHlFe7CgUHqNq9i7naS
	 5sn5/JBPZfMy4EZcezQnvGO6G5REOUubCgY28D4LAviUdLKcMhhJ4XXhF9L73DY5F91xF
	 mjFCDzJrskhaYCBUo19PWFY85Sv4AENGYnhZFlXjbebCS8/fzpCM+jHarzItOrquttihV
	 LI5wqVFg/+0jzSyGEs8uy5LV2dKp2uWC77r/MguWW/ws/WPk2qQIZv+1PdnM7NsfBvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJyeol7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8FE606A31A;
	Sat, 26 Dec 2026 08:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJyeol7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078391F000D9;
	Sat, 26 Dec 2026 08:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798275482;
	bh=pgYyOVZ6ddL4shKXE5raWLNSjo19tx3/5bDx42p+72Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EJyeol7uizmxhj/32peRLsOszhA75JzclZhPfbP6QY/5sJjGCLGFj04xFQDYaerGr
	 v51nHAXSHfdgEK0YwMWHzSWQvjPOqut4GYKUju52NDfwpp+K7zG998aCgFqrXMxNBe
	 CLKJ8Z+EeTFFH5xPntI5zNFhYTYy/n5eh3/jc+sooFsEHX8V98iVRHg49Wka4hazHR
	 /XFUiaKuYVW2EaB2MIpaix5adShfovXnA8Gp2KI05gjtTsq0lgcrAeVXOXdsTnsjNQ
	 L8x31VlZbdpWA5OSjLCFnnlDXjq5rNaNsnd7zxVLtObPZjwlEY8U/jtfUezuoG9t4F
	 +vXGTBtZB+MAQ==
Message-ID: <sashiko-outbox-288772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL
 changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226084639.784618-2-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
 <20261226084639.784618-2-angelo.compagnucci@gmail.com>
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
Date: Sat, 26 Dec 2026 08:58:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: sunxi-ng: d1: bypass clock pll-periph0 for cpux_nb can
  be gated
- [Medium] clk: sunxi-ng: d1: unchecked notifier registration in
  sun20i_d1_ccu_probe()
- [Medium] clk: sunxi-ng: d1: clocks published before PLL and CPU mux
  notifiers
--

commit b0f8d84ad5c0cef4e35fbc40acbd0b354fd8582d
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

clk: sunxi-ng: d1: reparent CPUX during PLL changes

This commit adds a PLL re-lock notifier for pll-cpux and a mux bypass
notifier for cpux_clk in the sun20i-d1 CCU driver, registering the PLL
notifier before the CPU mux notifiers during probe.

> diff --git a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c b/drivers/clk/sunxi-ng/=
ccu-sun20i-d1.c
> index e83d4fd40240f..a69eaaba6c3b2 100644
> --- a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
> +++ b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
> @@ -1342,6 +1342,19 @@ static struct ccu_mux_nb sun20i_d1_riscv_nb =3D {
>  	.bypass_index   =3D 4, /* index of pll-periph0 */
>  };
> =20
> +static struct ccu_mux_nb sun20i_d1_cpux_nb =3D {
> +	.common		=3D &cpux_clk.common,
> +	.cm		=3D &cpux_clk.mux,
> +	.delay_us	=3D 1, /* manual doesn't really say */
> +	.bypass_index	=3D 4, /* PLL_PERI(1X), as recommended by manual */
> +};

[Severity: Medium]
Can pll-periph0 be gated when sun20i_d1_cpux_nb switches cpux_clk onto
it?

ccu_mux_notifier_cb() writes bypass_index directly to hardware without
enabling the fallback parent.  Its parent pll_periph0_4x_clk has gate
BIT(27) without CLK_IS_CRITICAL or CLK_IGNORE_UNUSED, and no clock with
CLK_IS_CRITICAL unconditionally keeps it enabled.

If clk_disable_unused() clears BIT(27) when no consumer holds a child
enabled, a later pll-cpux rate change switches the live CPU clock onto
a gated clock and hangs the system.  Marking pll_periph0_4x_clk with
CLK_IS_CRITICAL would keep the bypass clock enabled.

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
Is it safe to register the PLL and CPU mux notifiers after
devm_sunxi_ccu_probe() has already published the clock provider?

of_clk_add_hw_provider() makes the clocks globally visible and runs
of_clk_set_defaults() before returning, and each notifier registration
releases clk_prepare_lock() separately:

CPU0                               CPU1
sun20i_d1_ccu_probe()
  devm_sunxi_ccu_probe()
    of_clk_add_hw_provider()
  ccu_pll_notifier_register(...)
    clk_prepare_unlock()
                                   clk_set_rate(cpux_clk, ...)
                                     ...
                                     ccu_pll_notifier_cb()
                                       toggle LOCK_ENABLE <-- CPU on PLL
  ccu_mux_notifier_register(...)

On an SMP system such as the dual-core T113, a parallel consumer (or
assigned-clock-rates on the CCU DT node during of_clk_set_defaults())
can reprogram or re-lock pll-cpux while the CPUs are still clocked from
it, hanging the system.

[Severity: Medium]
Should the return values of ccu_pll_notifier_register() and
ccu_mux_notifier_register() be checked?

Both forward to clk_notifier_register(), which allocates struct
clk_notifier and can fail with -ENOMEM.  If ccu_pll_notifier_register()
fails while ccu_mux_notifier_register() succeeds, probe still returns 0
and later rate changes switch CPUs back onto an unlocked pll-cpux.

Checking the return values and unregistering any already-registered
notifiers on failure would prevent silent partial setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226084639.7846=
18-1-angelo.compagnucci@gmail.com?part=3D1
