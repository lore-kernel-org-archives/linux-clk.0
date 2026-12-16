Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389991;
	b=LjqSTei0OfhXzMAlqCbLfhkou6DoylrNidlywWmvsAWQLShsnvkDaPoP5NbusQFq4GSx
	 xsWCykrfyTrflWERW6jiZq2MXgjxhRfQaidt0lZxqg1veMavqfAfLgJctkk0C2UUu0OAK
	 OLxaZ8qQn1H8w6ul/0OVaE7VdfrqK/gt3RaZPzCUtC7VbGkdgGEA77XjOa2U/R0XmzshV
	 quXApVYnuYF/Gw5AZv4TDKcB6FNJZb5+sLnfyezQlwHM1YvuIYv+mLQHQ+vB/UlmYSkYd
	 JUd+49y4o/UW85XgzUMALQ0iwgNjuLEBClGOgIxl3QIVv7dTyYaH1nTWU7XE/wdk98Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i6brcTBm8xWgBoc5ZKS1n9qPQkWVBbkEom3YEZmQk/g=;
	b=KC1D+SveJA7PIQgWru5i65mSyDb5RjJvnxNUARem6QuJkoY/c+V1gnecZj+h0Hg8qmrU
	 tuSajteD9mo+/gn0Tic7H/37vX0lfNVj+6lhQcbAXe6jauwZzIUNvy1BTXWWcC6YgY0Tr
	 R+TS7WhYubruiQ/ofLPzZjBNkwbmNxckpfaqhL8pWXEfSLudWmQoJVJpH4hKv4Zkb5upw
	 y3ZqWbmT5azAOFYh7DdzzijjpDbA1Ir+i2g+gdooiNr0LmdyzRDpVODupYsUIw0+aLo+B
	 r1OWvPxNc2A35IJpb0jZ/uHeuP+/tE9hIw5XzCBKo14gCmkTiYrF6KGtyORM/1QjAtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rg7n4XOK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C65F606A31D;
	Wed, 16 Dec 2026 02:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rg7n4XOK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3411F00936;
	Wed, 16 Dec 2026 02:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389991;
	bh=i6brcTBm8xWgBoc5ZKS1n9qPQkWVBbkEom3YEZmQk/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rg7n4XOKrKA27kaL+UB8uybpKTv2RHIzbKZehUX8/+iCTvOtDCuM/0M2qWKcLpSJf
	 6/K5nHwOBTKSS36cZMhq665i4lppAcrc2mgnP44KBqfZTDYEetmbpADd74FOtqJIuc
	 itPNgf/hLvpGtX72/nO/bh3Dxu0wzcxK17MHfEnOcB5kMjDQdQ+CHkbDeq6871OOXK
	 Xt5MY5jXWP46E62oagMuTJ+H+9jsPJm5OW3SKUwh3YoSxa8WcYeAq7y09G5DqJvLVe
	 CFo4EF9ggSc94D15FajckFshI+UWC1JviZwHXPi7PpiTndb6uLiEcJtaHhx4lQQnd+
	 FihS3LdKhEbVw==
Message-ID: <sashiko-outbox-271927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 6/9] clk: realtek: Add support for MMC-tuned PLL
 clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216024639.3411373-7-eleanor.lin@realtek.com>
References: <20261216024639.3411373-1-eleanor.lin@realtek.com>
 <20261216024639.3411373-7-eleanor.lin@realtek.com>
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
Date: Wed, 16 Dec 2026 02:59:50 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] clk: realtek: PLL enable/disable ops race with set_rate() and
  set_phase()
- [Medium] clk: realtek: udelay(10) in MMC PLL enable/disable stalls
  global enable_lock
- [Medium] clk: realtek: missing OC_EN clear skips rising edge in
  set_rate()
- [Low] clk: realtek: commit message mismatches exported clk_ops symbol
  names
- [Low] clk: realtek: rtk_clk_regmap_pll_mmc_is_enabled() returns 1 on
  read error
--

commit de10a3a04028fb39cefe654fdf45a1e67c5f4c49
Author: Cheng-Yu Lee <cylee12@realtek.com>

clk: realtek: Add support for MMC-tuned PLL clocks

This commit adds the Realtek regmap-based MMC PLL clock and phase clock
drivers, providing enable/disable, rate calculation and programming, and
phase control operations.

> Add clk_pll_mmc_ops for enable/disable, rate control, and status operatio=
ns
> on MMC PLL clocks.
>
> Also add clk_pll_mmc_phase_ops to support phase get/set operations.

[Severity: Low]
The commit message refers to clk_pll_mmc_ops and clk_pll_mmc_phase_ops,
whereas the code defines and exports rtk_clk_pll_mmc_ops and
rtk_clk_pll_mmc_phase_ops.

> diff --git a/drivers/clk/realtek/clk-regmap-pll-mmc.c b/drivers/clk/realt=
ek/clk-regmap-pll-mmc.c
> new file mode 100644
> index 0000000000000..91f9982be9723
> --- /dev/null
> +++ b/drivers/clk/realtek/clk-regmap-pll-mmc.c

[ ... ]

> +static int rtk_clk_regmap_pll_mmc_enable(struct clk_hw *hw)
> +{
> +	struct rtk_clk_regmap_pll_mmc *clkm =3D to_clk_pll_mmc(hw);
> +	int ret;
> +
> +	ret =3D set_pow_ctl(clkm, 7);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D set_phrt0(clkm, 1);
> +	if (ret)
> +		return ret;
> +
> +	udelay(10);
> +
> +	return 0;
> +}
> +
> +static void rtk_clk_regmap_pll_mmc_disable(struct clk_hw *hw)
> +{
> +	struct rtk_clk_regmap_pll_mmc *clkm =3D to_clk_pll_mmc(hw);
> +
> +	set_phrt0(clkm, 0);
> +	udelay(10);
> +	set_pow_ctl(clkm, 0);
> +}

[Severity: Medium]
Should the udelay(10) busy-waits in rtk_clk_regmap_pll_mmc_enable() and
rtk_clk_regmap_pll_mmc_disable() be moved to .prepare and .unprepare?

The common clock framework calls .enable and .disable while holding the
global IRQ-disabling enable_lock spinlock, so every MMC PLL power
transition adds at least 10 us of hardirq latency and blocks all
concurrent clk_enable()/clk_disable() calls system-wide.

Moving power sequencing to .prepare, .unprepare, and .is_prepared with
usleep_range(10, 20) matches rtk_clk_pll_ops in clk-regmap-pll.c and the
settling delays already used in set_rate() and set_phase().

> +static int rtk_clk_regmap_pll_mmc_is_enabled(struct clk_hw *hw)
> +{
> +	struct rtk_clk_regmap_pll_mmc *clkm =3D to_clk_pll_mmc(hw);
> +	u32 pow_val, phrt_val;
> +	int ret;
> +
> +	ret =3D get_pow_ctl(clkm, &pow_val);
> +	if (ret)
> +		return 1;
> +
> +	ret =3D get_phrt0(clkm, &phrt_val);
> +	if (ret)
> +		return 1;
> +
> +	return (pow_val !=3D 0x0) && (phrt_val =3D=3D 0x1);
> +}

[Severity: Low]
Should rtk_clk_regmap_pll_mmc_is_enabled() return 0 rather than 1 when
get_pow_ctl() or get_phrt0() fails?

Returning 1 tells the clock framework that an unreadable clock is
enabled, which causes clk_disable_unused_subtree() to call ops->disable()
on it.  Sibling Realtek clock drivers such as
rtk_clk_regmap_gate_is_enabled() return 0 on regmap_read() failure.

[ ... ]

> +static int rtk_clk_regmap_pll_mmc_set_rate(struct clk_hw *hw, unsigned l=
ong rate,
> +					   unsigned long parent_rate)
> +{
> +	struct rtk_clk_regmap_pll_mmc *clkm =3D to_clk_pll_mmc(hw);
> +	const struct rtk_clk_pll_mmc_rate *entry =3D rtk_clk_regmap_pll_mmc_fin=
d_rate(clkm, rate);
> +	int ret;
> +
> +	if (!entry)
> +		return -EINVAL;
> +
> +	ret =3D regmap_update_bits(clkm->clkr.regmap,
> +				 clkm->ssc_dig_ofs + RTK_PLL_SSC_DIG_EMMC0_OFFSET,
> +				 RTK_PLL_FLAG_INITIAL_EMMC_MASK,
> +				 FIELD_PREP(RTK_PLL_FLAG_INITIAL_EMMC_MASK, 0));

[ ... ]

> +	ret =3D regmap_update_bits(clkm->clkr.regmap,
> +				 clkm->ssc_dig_ofs + RTK_PLL_SSC_DIG_EMMC0_OFFSET,
> +				 RTK_PLL_SSC_DIG_EMMC0_OC_EN,
> +				 FIELD_PREP(RTK_PLL_SSC_DIG_EMMC0_OC_EN, 1));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(clkm->clkr.regmap,
> +				 clkm->ssc_dig_ofs + RTK_PLL_SSC_DIG_EMMC0_OFFSET,
> +				 RTK_PLL_SSC_DIG_EMMC0_OC_EN,
> +				 FIELD_PREP(RTK_PLL_SSC_DIG_EMMC0_OC_EN, 0));

[Severity: Medium]
Can rtk_clk_regmap_pll_mmc_set_rate() miss the 0-to-1 rising edge on
RTK_PLL_SSC_DIG_EMMC0_OC_EN if boot firmware leaves OC_EN set?

regmap_update_bits() skips the MMIO write when the register bit already
equals the target value, and rtk_clk_regmap_config does not set
force_write_field.  If OC_EN is already 1 on entry, the first update is a
no-op and only the write to 0 executes, leaving the newly programmed rate
and SSC settings unlatched.

Clearing RTK_PLL_SSC_DIG_EMMC0_OC_EN alongside
RTK_PLL_FLAG_INITIAL_EMMC_MASK on entry guarantees the 0-to-1-to-0
strobe.

[ ... ]

> +const struct clk_ops rtk_clk_pll_mmc_ops =3D {
> +	.enable           =3D rtk_clk_regmap_pll_mmc_enable,
> +	.disable          =3D rtk_clk_regmap_pll_mmc_disable,
> +	.is_enabled       =3D rtk_clk_regmap_pll_mmc_is_enabled,
> +	.recalc_rate      =3D rtk_clk_regmap_pll_mmc_recalc_rate,
> +	.determine_rate   =3D rtk_clk_regmap_pll_mmc_determine_rate,
> +	.set_rate         =3D rtk_clk_regmap_pll_mmc_set_rate,
> +};

[Severity: Medium]
Can .enable and .disable race with .set_rate and .set_phase on the same
MMC PLL?

The clock framework serializes .enable/.disable under enable_lock and
.set_rate/.set_phase under prepare_lock, while regmap_update_bits() only
locks individual register accesses:

CPU0                              CPU1
clk_set_rate() [prepare_lock]
  clear FLAG_INITIAL_EMMC
  program ssc_div_n / ext_f
                                  clk_enable() [enable_lock]
                                    set_pow_ctl(clkm, 7)
                                    set_phrt0(clkm, 1)  <-- half-configured
  program div_cfg / SSC / OC_EN
  set FLAG_INITIAL_EMMC

A concurrent clk_enable() or clk_disable() from another consumer can
power on the PLL before reprogramming completes or cut power mid-update,
producing a glitched clock.  In addition, set_phrt0() and
clk_pll_emmc_set_phsel() both modify RTK_PLL_EMMC1_OFFSET across the two
lock domains.

Moving PLL power control to .prepare, .unprepare, and .is_prepared
(matching rtk_clk_pll_ops in clk-regmap-pll.c) serializes all power,
rate, and phase transitions under prepare_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216024639.3411=
373-1-eleanor.lin@realtek.com?part=3D6
