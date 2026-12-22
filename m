Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920222;
	b=BVfp4V8dlF/XwhQlVbebyPkTm4bxzjth0RYDSAQrblcfjZL1ye3Nnz6ZZchuH7tF/yV3
	 VkYR3tNHftKOTseYqqcEV+KV5SOApKfSeewe2+boIAH5NsSXgH5vzuf8arko8YjY1fUJv
	 OMgZPcyyhxxdXwXIYKq99GXMoS81IeFa1uAymYrLXtMm2F1KYlyEO/67upnEizsbm787i
	 DFMLkooiqZwbYTYKSWj7mHh34NquPlXeHzBOKm2oe2WpQhlh/pynf7YQqx4Isyv+UEEIu
	 8/i1UPpThN9Q+xn6QdNgX+ieC4fJ2fSEshFWt0+ryXtZ83PVlOR9Nf/7oumczZpF8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HJUUhZ3y3PmmIf6eP1Ssu/wMqc4cIpsrsO0hHD9Z58Q=;
	b=dtD5lQbsH5k5KvQzYw6Ery/KqIs3TyYEl3+PqTy59+5LUNfXlOFOWt0oz0xdWPhnapmR
	 tFCgZA/lO3tE28guzUbghe2ZN5di9MGDUP0gTKEXcQRjr+3NEiGcau5TVzeOUaQO12sa4
	 7oV7JXXWF34ZWh+Dfxio8HxIZjrKo6tTTAbZlPwardH/4XqbwgMgxIjgRwHbg+6533GOf
	 0EL2ZdNrIhwIF0vdC3de+oOiyrcMGLW6TMWg+1qPYMp7YYFx2MYcUFkL7fdbVoRY2G0uu
	 OybhoK2ZgGNwQbTa41Hzli5Sq4OP/Y84ALz/4pP6ewDKYVA3Ps+vin/YIwIM7MtQU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiSxN7Jy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78150606A31A;
	Tue, 22 Dec 2026 06:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiSxN7Jy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D0F1F000DE;
	Tue, 22 Dec 2026 06:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920222;
	bh=HJUUhZ3y3PmmIf6eP1Ssu/wMqc4cIpsrsO0hHD9Z58Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BiSxN7Jy4s4Izpgec5wOvqCiXVdAiT0c46iDMdmuRSXsJtGF2jALl8GaPaXYvCzs7
	 XCPWU5SlZ//UTAlnts3eVvRHlS9PklHOt4xaE2AkOueLAt1ZnsFC+Cet0Yzbpr5B1W
	 JuM/y+EtlQimyA+nY0l5Opo2QbLoHMEHIFtuS+R/EWue86Rf7hdInfw2/VCkn0VtXz
	 Gw3j0/e/O0hv59vIGaC9OhvaSWkKDH1LQdqSB72IKEXmHOZkRL4ZKQKSyTORBTuHKQ
	 etU0NkSEwqjGik3S/bUlGPzoWkNUznMUh5TzQeHo6d0ZJwYi4yYmQPdaCVQ1zyvMTl
	 /VEJgSC6/8hhQ==
Message-ID: <sashiko-outbox-283836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/14] clk: qcom: Add a driver for PDM GP_MN
 fractional clock divider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-3-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
 <20261221-b4-pdm_clk_gp_mnd_v2-v4-3-48b583f54dd6@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 06:17:01 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] clk: qcom: pm_clk_add() silently ignores ahb clk_get() errors
  and deferral
- [Medium] clk: qcom: devm_pm_runtime_enable() before pm_clk causes
  teardown UAF
- [Medium] clk: qcom: regmap debugfs performs unclocked MMIO read on
  GP_MND
- [Medium] clk: qcom: gp_mnd_clk_determine_rate() rejects valid bands
  and no-ops
- [Medium] clk: qcom: gp_mnd_clk_get_duty_cycle() ignores pre-configured
  hardware
- [Medium] clk: qcom: DIV_ROUND_UP_ULL in gp_mnd_clk_set_duty_cycle()
  biases duty cycle
- [Low] clk: qcom: Kconfig help text contradicts GP_MND duty cycle
  period N
- [Low] clk: qcom: gp_mnd_clk_set_rate() writes M/N/D non-atomically
  while active
--

commit f656020f498b12a8d1e128910eca735b7a0aa9d2
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: Add a driver for PDM GP_MN fractional clock divider

This commit adds a standalone platform driver for the Qualcomm PDM GP_MN
fractional clock divider supporting rate and duty-cycle configuration via
regmap.

> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 677e0edccda2b..6fd5e165f22a9 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig

[ ... ]

> +	  the divider produces M output cycles.  D controls the duty
> +	  cycle: it is the number of native clock cycles in which the
> +	  GP_MN output is low, counted over 8192 native clock cycles.

[Severity: Low]
Should this say "counted over N native clock cycles" instead of 8192?

Both the commit message and clk-gp-mnd.c compute D relative to period N
(for example, gp_mnd_clk_set_rate() sets d_val =3D n / 2 and
gp_mnd_clk_get_duty_cycle() reports (gp->n_val - d_val) / gp->n_val),
whereas 8192 is only the 13-bit counter range.

> diff --git a/drivers/clk/qcom/clk-gp-mnd.c b/drivers/clk/qcom/clk-gp-mnd.c
> new file mode 100644
> index 0000000000000..1b12b20348f22
> --- /dev/null
> +++ b/drivers/clk/qcom/clk-gp-mnd.c

[ ... ]

> +static int gp_mnd_clk_determine_rate(struct clk_hw *hw,
> +				     struct clk_rate_request *req)
> +{
> +	unsigned long m =3D 0, n =3D 0;
> +
> +	/* DT configures the PDM XO4 rate; only adjust the M/N ratio. */
> +	rational_best_approximation(req->rate, req->best_parent_rate,
> +				    FIELD_MAX(GP_MND_MDIV_MASK),
> +				    FIELD_MAX(GP_MND_NDIV_MASK),
> +				    &m, &n);
> +	if (!m || !n)
> +		return -EINVAL;
> +
> +	if (n <=3D 2 * m + 1)
> +		return -EINVAL;
> +
> +	req->rate =3D DIV_ROUND_CLOSEST_ULL((u64)req->best_parent_rate * m, n);
> +
> +	return 0;
> +}

[Severity: Medium]
Can gp_mnd_clk_determine_rate() (and gp_mnd_clk_set_rate()) reject
achievable rates with -EINVAL instead of rounding to the closest valid
M/N pair, and cause clk_set_rate() to silently succeed on an unconfigured
divider?

Any request near m / (2 * m + 1) (for example, 1.6 MHz from a 4.8 MHz
parent, which reduces to m =3D 1, n =3D 3) hits n <=3D 2 * m + 1 and returns
-EINVAL even though nearby valid ratios exist (such as 511 / 1534).
Out-of-range rates likewise return -EINVAL instead of clamping to the
nearest achievable rate.

At power-on, gp_mnd_clk_recalc_rate() returns 0 for an unconfigured
divider.  When determine_rate() then returns -EINVAL,
clk_core_set_rate_nolock() maps that error to 0 via
clk_core_req_round_rate_nolock(), sees rate =3D=3D clk_core_get_rate_nolock=
()
(0 =3D=3D 0), and returns 0 without programming the registers.

[ ... ]

> +	ret =3D regmap_write(gp->regmap, GP_MND_MDIV_REG,
> +			   FIELD_PREP(GP_MND_MDIV_MASK, m));
> +	if (ret)
> +		return ret;
> +
> +	/* N divider holds the 1's complement of (N - M). */
> +	n_val =3D FIELD_PREP(GP_MND_NDIV_MASK, ~(n - m));
> +	ret =3D regmap_write(gp->regmap, GP_MND_NDIV_REG, n_val);
> +	if (ret)
> +		return ret;
> +
> +	/* Program the closest-to-50% duty cycle. */
> +	d_val =3D n / 2;
> +	ret =3D regmap_write(gp->regmap, GP_MND_DUTY_REG,
> +			   FIELD_PREP(GP_MND_DUTY_MASK, d_val));

[Severity: Low]
Can updating GP_MND_MDIV_REG, GP_MND_NDIV_REG, and GP_MND_DUTY_REG
non-atomically while the clock is running glitch the output?

Because the block has no update latch and clk_gp_mnd_probe() does not set
CLK_SET_RATE_GATE, intermediate register states during a live rate change
can violate N > 2 * M and M < D < (N - M) (for example, changing from
M=3D1, N=3D4800, D=3D2400 to M=3D5, N=3D24, D=3D12 leaves D=3D2400 active u=
ntil the
third write).  Setting CLK_SET_RATE_GATE ensures the divider is gated
before reprogramming the three registers.

[ ... ]

> +static int gp_mnd_clk_get_duty_cycle(struct clk_hw *hw, struct clk_duty =
*duty)
> +{
> +	struct clk_gp_mnd *gp =3D to_clk_gp_mnd(hw);
> +	unsigned int d_val;
> +	int ret;
> +
> +	if (!gp->n_val) {
> +		duty->num =3D 1;
> +		duty->den =3D 2;
> +		return 0;
> +	}

[Severity: Medium]
Does gp_mnd_clk_get_duty_cycle() always ignore a pre-configured hardware
duty cycle during clock registration?

During devm_clk_hw_register(), __clk_core_init() calls
clk_core_update_duty_cycle_nolock() before core->ops->recalc_rate().
Because gp->n_val is still 0 at that point, gp_mnd_clk_get_duty_cycle()
takes the early return and initializes core->duty to 1/2 without reading
hardware, leaving debugfs clk_duty_cycle stale until a consumer later
updates it.  Reading MDIV and NDIV from hardware instead of relying on
cached gp->m_val and gp->n_val would avoid this.

[ ... ]

> +	/* D =3D (1 - duty) * N, giving the low-phase count */
> +	d_val =3D DIV_ROUND_UP_ULL((u64)(duty->den - duty->num) * gp->n_val, du=
ty->den);
> +
> +	/* Hardware constraint: M < D < (N - M) */
> +	if (d_val <=3D gp->m_val || d_val >=3D (gp->n_val - gp->m_val))
> +		return -EINVAL;

[Severity: Medium]
Can DIV_ROUND_UP_ULL() bias D upward, cause round-trip drift, and reject
valid duty cycles near the lower boundary?

Because clk_core_get_scaled_duty_cycle() truncates via mult_frac(),
passing a read-back value back into clk_set_duty_cycle() rounds D up by
one.  For example, with M =3D 1 and N =3D 7 at the valid setting D =3D 5
(duty 2/7), clk_get_scaled_duty_cycle(clk, 1000) returns 285, and writing
285/1000 back computes DIV_ROUND_UP_ULL(715 * 7, 1000) =3D 6, which fails
d_val >=3D (gp->n_val - gp->m_val) with -EINVAL.  Using
DIV_ROUND_CLOSEST_ULL() would select the nearest D and preserve
round-trip stability.

[ ... ]

> +	ret =3D devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_pm_clk_create(dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can registering devm_pm_runtime_enable() before devm_pm_clk_create()
cause a use-after-free in pm_clk_suspend() during unbind or probe
unwind?

Because devres_release_all() runs actions in reverse order,
pm_clk_destroy() frees dev->power.subsys_data before
pm_runtime_disable() calls __pm_runtime_barrier() to flush pending
asynchronous pm_runtime_put() work queued by
PM_RUNTIME_ACQUIRE_IF_ENABLED() or the clock framework:

CPU0                              CPU1
pm_clk_suspend()
  psd =3D dev_to_psd(dev)
                                  device_unbind_cleanup()
                                    pm_clk_destroy()
                                      dev_pm_put_subsys_data(dev)
                                        kfree(psd)
  pm_clk_op_lock(psd, ...)
    spin_lock_irqsave(&psd->lock) <-- use-after-free

Enabling runtime PM before adding the ahb clock also allows a concurrent
resume during probe to transition the device to RPM_ACTIVE with an empty
PM clock list, leaving the ahb clock disabled on later MMIO accesses.
Calling devm_pm_clk_create() and adding the clock before
devm_pm_runtime_enable() fixes both issues.

> +
> +	ret =3D pm_clk_add(dev, "ahb");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to get ahb clock\n");

[Severity: High]
Does pm_clk_add() silently ignore clk_get() failures and -EPROBE_DEFER
for the ahb clock?

__pm_clk_add() calls pm_clk_acquire(), which records PCE_STATUS_ERROR on
clk_get() or clk_prepare() failure and returns void, so pm_clk_add()
still returns 0.  During probe, devm_clk_hw_register() then invokes
gp_mnd_clk_recalc_rate(), where pm_clk_resume() skips PCE_STATUS_ERROR
entries and returns 0, causing unclocked MMIO accesses that can hang the
bus or trigger an SError on Qualcomm SoCs.

Acquiring the clock with clk_get() and checking it with dev_err_probe()
before passing it to pm_clk_add_clk() (or using
devm_regmap_init_mmio_clk()) would propagate probe deferral and errors.

[ ... ]

> +	gp->regmap =3D devm_regmap_init_mmio(dev, base, &gp_mnd_regmap_config);
> +	if (IS_ERR(gp->regmap))
> +		return dev_err_probe(dev, PTR_ERR(gp->regmap),
> +				     "failed to init regmap\n");

[Severity: Medium]
Can reading the regmap debugfs registers file perform an unclocked MMIO
read while the device is runtime-suspended?

Because devm_regmap_init_mmio() passes a NULL clk_id and
gp_mnd_regmap_config leaves debugfs enabled, reading
/sys/kernel/debug/regmap/<dev>/registers calls regmap_read() directly
without resuming the device or enabling the ahb clock, risking a bus hang
or SError.  In addition, gp_mnd_regmap_config omits .max_register, which
leaves GP_MND_NDIV_REG and GP_MND_DUTY_REG outside regmap bounds and
debugfs.

Initializing the regmap with devm_regmap_init_mmio_clk(dev, "ahb", ...)
and setting .max_register =3D GP_MND_DUTY_REG would gate the ahb clock on
all regmap accesses and expose the full register range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-pdm_clk=
_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com?part=3D3
