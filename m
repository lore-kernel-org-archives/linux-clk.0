Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973638;
	b=pwpqpED/HlTfmnEXwcxvyky/TeB9Wm9BinEJUSVMynGXFf0TSJ3H5py8eSEH+LcOfzbo
	 crMYBX/xM0OMlnWYraEk65qDm6NSE1b7WnvL8pkNBz8XuuqmgBjv+8WPp75L2de1jmk5s
	 WmU7qgqn8cHE6YI0XhGCepeXDVc1L4em1Rev1wnG/iWedGZUad0goEngaMNQ48ul7R7Vf
	 HmsJJvTwOnelIh0Qf9ivCCOWyzj9eJCOXtcKB+Ixev3kt7a5VZH7i1ZysAgztYAYSWN1+
	 /nBEFjJE7Nb8ZifL0Fh7npAKV4XtsvSdZY4TQ1fBmIJGNZyRz4tgt1ZAjFlgGm89oAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=StCUMIX4f9kUClKWCngmZmTE34sDU6mOKAkUs/Ld0eg=;
	b=D+gQpuOblf5CjZOLIBp/rqY16btzHpUP8dg6lkU9BW7WuoeLCtLRj/HFV5fgoJU3JK8U
	 2CkPMi8XxY1zcImVOy52fIesPruCCZgHLBLJwi//8Hca3SYIMeKCrRSajviZNL+omXAH9
	 a7vtVYzICIJswp4dWzy74P5EzccOSDgf4H5Chw59aimoAdXfHRBDQqCs5RoF70fw9y6Mw
	 sErYRn35njyomSlvfYDwIFUkUgrMTSdwMiEnQbF2wxgU7fXKU+3q7cd3Dr90hhsMUfqf2
	 MmUXYbeHKbhw3vjK/4znl/ytRkaQmlGRXNRDZJsvlcZWQZKIvMQ/L1F8zLURHnj+gAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaqP6Hsp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170A1606A31A;
	Tue, 22 Dec 2026 21:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaqP6Hsp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8A921F000D9;
	Tue, 22 Dec 2026 21:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973637;
	bh=StCUMIX4f9kUClKWCngmZmTE34sDU6mOKAkUs/Ld0eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SaqP6Hspnf6mETy0Jbxdo0MKOh42ZBjoZrMuMC3ykNNYsFLN+MxLE6PM6a7qHOltT
	 b4VjWoN/EiK1JQX5zvA750Np1PFk1xk8wnujlLWq2V48xN8XvgR/YvUJle0Obc4+PH
	 ctiQz//ZnTEytrH2JOzZiCmuGOhEfUkO477uWF5X1C+0AnME4gf1ctJhA3BsMFRxrd
	 wkRBdTbvL4yPmFvz79iIhpfFQVVD/uE0D9dBFDgK7vXIL7nR+VG3U6w2cKuF/Vvrsk
	 yF3+iRmeu4BcR/3JRiXiGrX5U8ShVaCwwRUL7DAR8UN+QSYG/4aCdJ1y2IiRElLRLs
	 Izk0nWYnUFY0g==
Message-ID: <sashiko-outbox-285003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: branch: only report branches as enabled when
 they are running
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
In-Reply-To: <20261222-clk_qcom_branch_enabled_only-v1-1-8e2870bd5ba1@oldschoolsolutions.biz>
References: <20261222-clk_qcom_branch_enabled_only-v1-1-8e2870bd5ba1@oldschoolsolutions.biz>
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
Date: Tue, 22 Dec 2026 21:07:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: qcom: clk_branch2_is_enabled() skips unused clock and
  memory cleanup
- [Medium] clk: qcom: clk_branch2_is_enabled() omits halt check on voted
  branches
- [Medium] clk: qcom: clk_branch2_is_enabled() reads uninitialized val
  on regmap error
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] clk: qcom: uninitialized stack memory in
  clk_branch_in_hwcg_mode() [1]
--

commit 1b484e4a46f3d7998c407eef810c49e725c52455
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

clk: qcom: branch: only report branches as enabled when they are running

This commit adds clk_branch2_is_enabled() to check the branch halt status in
addition to the enable bit, and uses it for clk_branch2_ops,
clk_branch2_aon_ops, clk_branch2_mem_ops, and clk_branch2_prepare_ops.

Link: https://github.com/jglathe/linux_ms_dev_kit/issues/105

> diff --git a/drivers/clk/qcom/clk-branch.c b/drivers/clk/qcom/clk-branch.c
> index 444e7d8648d42..68c7f31e7fd6f 100644
> --- a/drivers/clk/qcom/clk-branch.c
> +++ b/drivers/clk/qcom/clk-branch.c
> @@ -59,6 +59,36 @@ static bool clk_branch2_check_halt(const struct clk_br=
anch *br, bool enabling)
>  	return (val & CBCR_CLK_OFF) =3D=3D (invert ? 0 : CBCR_CLK_OFF);
>  }
> =20
> +/*
> + * The enable bit only says that a clock was requested. Firmware may lea=
ve it
> + * set on a branch that has stopped since, e.g. because its PHY source w=
as
> + * powered down. Report such a branch as disabled, so that "enabled" mea=
ns
> + * the clock is actually running.
> + *
> + * The status bit is only consulted when it describes this branch alone =
and
> + * is checked on enable anyway: not for voted branches, where the enable=
 bit
> + * is our vote and the status is the aggregate of all voters; not for
> + * branches without a usable status bit (BRANCH_HALT_DELAY, BRANCH_HALT_=
SKIP);
> + * and not under hardware clock gating, which may halt the branch at any=
 time.
> + */
> +static int clk_branch2_is_enabled(struct clk_hw *hw)
> +{
> +	struct clk_branch *br =3D to_clk_branch(hw);
> +	int ret;
> +
> +	ret =3D clk_is_enabled_regmap(hw);
> +	if (ret <=3D 0)
> +		return ret;
> +
> +	if (br->halt_check !=3D BRANCH_HALT && br->halt_check !=3D BRANCH_HALT_=
ENABLE)
> +		return 1;

[Severity: Medium]
Should this also check the halt status for BRANCH_HALT_VOTED and
BRANCH_HALT_ENABLE_VOTED branches?

By this point clk_is_enabled_regmap() has already confirmed our vote bit is
set.  Because votes are OR-combined in hardware, no other voter can force t=
he
branch to halt once our vote is active, and clk_branch_wait() does poll the
halt bit on enable for voted branches.

Excluding them leaves non-HWCG voted clocks such as disp_cc_mdss_mdp_lut_clk
in dispcc-x1e80100.c reporting enabled when halted by firmware, so a handov=
er
consumer calling clk_enable() still hits the status stuck at 'off' warning
and -EBUSY timeout.

> +
> +	if (clk_branch_in_hwcg_mode(br))
> +		return 1;
> +
> +	return clk_branch2_check_halt(br, true);
> +}

[Severity: Medium]
Can clk_branch_in_hwcg_mode() and clk_branch2_check_halt() read an
uninitialized stack variable val if regmap_read() fails?

clk_is_enabled_regmap() checks the regmap_read() return value and propagates
errors, so this regresses .is_enabled and .is_prepared on fallible regmaps
such as the MDIO-backed clocks in nsscc-qca8k.c.

If the second read fails, clk_branch2_is_enabled() evaluates garbage bits in
val and returns a bogus enabled state to the clock core instead of the erro=
r.

[Severity: High]
This problem wasn't introduced by this patch, but clk_branch_in_hwcg_mode(),
clk_branch_check_halt(), and clk_branch2_check_halt() all ignore
regmap_read() failures and evaluate an uninitialized stack val [1].

On a transient bus error or register misconfiguration during clock state
verification, those helpers can falsely conclude that a clock has halted,
enabled, or entered hardware-gated mode.

[ ... ]

> @@ -168,20 +198,20 @@ static void clk_branch2_mem_disable(struct clk_hw *=
hw)
>  const struct clk_ops clk_branch2_mem_ops =3D {
>  	.enable =3D clk_branch2_mem_enable,
>  	.disable =3D clk_branch2_mem_disable,
> -	.is_enabled =3D clk_is_enabled_regmap,
> +	.is_enabled =3D clk_branch2_is_enabled,
>  };
>  EXPORT_SYMBOL_GPL(clk_branch2_mem_ops);
> =20
>  const struct clk_ops clk_branch2_ops =3D {
>  	.enable =3D clk_branch2_enable,
>  	.disable =3D clk_branch2_disable,
> -	.is_enabled =3D clk_is_enabled_regmap,
> +	.is_enabled =3D clk_branch2_is_enabled,
>  };
>  EXPORT_SYMBOL_GPL(clk_branch2_ops);
> =20
>  const struct clk_ops clk_branch2_aon_ops =3D {
>  	.enable =3D clk_branch2_enable,
> -	.is_enabled =3D clk_is_enabled_regmap,
> +	.is_enabled =3D clk_branch2_is_enabled,
>  };
>  EXPORT_SYMBOL_GPL(clk_branch2_aon_ops);
> =20
> @@ -195,6 +225,6 @@ EXPORT_SYMBOL_GPL(clk_branch_simple_ops);
>  const struct clk_ops clk_branch2_prepare_ops =3D {
>  	.prepare =3D clk_branch2_enable,
>  	.unprepare =3D clk_branch2_disable,
> -	.is_prepared =3D clk_is_enabled_regmap,
> +	.is_prepared =3D clk_branch2_is_enabled,
>  };
>  EXPORT_SYMBOL_GPL(clk_branch2_prepare_ops);

[Severity: Medium]
Can reporting halted branches as disabled prevent clk_disable_unused() and
clk_unprepare_unused() from clearing armed hardware enable and memory power
bits?

clk_disable_unused_subtree() and clk_unprepare_unused_subtree() only call
disable/unprepare when .is_enabled or .is_prepared returns true.  Leaving
CBCR_CLOCK_ENABLE armed on an unused branch causes it to start clocking
untracked once its enclosing GDSC or shared parent RCG powers on.

When a sibling consumer later disables that shared RCG and
clk_rcg2_shared_disable() parks it on XO, the stale armed branch keeps the
RCG running on XO.

For clk_branch2_mem_ops, skipping clk_branch2_mem_disable() also leaves SRAM
memory power bits in mem_enable_reg asserted, since clk_branch2_is_enabled()
never checks mem_enable_reg.

[1] https://sashiko.dev/#/bug/linux-31579d91-8582-418d-bc37-585fb0e8d588

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-clk_qcom_b=
ranch_enabled_only-v1-1-8e2870bd5ba1@oldschoolsolutions.biz?part=3D1
