Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842286;
	b=uehe3TXH+tZBMWPW+cJHxg4d6abi++3sLFmaz1glH51jiGSDT+Tz98tkRuwylt03skgu
	 eQaRIsKk0LUaCEORE5dEVTrrzPaNaEuNfGsWslBKeGhbxQkWO7Aje8TAGokomoGTImGOo
	 rQLk1/SEoRBXoyz9qCSmLdKGhCdU3BN0NY5Ne/wVD969/WZb95fud/kH+oKjB17IFPagl
	 uYLUKwm94d7RuyTWE5DL2ptvJ8wtBiBzSxCXlLv1P9zrel/YwR+QgSEMbCIInPc35Grt3
	 vjNSlkDaSoD8zccgyyzKyY4GD64xHWX6O9wbFPEbFmMohjDj4fOz4WQ/xo9qkPHXWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842286;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uWmW+a2qFltHf+pxdTwdOQciG/+vkkJHkq4+3b2HZq0=;
	b=IOtNAc4+SCSDD8nilSbratXW3c7YS4bTaxchh47tvTN20YnlNdVhp8PybX7C/m756pfS
	 Qqme7yvO+i2yYcHgs+4IpQ1+c/p3WJgCPvW2+Ops/G1mwtlS4vDZ9WWlH2tYaLjDpfG1M
	 NqFQpu0ZhO7o+ca2fUKAyzmKUulIWX8Qja8/mqp9s60g/IxP3EtYnyKnriEg2gezTIzDP
	 7acoG6mJaqIIM4nqP2zcKfSkhG8v0oKalC5eTzqdI8ECCBDoJxbhNh2z2rMG/Xf5frwiD
	 QRahN620Ac+B/Zb6o7SdAtj4XC7HC6g3QAHmxTz8tN4zNkrw9FxLyTt3yJcCHuWRJ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AusGgCNW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C133F606A31A;
	Wed,  9 Dec 2026 18:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AusGgCNW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A68F1F0092B;
	Wed,  9 Dec 2026 18:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842286;
	bh=uWmW+a2qFltHf+pxdTwdOQciG/+vkkJHkq4+3b2HZq0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AusGgCNWnLnGl+RLn4cjmWKRNhznG9hYPRpDkFD9wafMXGFhqZSBaeaoREItY6R9J
	 Y0Jzx7OsKL+d0XZ4SyBCSHN/DZEtarAHnvIDaUB/Bego/2xP4x5+ZsgSVNwlVXH2x9
	 Jp2vx02lS4WV0R4g2Y+QHp2orwXQVwKSz2DBQsL8Ff3gXnjtZc5MkIKnOoJTG71xT2
	 YhLpfI8W4wXLnSz/2VRDu9zwm1OtWemRpUDDjZ3zhup2FLkFAwzO9teH3Cg9Bo+m2d
	 U2ag9C+9WNXu6wpKIs1wWWTd/7uy8b5JwWKSiK/XxoGHXNDot5AQATAMXzVvPz+uoT
	 86hNSPKnQq5Pg==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/6] clk: ux500: Move PRCMU clock register handling out
 of MFD
From: Brian Masney <masneyb@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Lee Jones <lee@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-ux500-prcmu-clock-move-v1-4-77c49daad1d2@kernel.org>
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
 <20261128-ux500-prcmu-clock-move-v1-4-77c49daad1d2@kernel.org>
Date: Wed, 09 Dec 2026 13:51:08 -0500
Message-Id: <179684226809.342551.4713543391908047546.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=13640; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=u64hizsDi5NKnPCV9kwePEJm088rp2GFVArCEfHCkLA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlFytvE46rnHxN3fXStBmuc/jm2h/TLPRQfLmHL7Ih8
 4HLk5tPO0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjIbguG/ynKa9UN7Yrdn02K
 368/b8fceRZbWsPjtBZ2h5yafpzz4x+G/z48MlyiDy7eNbeVbt21SUqSJ6bc79WP8j4phgi/gx5
 mTAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Linus,

> Keep the PRCMU mapping and the SYSCLK and SoC PLL mailbox commands
> in MFD. Move the gate, timer, PLL rate, DSI and divider handling into
> the clock driver and use the existing offset-based MMIO accessors.
> 
> Preserve the clock management spinlock and the hardware semaphore
> around shared clock register updates. Leave rate calculation and
> clock IDs unchanged.
> 
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> +static int request_clock(u8 clock, bool enable)
> +{
> +	u32 val;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&clk_mgt_lock, flags);
> +
> +	/* Grab the HW semaphore. */
> +	while ((db8500_prcmu_read(PRCM_SEM) & PRCM_SEM_PRCM_SEM) != 0)
> +		cpu_relax();

Could this use read_poll_timeout_atomic() instead?

> +
> +	val = db8500_prcmu_read(clk_mgt[clock].offset);
> +	if (enable) {
> +		val |= (PRCM_CLK_MGT_CLKEN | clk_mgt[clock].pllsw);
> +	} else {
> +		clk_mgt[clock].pllsw = (val & PRCM_CLK_MGT_CLKPLLSW_MASK);
> +		val &= ~(PRCM_CLK_MGT_CLKEN | PRCM_CLK_MGT_CLKPLLSW_MASK);
> +	}
> +	db8500_prcmu_write(clk_mgt[clock].offset, val);
> +
> +	/* Release the HW semaphore. */
> +	db8500_prcmu_write(PRCM_SEM, 0);
> +
> +	spin_unlock_irqrestore(&clk_mgt_lock, flags);
> +
> +	return 0;
> +}
> +
> +static int request_sga_clock(u8 clock, bool enable)
> +{
> +	u32 val;
> +	int ret;
> +
> +	if (enable) {
> +		val = db8500_prcmu_read(PRCM_CGATING_BYPASS);
> +		db8500_prcmu_write(PRCM_CGATING_BYPASS, val | PRCM_CGATING_BYPASS_ICN2);
> +	}
> +
> +	ret = request_clock(clock, enable);
> +
> +	if (!ret && !enable) {
> +		val = db8500_prcmu_read(PRCM_CGATING_BYPASS);
> +		db8500_prcmu_write(PRCM_CGATING_BYPASS, val & ~PRCM_CGATING_BYPASS_ICN2);
> +	}
> +
> +	return ret;
> +}
> +
> +static inline bool plldsi_locked(void)
> +{
> +	return (db8500_prcmu_read(PRCM_PLLDSI_LOCKP) &
> +		(PRCM_PLLDSI_LOCKP_PRCM_PLLDSI_LOCKP10 |
> +		 PRCM_PLLDSI_LOCKP_PRCM_PLLDSI_LOCKP3)) ==
> +		(PRCM_PLLDSI_LOCKP_PRCM_PLLDSI_LOCKP10 |
> +		 PRCM_PLLDSI_LOCKP_PRCM_PLLDSI_LOCKP3);
> +}
> +
> +static int request_plldsi(bool enable)
> +{
> +	u32 clamp = PRCM_MMIP_LS_CLAMP_DSIPLL_CLAMP |
> +		    PRCM_MMIP_LS_CLAMP_DSIPLL_CLAMPI;
> +	int r = 0;
> +	u32 val;
> +
> +	db8500_prcmu_write(enable ? PRCM_MMIP_LS_CLAMP_CLR :
> +			   PRCM_MMIP_LS_CLAMP_SET, clamp);
> +
> +	val = db8500_prcmu_read(PRCM_PLLDSI_ENABLE);
> +	if (enable)
> +		val |= PRCM_PLLDSI_ENABLE_PRCM_PLLDSI_ENABLE;
> +	else
> +		val &= ~PRCM_PLLDSI_ENABLE_PRCM_PLLDSI_ENABLE;
> +	db8500_prcmu_write(PRCM_PLLDSI_ENABLE, val);
> +
> +	if (enable) {
> +		unsigned int i;
> +		bool locked = plldsi_locked();
> +
> +		for (i = 10; !locked && (i > 0); --i) {
> +			udelay(100);
> +			locked = plldsi_locked();
> +		}
> +		if (locked) {
> +			db8500_prcmu_write(PRCM_APE_RESETN_SET,
> +					   PRCM_APE_RESETN_DSIPLL_RESETN);
> +		} else {
> +			db8500_prcmu_write(PRCM_MMIP_LS_CLAMP_SET, clamp);
> +			val &= ~PRCM_PLLDSI_ENABLE_PRCM_PLLDSI_ENABLE;
> +			db8500_prcmu_write(PRCM_PLLDSI_ENABLE, val);
> +			r = -EAGAIN;
> +		}
> +	} else {
> +		db8500_prcmu_write(PRCM_APE_RESETN_CLR,
> +				   PRCM_APE_RESETN_DSIPLL_RESETN);
> +	}
> +	return r;
> +}
> +
> +static int request_dsiclk(u8 n, bool enable)
> +{
> +	u32 val;
> +
> +	val = db8500_prcmu_read(PRCM_DSI_PLLOUT_SEL);
> +	val &= ~dsiclk[n].divsel_mask;
> +	val |= ((enable ? dsiclk[n].divsel : PRCM_DSI_PLLOUT_SEL_OFF) <<
> +		dsiclk[n].divsel_shift);
> +	db8500_prcmu_write(PRCM_DSI_PLLOUT_SEL, val);
> +	return 0;
> +}
> +
> +static int request_dsiescclk(u8 n, bool enable)
> +{
> +	u32 val;
> +
> +	val = db8500_prcmu_read(PRCM_DSITVCLK_DIV);
> +	enable ? (val |= dsiescclk[n].en) : (val &= ~dsiescclk[n].en);
> +	db8500_prcmu_write(PRCM_DSITVCLK_DIV, val);
> +	return 0;
> +}
> +
> +int ux500_prcmu_clk_request(u8 clock, bool enable)
> +{
> +	if (clock == PRCMU_SGACLK)
> +		return request_sga_clock(clock, enable);
> +	else if (clock < PRCMU_NUM_REG_CLOCKS)
> +		return request_clock(clock, enable);
> +	else if (clock == PRCMU_TIMCLK)
> +		return request_timclk(enable);
> +	else if ((clock == PRCMU_DSI0CLK) || (clock == PRCMU_DSI1CLK))
> +		return request_dsiclk((clock - PRCMU_DSI0CLK), enable);
> +	else if (clock >= PRCMU_DSI0ESCCLK && clock <= PRCMU_DSI2ESCCLK)
> +		return request_dsiescclk((clock - PRCMU_DSI0ESCCLK), enable);
> +	else if (clock == PRCMU_PLLDSI)
> +		return request_plldsi(enable);
> +	else if (clock == PRCMU_SYSCLK)
> +		return db8500_prcmu_request_sysclk(enable);
> +	else if ((clock == PRCMU_PLLSOC0) || (clock == PRCMU_PLLSOC1))
> +		return db8500_prcmu_request_pll(clock, enable);
> +	else
> +		return -EINVAL;
> +}

It'd be nice to split this dispatcher function up, and get rid of it so
the caller just calls the type it needs. But this may be a larger
refactor, so this is fine to leave as is for an in tree move.

> +
> +static unsigned long pll_rate(unsigned int reg, unsigned long src_rate,
> +			      int branch)
> +{
> +	u64 rate;
> +	u32 val;
> +	u32 d;
> +	u32 div = 1;
> +
> +	val = db8500_prcmu_read(reg);
> +
> +	rate = src_rate;
> +	rate *= ((val & PRCM_PLL_FREQ_D_MASK) >> PRCM_PLL_FREQ_D_SHIFT);
> +
> +	d = ((val & PRCM_PLL_FREQ_N_MASK) >> PRCM_PLL_FREQ_N_SHIFT);
> +	if (d > 1)
> +		div *= d;
> +
> +	d = ((val & PRCM_PLL_FREQ_R_MASK) >> PRCM_PLL_FREQ_R_SHIFT);
> +	if (d > 1)
> +		div *= d;
> +
> +	if (val & PRCM_PLL_FREQ_SELDIV2)
> +		div *= 2;
> +
> +	if ((branch == PLL_FIX) || ((branch == PLL_DIV) &&
> +		(val & PRCM_PLL_FREQ_DIV2EN) &&
> +		((reg == PRCM_PLLSOC0_FREQ) ||
> +		 (reg == PRCM_PLLARM_FREQ) ||
> +		 (reg == PRCM_PLLDDR_FREQ))))
> +		div *= 2;
> +
> +	(void)do_div(rate, div);
> +
> +	return (unsigned long)rate;
> +}
> +
> +#define ROOT_CLOCK_RATE 38400000
> +
> +static unsigned long clock_rate(u8 clock)
> +{
> +	u32 val;
> +	u32 pllsw;
> +	unsigned long rate = ROOT_CLOCK_RATE;
> +
> +	val = db8500_prcmu_read(clk_mgt[clock].offset);
> +
> +	if (val & PRCM_CLK_MGT_CLK38) {
> +		if (clk_mgt[clock].clk38div && (val & PRCM_CLK_MGT_CLK38DIV))
> +			rate /= 2;
> +		return rate;
> +	}
> +
> +	val |= clk_mgt[clock].pllsw;
> +	pllsw = (val & PRCM_CLK_MGT_CLKPLLSW_MASK);
> +
> +	if (pllsw == PRCM_CLK_MGT_CLKPLLSW_SOC0)
> +		rate = pll_rate(PRCM_PLLSOC0_FREQ, rate, clk_mgt[clock].branch);
> +	else if (pllsw == PRCM_CLK_MGT_CLKPLLSW_SOC1)
> +		rate = pll_rate(PRCM_PLLSOC1_FREQ, rate, clk_mgt[clock].branch);
> +	else if (pllsw == PRCM_CLK_MGT_CLKPLLSW_DDR)
> +		rate = pll_rate(PRCM_PLLDDR_FREQ, rate, clk_mgt[clock].branch);
> +	else
> +		return 0;
> +
> +	if ((clock == PRCMU_SGACLK) &&
> +		(val & PRCM_SGACLK_MGT_SGACLKDIV_BY_2_5_EN)) {
> +		u64 r = (rate * 10);
> +
> +		(void)do_div(r, 25);
> +		return (unsigned long)r;
> +	}
> +	val &= PRCM_CLK_MGT_CLKPLLDIV_MASK;
> +	if (val)
> +		return rate / val;
> +	else
> +		return 0;
> +}
> +
> +static unsigned long armss_rate(void)
> +{
> +	u32 r;
> +	unsigned long rate;
> +
> +	r = db8500_prcmu_read(PRCM_ARM_CHGCLKREQ);
> +
> +	if (r & PRCM_ARM_CHGCLKREQ_PRCM_ARM_CHGCLKREQ) {
> +		/* External ARMCLKFIX clock */
> +
> +		rate = pll_rate(PRCM_PLLDDR_FREQ, ROOT_CLOCK_RATE, PLL_FIX);
> +
> +		/* Check PRCM_ARM_CHGCLKREQ divider */
> +		if (!(r & PRCM_ARM_CHGCLKREQ_PRCM_ARM_DIVSEL))
> +			rate /= 2;
> +
> +		/* Check PRCM_ARMCLKFIX_MGT divider */
> +		r = db8500_prcmu_read(PRCM_ARMCLKFIX_MGT);
> +		r &= PRCM_CLK_MGT_CLKPLLDIV_MASK;
> +		rate /= r;
> +
> +	} else {/* ARM PLL */
> +		rate = pll_rate(PRCM_PLLARM_FREQ, ROOT_CLOCK_RATE, PLL_DIV);
> +	}
> +
> +	return rate;
> +}
> +
> +static unsigned long dsiclk_rate(u8 n)
> +{
> +	u32 divsel;
> +	u32 div = 1;
> +
> +	divsel = db8500_prcmu_read(PRCM_DSI_PLLOUT_SEL);
> +	divsel = ((divsel & dsiclk[n].divsel_mask) >> dsiclk[n].divsel_shift);
> +
> +	if (divsel == PRCM_DSI_PLLOUT_SEL_OFF)
> +		divsel = dsiclk[n].divsel;
> +	else
> +		dsiclk[n].divsel = divsel;
> +
> +	switch (divsel) {
> +	case PRCM_DSI_PLLOUT_SEL_PHI_4:
> +		div *= 2;
> +		fallthrough;
> +	case PRCM_DSI_PLLOUT_SEL_PHI_2:
> +		div *= 2;
> +		fallthrough;
> +	case PRCM_DSI_PLLOUT_SEL_PHI:
> +		return pll_rate(PRCM_PLLDSI_FREQ, clock_rate(PRCMU_HDMICLK),
> +			PLL_RAW) / div;
> +	default:
> +		return 0;
> +	}
> +}
> +
> +static unsigned long dsiescclk_rate(u8 n)
> +{
> +	u32 div;
> +
> +	div = db8500_prcmu_read(PRCM_DSITVCLK_DIV);
> +	div = ((div & dsiescclk[n].div_mask) >> (dsiescclk[n].div_shift));
> +	return clock_rate(PRCMU_TVCLK) / max_t(u32, div, 1);
> +}
> +
> +unsigned long ux500_prcmu_clk_rate(u8 clock)
> +{
> +	if (clock < PRCMU_NUM_REG_CLOCKS)
> +		return clock_rate(clock);
> +	else if (clock == PRCMU_TIMCLK)
> +		return prcmu_is_ulppll_disabled() ?
> +			32768 : ROOT_CLOCK_RATE / 16;
> +	else if (clock == PRCMU_SYSCLK)
> +		return ROOT_CLOCK_RATE;
> +	else if (clock == PRCMU_PLLSOC0)
> +		return pll_rate(PRCM_PLLSOC0_FREQ, ROOT_CLOCK_RATE, PLL_RAW);
> +	else if (clock == PRCMU_PLLSOC1)
> +		return pll_rate(PRCM_PLLSOC1_FREQ, ROOT_CLOCK_RATE, PLL_RAW);
> +	else if (clock == PRCMU_ARMSS)
> +		return armss_rate();
> +	else if (clock == PRCMU_PLLDDR)
> +		return pll_rate(PRCM_PLLDDR_FREQ, ROOT_CLOCK_RATE, PLL_RAW);
> +	else if (clock == PRCMU_PLLDSI)
> +		return pll_rate(PRCM_PLLDSI_FREQ, clock_rate(PRCMU_HDMICLK),
> +			PLL_RAW);
> +	else if ((clock == PRCMU_DSI0CLK) || (clock == PRCMU_DSI1CLK))
> +		return dsiclk_rate(clock - PRCMU_DSI0CLK);
> +	else if (clock >= PRCMU_DSI0ESCCLK && clock <= PRCMU_DSI2ESCCLK)
> +		return dsiescclk_rate(clock - PRCMU_DSI0ESCCLK);
> +	else
> +		return 0;
> +}
> +
> +static unsigned long clock_source_rate(u32 clk_mgt_val, int branch)
> +{
> +	if (clk_mgt_val & PRCM_CLK_MGT_CLK38)
> +		return ROOT_CLOCK_RATE;
> +	clk_mgt_val &= PRCM_CLK_MGT_CLKPLLSW_MASK;
> +	if (clk_mgt_val == PRCM_CLK_MGT_CLKPLLSW_SOC0)
> +		return pll_rate(PRCM_PLLSOC0_FREQ, ROOT_CLOCK_RATE, branch);
> +	else if (clk_mgt_val == PRCM_CLK_MGT_CLKPLLSW_SOC1)
> +		return pll_rate(PRCM_PLLSOC1_FREQ, ROOT_CLOCK_RATE, branch);
> +	else if (clk_mgt_val == PRCM_CLK_MGT_CLKPLLSW_DDR)
> +		return pll_rate(PRCM_PLLDDR_FREQ, ROOT_CLOCK_RATE, branch);
> +	else
> +		return 0;
> +}
> +
> +static u32 clock_divider(unsigned long src_rate, unsigned long rate)
> +{
> +	u32 div;
> +
> +	div = (src_rate / rate);
> +	if (div == 0)
> +		return 1;
> +	if (rate < (src_rate / div))
> +		div++;
> +	return div;
> +}
> +
> +static long round_clock_rate(u8 clock, unsigned long rate)
> +{
> +	u32 val;
> +	u32 div;
> +	unsigned long src_rate;
> +	long rounded_rate;
> +
> +	val = db8500_prcmu_read(clk_mgt[clock].offset);
> +	src_rate = clock_source_rate((val | clk_mgt[clock].pllsw),
> +		clk_mgt[clock].branch);
> +	div = clock_divider(src_rate, rate);
> +	if (val & PRCM_CLK_MGT_CLK38) {
> +		if (clk_mgt[clock].clk38div) {
> +			if (div > 2)
> +				div = 2;
> +		} else {
> +			div = 1;
> +		}
> +	} else if ((clock == PRCMU_SGACLK) && (div == 3)) {
> +		u64 r = (src_rate * 10);
> +
> +		(void)do_div(r, 25);
> +		if (r <= rate)
> +			return (unsigned long)r;
> +	}
> +	rounded_rate = (src_rate / min_t(u32, div, 31));
> +
> +	return rounded_rate;
> +}
> +
> +#define MIN_PLL_VCO_RATE 600000000ULL
> +#define MAX_PLL_VCO_RATE 1680640000ULL
> +
> +static long round_plldsi_rate(unsigned long rate)
> +{
> +	long rounded_rate = 0;
> +	unsigned long src_rate;
> +	unsigned long rem;
> +	u32 r;
> +
> +	src_rate = clock_rate(PRCMU_HDMICLK);
> +	rem = rate;
> +
> +	for (r = 7; (rem > 0) && (r > 0); r--) {
> +		u64 d;
> +
> +		d = (r * rate);
> +		(void)do_div(d, src_rate);
> +		if (d < 6)
> +			d = 6;
> +		else if (d > 255)
> +			d = 255;
> +		d *= src_rate;
> +		if (((2 * d) < (r * MIN_PLL_VCO_RATE)) ||
> +			((r * MAX_PLL_VCO_RATE) < (2 * d)))
> +			continue;
> +		(void)do_div(d, r);
> +		if (rate < d) {
> +			if (rounded_rate == 0)
> +				rounded_rate = (long)d;
> +			break;
> +		}
> +		if ((rate - d) < rem) {
> +			rem = (rate - d);
> +			rounded_rate = (long)d;
> +		}
> +	}
> +	return rounded_rate;
> +}
> +
> +static long round_dsiclk_rate(unsigned long rate)
> +{
> +	u32 div;
> +	unsigned long src_rate;
> +	long rounded_rate;
> +
> +	src_rate = pll_rate(PRCM_PLLDSI_FREQ, clock_rate(PRCMU_HDMICLK),
> +		PLL_RAW);
> +	div = clock_divider(src_rate, rate);
> +	rounded_rate = (src_rate / ((div > 2) ? 4 : div));
> +
> +	return rounded_rate;
> +}
> +
> +static long round_dsiescclk_rate(unsigned long rate)
> +{
> +	u32 div;
> +	unsigned long src_rate;
> +	long rounded_rate;
> +
> +	src_rate = clock_rate(PRCMU_TVCLK);
> +	div = clock_divider(src_rate, rate);
> +	rounded_rate = (src_rate / min_t(u32, div, 255));
> +
> +	return rounded_rate;
> +}
> +
> +long ux500_prcmu_clk_round_rate(u8 clock, unsigned long rate)
> +{
> +	if (clock < PRCMU_NUM_REG_CLOCKS)
> +		return round_clock_rate(clock, rate);
> +	else if (clock == PRCMU_PLLDSI)
> +		return round_plldsi_rate(rate);
> +	else if ((clock == PRCMU_DSI0CLK) || (clock == PRCMU_DSI1CLK))
> +		return round_dsiclk_rate(rate);
> +	else if (clock >= PRCMU_DSI0ESCCLK && clock <= PRCMU_DSI2ESCCLK)
> +		return round_dsiescclk_rate(rate);
> +	else
> +		return (long)ux500_prcmu_clk_rate(clock);
> +}

It'd be nice to eventually get rid of this dispatcher function as well,
however not required now for an in tree move.

Brian

-- 
Brian Masney <masneyb@kernel.org>
