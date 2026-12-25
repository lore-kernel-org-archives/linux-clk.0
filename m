Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216976;
	b=tE6z3RsYcmuwpdFiU1MNngc5mCloMwmpAag35x2EBxf437BvaLPIJwM/4QJxHn+KG9HV
	 KqNnE4xSi112utmkWXsH+nlJcOTVEJ/AZjpE8ztTWmg8dtP8IEYknpzK4G3H4UuwaCAlJ
	 yZJ61QZk4W8TZ1ZeBQIA2DZ0Og0Ii0Z+A36cXKBEerXUp318gGF6LDuwWoUBTp7+/3vac
	 b5UPVE9Ss1C7tAkIBWG5g7Aj6YTF+wORjP4mxk749LiBxqK9yr30UJdXRXyShrHVrDcU+
	 SosWxvPOuPECHtuDJ7SZ66Hit4nSeGRrwrUcGuQHYbD7F5qHicHZgqpMjGTRyKvbiuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iccreulbj/FUagC0af/WN9onReRSUNZTcn+eIBIFpIo=;
	b=D5a3d5Xi0WW0mAF5WOrB0u/7hqhIFRMjQ86ogUrKGsfTKOZm6R7tX2YcZALErDYa21G9
	 8NPmhaRmHLZYPwH+suUE/5lsGXq/1yPxTwThzaq+Ht9K8Uv06+HPYMC6NCiwyV7DJ8yf1
	 P2vwCZAREtXbDpknL+yrTYSRd/RkY8g2Isk2Z7RluvGMXltdxMuITMa7DfTBc2BkVeWOy
	 DS7PZ80ESlUBRc66fxzkosaVwG/ROew2N21Y81DnaBvXzX7kHR4Gj/54P/mUyUfFcysTE
	 IJyILragu8Q/dmGVD96VH7P2c/99maEMqCh5mcraTy8B+FPYNyz+6OQhF1ZYq3zy7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z71WeWDJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2F9606A31A;
	Fri, 25 Dec 2026 16:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z71WeWDJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE9F1F000DA;
	Fri, 25 Dec 2026 16:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216975;
	bh=Iccreulbj/FUagC0af/WN9onReRSUNZTcn+eIBIFpIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z71WeWDJIWoEcrqEPYaRwCJ4Tvxzjc4Yf6iLuRmxaiZkRh18JMj7qcEnMiBJ/CyV8
	 6+72gAHRUkpK5XCNUV0yI7RNjbwal3D2rE8Pbc+DkGiLzPPjce5+HYfNjN/UV3LGX/
	 mz4qXx6+Y/GiFwYdZcE7zciOLDxG6wubhhp4SJjSjg3h4A1QEfs5cfleofFWHX+cv3
	 kwY34+sX9ya9UMp5akAaHQyJzuAkXWCs+lAxC8wmbgwK940H2uZgRdKEUb3xS2j4Zt
	 GMK8YjrbhQ47kIpqDX+7n+MjufVz5dne9GGnuHyXOHGICmxZnipA7CGPJquDcxwzlw
	 xdbfdRi2bKo0g==
Message-ID: <sashiko-outbox-288345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/11] soc: qcom: Introduce CESTA resource manager
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-3-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-3-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:42:54 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] soc: qcom: crm: stuck in_progress deadlocks active votes in
  crm_send_cmd()
- [High] soc: qcom: crm: RESP_REQ and PT_TRIGGER applied to sleep/wake
  votes
- [High] soc: qcom: crm: invalid BW_PT IRQ_ENABLE writes and zero-node
  IRQ mismatch
- [High] soc: qcom: crm: premature put_device(), missing EPROBE_DEFER,
  and NULL stub
- [High] soc: qcom: crm: concurrent init_completion() race in
  crm_send_cmd()
- [High] soc: qcom: crm: single-pass ISR misses concurrent
  edge-triggered DRV IRQs
- [High] soc: qcom: crm: crm_get() returns -ENODEV instead of
  -EPROBE_DEFER
- [Medium] soc: qcom: crm: missing runtime PM in crm_send_cmd() and
  resume IRQ restore
- [Medium] soc: qcom: crm: hardcoded 3-bit PERF_OL mask and -ENODEV
  masked as -EINVAL
- [Medium] soc: qcom: crm: unmasked IRQs left active across
  pm_runtime_put() on error
- [Medium] soc: qcom: crm: devm_request_irq() ordered before sw_votes
  allocation
- [Medium] soc: qcom: crm: unflushed writel_relaxed() before udelay(1)
  and unlock
- [Medium] soc: qcom: crm: missing stale IRQ_STATUS clear and hardcoded
  IRQ trigger
- [Medium] soc: qcom: crm: crm_get() stub returns NULL instead of
  ERR_PTR(-ENODEV)
- [Low] soc: qcom: crm: wrong @dev API doc and broken kernel-doc in
  crm.c
- [Low] soc: qcom: crm: generic qcom,crm match table hides SoC-specific
  binding
- [Low] soc: qcom: crm: undersized MAX_NAME_LENGTH truncates DRV name
  suffix
- [Low] soc: qcom: crm: ZERO_SIZE_PTR dereference in
  crm_vote_complete_irq()
- [Low] soc: qcom: crm: unused tracepoints exposed to tracefs and dead
  code
--

commit 6a4098b41ce4f8193090a6314a5c8e864905aab0
Author: Maulik Shah <maulik.shah@oss.qualcomm.com>

soc: qcom: Introduce CESTA resource manager driver

This commit adds the Qualcomm CESTA Resource Manager (CRM) platform driver
and its public APIs for submitting software DRV performance-level and
bandwidth votes, along with CRMC lookup table access and tracepoints.

> diff --git a/drivers/soc/qcom/crm.c b/drivers/soc/qcom/crm.c
> new file mode 100644
> index 0000000000000..9400fa455c6e6
> --- /dev/null
> +++ b/drivers/soc/qcom/crm.c

[ ... ]

> +#define MAX_NAME_LENGTH			20

[Severity: Low]
Is 20 bytes large enough for drvs[i].name?  crm_probe() copies
dev_name(&pdev->dev) into crm->name, which for a device such as
af21000.resource-manager already fills all 19 usable characters, so
scnprintf(..., "%s_sw_drv_%u", crm->name, id) in crm_probe_get_drvs() drops
the entire _sw_drv_%u suffix and gives every DRV the same IRQ and tracepoint
name.

[ ... ]

> +		for (j =3D 0; j < MAX_VCD_TYPE; j++) {
> +			if (!(crm->desc->crm_capability & BIT(j)))
> +				continue;
> +			vcd =3D &drv->vcd[j];
> +
> +			num_irq =3D j =3D=3D BW_PT_VOTE_VCD ? 1 : vcd->num_resources;
> +
> +			for (k =3D 0; k < num_irq; k++) {
> +				addr =3D crm_get_offset(drv, IRQ_STATUS, 0, j, k);
> +				irq_status =3D readl_relaxed(addr);
> +				if (!irq_status)
> +					continue;
> +
> +				addr =3D crm_get_offset(drv, IRQ_CLEAR, 0, j, k);
> +				writel_relaxed(IRQ_CLEAR_BIT, addr);
> +				trace_crm_irq(drv->name, j, k, irq_status);

[Severity: High]
Can a single linear pass over the VCD IRQ_STATUS registers miss concurrent
completions on an edge-triggered DRV interrupt?

Each DRV aggregates multiple VCD status registers onto one
IRQF_TRIGGER_RISING line.  If an earlier-indexed source completes after its
IRQ_STATUS was read as zero but before a later-indexed source is cleared,
the aggregated line stays high without a new rising edge, leaving the
earlier completion unhandled and the DRV interrupt line stuck high for all
future votes.  The handler should flush IRQ_CLEAR and loop until a full pass
sees all IRQ_STATUS registers clear.

> +				votes =3D &vcd->sw_votes[k];
> +				if (WARN_ON_ONCE(!votes->in_progress))
> +					continue;

[Severity: Low]
Can this dereference ZERO_SIZE_PTR when hardware reports zero pass-through
nodes on a BW_PT_VOTING_CAPABLE device?

When vcd->num_resources is 0, devm_kcalloc() in crm_probe_get_irqs() returns
ZERO_SIZE_PTR, which passes the NULL check.  Because num_irq is hardcoded to
1 for BW_PT_VOTE_VCD without checking vcd->num_resources > 0, a non-zero
IRQ_STATUS read would index &vcd->sw_votes[0] in hardirq context.

[ ... ]

> +	/* Note: Set BIT(31) for RESP_REQ */
> +	if (vcd_type =3D=3D BW_VOTE_VCD && cmd->wait)
> +		data |=3D BW_VOTE_RESP_REQ;

[Severity: High]
Should BW_VOTE_RESP_REQ and CRMB_PT_TRIGGER be restricted to
CRM_ACTIVE_STATE?

A caller that reuses a struct crm_cmd with wait =3D true across active, sle=
ep,
and wake states ends up writing BW_VOTE_RESP_REQ into SLEEP_VOTE and
WAKE_VOTE, which can cause completion IRQs during autonomous idle/awake
transitions when no active vote is tracked.  Similarly,
crm_write_bw_pt_vote() always passes pt_trigger =3D true, so sleep and wake
votes pulse CRMB_PT_TRIGGER without waiting for an in-flight active
pass-through vote to finish.

[ ... ]

> +	case CRM_ACTIVE_STATE:
> +		/* Wait forever for a previous request to complete */
> +		wait_event_lock_irq(vcd->sw_votes[irq_idx].wait,
> +				    !vcd->sw_votes[irq_idx].in_progress,
> +				    drv->lock);
> +
> +		compl =3D &vcd->sw_votes[irq_idx].compl;
> +		init_completion(compl);
> +		memcpy(&vcd->sw_votes[irq_idx], cmd, sizeof(struct crm_cmd));
> +		vcd->sw_votes[irq_idx].in_progress =3D true;
> +		addr =3D crm_get_offset(drv, ACTIVE_VOTE, 0, vcd_type,
> +				      cmd->resource_idx);
> +		writel_relaxed(data, addr);
> +		break;

[Severity: High]
Can a second concurrent caller reinitialize votes->compl while the first
caller is still using it in wait_for_completion_timeout()?

crm_vote_completion() clears votes->in_progress =3D false in IRQ context
before the submitting thread finishes (or even enters)
wait_for_completion_timeout():

CPU0 (Thread 1)                   CPU1 (IRQ / Thread 2)
crm_send_cmd()
  init_completion(compl)
  in_progress =3D true
  writel_relaxed(data, addr)
  spin_unlock_irq(&drv->lock)
                                  <hardirq>
                                  crm_vote_complete_irq()
                                    crm_vote_completion()
                                      in_progress =3D false
                                      complete(compl)
                                  crm_send_cmd()
                                    !in_progress is true
                                    init_completion(compl)  <-- overwrites
  wait_for_completion_timeout()                                 x->done/wait
    <-- hangs 10s or corrupts x->wait

Reinitializing compl while Thread 1 is waking up in do_wait_for_common()
corrupts compl->wait.lock and task_list, or wipes compl->done back to 0 so
Thread 1 hangs until timeout.  Keeping in_progress set until the waiter
finishes (or using a per-call completion on the stack) would avoid this.

[ ... ]

> +	/* Set COMMIT to start aggregating votes */
> +	if (pt_trigger) {
> +		addr =3D crm_get_offset(drv, CRMB_PT_TRIGGER, 0, vcd_type, 0);
> +		writel_relaxed(BW_PT_VOTE_TRIGGER, addr);
> +
> +		udelay(1);
> +
> +		addr =3D crm_get_offset(drv, CRMB_PT_TRIGGER, 0, vcd_type, 0);
> +		writel_relaxed(0, addr);
> +	}
> +
> +	spin_unlock_irq(&drv->lock);

[Severity: Medium]
Can posted write buffering collapse the 1us CRMB_PT_TRIGGER pulse here?

writel_relaxed() does not order against udelay(1) or spin_unlock_irq(), so
the first write can remain buffered during the delay and arrive right before
the clearing write of 0.  Reading back the register with readl() before
udelay(1) and using writel() before releasing drv->lock ensures the pulse
width and cross-CPU lock ordering are preserved.

[ ... ]

> +	if (compl && cmd->wait) {
> +		time_left =3D wait_for_completion_timeout(compl, CRM_TIMEOUT_MS);
> +		WARN_ON(!time_left);
> +		/* Unblock new requests for same VCD */
> +		wake_up(&vcd->sw_votes[irq_idx].wait);
> +	}
> +
> +	return (time_left > 0) ? 0 : -ETIMEDOUT;

[Severity: High]
Can vcd->sw_votes[irq_idx].in_progress get stuck true and deadlock all
subsequent CRM_ACTIVE_STATE votes in wait_event_lock_irq()?

This happens on two paths: when wait_for_completion_timeout() times out
(time_left =3D=3D 0), wake_up() runs without resetting in_progress =3D fals=
e under
drv->lock, so woken and future callers sleep forever; and when an active
vote is submitted with cmd->wait =3D=3D false, in_progress is still set tru=
e,
wake_up() is skipped, BW_VOTE_RESP_REQ is not set, and
crm_vote_complete_irq() skips crm_vote_completion() because votes->cmd.wait
is false.

[ ... ]

> +	else if (vcd_type =3D=3D PERF_OL_VCD && (cmd->data & ~PERF_OL_VALUE_BIT=
S))
> +		return true;
> +
> +	return false;
> +}

[Severity: Medium]
Should PERF_OL_VCD validation check cmd->data against crm->num_perf_levels
instead of the hardcoded 3-bit PERF_OL_VALUE_BITS (0x7) mask?

NUM_OF_PERF_LVL_PER_VCD is a 4-bit field already read into
crm->num_perf_levels and checked in crm_read_lut(), so the 3-bit mask
rejects valid performance levels >=3D 8 while allowing out-of-range levels =
on
hardware with fewer than 8 levels.  Also, crm_write_perf_ol(),
crm_write_bw_vote(), and crm_write_bw_pt_vote() pass get_crm_drv()'s
ERR_PTR(-ENODEV) into crm_is_invalid_cmd() and return -EINVAL, masking
-ENODEV when CRM is unavailable.

> +/**
> + * crm_write_perf_ol() - Write a perf ol vote for a resource
> + * @dev:       The device making the request, dev->parent must be CRM de=
vice

[Severity: Low]
Is this @dev description backwards?  get_crm_drv() calls dev_get_drvdata(de=
v)
directly, so crm_write_perf_ol(), crm_write_bw_vote(), and
crm_write_bw_pt_vote() require the CRM device returned by crm_get(), not a
child device.

Also, enum crm_client's kernel-doc lists removed @PWR_ST0..@PWR_ST4 entries
instead of ACTIVE_VOTE/SLEEP_VOTE/WAKE_VOTE (with a blank line before the
enum), and crm_vote_complete_irq() documents @p as struct crm_drv instead of
struct crm_drv_top.

[ ... ]

> +	pdev =3D of_find_device_by_node(np);
> +	of_node_put(np);
> +	if (!pdev)
> +		return ERR_PTR(-EINVAL);
> +
> +	crm =3D platform_get_drvdata(pdev);
> +	put_device(&pdev->dev);

[Severity: High]
Does dropping the device reference with put_device(&pdev->dev) before
returning crm->dev expose consumers to a use-after-free?

crm_get() retains no reference, has no matching crm_put()/devm_crm_get(),
and adds no device link, so unbinding the CRM platform device frees all
devm-allocated CRM state while consumers still hold the returned pointer.
Also, returning -EINVAL/-ENODEV instead of -EPROBE_DEFER breaks probe
ordering, and the !CONFIG_QCOM_CRM stub in include/soc/qcom/crm.h returns
NULL instead of ERR_PTR(-ENODEV).

> +	if (!crm)
> +		return ERR_PTR(-ENODEV);
> +
> +	return crm->dev;

[Severity: High]
Should crm_get() return ERR_PTR(-EPROBE_DEFER) here instead of
ERR_PTR(-ENODEV)?

When the CRM platform_device exists in DT but crm_probe() has not yet
finished populating drvdata (for example when a clock controller probes
before CRM), returning -ENODEV prevents the driver core from deferring the
consumer's probe.  Sibling helpers such as qmp_get() in
drivers/soc/qcom/qcom_aoss.c return ERR_PTR(-EPROBE_DEFER) for this case.

[ ... ]

> +		ret =3D devm_request_irq(crm->dev, irq, crm_vote_complete_irq,
> +				       IRQF_TRIGGER_RISING, drvs[i].name, crm);

[Severity: Medium]
Should crm_probe_get_irqs() clear any stale hardware IRQ_STATUS bits before
enabling IRQs, and pass 0 instead of hardcoding IRQF_TRIGGER_RISING?

If firmware or the bootloader leaves an IRQ_STATUS bit latched on an
edge-rising DRV interrupt, the aggregated line can stay stuck high from boot
or immediately fire a spurious IRQ with in_progress =3D=3D false.  Passing =
0 to
devm_request_irq() also lets Device Tree control the trigger type.

> +		if (ret)
> +			return ret;
> +
> +		drvs[i].irq =3D irq;
> +
> +		/* Additionally allocate memory for sw_votes */
> +		for (j =3D 0; j < MAX_VCD_TYPE; j++) {
> +			if (!(crm->desc->crm_capability & BIT(j)))
> +				continue;
> +
> +			vcd =3D &drvs[i].vcd[j];
> +			vcd->sw_votes =3D devm_kcalloc(crm->dev,
> +						     vcd->num_resources,
> +						     sizeof(*vcd->sw_votes),
> +						     GFP_KERNEL);
> +			if (!vcd->sw_votes)
> +				return -ENOMEM;

[Severity: Medium]
Does calling devm_request_irq() before allocating vcd->sw_votes cause a
probe-time NULL dereference and a teardown use-after-free?

Because devres releases resources in LIFO order, probe failure or module
unload frees vcd->sw_votes before calling free_irq():

CPU0 (teardown)                   CPU1 (<hardirq>)
devres_release_all()
  devm_kmalloc_release(sw_votes)
                                  crm_vote_complete_irq()
                                    votes =3D &vcd->sw_votes[k]
                                    votes->in_progress  <-- use-after-free
  devm_irq_release()
    free_irq()

During probe, an IRQ arriving after drvs[i].irq is set (for instance once
the first VCD enables IRQ_ENABLE) can also dereference NULL vcd->sw_votes
for later VCD types, and an IRQ arriving before drvs[i].irq is written
returns IRQ_HANDLED without clearing IRQ_STATUS.  Allocating sw_votes and
setting drvs[i].irq before devm_request_irq() fixes both windows.

> +			/* Enable IRQs for all VCDs */
> +			for (k =3D 0; k < vcd->num_resources; k++) {
> +				init_waitqueue_head(&vcd->sw_votes[k].wait);
> +				addr =3D crm_get_offset(&drvs[i], IRQ_ENABLE,
> +						      0, j, k);
> +				writel_relaxed(IRQ_ENABLE_BIT, addr);
> +			}

[Severity: High]
Does this write IRQ_ENABLE_BIT to out-of-range registers for BW_PT_VOTE_VCD
when num_nds_pt > 1?

BW_PT_VOTE_VCD has only one shared IRQ register block at offset 0xa0..0xa8
(matching num_irq =3D 1 in crm_vote_complete_irq() and irq_idx =3D 0 in
crm_send_cmd()), yet this loop writes IRQ_ENABLE + k * 0x10 for every
pass-through node, overwriting unrelated registers and reaching past
CRMB_PT_TRIGGER at 0x100 if num_nds_pt >=3D 7.

[ ... ]

> +	ret =3D crm_probe_get_irqs(crm);
> +	if (ret)
> +		goto exit;
> +
> +	dev_set_drvdata(&pdev->dev, crm);
> +exit:
> +	if (pdev->dev.pm_domain)
> +		pm_runtime_put(&pdev->dev);
> +
> +	return ret;

[Severity: Medium]
Can partial failure in crm_probe_get_irqs() leave already-requested IRQs and
hardware IRQ_ENABLE bits active across pm_runtime_put()?

On an error return from crm_probe_get_irqs(), crm_probe() drops the runtime
PM reference before the driver core runs devres_release_all() to free the
IRQs.  An interrupt arriving after the power domain powers down will run
crm_vote_complete_irq() against unpowered MMIO registers, and hardware
IRQ_ENABLE bits are never cleared on error or unload.

> +static const struct of_device_id crm_drv_match[] =3D {
> +	{ .compatible =3D "qcom,crm" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, crm_drv_match);

[Severity: Low]
Should crm_driver use crm_target_match directly as its .of_match_table and
MODULE_DEVICE_TABLE?

Because crm_probe() immediately rejects any device not matching
crm_target_match, exporting only the generic qcom,crm compatible causes
unnecessary module autoloads and failed probes on unsupported SoCs while
omitting the supported qcom,sm8750-disp-crm compatible from
MODULE_DEVICE_TABLE.

> +static struct platform_driver crm_driver =3D {
> +	.probe =3D crm_probe,
> +	.driver =3D {
> +		  .name =3D "crm",
> +		  .of_match_table =3D crm_drv_match,
> +		  .suppress_bind_attrs =3D true,
> +	},
> +};

[Severity: Medium]
Can crm_write_*() access unpowered registers or miss completion IRQs after
the CRM power domain suspends?

crm_probe() enables runtime PM and drops its own reference on exit, but
crm_send_cmd() neither acquires runtime PM nor documents that callers must
keep CRM powered (unlike crm_read_lut()).  In addition, crm_driver has no
dev_pm_ops callbacks to restore the hardware IRQ_ENABLE bits if the power
domain loses state across runtime or system suspend.

> diff --git a/drivers/soc/qcom/trace-crm.h b/drivers/soc/qcom/trace-crm.h
> new file mode 100644
> index 0000000000000..121faf3f0976f
> --- /dev/null
> +++ b/drivers/soc/qcom/trace-crm.h

[ ... ]

> +DEFINE_EVENT(crm_vcd_votes, crm_cache_vcd_votes,
> +
> +	TP_PROTO(const char *name, u32 vcd_type, u32 resource_idx,
> +		 u32 pwr_state, u32 data),
> +
> +	TP_ARGS(name, vcd_type, resource_idx, pwr_state, data)
> +);

[ ... ]

> +TRACE_EVENT(crm_switch_channel,
> +
> +	TP_PROTO(const char *name, int ch, int ret),

[Severity: Low]
Should the unused crm_cache_vcd_votes and crm_switch_channel tracepoints be
removed?  Because crm.c defines CREATE_TRACE_POINTS, both are exposed in
tracefs under events/crm/ even though neither is ever called.  crm.c also
carries dead scaffolding: struct crm_drv_top.list, the unused u32 ch
parameter in crm_get_offset(), and #include <linux/iopoll.h>.

> diff --git a/include/soc/qcom/crm.h b/include/soc/qcom/crm.h
> new file mode 100644
> index 0000000000000..f62d83ba068f9
> --- /dev/null
> +++ b/include/soc/qcom/crm.h

[ ... ]

> +static inline struct device *crm_get(const struct device *dev)
> +{ return NULL; }

[Severity: Medium]
Should this !CONFIG_QCOM_CRM stub return ERR_PTR(-ENODEV) instead of NULL?
crm_get() is documented to return ERR_PTR() on failure, so callers checking
IS_ERR() will treat NULL as a valid CRM device handle when CONFIG_QCOM_CRM
is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D3
