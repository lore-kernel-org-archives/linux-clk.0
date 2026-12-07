Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609808;
	b=xA687DvCAPqKXaahrkLp3lSHmnHIEmA/znMRVyua1ul+YmZzsPqHd1mI58dSxv61szCl
	 Hh8LZa/oyiIKfo4lRxlxOx6lNE1xrlD3z5OuVYrzMmKNt0NDVe1FK+oKIcv1uRhcAoFOa
	 wUflRjv1RULduQxmNuuDIdIdmJBfEtEhDffDUYEPJKHDpPZZBFLSMsjVXaDGn0AXpdAZG
	 7lOpAMPA9nQkWyH2AEeN+tFXa1xu1WUBPZqmYGZp6552B1cbVQspJMwDyqERbyyJ0e8LK
	 HiEWeAbEt/PFjAOdQ0noY9lSQ6Lm0RlwSRoCO054mf+vFMIqxNejN8a3TeMjLvZDVKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=S1dHXYBQhv9tsrcebNC0Ded4mYVNnrEAod8yJsoTdgc=;
	b=L7kT/r9HbjrKoko6d7192/4rszn4K9JGUVM4oqlp97zJKCoP4mg3vv24O2ZR9mD91duV
	 GrQGmkEXXd9On4gwl2F/g8knGMX2NSpnUiWjs8qzgSRF9/5Neyg0qp/JkI8W1ny49R5Yg
	 c73Ikn3TXHQlZjK9/rg8urFZTFVGcjZ/NcaPgLYdHWz+LiyE/actUdlQHHRypDYzCo2VW
	 js0YTIz4g8VqkZWl5GTcWqSkwv2Acso8MPXMk9xcf+h0uyIw6CHOqiANO4ZBAjYvzaI5L
	 Nz0hN4oexppDsBQ6gXXG03iCuYisinHKCmx1/ho9BQBzWGjDC7ynx1G6Jp7DLHH5UEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJImBOCu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E39606A31F;
	Mon,  7 Dec 2026 02:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJImBOCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59531F00936;
	Mon,  7 Dec 2026 02:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609808;
	bh=S1dHXYBQhv9tsrcebNC0Ded4mYVNnrEAod8yJsoTdgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QJImBOCuvg4puo8iThXakfeSn4oNnSgRCXQmw2C1HQ1b3PjYHzr8VliPBY+oIukmo
	 4Zx765LHkbTFx/kgB/Gkx1uX2Uc3c8evwWJPUZwmQ2PQDYvDSQYEMyMmf4l1e81OLU
	 gdbM29aI+VOuKupJn6YwijYigKaRRhweM/v976g5SzIhzQyAs6x7JH+W9bRgLXY25I
	 s/89KlbXI9VN0EpSQI+wNkwJzDAVl2sKqe9QdcmdB+WV2QGmGkZDM1o6AzGx+rLwvn
	 mY+DFmtmVIV/gdb3DY8vN5fbJ1cscaScaWZAdhCkj+9dlQLbaMhGqqkN38fDO28Vnu
	 Dyn2FZygn3T4g==
Message-ID: <sashiko-outbox-253113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] clk: set sync_state callback for all clk
 providers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-5-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-5-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:16:47 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] driver core: link failure on genpd_sync_state() when
  PM_GENERIC_DOMAINS && !OF
- [High] clk: __clk_register() sync_state prematurely disables unlinked
  provider clocks
- [High] clk: per-device sync_state disables parent clocks with active
  child clocks
- [High] clk: UAF and -EACCES in clk_pm_runtime_get_all() after provider
  unbind
- [Medium] clk: driverless and post-bind clock devices never disable
  unused clocks
- [Medium] clk: per-provider sync_state repeatedly resumes all RPM clk
  providers
- [Medium] clk: unlocked race on shared dev->driver->sync_state in
  __clk_register()
- [Medium] clk: post-probe clk registrations miss sync_state and
  late_initcall sweep
- [Medium] clk: driverless device clocks skipped by both late_initcall
  and sync_state
- [Low] clk: declare clk_sync_state() under CONFIG_COMMON_CLK with stub
--

commit 363603c11cda30da43c32b56db5de5de597958a5
Author: Brian Masney <bmasney@redhat.com>

clk: set sync_state callback for all clk providers

This commit installs dev_shared_sync_state() as the driver sync_state
callback in __clk_register() for all clock providers with a bound driver.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 2b983fcda3d6c..574a2609a5f7d 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -4556,8 +4556,12 @@ __clk_register(struct device *dev, struct device_n=
ode *np, struct clk_hw *hw)
>  	core->dev =3D dev;
>  	clk_pm_runtime_init(core);
>  	core->of_node =3D np;
> -	if (dev && dev->driver)
> +	if (dev && dev->driver) {
>  		core->owner =3D dev->driver->owner;
> +		if (dev_set_drv_sync_state(dev, dev_shared_sync_state))

[Severity: High]
Does referencing dev_shared_sync_state() here cause a vmlinux link failure
when CONFIG_PM_GENERIC_DOMAINS=3Dy and CONFIG_OF=3Dn?

In drivers/base/core.c, dev_shared_sync_state() calls genpd_sync_state()
under IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS), and include/linux/pm_domain.h
declares it under CONFIG_PM_GENERIC_DOMAINS.  However, drivers/pmdomain/cor=
e.c
defines and exports genpd_sync_state() inside CONFIG_PM_GENERIC_DOMAINS_OF,
which depends on PM_GENERIC_DOMAINS && OF.

On non-OF configurations that select PM_GENERIC_DOMAINS (such as x86_64
builds with CONFIG_DRM_AMD_ISP), this fails to link with an undefined
reference to genpd_sync_state.  This was introduced earlier in the series in
commits "pmdomain: core: export genpd_sync_state()" and "driver: core: add
dev_shared_sync_state()".

[Severity: High]
Can unconditionally installing dev_shared_sync_state() prematurely disable
clocks on providers that have no fw_devlink consumer links on dev?

device_add() only calls fw_devlink_link_device(dev) when dev->fwnode &&
!dev->fwnode->dev.  Child or synthetic clock providers whose parent already
owns fwnode->dev (such as rockchip_clk_register_gate_link() with
of_node_reused =3D true, mtk_clk_pdev_probe(), or MFD PMIC drivers like
rk808_clkout_probe()) and non-OF/ACPI drivers like tps68470_clk_probe() have
an empty dev->links.consumers list.

Once defer_sync_state_count drops to zero at late_initcall,
device_links_driver_bound() runs dev_shared_sync_state() immediately at
late_initcall or at the end of module probe, gating off active clocks before
consumers probe.

For child devices reusing their parent's of_node, dev_shared_sync_state()
also calls genpd_sync_state() -> of_genpd_sync_state(dev->of_node), which
matches genpd->provider by device_node and prematurely powers off the
parent's power domains.

[Severity: High]
Can per-device sync_state disable and unprepare parent clocks while child
clocks owned by another unsynced provider are still enabled in hardware?

clk_disable_unused_subtree() and clk_unprepare_unused_subtree() skip any
child where clk_core_skip_unused(child, dev) is true, then disable and
unprepare the parent anyway without checking if skipped descendants remain
active.

This breaks mixed-owner hierarchies such as a deviceless parent feeding a
device-backed child at late_initcall_sync, cascaded providers where a
downstream provider's link to its parent becomes DL_STATE_ACTIVE as soon as
the downstream provider probes, or RK3588 GATE_LINK clocks like hclk_nvm
sitting between NULL-dev parents and NULL-dev children.  Shutting off the
parent underneath active children cuts off bootloader-initialized pipelines
and violates child-before-parent clock shutdown order.

[Severity: High]
Can runtime clk_sync_state() invocations trigger a use-after-free on
core->dev or fail with -EACCES in clk_pm_runtime_get_all() after a runtime
PM clock provider is unbound?

clk_unregister() removes core from clk_hashtable and its parent list, but
leaves core->rpm_node linked on the global clk_rpm_list until __clk_release=
()
runs on the final clk_put():

CPU0                           CPU1
clk_unregister(clk)
  /* rpm_node stays linked */
device_unregister(dev)
  kfree(dev)
                               dev_shared_sync_state(other_dev)
                                 ...
                                 clk_pm_runtime_get_all()
                                   pm_runtime_resume_and_get(core->dev)
                                     <-- use-after-free

Even if the unbound provider device is not freed (or during remove() after
pm_runtime_disable()), rpm_resume() returns -EACCES and aborts
clk_pm_runtime_get_all(), breaking unused-clock disabling for all other clo=
ck
providers.

[Severity: Medium]
Is dev_set_drv_sync_state() racing with concurrent readers and writers of
the shared dev->driver->sync_state pointer?

__clk_register() mutates dev->driver->sync_state via plain loads and stores
without a driver-wide lock, while sibling devices or fw_devlink paths read
it concurrently under different locks (and callers like
wcd934x_register_mclk_output() register clocks on an already-bound parent
without holding device_lock()):

CPU0                           CPU1
really_probe(dev0)
  __clk_register(dev0, ...)
    dev_set_drv_sync_state()
      drv->sync_state =3D fn
                               device_links_flush_sync_list()
                                 dev_sync_state(dev1)
                                   if (drv->sync_state)
                                     drv->sync_state(dev1) <-- data race

Two concurrent dev_set_drv_sync_state() callers can also both observe NULL
and overwrite each other; while commit "pmdomain: core: use
dev_shared_sync_state instead of genpd_sync_state" unifies the callback
later in the series, the unlocked plain load/store race remains.  Using
try_cmpxchg() in dev_set_drv_sync_state() and READ_ONCE() in
dev_has_sync_state() and dev_sync_state() would avoid this.

[Severity: Medium]
Will running dev_shared_sync_state() on every clock provider cause repeated
system-wide runtime PM resume/suspend cycles across all unrelated clock
controllers?

Each provider's clk_sync_state() calls __clk_disable_unused() ->
clk_pm_runtime_get_all() and clk_pm_runtime_put_all(), which synchronously
resume and suspend every entry on the global clk_rpm_list and perform four
full clock-tree walks while holding clk_rpm_list_lock and prepare_lock.

On platforms with many runtime PM clock provider devices (such as 22
rockchip-gate-link-clk devices on RK3588), every provider sync_state wakes
idle clock controllers and power domains system-wide and stalls concurrent
clock operations.  dev_shared_sync_state() also scans global icc_providers
and gpd_list for every clock-only provider.

[Severity: Medium]
Are unused clocks registered on driverless devices or during post-bind
callbacks left enabled forever?

In commit "clk: implement sync_state support", clk_core_skip_unused() skips
every clock with a non-NULL core->dev during late_initcall_sync.  However,
__clk_register() cannot install sync_state when dev->driver is NULL (as in
imx8mp_hsio_blk_ctrl_probe() or ve_spc_clk_register()), and setting it after
driver_bound() (as in sun4i_hdmi_bind()) is too late for the driver core to
queue sync_state, leaving bootloader-enabled unused clocks on indefinitely.

[Severity: Medium]
When a driver registers clocks after probe() returns, does __clk_register()
miss both state_synced sysfs creation and sync_state queuing?

really_probe() checks dev_has_sync_state(dev) once right after
call_driver_probe() returns to create dev_attr_state_synced and queue the
device in device_links_driver_bound().  Drivers that register clocks later
in component_ops.bind() (such as sun4i_tcon_bind() and vc4_dsi_bind()) or on
an already-bound parent (such as wcd934x_register_mclk_output()) never get
state_synced or sync_state(), while late_initcall_sync skips them because
core->dev is non-NULL.

[Severity: Medium]
Does registering clocks on a driverless virtual genpd device leave them
skipped by both late_initcall_sync and the parent device's sync_state()?

imx8mp_hsio_blk_ctrl_probe() registers hsio_pll on bc->bus_power_dev, a
virtual device on genpd_bus_type with no bound driver and no bus->sync_stat=
e.
When the parent bc->dev later runs dev_shared_sync_state(),
clk_core_skip_unused() skips hsio_pll because core->dev !=3D bc->dev, while
late_initcall_sync skips it because core->dev is non-NULL.  Checking
dev_has_sync_state(core->dev) in clk_core_skip_unused() would let
late_initcall_sync handle these clocks.

> +			dev_dbg(dev,
> +				"already has a sync_state callback; it must call clk_sync_state() to=
 disable unused clocks\n");

[Severity: Low]
Will drivers that follow this message and call clk_sync_state() fail to
build or link when CONFIG_COMMON_CLK is disabled?

drivers/clk/clk.c is only built when CONFIG_COMMON_CLK=3Dy, but
include/linux/clk.h declares clk_sync_state() under CONFIG_HAVE_CLK without
a static inline no-op stub when disabled.  Moving the declaration under
CONFIG_COMMON_CLK with an inline stub in the #else branch would match the
rest of include/linux/clk.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D5
