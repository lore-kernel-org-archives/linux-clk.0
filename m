Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601128;
	b=ebVk6bRo/Bw1zJ2lFwS9ol5vlcXpKBgfniwAxhLOvggwbvz2OmfRFfvILuEmL2Cn9oYH
	 2HDqOvN39fSm6odlzMGMcqgMhHl71Dz9+QmpvzwCgwmKSkbVm4dFLyGyY4SVGNShj8R+/
	 66Ejw5hvR44j/CPM/us29ggo9F+saC4XZLI6UQtFeOY655IwBmwvUVrNa4xVyEyJHzBJ7
	 SnmkSnPdYtDKOS4O5kLkB9gdU8ObqMeMk0qqcUKdB1ZFJKrzxsLf8ykUF26s5NQdG+x3+
	 xpHzokx94sF0/gls09uZVZztZRKqNXaLgT06ImkijlagAaNv52F9se0m9dXyqFfizmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pD/Zbp+DRA1N7WBCtl3VOEYiOLj9mKgS4q2k6Y8QXLY=;
	b=cFsN0kabV1Eps+YcmuPDxgMiuQ4EXKO54Ici3wVDOruzyFCcpDU71Zv5Eo0WTdKlFoaz
	 +WpHoAzWdXnOp7zkpIcU3n/kKk1eomZ933OvdX0L0ZbaXXK/1J0wmxdcKkSMNkAOB3z2u
	 YZC7jezKDYfk2YdFXb1h8xXxkUiIq718LJBWhH+btY6XD3W+A2KYEC5RwfZQSYEycCKHO
	 9T6+YqslDsxQGvn5aS8rMWydH+s3r2nW34keeU9/++uvZwjYELBrwQxdrNW3aaOSE9h9L
	 QRud/dGMk77aWJh273p1whkhUe8CUi11OCY5+03+w62bmlrSzYoDqaiv5DnenHJ50BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajj7Koy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BE0606A330
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 23:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajj7Koy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309871F00A10;
	Sun,  6 Dec 2026 23:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601128;
	bh=pD/Zbp+DRA1N7WBCtl3VOEYiOLj9mKgS4q2k6Y8QXLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ajj7Koy5DAu31fXmDszCfk3kO62UH/2zRrWWryBYXhHulFV/JcKZn+uVAZANpyGL7
	 sItKYvoKhNodO6M7nJ62ZhnQ42l5MiPdp+9WL5X2FQI3CAiwER2vlSMHpjCap1NiTM
	 qRHkDALU4SWmVL7NuhstLR54LYgzdpMpUN8T66KIvxnY0aO4L4NXG7pp7jI54hhAtA
	 s+MQfCNk8eaRgibYirxPQ6OlKCxNq88YTeXYALpVibFT4gvZjJCOO1nkWTaUA2xIdc
	 dPRPbDZByFWOexW7bZOF8mz5ShIeWkHlquE93KspQSakpSQM95XAapoDFcIC6dcnOp
	 r/1iin1UzAC2g==
Message-ID: <sashiko-outbox-253058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: tegra: tegra124-emc: Skip timings whose parent
 rate cannot be set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrick Fischer" <admin@tsv-stahl-riesa.de>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261207-upstream-clk-emc-parent-v2-1-7fe4bfb6625d@tsv-stahl-riesa.de>
References: <20261207-upstream-clk-emc-parent-v2-1-7fe4bfb6625d@tsv-stahl-riesa.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:52:07 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: tegra: load_one_timing_from_dt() rejects rate-protected
  Tegra124 pll_m
- [Low] clk: tegra: tegra124-emc skips rates still exposed in EMC
  debugfs
--

commit 336a9c981e7988c103e6439f39f6e8723bf726a0
Author: Patrick Fischer <admin@tsv-stahl-riesa.de>

clk: tegra: tegra124-emc: Skip timings whose parent rate cannot be set

This commit skips EMC device tree timings in load_one_timing_from_dt()
when clk_round_rate() on the parent clock cannot match the requested
parent rate, dropping the parent reference and returning -ERANGE so
load_timings_from_dt() omits them.

> diff --git a/drivers/clk/tegra/clk-tegra124-emc.c b/drivers/clk/tegra/clk=
-tegra124-emc.c
> index 0fc74808fe39b..d1351ed58d225 100644
> --- a/drivers/clk/tegra/clk-tegra124-emc.c
> +++ b/drivers/clk/tegra/clk-tegra124-emc.c
> @@ -422,6 +422,22 @@ static int load_one_timing_from_dt(struct tegra_clk_=
emc *tegra,
>  		return -EINVAL;
>  	}
> =20
> +	/*
> +	 * The register values of a timing are only valid at its rate.
> +	 * If the parent cannot provide the parent rate, for example
> +	 * because the PLL has a fixed rate, the EMC would run at a
> +	 * different rate with these values. Tell the caller to skip
> +	 * such a timing.
> +	 */
> +	if (clk_round_rate(timing->parent, timing->parent_rate) !=3D
> +	    timing->parent_rate) {
> +		pr_warn("timing %pOF: %s cannot run at %lu Hz, skipping\n",
> +			node, __clk_get_name(timing->parent),
> +			timing->parent_rate);
> +		clk_put(timing->parent);
> +		return -ERANGE;
> +	}

[Severity: Medium]
Can this clk_round_rate() check permanently drop valid pll_m and pll_m_ud
timings on Tegra124 and Tegra132 when sclk boots from pll_m_out1?

In tegra124_132_clock_init_post(), tegra_super_clk_gen4_init() runs before
tegra124_clk_register_emc() and registers sclk with CLK_IS_CRITICAL.  If
the bootloader left sclk parented to pll_m_out1, preparing sclk prepares
pll_m, which is registered with CLK_SET_RATE_GATE so clk_core_prepare()
calls clk_core_rate_protect() on it.

When load_one_timing_from_dt() then calls clk_round_rate() on pll_m or
pll_m_ud, clk_core_determine_round_nolock() short-circuits to the boot
rate instead of querying the PLL driver.

Every pll_m timing at another rate is permanently skipped, restricting
EMC frequency scaling even though common_init_table later reparents sclk
to pll_p_out2 at arch_initcall and unprotects pll_m.

[ ... ]

> @@ -455,22 +471,26 @@ static int load_timings_from_dt(struct tegra_clk_em=
c *tegra,
>  		return -ENOMEM;
> =20
>  	timings_ptr =3D tegra->timings + tegra->num_timings;
> -	tegra->num_timings +=3D child_count;
> =20
>  	for_each_child_of_node_scoped(node, child) {
> -		struct emc_timing *timing =3D timings_ptr + (i++);
> +		struct emc_timing *timing =3D timings_ptr + i;
> =20
>  		err =3D load_one_timing_from_dt(tegra, timing, child);
> +		/* the parent cannot provide the rate of this timing */
> +		if (err =3D=3D -ERANGE)
> +			continue;

[Severity: Low]
Does skipping timings here leave the EMC debugfs interface in
drivers/memory/tegra/tegra114-emc.c and tegra124-emc.c out of sync?

Both memory drivers parse their own timing tables from device tree
without checking reachability against emc->clk, so
/sys/kernel/debug/emc/available_rates and the initial max_rate still
expose the skipped rates, and tegra114_emc_validate_rate() accepts them.

Writing a skipped rate to min_rate succeeds after dev_pm_opp_set_rate()
rounds it down, but records the skipped rate in emc->debugfs.min_rate and
reqs->requested_rate[TEGRA_EMC_RATE_DEBUG].min_rate, causing later writes
of the real highest reachable rate to max_rate to fail with -ERANGE.

Filtering debugfs rate reporting and validation against
clk_round_rate(emc->clk, rate) =3D=3D rate would keep debugfs consistent wi=
th
the clock driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-c=
lk-emc-parent-v2-1-7fe4bfb6625d@tsv-stahl-riesa.de?part=3D1
