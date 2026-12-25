Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217400;
	b=jlwUkNotcX2LtMLA15ljRLJslolUALeKT7hibSJgIORvyri5MNaTnybJrKonvK2Jh79E
	 sd6PR4UnoUlhv7Lcw7ngqVsApUImPzLjc4L5Pnae/tV9VpRL2g1UWEgsGjYy6YfWW8lYK
	 bMD2KQieCv+dpZ78Fqe25MbgLcHvI/0J0vRDNq+/+whpS5PQekRf+i9uytR7ZRjoFcBh8
	 xdeSwMvBCRvF+ptgdz33xny4PCwVcf+G93ddjSmIObcG5CctgRBQE4UdwJoloz5qYk4Rg
	 XBu5BUD0+DYnb2fDf/0K7/mCfRAosnbgc8irfqRvxKJdvhIYmgKu1OrY88L/SEunESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lksYXARlI8oPvq3An0Mzvnh5Fkw/AQYIoJ7hWn164jE=;
	b=tzzIofY8PUQA+W1OOQ2a6e3Uro+haKMkuLabmn4DBRy+iuLJHiTSPzwViFr8e7LKNEKw
	 q8kLLSIyC9MmE6nLtiCv3bv5Yy9HfX3OzLv3hEAhEUqp6jIWluufqTPgr2FTu94gp1iBL
	 3ux5Y4rTMBDuV+cSqekTAAoqitnaOB3FqQk1zJLZFYld7FwVBy52Wy1C2zKteLmmpuwHy
	 BCuWMrteW+I+4lN97Yv6yX7fLfeyg0/2+PEAAsoHtM3UCn+j1glNDsM6bUGcLJsb7LUHx
	 Yu2cqPDS4LwH6dRFGLpcWrEPuJp72hbFiFKHYztzRYBV6wfA4cpzueD00F4u24N/1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EgANe/9w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EDA606A31A;
	Fri, 25 Dec 2026 16:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgANe/9w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BE61F000DA;
	Fri, 25 Dec 2026 16:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798217399;
	bh=lksYXARlI8oPvq3An0Mzvnh5Fkw/AQYIoJ7hWn164jE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EgANe/9wWLnREmHQ1nkRIhM46PqM8BxQZhFWNCYOsvrDXhdVAwgq0nvdhPPTAJyeU
	 /Gnr/IpC5ZKCwkXzUMTCe+eUvC2+2ymLKJGVGpVi3uXpNsisJlq9NGJJPcgbCpocM8
	 b2mIZ66n4JrcslWrXZ3o9LHtPb3PQ+aCX6kQFVmy2jTcZLDsplOAgv4ULokfrUE9Wd
	 lduDHmmLInpgCCbI9QupDdAkVaeo/HDaEY7e8s8t9HDo4y7jnbqmmOvKtDSbK6BzJN
	 W3WZejh3Aggkg0D5dX+Y9SGicnoUccEJdxG/JH0H8E++03sFkwaLAQl0V77wvJLjEI
	 UPlayV0etE53Q==
Message-ID: <sashiko-outbox-288347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/11] arm64: dts: qcom: sm8750: Add CRM property to
 dispcc node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-11-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-11-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:49:58 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] arm64: dts: qcom: dispcc probes before disp_crm and silently
  skips CRM ops
- [High] soc: qcom: crm_send_cmd() deadlocks forever after timeout or
  !cmd->wait vote
- [Medium] clk: qcom: link failure with COMMON_CLK_QCOM=3Dy and QCOM_CRM=3Dm
- [Medium] clk: qcom: stale parked_cfg breaks clk_rcg2_crm_recalc_rate()
- [Medium] clk: qcom: kcalloc() freq_tbl leak in
  clk_rcg2_crm_populate_freq_table()
- [Medium] clk: qcom: runtime PM ref leak on error in
  clk_rcg2_crm_determine_rate()
- [Medium] soc: qcom: crm_get() drops device ref without device link or
  crm_put()
- [Medium] clk: qcom: ERR_PTR stored in crm_dev and unrolled ops
  mutation oopses get_crm_drv()
- [Medium] soc: qcom: crm_probe_get_irqs() requests IRQs before sw_votes
  alloc and mishandles teardown
- [Medium] soc: qcom: crm_probe_get_irqs() writes bogus IRQ_ENABLE
  offsets for BW_PT_VOTE_VCD
- [Low] clk: qcom: stale @regs member in struct clk_crm kernel-doc
--

commit a3aa0c5a1f6c01a280c449871695d79fabac1c92
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

arm64: dts: qcom: sm8750: Add CRM property to dispcc node

This commit adds the qcom,crm phandle referencing disp_crm to the SM8750
dispcc node so dispcc can control CESTA-managed display MDP clocks through
CRM.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/q=
com/sm8750.dtsi
> index a8e94e222f609..7de642fc7109a 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -3981,6 +3981,8 @@ dispcc: clock-controller@af00000 {
>  			power-domains =3D <&rpmhpd RPMHPD_MMCX>;
>  			required-opps =3D <&rpmhpd_opp_low_svs>;
> =20
> +			qcom,crm =3D <&disp_crm>;
> +
>  			#clock-cells =3D <1>;
>  			#reset-cells =3D <1>;
>  			#power-domain-cells =3D <1>;

[Severity: High]
Can dispcc probe before disp_crm and silently fall back to non-CRM clock
ops?

of_supplier_bindings[] in drivers/of/property.c has no entry for qcom,crm,
so fw_devlink does not order disp_crm ahead of dispcc.  Both drivers use
module_platform_driver() and drivers/Makefile links clk/ before soc/, so
built-in disp_cc_sm8750_driver probes before crm_driver binds.

When disp_crm has not bound yet, crm_get() in drivers/soc/qcom/crm.c
returns ERR_PTR(-ENODEV) instead of ERR_PTR(-EPROBE_DEFER), and
qcom_cc_really_probe() in drivers/clk/qcom/common.c logs the error from
qcom_cc_register_crm_clks() without returning it.  disp_cc_pll0 and
disp_cc_mdss_mdp_clk_src then register with direct-register ops instead of
CRM ops and attempt direct register writes on CESTA-managed clocks.

[Severity: Medium]
Does building with CONFIG_COMMON_CLK_QCOM=3Dy and CONFIG_QCOM_CRM=3Dm fail =
to
link vmlinux?

COMMON_CLK_QCOM in drivers/clk/qcom/Kconfig has no dependency on
QCOM_CRM || !QCOM_CRM, while include/soc/qcom/crm.h exposes the non-stub
declarations under IS_ENABLED(CONFIG_QCOM_CRM).  Built-in clk-qcom.o then
calls crm_get(), crm_read_lut(), and crm_write_bw_vote() from crm.ko,
failing the link with undefined references.

[Severity: Medium]
Can a failed CRM bandwidth vote leave rcg->parked_cfg stale in
clk_rcg2_crmb_set_rate()?

clk_rcg2_crmb_set_rate() in drivers/clk/qcom/clk-rcg2.c updates
rcg->parked_cfg before calling clk_rcg2_vote_bw() and does not restore it
on error.  Since clk_change_rate() ignores the set_rate() return value and
immediately caches clk_rcg2_crm_recalc_rate(), CCF records the failed
target rate as the active rate.

Also, clk_rcg2_crm_determine_rate() populates rcg->freq_tbl without
initializing rcg->parked_cfg, so calling clk_round_rate() before the first
clk_set_rate() makes clk_rcg2_crm_recalc_rate() return freq_tbl[0].freq
instead of the current hardware rate.

[Severity: Medium]
Does clk_rcg2_crm_populate_freq_table() leak rcg->freq_tbl on unbind or
rebind?

It allocates freq_tbl with unmanaged kcalloc() in
drivers/clk/qcom/clk-rcg2.c, and disp_cc_sm8750_driver has neither a
.remove callback nor .suppress_bind_attrs =3D true.  Unbinding or unloading
dispcc-sm8750 leaks the table, and rebinding overwrites rcg->freq_tbl with
NULL in clk_rcg2_crm_init() without freeing the previous allocation.

[Severity: Medium]
Does clk_rcg2_crm_determine_rate() leak a runtime PM reference when
pm_runtime_get_sync() fails?

When !rcg->freq_tbl, clk_rcg2_crm_determine_rate() returns ret directly on
pm_runtime_get_sync(dev) failure without calling pm_runtime_put_noidle().
That leaves usage_count incremented and prevents dispcc and RPMHPD_MMCX
from runtime suspending; using pm_runtime_resume_and_get() would avoid the
leak.

[Severity: Medium]
Should crm_get() retain a device reference or add a supplier device link
to disp_crm?

crm_get() in drivers/soc/qcom/crm.c calls put_device(&pdev->dev) before
returning crm->dev, and neither crm_get() nor fw_devlink adds a
consumer-supplier link.  Because disp_crm is declared after dispcc in
sm8750.dtsi, disp_crm suspends earlier during system suspend, and dispcc
keeps an unreferenced crm->crm_dev pointer that would dangle if disp_crm
is removed.

[Severity: Medium]
Can get_crm_drv() dereference an ERR_PTR after a probe retry or rebind
where crm_get() fails?

On an initial successful qcom_cc_register_crm_clks() call,
qcom_register_crm_clk() mutates static disp_cc_mdss_mdp_clk_src_init.ops
in place to &clk_rcg2_crmb_ops without restoring it on probe failure or
unbind.  If a later probe fails crm_get(), qcom_cc_register_crm_clks()
stores the ERR_PTR directly into static crm->crm_dev and
qcom_cc_really_probe() continues registering the clock with the mutated
ops.

A subsequent clk_rcg2_vote_bw() -> crm_write_bw_vote() -> get_crm_drv()
call checks only if (!dev) before dev_get_drvdata(dev), oopsing on the
ERR_PTR.

[Severity: Low]
In drivers/clk/qcom/common.h, the kernel-doc comment for struct clk_crm
documents a @regs member that does not exist in the struct definition,
which causes a W=3D1 kernel-doc warning.

[Severity: High]
Can a single CRM completion timeout in crm_send_cmd() permanently deadlock
subsequent clock operations?

clk_rcg2_vote_bw() submits CRM_ACTIVE_STATE votes while CCF holds
prepare_lock.  In drivers/soc/qcom/crm.c, crm_send_cmd() sets
vcd->sw_votes[irq_idx].in_progress =3D true, and only crm_vote_completion()
in crm_vote_complete_irq() clears it.

If wait_for_completion_timeout() times out, crm_send_cmd() wakes waiters
without clearing in_progress under drv->lock, so the next CRM_ACTIVE_STATE
vote blocks forever in wait_event_lock_irq() while holding prepare_lock.

Likewise, any CRM_ACTIVE_STATE vote with cmd->wait =3D=3D false sets
in_progress =3D true, but crm_vote_complete_irq() skips
crm_vote_completion() when !votes->cmd.wait, leaving in_progress stuck
true permanently.

[Severity: Medium]
Can crm_vote_complete_irq() dereference a NULL vcd->sw_votes pointer if an
interrupt fires during crm_probe_get_irqs()?

crm_probe_get_irqs() in drivers/soc/qcom/crm.c calls devm_request_irq()
without IRQF_NO_AUTOEN and enables hardware IRQs for earlier VCDs before
vcd->sw_votes has been allocated for the remaining VCD types.  Because
crm_vote_complete_irq() iterates over all MAX_VCD_TYPE entries, an
interrupt firing mid-loop can read a non-zero IRQ_STATUS and dereference
vcd->sw_votes[k] while it is still NULL.

In addition, crm_vote_complete_irq() hardcodes num_irq =3D 1 for
BW_PT_VOTE_VCD, so if hardware reports num_resources =3D=3D 0 (making
devm_kcalloc() return ZERO_SIZE_PTR), a pending status bit will
dereference ZERO_SIZE_PTR.  Also, if crm_probe_get_irqs() fails partway
through, IRQ_ENABLE_BIT writes already made to hardware are never cleared.

[Severity: Medium]
Does crm_probe_get_irqs() write IRQ_ENABLE_BIT to unrelated MMIO offsets
when BW_PT_VOTE_VCD has more than one resource?

crm_vote_complete_irq() and crm_send_cmd() treat BW_PT_VOTE_VCD as having
a single shared IRQ register block at index 0, but crm_probe_get_irqs()
loops k from 0 to vcd->num_resources - 1 and writes IRQ_ENABLE_BIT to
0xa8 + k * 0x10.  Whenever NUM_OF_NODES_PT > 1, this writes into unrelated
DRV register offsets and past CRMB_PT_TRIGGER at 0x100 for k >=3D 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D11
