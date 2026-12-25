Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217490;
	b=qzjmGe4r4F8l/gvrWU9Qc6UH85WKHqU8aYmTDG9V4gqQoZAXcrPK8PoO6Lu2sw8SgaxE
	 htAvuWSL3Y37ZrqsAoV5ogqvFHrlOb41uzFLnNzMvQnEDKY+KHPCRlhpAphdNru6+E8Je
	 jCrChHEDair686A8YkYXttZZHCTuL165f2MtI0vuHQFl34WM9jVclw3u9cnHMcBIIVpYi
	 3bLZz9fz0ip+8h712BZCHHdw0aSnucvwiLMvSOY9eSwtTHhYllT98TFwysyeHPElk/pcN
	 OztBnS/9Y05Ccm7RVAYW4H7xZ0I+pra0oU52IDRr/46Xd3s6dWrRkprBsmMXTArZA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eIi+BotOj98+E9V3FE2aMzOo0mTKpnlpWbi7yQzUY3k=;
	b=xanRJJW+YGYX6MeSDiQ3ejLrMCqUkdr2RiaeoBpkatwwUlIPb0JB/2HE6Sfa13KyDX0U
	 vel8bAse4poDPTt5CMVP92nDZplv62yr9eVGKwJuwW/n6cl2dER2VgmUZkAyakEi2xM7+
	 aA45SdzgPz0Kk+BT/SRmRVo771+IWK3pzZsyYfGRuEzQv2d20KJ36gObDyoko5UZBZlub
	 tkmbnOMCc5ytbkY+YranI1uhOIE2U0duaG7oHDNlEKyiCCAEWVR5649B3wifscNz/plQc
	 ZcRha9YL3dLHvL0P+y2adF96zpqA0qnG/Dx6tTRh+hAZSTSl7FjLQ5wecVBlsKDUqzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaLM3gs7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED96606A31A;
	Fri, 25 Dec 2026 16:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaLM3gs7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1E21F000DA;
	Fri, 25 Dec 2026 16:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798217490;
	bh=eIi+BotOj98+E9V3FE2aMzOo0mTKpnlpWbi7yQzUY3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UaLM3gs75F1zMv3/JzAo1YEnF9IoTr9f6dEJN3F0mRa2t37biwdnnqevSlnjS6P5e
	 HH0EQR86SC/jSD8HIRTbP8Rpf75lTUVn7+wSHEVR0uPiAUIHJtwSjmH98l/3wNxtmC
	 7dHpLq71wBsjLZPCjceD5OoSG8JFt1/KkqHzfLOKzPtT2+WKmfhbFc0ZYyfDuCISCM
	 wYWF6t8QkIpUNfHT0Tsz8khH5XrHkAsHNuHaWJyFL9woH43/frXTgSM59lah4h7ZFg
	 2OWrHC8da4oxVmSDu5cSxdfxgWVhXSQsAOODQNxCpTiM400pSeyEfDY/Xe+URTQTqN
	 FHh7vrR1IGAig==
Message-ID: <sashiko-outbox-288348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/11] clk: qcom: dispcc-sm8750: Add support to
 control MDP clocks using CESTA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-9-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-9-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:51:29 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] clk: qcom: dispcc-sm8750 CRM probe-order race and discarded
  error
- [High] soc: qcom: stale in_progress in crm_send_cmd() deadlocks
  prepare_lock
- [Medium] clk: qcom: stale parked_cfg on vote error in
  clk_rcg2_crmb_set_rate()
- [Medium] clk: qcom: memory leak of CRM freq_tbl in
  clk_rcg2_crm_populate_freq_table()
- [Medium] clk: qcom: runtime PM leak on error in
  clk_rcg2_crm_determine_rate()
- [Medium] clk: qcom: clk_rcg2_crm_init() overwrites static freq_tbl
  with NULL
- [Medium] clk: qcom: disp_cc_pll0 NOCACHE corrupts MDP rate via zero
  parked_cfg
- [Medium] soc: qcom: crm_get() returns unreferenced crm->dev without
  device link
- [Medium] soc: qcom: crm_send_cmd() races with IRQ to re-init active
  completion
- [Medium] soc: qcom: crm: IRQ enabled before allocating sw_votes in
  crm_probe_get_irqs()
- [Medium] soc: qcom: crm: ZERO_SIZE_PTR dereference in
  crm_vote_complete_irq()
- [Medium] soc: qcom: crm: BW_VOTE_RESP_REQ set on SLEEP/WAKE votes in
  crm_send_cmd()
- [Medium] clk: qcom: link failure when COMMON_CLK_QCOM=3Dy and QCOM_CRM=3Dm
- [Low] clk: qcom: non-existent @regs member in struct clk_crm
  kernel-doc
- [Low] soc: qcom: crm: missing MMIO readback before udelay(1) in
  crm_send_cmd()
--

commit f2740a2d96ce9dfcfa9be90ec425d55b3a6a86fc
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: dispcc-sm8750: Add support to control MDP clocks using CESTA

This commit wires the SM8750 display MDP RCG and display PLL0 into the
QCOM CRM framework so they can be controlled via CESTA hardware, and
adds CLK_GET_RATE_NOCACHE to disp_cc_pll0.

> diff --git a/drivers/clk/qcom/dispcc-sm8750.c b/drivers/clk/qcom/dispcc-s=
m8750.c
> index 3205ce5c1ad9e..14ead1422e666 100644
> --- a/drivers/clk/qcom/dispcc-sm8750.c
> +++ b/drivers/clk/qcom/dispcc-sm8750.c
> @@ -70,6 +70,10 @@ enum {
>  	P_SLEEP_CLK,
>  };
> =20
> +static struct clk_crm disp_crm =3D {
> +	.max_perf_ol =3D 10,
> +};

[Severity: Low]
In drivers/clk/qcom/common.h, the kernel-doc for struct clk_crm
documents a @regs member that does not exist in the struct definition,
which produces a W=3D1 kernel-doc warning.

[Severity: Medium]
Can disp_crm.crm_dev become a dangling pointer if the CRM platform
device is removed?

In drivers/soc/qcom/crm.c, crm_get() drops its device reference with
put_device(&pdev->dev) before returning crm->dev, and
qcom_cc_register_crm_clks() stores that pointer without taking a
reference or adding a device link.  If the CRM device is unregistered,
disp_cc_mdss_mdp_clk_src will dereference freed memory in crm_read_lut()
or crm_write_bw_vote().

[ ... ]

> @@ -88,21 +92,22 @@ static struct alpha_pll_config disp_cc_pll0_config =
=3D {
>  	.user_ctl_hi_val =3D 0x00000002,
>  };
> =20
> +static struct clk_init_data disp_cc_pll0_init =3D {
> +	.name =3D "disp_cc_pll0",
> +	.parent_data =3D &(const struct clk_parent_data) {
> +		.index =3D DT_BI_TCXO,
> +	},
> +	.num_parents =3D 1,
> +	.flags =3D CLK_GET_RATE_NOCACHE,
> +	.ops =3D &clk_alpha_pll_taycan_elu_ops,
> +};

[Severity: Medium]
Can adding CLK_GET_RATE_NOCACHE to disp_cc_pll0 overwrite the cached
rate of disp_cc_mdss_mdp_clk_src with the lowest LUT frequency?

After clk_rcg2_crm_init() clears rcg->freq_tbl, a clk_round_rate() or
equal-rate clk_set_rate() call populates rcg->freq_tbl in
clk_rcg2_crm_determine_rate() without updating rcg->parked_cfg (still
0).  When clk_get_rate() on disp_cc_pll0 then runs __clk_recalc_rates()
down to its children, clk_rcg2_crm_recalc_rate() returns
rcg->freq_tbl[rcg->parked_cfg].freq, i.e. freq_tbl[0].freq.

A subsequent clk_prepare_enable() invokes clk_rcg2_crmb_prepare(),
which votes CESTA using clk_hw_get_rate(hw) and underclocks MDP to that
lowest frequency.

[ ... ]

> @@ -680,25 +685,25 @@ static const struct freq_tbl ftbl_disp_cc_mdss_mdp_=
clk_src[] =3D {
>  	{ }
>  };
> =20
> -static struct clk_rcg2 disp_cc_mdss_mdp_clk_src =3D {
> -	.cmd_rcgr =3D 0x8150,
> -	.mnd_width =3D 0,
> -	.hid_width =3D 5,
> -	.parent_map =3D disp_cc_parent_map_9,
> -	.freq_tbl =3D ftbl_disp_cc_mdss_mdp_clk_src,
> -	.clkr.hw.init =3D &(const struct clk_init_data) {
> -		.name =3D "disp_cc_mdss_mdp_clk_src",
> -		.parent_data =3D disp_cc_parent_data_9,
> -		.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_9),
> -		.flags =3D CLK_SET_RATE_PARENT,
> -		/*
> -		 * TODO: Downstream does not manage the clock directly, but
> -		 * places votes via new hardware block called "cesta".
> -		 * It is not clear whether such approach should be taken instead
> -		 * of manual control.
> -		 */
> -		.ops =3D &clk_rcg2_shared_ops,
> +static struct clk_init_data disp_cc_mdss_mdp_clk_src_init =3D {
> +	.name =3D "disp_cc_mdss_mdp_clk_src",
> +	.parent_data =3D disp_cc_parent_data_9,
> +	.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_9),
> +	.flags =3D CLK_SET_RATE_PARENT,
> +	.ops =3D &clk_rcg2_shared_ops,
> +};
> +
> +static struct clk_rcg2_crm disp_cc_mdss_mdp_clk_src =3D {
> +	.rcg =3D {
> +		.cmd_rcgr =3D 0x8150,
> +		.mnd_width =3D 0,
> +		.hid_width =3D 5,
> +		.parent_map =3D disp_cc_parent_map_9,
> +		.freq_tbl =3D ftbl_disp_cc_mdss_mdp_clk_src,
> +		.clkr.hw.init =3D &disp_cc_mdss_mdp_clk_src_init,
>  	},
> +	.crm_vcd =3D 1,
> +	.crm =3D &disp_crm,
>  };

[Severity: Medium]
Does clk_rcg2_crm_init() permanently overwrite the static
ftbl_disp_cc_mdss_mdp_clk_src pointer in disp_cc_mdss_mdp_clk_src?

When CRM is active, qcom_register_crm_clk() mutates the static
clk_init_data ops in place and clk_rcg2_crm_init() sets
rcg->freq_tbl =3D NULL without restoring either on probe failure or
driver unbind.  If the driver is later rebound without CRM, the
fallback frequency table and non-CRM ops are lost and rate
determination fails.

[Severity: Medium]
Does clk_rcg2_crm_determine_rate() leak a runtime PM usage reference
when pm_runtime_get_sync() fails?

drivers/clk/qcom/clk-rcg2.c:clk_rcg2_crm_determine_rate() {
	...
	ret =3D pm_runtime_get_sync(dev);
	if (ret < 0)
		return ret;
	...
}

Because pm_runtime_get_sync() increments usage_count even on error,
returning without pm_runtime_put_noidle(dev) (or switching to
pm_runtime_resume_and_get()) prevents the display clock controller and
its power domain from runtime suspending.

[ ... ]

> @@ -1865,6 +1870,11 @@ static struct clk_regmap *disp_cc_sm8750_clocks[] =
=3D {
>  	[DISP_CC_XO_CLK_SRC] =3D &disp_cc_xo_clk_src.clkr,
>  };
> =20
> +static const struct crm_clk_data disp_cc_sm8750_crm_clks[] =3D {
> +	CRM_CLK_PLL(disp_cc_pll0),
> +	CRM_CLK_RCG_CRMB(disp_cc_mdss_mdp_clk_src),
> +};

[Severity: Medium]
Does clk_rcg2_crmb_set_rate() leave rcg->parked_cfg pointing at the
unapplied rate when clk_rcg2_vote_bw() fails?

drivers/clk/qcom/clk-rcg2.c:clk_rcg2_crmb_set_rate() {
	...
	rcg->parked_cfg =3D perf_index - 1;

	if (!clk_hw_is_prepared(hw))
		return 0;

	return clk_rcg2_vote_bw(hw, rate);
}

Because clk_change_rate() ignores the return value of ops->set_rate()
and immediately recalculates core->rate via clk_rcg2_crm_recalc_rate(),
CCF caches the failed target rate.  Later clk_set_rate() retries for
that same rate then return 0 early in clk_core_set_rate_nolock()
without re-sending the CRM vote.  Updating rcg->parked_cfg only after
clk_rcg2_vote_bw() succeeds would avoid this.

[Severity: Medium]
Is the freq_tbl allocated by clk_rcg2_crm_populate_freq_table() leaked
when disp_cc_sm8750 is unbound or unloaded?

clk_rcg2_crm_populate_freq_table() allocates freq_tbl with kcalloc()
and stores it in rcg->freq_tbl without registering a teardown path or
using devm_kcalloc(), so the table is never freed on driver removal.

[Severity: Medium]
Should crm_send_cmd() set BW_VOTE_RESP_REQ only for CRM_ACTIVE_STATE
votes?

clk_rcg2_vote_bw() sets cmd.wait =3D true once and loops over
CRM_ACTIVE_STATE, CRM_SLEEP_STATE, and CRM_WAKE_STATE, while
crm_send_cmd() sets BIT(31) whenever vcd_type =3D=3D BW_VOTE_VCD &&
cmd->wait without checking cmd->pwr_state.  Since completion IRQs are
only tracked for ACTIVE_VOTE, setting BW_VOTE_RESP_REQ on SLEEP_VOTE
and WAKE_VOTE writes a response-request bit that can trigger untracked
completion IRQs and WARN_ON_ONCE(!votes->in_progress).

[Severity: High]
Can a single CRM vote timeout in crm_send_cmd() permanently deadlock
CCF's global prepare_lock?

In drivers/soc/qcom/crm.c, crm_send_cmd() sets
vcd->sw_votes[irq_idx].in_progress =3D true for CRM_ACTIVE_STATE votes.
If wait_for_completion_timeout() returns 0, crm_send_cmd() returns
-ETIMEDOUT without clearing in_progress.  The next MDP clock prepare,
unprepare, or set_rate call then enters crm_send_cmd() while holding
prepare_lock and blocks forever in wait_event_lock_irq() waiting for
!in_progress, wedging all clock operations across the kernel.

The same hang occurs if any CRM_ACTIVE_STATE command is submitted with
cmd->wait =3D=3D false, because crm_vote_complete_irq() skips
crm_vote_completion() when !votes->cmd.wait and leaves in_progress
stuck true.

[Severity: Medium]
Can crm_send_cmd() re-initialize an active struct completion while an
earlier waiter is still inside wait_for_completion_timeout()?

CPU0                              CPU1
crm_send_cmd()
  lock(&drv->lock)
  in_progress =3D true
  unlock(&drv->lock)
  <hardirq>
    crm_vote_complete_irq()
      in_progress =3D false
      complete(compl)
                                  crm_send_cmd()
                                    lock(&drv->lock)
                                    wait_event_lock_irq(...)
                                    init_completion(compl) <-- re-init
  wait_for_completion_timeout(compl)

Because crm_vote_completion() clears in_progress before CPU0 finishes
waiting on compl, a concurrent caller on the same DRV and resource
immediately passes wait_event_lock_irq() and calls
init_completion(compl), corrupting compl->wait while CPU0 is still
using it.  Initializing the completion once at probe time and keeping
in_progress set until wait_for_completion_timeout() returns would
prevent this.

[ ... ]

> @@ -1892,6 +1902,9 @@ static const u32 disp_cc_sm8750_critical_cbcrs[] =
=3D {
>  };
> =20
>  static const struct qcom_cc_driver_data disp_cc_sm8750_driver_data =3D {
> +	.crm =3D &disp_crm,
> +	.crm_clks =3D disp_cc_sm8750_crm_clks,
> +	.num_crm_clks =3D ARRAY_SIZE(disp_cc_sm8750_crm_clks),
>  	.clk_cbcrs =3D disp_cc_sm8750_critical_cbcrs,
>  	.num_clk_cbcrs =3D ARRAY_SIZE(disp_cc_sm8750_critical_cbcrs),
>  };

[Severity: High]
Does qcom_cc_really_probe() silently fall back to direct-register ops
whenever dispcc-sm8750 probes before crm_driver?

drivers/Makefile builds clk/ before soc/ and drivers/of/property.c has
no fw_devlink entry for qcom,crm, so disp_cc_sm8750_probe() runs before
crm_probe() on built-in kernels.  crm_get() then returns -ENODEV
instead of -EPROBE_DEFER when drvdata is not yet set, and
qcom_cc_really_probe() discards the error from
qcom_cc_register_crm_clks() and registers direct-register ops instead
of deferring probe.

On older DTBs without qcom,crm or with CONFIG_QCOM_CRM=3Dn,
qcom_cc_really_probe() also logs a spurious error via dev_err_probe()
on every boot.  In addition, crm_probe() publishes drvdata with plain
dev_set_drvdata() without acquire/release ordering against concurrent
crm_get() readers.

[Severity: Medium]
Can crm_vote_complete_irq() dereference a NULL vcd->sw_votes pointer
during crm_probe_get_irqs()?

crm_probe_get_irqs()
  devm_request_irq(..., crm_vote_complete_irq, ...)
  drvs[i].irq =3D irq
  for (j =3D 0; j < MAX_VCD_TYPE; j++)
    <hardirq>
      crm_vote_complete_irq()
        votes =3D &vcd->sw_votes[k]
        if (WARN_ON_ONCE(!votes->in_progress))  <-- NULL deref
    vcd->sw_votes =3D devm_kcalloc(...)

Because devm_request_irq() enables the handler before pending
IRQ_STATUS bits are cleared and before all VCDs allocate sw_votes, any
interrupt firing during that window crashes in hardirq context.  An IRQ
arriving before drvs[i].irq is assigned is also ignored and left
uncleared.

[Severity: Medium]
Can crm_vote_complete_irq() dereference ZERO_SIZE_PTR when
NUM_OF_NODES_PT is zero?

In drivers/soc/qcom/crm.c, crm_probe_get_irqs() calls devm_kcalloc()
with vcd->num_resources, which returns ZERO_SIZE_PTR when
NUM_OF_NODES_PT is 0 and bypasses the NULL check.  Because
crm_vote_complete_irq() hardcodes num_irq =3D 1 for BW_PT_VOTE_VCD
regardless of vcd->num_resources, a non-zero IRQ_STATUS for that VCD
dereferences ZERO_SIZE_PTR in hardirq context.

[Severity: Low]
Does crm_send_cmd() need an MMIO readback before udelay(1) when pulsing
CRMB_PT_TRIGGER?

drivers/soc/qcom/crm.c:crm_send_cmd() {
	...
	writel_relaxed(BW_PT_VOTE_TRIGGER, addr);

	udelay(1);

	addr =3D crm_get_offset(drv, CRMB_PT_TRIGGER, 0, vcd_type, 0);
	writel_relaxed(0, addr);
}

Without a readl_relaxed(addr) before udelay(1), the posted assert write
can sit in the interconnect while udelay(1) runs and collapse the
intended 1 us pulse width.

[Severity: Medium]
Does building with CONFIG_COMMON_CLK_QCOM=3Dy and CONFIG_QCOM_CRM=3Dm fail
to link vmlinux?

include/soc/qcom/crm.h guards the CRM declarations with
IS_ENABLED(CONFIG_QCOM_CRM) instead of IS_REACHABLE(CONFIG_QCOM_CRM),
and COMMON_CLK_QCOM lacks a "depends on QCOM_CRM || !QCOM_CRM"
constraint.  In that configuration, built-in common.o and clk-rcg2.o
emit direct references to crm_get(), crm_read_lut(), and
crm_write_bw_vote() exported only by modular crm.ko.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D9
