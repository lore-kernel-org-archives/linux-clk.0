Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217374;
	b=KYD9wX40dwK2dp0v2LsqPE16RzsddgIcegJBZuho5qvuOid8fmEbrVyGcyYA8VHxVzSc
	 GO3mfo90vvXHojUFtwAj5H9eiUIE+V0UnGmEqjNDMJdy9vF4ACU6jjVaUvzCSsZwhYBmc
	 jeVuAg8r5BDkXH9PqNq4Tl8U4Az3U8stCEEYbjXxsdMFjHCdwbjkVIrBiqzjVLNSnXFfL
	 CiZFUFQTSQ8oJAejE9sUZnmI925DCdSvYFhOkHRIVKPaVUXpYgTJc/EY3gmO35dLHdpCp
	 KJ99R2iRdnqHLC5vkU7dEsil0DPAEY76d06rKvNcXTYzEYsJKYWXaxLzBi26c122QQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ENnaYj1aFJeXkW8B+WFfItTy3Cgxk46JZiwiR7wzYnU=;
	b=VrJy7uMNgprHu7rVB3luuYn/GxhdgJQUH+7oC5EBcviq+az8sv3qESeO9UUedK/1+55m
	 1VENSrFxSeT4eOiwNbzDRuw3xpXDnCkE1qSV3354H52G+QcApfwGN4Z4yuhGYRIWMWbIa
	 I4gLPB0vxn+vdWAkMT04F2pjM9i0StIP1o7UuiW3qbd0T1RA7W21OLrkkrlAbTxmrvCDw
	 iNE0Wphs6Kbotb6/HpSalFOXEDMdFCt5sI9eUaogfZQ8Ql8fBb4XdqN1AzmLgZcS+C24/
	 FT+3/k8XAJgF5Hy12u6qJhXgkZ8vVjK8gU1mrkJvPtC0vVtRuBTF2ekNSX34FfDSPow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAfPuXlU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696DD606A31A;
	Fri, 25 Dec 2026 16:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAfPuXlU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0CC1F000D9;
	Fri, 25 Dec 2026 16:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798217373;
	bh=ENnaYj1aFJeXkW8B+WFfItTy3Cgxk46JZiwiR7wzYnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZAfPuXlUgvNM0Od37BXv5b3qbp/hMP4XKYsGd9Z6POdqnQ0jlPw1EczH8yfa2fOFY
	 phV2eME6/X0nwlddJkDXgEx5T5VrukGSBlE9yeHzOQWbkZcS1tmotsTKPR6UkQjPXa
	 eP/iJMBTYjRUsWJP9iVqIr7uHYK5K4B19lMBgEr8bnFGfTQYXBVNm01f0gCq3IKm07
	 X3gZitJ2WEEni/DqR4q+5oX8KLi8VzFlLKp47hPGDqzEvDHv7rtoJyuk2D1lxecu9S
	 jXG/ilt8NENyhnCGC/fObOljggrTpVohY0A/2Ru+LyIBuwLjZYQrSoDvnYO8VWmo9C
	 yfCoHmtXTfz7A==
Message-ID: <sashiko-outbox-288346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/11] clk: qcom: clk-rcg2: Add support for CRM based
 RCG ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-7-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-7-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:49:33 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] soc: qcom: crm: timeout leaves in_progress set hanging
  prepare_lock
- [Medium] clk: qcom: link failure when COMMON_CLK_QCOM=3Dy and QCOM_CRM=3Dm
- [Medium] clk: qcom: crm_read_lut() zero error cached as 19.2 MHz rate
- [Medium] clk: qcom: clk_rcg2_crmb_set_rate() updates parked_cfg before
  vote
- [Medium] clk: qcom: clk_rcg2_crm_recalc_rate() reads uninitialized
  parked_cfg
- [Medium] clk: qcom: runtime PM usage_count leak in
  clk_rcg2_crm_determine_rate()
- [Medium] clk: qcom: memory leak of rcg->freq_tbl in clk_rcg2_crmb_ops
- [Medium] clk: qcom: clk_rcg2_vote_bw() sets cmd.wait for sleep and
  wake votes
- [Medium] clk: qcom: clk_rcg2_vote_bw() sets BW_VOTE_RESP_REQ on
  sleep/wake votes
- [Low] clk: qcom: clk_rcg2_vote_bw() skips clearing sleep/wake votes on
  error
- [Low] clk: qcom: wrong device runtime-resumed for CRM access in
  clk-rcg2
--

commit 58fc4e9f855126d17c495db1d1d0a0bc85e754c6
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: clk-rcg2: Add support for CRM based RCG ops

This commit adds clk_rcg2_crmb_ops to control Qualcomm root clock generators
via the CESTA Resource Manager (CRM), populating the frequency table from C=
RM
LUT entries and scaling clocks through BCM TCS bandwidth votes.

> diff --git a/drivers/clk/qcom/clk-rcg2.c b/drivers/clk/qcom/clk-rcg2.c
> index 9e3d7e5c81e50..5a4b817df1b83 100644
> --- a/drivers/clk/qcom/clk-rcg2.c
> +++ b/drivers/clk/qcom/clk-rcg2.c

[ ... ]

> @@ -1857,3 +1872,214 @@ const struct clk_ops clk_dp_ops =3D {
>  	.determine_rate =3D clk_rcg2_dp_determine_rate,
>  };
>  EXPORT_SYMBOL_GPL(clk_dp_ops);
> +
> +static int clk_rcg2_crm_populate_freq(struct clk_hw *hw, unsigned int lu=
t_index,
> +				      struct freq_tbl *f)
> +{

[ ... ]

> +	/* Read CFG_RCGR and PLL LUT entries */
> +	cfg_rcgr =3D crm_read_lut(crm->crm_dev, vcd, lut_index, CRM_LUT_CFG_RCG=
R);
> +	pll_lval =3D crm_read_lut(crm->crm_dev, vcd, lut_index, CRM_LUT_PLL_L_V=
AL);

[Severity: Medium]
Will this fail to link when CONFIG_COMMON_CLK_QCOM=3Dy and CONFIG_QCOM_CRM=
=3Dm?

COMMON_CLK_QCOM has no dependency on QCOM_CRM || !QCOM_CRM, and
include/soc/qcom/crm.h guards the extern declarations of crm_read_lut() and
crm_write_bw_vote() with IS_ENABLED(CONFIG_QCOM_CRM) rather than
IS_REACHABLE().  Built-in clk-rcg2.o then references symbols only exported =
by
crm.ko, causing undefined reference errors during vmlinux linking.

[ ... ]

> +static int clk_rcg2_crm_populate_freq_table(struct clk_hw *hw)
> +{

[ ... ]

> +	for (i =3D 0; i < crm->max_perf_ol; i++) {
> +		/* Skip first LUT entry as first entry is used to disable RCG */
> +		ret =3D clk_rcg2_crm_populate_freq(hw, i + 1, freq_tbl + i);
> +		if (ret) {
> +			kfree(freq_tbl);
> +			return ret;
> +		}
> +
> +		curr_freq_tbl =3D freq_tbl + i;
> +
> +		/* Two of the same/decreasing frequencies means end of LUT */
> +		if (prev_freq >=3D curr_freq_tbl->freq) {
> +			curr_freq_tbl->freq =3D 0;
> +			break;
> +		}
> +
> +		prev_freq =3D curr_freq_tbl->freq;
> +	}
> +
> +	rcg->freq_tbl =3D freq_tbl;
> +
> +	return 0;
> +}

[Severity: Medium]
Can an error return from crm_read_lut() be silently cached as a 19.2 MHz
frequency table?

crm_read_lut() returns 0 on error (such as when the CRM device is disabled =
or
unbound, or when vcd or level is out of range).  When both reads return 0,
clk_rcg2_crm_populate_freq() matches parent_map entry 0 (bi_tcxo at 19.2 MH=
z)
with pre_div =3D 1 and lval =3D 0, producing 19.2 MHz on two consecutive
iterations.  The prev_freq >=3D curr_freq_tbl->freq check then terminates t=
he
loop and caches a bogus single-entry 19.2 MHz table in rcg->freq_tbl instead
of propagating an error.

> +static int clk_rcg2_crm_determine_rate(struct clk_hw *hw,
> +				       struct clk_rate_request *req)
> +{
> +	struct device *dev =3D clk_hw_get_dev(hw);
> +	struct clk_rcg2 *rcg =3D to_clk_rcg2(hw);
> +	int ret;
> +
> +	if (!rcg->freq_tbl) {
> +		ret =3D pm_runtime_get_sync(dev);
> +		if (ret < 0)
> +			return ret;

[Severity: Medium]
Does returning here leak dev->power.usage_count when pm_runtime_get_sync()
fails?

pm_runtime_get_sync() increments usage_count even on error, so returning
without pm_runtime_put_noidle(dev) permanently prevents the clock controller
and its power domain from runtime-suspending.  Calling pm_runtime_get_sync()
unconditionally also fails with -EACCES when runtime PM is disabled on dev;
using pm_runtime_resume_and_get() avoids the refcount leak.

> +		ret =3D clk_rcg2_crm_populate_freq_table(hw);
> +		if (ret) {
> +			pm_runtime_put(dev);
> +			return ret;
> +		}
> +
> +		pm_runtime_put(dev);
> +	}

[Severity: Low]
Should this runtime-resume rcg_crm->crm->crm_dev instead of the clock
controller device?

crm_read_lut() documents that the caller must keep the CRM device powered
while reading the LUT, and crm_probe() drops its runtime PM reference after
probe.  Similarly, clk_rcg2_vote_bw() writes CRM DRV MMIO registers without
runtime-resuming crm->crm_dev.  Sharing RPMHPD_MMCX between dispcc and
disp_crm masks this on SM8750, but any platform with a separate CRM power
domain or PM callbacks would hit unpowered MMIO accesses.

[ ... ]

> +static unsigned long
> +clk_rcg2_crm_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
> +{
> +	struct clk_rcg2 *rcg =3D to_clk_rcg2(hw);
> +
> +	if (!rcg->freq_tbl)
> +		return clk_rcg2_recalc_rate(hw, parent_rate);
> +
> +	return rcg->freq_tbl[rcg->parked_cfg].freq;
> +}
> +
> +static int clk_rcg2_crm_init(struct clk_hw *hw)
> +{
> +	struct clk_rcg2 *rcg =3D to_clk_rcg2(hw);
> +
> +	rcg->freq_tbl =3D NULL;
> +
> +	return 0;
> +}

[Severity: Medium]
Can clk_rcg2_crm_recalc_rate() return the wrong rate from an uninitialized
rcg->parked_cfg after clk_rcg2_crm_determine_rate() populates rcg->freq_tbl?

clk_rcg2_crm_populate_freq_table() allocates rcg->freq_tbl without
initializing rcg->parked_cfg from the current hardware rate, and
clk_rcg2_crm_init() leaves rcg->parked_cfg untouched across rebinds.  If
determine_rate() runs without set_rate() (for example via clk_round_rate(),
or clk_set_rate() returning early in clk_core_set_rate_nolock() when the
requested rate already matches the current rate), a subsequent recalc_rate()
returns rcg->freq_tbl[rcg->parked_cfg].freq instead of the hardware rate,
corrupting core->rate and causing clk_rcg2_crmb_prepare() to vote for the
wrong frequency.

> +static int clk_rcg2_vote_bw(struct clk_hw *hw, unsigned long rate)
> +{
> +	struct clk_rcg2_crm *rcg_crm =3D to_clk_rcg2_crm(hw);
> +	struct clk_crm *crm =3D rcg_crm->crm;
> +	struct crm_cmd cmd;
> +	int ret, i;
> +
> +	cmd.resource_idx =3D 0;
> +	cmd.wait =3D true;
> +	cmd.data =3D BCM_TCS_CMD(1, 1, 0, HZ_TO_MHZ(rate));
> +
> +	for (i =3D 0; i < MAX_CRM_SW_DRV_STATE; i++) {
> +		cmd.pwr_state =3D i;
> +		ret =3D crm_write_bw_vote(crm->crm_dev, crm->client_idx, &cmd);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should cmd.wait be set only for CRM_ACTIVE_STATE rather than for all three
states in the loop?

Leaving cmd.wait =3D true for CRM_SLEEP_STATE and CRM_WAKE_STATE causes
crm_send_cmd() to set BW_VOTE_RESP_REQ (BIT(31)) in SLEEP_VOTE and WAKE_VOT=
E.
Because crm_vote_complete_irq() only tracks ACTIVE_VOTE via
votes->in_progress, completion interrupts on sleep or wake transitions can
trigger WARN_ON_ONCE(!votes->in_progress) or prematurely complete an
overlapping active vote.

[Severity: Medium]
Does setting cmd.wait =3D true across all states also expose a contract
mismatch in crm_send_cmd() for SLEEP_VOTE and WAKE_VOTE?

crm_write_bw_vote() documents that completion IRQs apply only to ACTIVE_VOTE
and not to SLEEP_VOTE or WAKE_VOTE, yet crm_send_cmd() sets BW_VOTE_RESP_REQ
whenever vcd_type =3D=3D BW_VOTE_VCD && cmd->wait without checking
cmd->pwr_state =3D=3D CRM_ACTIVE_STATE.  Either clk_rcg2_vote_bw() should s=
et
cmd.wait =3D (i =3D=3D CRM_ACTIVE_STATE) per iteration or crm_send_cmd() sh=
ould
gate BW_VOTE_RESP_REQ on CRM_ACTIVE_STATE.

[Severity: High]
Can a CRM_ACTIVE_STATE timeout here permanently deadlock CCF's global
prepare_lock on the next vote?

clk_rcg2_vote_bw() runs under prepare_lock with cmd.wait =3D true.  In
crm_send_cmd(), if wait_for_completion_timeout() times out,
vcd->sw_votes[irq_idx].in_progress is never cleared back to false:

drivers/soc/qcom/crm.c:crm_send_cmd() {
	...
	if (compl && cmd->wait) {
		time_left =3D wait_for_completion_timeout(compl, CRM_TIMEOUT_MS);
		WARN_ON(!time_left);
		/* Unblock new requests for same VCD */
		wake_up(&vcd->sw_votes[irq_idx].wait);
	}

	return (time_left > 0) ? 0 : -ETIMEDOUT;
}

Because crm_vote_completion() is the only place that clears in_progress, the
next clk_rcg2_vote_bw() call (such as clk_unprepare()) sleeps uninterruptib=
ly
forever in wait_event_lock_irq(..., !vcd->sw_votes[irq_idx].in_progress,
drv->lock) while holding global prepare_lock, wedging all clock operations
system-wide.

[ ... ]

> +static void clk_rcg2_crmb_unprepare(struct clk_hw *hw)
> +{
> +	clk_rcg2_vote_bw(hw, PERF_OL_OFF);
> +}

[Severity: Low]
If CRM_ACTIVE_STATE times out during clk_rcg2_crmb_unprepare(), does
clk_rcg2_vote_bw() leave stale SLEEP_VOTE and WAKE_VOTE values programmed?

clk_rcg2_vote_bw() returns immediately on the first error, and
clk_rcg2_crmb_unprepare() ignores the return value.  Because CRM_SLEEP_STATE
and CRM_WAKE_STATE are non-blocking writel_relaxed() writes in
crm_send_cmd(), aborting on an ACTIVE_VOTE timeout skips clearing them and
leaves stale non-zero bandwidth votes in CESTA hardware registers.

> +static int clk_rcg2_crmb_set_rate(struct clk_hw *hw, unsigned long rate,
> +				  unsigned long parent_rate)
> +{

[ ... ]

> +	rcg->parked_cfg =3D perf_index - 1;
> +
> +	if (!clk_hw_is_prepared(hw))
> +		return 0;
> +
> +	return clk_rcg2_vote_bw(hw, rate);
> +}

[Severity: Medium]
Should rcg->parked_cfg be updated only after clk_rcg2_vote_bw() succeeds?

clk_change_rate() ignores the return value of ops->set_rate() and immediate=
ly
calls recalc_rate() to read back the resulting rate.  If clk_rcg2_vote_bw()
fails, clk_rcg2_crm_recalc_rate() returns the unapplied frequency from
rcg->parked_cfg, corrupting core->rate and POST_RATE_CHANGE notifier values.

> +const struct clk_ops clk_rcg2_crmb_ops =3D {
> +	.prepare =3D clk_rcg2_crmb_prepare,
> +	.unprepare =3D clk_rcg2_crmb_unprepare,
> +	.is_enabled =3D clk_rcg2_is_enabled,
> +	.get_parent =3D clk_rcg2_get_parent,
> +	.set_rate =3D clk_rcg2_crmb_set_rate,
> +	.determine_rate =3D clk_rcg2_crm_determine_rate,
> +	.recalc_rate =3D clk_rcg2_crm_recalc_rate,
> +	.init =3D clk_rcg2_crm_init,
> +};

[Severity: Medium]
Does clk_rcg2_crmb_ops leak rcg->freq_tbl on clock unregistration or driver
rebind?

clk_rcg2_crm_populate_freq_table() allocates freq_tbl with kcalloc(), but
clk_rcg2_crmb_ops omits .terminate so clk_unregister() never frees it, and
clk_rcg2_crm_init() overwrites rcg->freq_tbl with NULL on rebind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D7
