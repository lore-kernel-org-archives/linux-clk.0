Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216931;
	b=PoVplQOyE4KE6iz85pjtc6XzBk7G8rVAJVO1XHuRDU9nF8bDh2MNm6GHDvOD2WEdZ+NX
	 KXGLWJH7l+laR13953Er9WVxjbl2hyXqnl6GBZQIvhX6rU1IEiiBl/LTiFronIuQ7Qdzl
	 Ej5fCCqWCW2jZu+qHcB0atNecdFh9Zu7xa1NFSNGYTL+o27wvpUkB5LhRCBbvQ33Ne7Jg
	 QrxffS+MMLhjz0FASYpFjqcAHhohwr8LA/h11noVzGBywGv0oOULycy26tdj+a63eyqhV
	 tG0Q6gjteiFAnk53YMOCKpojpgbsUPfV4/N762tsYKzvACrqDHIMSmcmBrFSEUd9ppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=no6kbwrLO2bGy6x6Toc7WU20URArYwnDlY0rwgqvJ98=;
	b=T6bG9h4qPeaEFaFuK43XjDkCf8Gm3bSDagCU4xBTqK4XuiTHwJnVQQCz8O2fXWOAYCfz
	 kUom06gFwWj6b23I1dQwGXQmaa6S9qvhCcfHtmgR+uuLGYZCHOJTbEtVtS/gAUCHDpW+d
	 2FX5XLS5YYMVzFdo2+p9N6QZ+4wmeGCTktSeTOf6M8AI3B/3C+YhOQud7JYAJEVo4bIVY
	 iVxX3xpLbnS9KF3a0cpjdtqtk+V0tzNenfQHAwuCVKpxRtI6RauAwk1JO3ZUxSNZxWB6H
	 QgTJFPU0KN+fGKl/zXJ82dnExunmMAme6qXX+XwZaVRHhBcnfA6CZ+7bGj+rGHDqyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM6CjDr4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B56606A31A;
	Fri, 25 Dec 2026 16:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM6CjDr4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B12E1F000D9;
	Fri, 25 Dec 2026 16:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216930;
	bh=no6kbwrLO2bGy6x6Toc7WU20URArYwnDlY0rwgqvJ98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bM6CjDr40adudPIaKMhw1pQaeglVP5n3gBzijXLR3elJDxkJED4dVZxmjrNBH7ctU
	 Y6YPR9dmtx42EVAdMIvmhwnnjHtDdMzpcB6BMZ8GG/v6oPcqZ6dmHXMsTMMqsddSY/
	 YZiZDuN8qctLsTQuWLkcZFX0v8X/wHzw9zIYHDNQuo3zsCuXSCjqXu5PtrlX1es0d8
	 W+Sc31MvhZkg3x0yzfNBEAvxXB8wY5x/1DO8YKLVtplCHbAPUs5Q7w7t23cD9MBFZh
	 ngac47Sp+e/K7nujmJ88ruLmfwAUy3fAa3gsZVHCN8NfcZbAfUJl1BSxqopgU55+ew
	 KBHHSDrlzDLuw==
Message-ID: <sashiko-outbox-288344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/11] clk: qcom: common: Add support to register and
 control clocks using CRM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-8-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-8-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:42:08 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] clk: qcom: broken CRM probe ordering and ignored errors in
  qcom_cc_really_probe()
- [Medium] clk: qcom: clk-rcg2: memory leak of rcg->freq_tbl on
  unbind/re-probe
- [Medium] clk: qcom: clk-rcg2: runtime PM refcount leak on
  pm_runtime_get_sync() error
- [Medium] clk: qcom: vmlinux link failure on crm_get() when QCOM_CRM=3Dm
- [Medium] clk: qcom: ERR_PTR left in crm->crm_dev and unrolled
  init->ops on probe failure
- [Medium] clk: qcom: unpinned crm->crm_dev stored without device
  refcount or device link
- [Medium] soc: qcom: crm: lockless dev->driver_data publication race in
  crm_get()
- [Medium] clk: qcom: heap OOB read in clk_rcg2_crm_recalc_rate() via
  stale rcg->parked_cfg
- [Medium] soc: qcom: ERR_PTR dereference in get_crm_drv() when
  crm_get() fails
- [Low] clk: qcom: common: commit message misnames
  qcom_cc_register_crm_clks()
- [Low] clk: qcom: stale @regs kernel-doc member in struct clk_crm
--

commit 3c7c3979f54fcf0658f3455c4ae67831444625b2
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: common: Add support to register and control clocks using CRM

This commit adds helper macros for listing CRM clocks in a clock controller
and wires up qcom_cc_register_crm_clks() in qcom_cc_really_probe() to switch
those clocks to CRM ops when CRM is available.

> Add support for qcom_cc_register_cesta_clks() which takes

[Severity: Low]
This isn't a bug, but the commit message refers to
qcom_cc_register_cesta_clks() while the function added in
drivers/clk/qcom/common.c is named qcom_cc_register_crm_clks().

> diff --git a/drivers/clk/qcom/common.c b/drivers/clk/qcom/common.c
> index 5eb28393bf38f..9989410360e88 100644
> --- a/drivers/clk/qcom/common.c
> +++ b/drivers/clk/qcom/common.c

[ ... ]

> @@ -270,6 +272,42 @@ int qcom_cc_register_sleep_clk(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(qcom_cc_register_sleep_clk);
> =20
> +static void qcom_register_crm_clk(const struct crm_clk_data *data)
> +{
> +	struct clk_init_data *init =3D data->init;
> +
> +	switch (data->flags) {
> +	case CRM_PLL:
> +		init->ops =3D &clk_alpha_pll_crm_ops;
> +		break;
> +	case CRM_RCG_CRMB:
> +		init->ops =3D &clk_rcg2_crmb_ops;
> +		break;

[Severity: Medium]
Does wiring up clk_rcg2_crmb_ops leak rcg->freq_tbl on driver unbind or
re-probe?

On the first clk_rcg2_crm_determine_rate() call,
clk_rcg2_crm_populate_freq_table() in drivers/clk/qcom/clk-rcg2.c allocates
rcg->freq_tbl with unmanaged kcalloc(), even though
clk_rcg2_crm_determine_rate() already has the device from clk_hw_get_dev().
Nothing frees rcg->freq_tbl on teardown, and clk_rcg2_crm_init() overwrites
rcg->freq_tbl with NULL on re-probe.  Using devm_kcalloc() would tie the
table lifetime to the clock controller device.

[Severity: Medium]
Can clk_rcg2_crm_determine_rate() leak a runtime PM reference when
pm_runtime_get_sync() fails?

When populating rcg->freq_tbl lazily, clk_rcg2_crm_determine_rate() calls
pm_runtime_get_sync(dev) and returns immediately if ret < 0.  Because
pm_runtime_get_sync() increments usage_count even on failure, the clock
controller device and its power domain can never runtime suspend afterward.
Switching to pm_runtime_resume_and_get(dev) would avoid the leak.

> +	default:
> +		pr_err("Invalid CRM flag for %s\n", init->name);
> +		break;
> +	}
> +}
> +
> +static int qcom_cc_register_crm_clks(struct device *dev, struct clk_crm =
*crm,
> +				     const struct crm_clk_data *clks, size_t len)
> +{
> +	int i;
> +
> +	crm->crm_dev =3D crm_get(dev);
> +	if (IS_ERR(crm->crm_dev))
> +		return PTR_ERR(crm->crm_dev);
> +
> +	if (crm->crm_dev && crm->max_perf_ol) {
> +		for (i =3D 0; i < len; i++)
> +			qcom_register_crm_clk(&clks[i]);
> +
> +		return 0;
> +	}
> +
> +	return -EOPNOTSUPP;
> +}

[Severity: Medium]
Does calling crm_get() directly here break linking vmlinux when
CONFIG_COMMON_CLK_QCOM=3Dy and CONFIG_QCOM_CRM=3Dm?

COMMON_CLK_QCOM in drivers/clk/qcom/Kconfig has no dependency on
QCOM_CRM || !QCOM_CRM, and include/soc/qcom/crm.h guards the crm_get()
declaration with IS_ENABLED(CONFIG_QCOM_CRM) instead of
IS_REACHABLE(CONFIG_QCOM_CRM).  Built-in clk-qcom.o will then emit an
undefined reference to crm_get() exported by crm.ko.

[Severity: Medium]
Can crm_get() failure leave an ERR_PTR in static crm->crm_dev alongside
unrolled init->ops?

qcom_cc_register_crm_clks() stores crm_get(dev) directly into crm->crm_dev
before checking IS_ERR(), and qcom_register_crm_clk() mutates static
clk_init_data.ops in place with no rollback if a later step in
qcom_cc_really_probe() fails or the driver unbinds.  If a re-probe then
fails crm_get(), qcom_cc_really_probe() ignores the error and registers the
clocks with the stale clk_rcg2_crmb_ops, so clk_rcg2_vote_bw() passes the
ERR_PTR to crm_write_bw_vote() -> get_crm_drv() and crashes in
dev_get_drvdata().

[Severity: Medium]
Is crm->crm_dev stored without a device reference or supplier-consumer link?

crm_get() in drivers/soc/qcom/crm.c calls put_device(&pdev->dev) before
returning crm->dev, and qcom_cc_register_crm_clks() saves that unpinned
pointer for the lifetime of the clocks without taking a reference or adding
a device link.  If the CRM platform device is unregistered while the clock
controller stays bound, later crm_read_lut() or crm_write_bw_vote() calls
use-after-free crm->crm_dev and its drvdata.

[Severity: Medium]
Is there a data race between crm_probe() publishing driver_data and a
concurrent crm_get()?

CPU0                              CPU1
crm_probe()
  crm_probe_get_irqs()
    alloc vcd->sw_votes
    init_waitqueue_head(...)
  dev_set_drvdata(dev, crm)
                                  crm_get()
                                    platform_get_drvdata(pdev)
                                  ...
                                  crm_send_cmd()  <-- stale sw_votes/wait

crm_probe() initializes vcd->sw_votes and waitqueues in crm_probe_get_irqs()
followed only by writel_relaxed(), then publishes crm with a plain
dev_set_drvdata().  crm_get() reads platform_get_drvdata(pdev) without
device_lock(&pdev->dev) or smp_load_acquire(), so on ARM64 CPU1 can observe
a non-NULL crm before the sw_votes and waitqueue stores are visible and hit
a NULL pointer dereference or corrupted waitqueue in crm_send_cmd().

[Severity: Medium]
Does get_crm_drv() in drivers/soc/qcom/crm.c dereference an ERR_PTR when
crm_get() fails?

Unlike sibling crm_read_lut(), which checks IS_ERR_OR_NULL(dev),
get_crm_drv() only checks !dev before calling dev_get_drvdata(dev).  When
an ERR_PTR stored in crm->crm_dev after a failed crm_get() reaches
crm_write_bw_vote() -> get_crm_drv(), dev_get_drvdata() crashes on the
invalid pointer.

[ ... ]

> @@ -503,6 +541,16 @@ int qcom_cc_really_probe(struct device *dev,
>  			goto put_rpm;
>  	}
> =20
> +	if (desc->driver_data &&
> +	    desc->driver_data->crm) {
> +		ret =3D qcom_cc_register_crm_clks(dev, desc->driver_data->crm,
> +						desc->driver_data->crm_clks,
> +						desc->driver_data->num_crm_clks);
> +		if (ret)
> +			dev_err_probe(dev, ret,
> +					"Failed to register clocks with CRM, ret: %d\n", ret);
> +	}
> +
>  	cc->rclks =3D rclks;
>  	cc->num_rclks =3D num_clks;

[Severity: High]
Does discarding the error from qcom_cc_register_crm_clks() break CRM clock
control whenever the clock controller probes before crm_driver?

crm_driver and clock controllers such as dispcc-sm8750 register at the same
module_platform_driver() initcall level with no fw_devlink ordering for
qcom,crm.  In drivers/soc/qcom/crm.c, crm_get() returns -EINVAL or -ENODEV
instead of -EPROBE_DEFER when crm_driver has not bound yet (and crm_probe()
returns -ENODEV without recording a disabled state when CRM_ENABLE is 0),
and qcom_cc_really_probe() ignores ret altogether, permanently registering
direct-MMIO PLL and RCG ops for CESTA-owned clocks.

In addition, dev_err_probe() is called without returning ret and duplicates
ret in the format string.  When CONFIG_QCOM_CRM=3Dn or DT omits qcom,crm,
qcom_cc_register_crm_clks() returns -EOPNOTSUPP or -ENODEV and logs a
spurious error on every normal boot.

[Severity: Medium]
Can falling back to clk_rcg2_shared_ops on a failed CRM probe cause a heap
out-of-bounds read in clk_rcg2_crm_recalc_rate() on a later probe?

When qcom_cc_register_crm_clks() fails on the first probe,
qcom_cc_really_probe() registers the RCG with clk_rcg2_shared_ops, and
clk_rcg2_shared_init() -> clk_rcg2_shared_disable() stores raw hardware
CFG_REG bits into rcg->parked_cfg.  On a subsequent probe once CRM is
available, clk_rcg2_crm_init() clears rcg->freq_tbl but does not reset
rcg->parked_cfg to 0, so after clk_rcg2_crm_determine_rate() allocates
rcg->freq_tbl, clk_rcg2_crm_recalc_rate() indexes
rcg->freq_tbl[rcg->parked_cfg] with the stale register value.

> diff --git a/drivers/clk/qcom/common.h b/drivers/clk/qcom/common.h
> index 046644f584356..6f935c64f92b9 100644
> --- a/drivers/clk/qcom/common.h
> +++ b/drivers/clk/qcom/common.h

[ ... ]

> @@ -84,6 +87,22 @@ struct clk_crm {
>  	u8 client_idx;
>  };

[Severity: Low]
This isn't a bug, but the kernel-doc comment above struct clk_crm still
documents @regs, which does not exist in the struct and causes a W=3D1
kernel-doc warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D8
