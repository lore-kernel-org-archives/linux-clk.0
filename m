Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609967;
	b=4sMF0qNTOXuQuWfJfqn575QxGjLUmqDbZTVzcc+qGGYboboPUDlwXoIAjHE2WvSO07+i
	 whxt5k6ijymaqoEklpsyIoeiPwpElXzZpHPCXrAQOsKMyy6uktlYEGBnTkf6WEjiv09I2
	 uJkcHlQNPEayiXfAuRiuHapvBA9vMcZxm++o3MaB2NQL2Miq32XjeuyLoip7W6PHR9Dzd
	 ULNrerW1kjIKitJwPHB7WTG3AMHYacyWEzr15QDe8eXzRWwiL3gGcATezIHlZDUzJfLoW
	 NjujfzAhl3HZ0R5IZvUCV9KD+HUIcEnm3gw+NgcTADtDSVsr6VmreRnwz+Xq6vrMKyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1H0zAbAuU+SUILbXvEiLqkgvtuH9Wfj0b0MaLOKyZH8=;
	b=SA4yqUUxTyvkmLulxRgBFlyK3Cuao8JrRXkh7S6n+NBi8WBlxuyHM9Lq3/kdTCe4rn0R
	 Umm6D3xW6po5x6XR9S4DAizUEHchvSRz/PzJ3SMt+lE82AhTx300Tpd6IKqWn9AHcXSXz
	 C7xdrdFA7+ERG+sB59/wKyX1AGejX/b9HgxpeOmHGX/b61C2to2fbAiBdywQrqeTwrkZN
	 XjH9gfhl1ljYA5AdQIMldbZhbd1v/VPHTQhOcaTdgsUgH1o8PMv75Z5Ib1JzBheC/obua
	 tzCJ/XfIMn/oYCIJ5ap3FrHohF5JE0cwa3Chm+nHhBIZzgvaw8uSzwttFC4lkFjIuiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyfvXzaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00B2606A31F;
	Mon,  7 Dec 2026 02:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyfvXzaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633DE1F00936;
	Mon,  7 Dec 2026 02:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609967;
	bh=1H0zAbAuU+SUILbXvEiLqkgvtuH9Wfj0b0MaLOKyZH8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gyfvXzaCgaxRvJBmDy9fu0wkvb5bJLY1Y158hBc7w977EIAYkHAEndlT7nnFIVn1F
	 s0BxobOFjYakkP+Lf5bc6gc2tQ+S1pTMjgJedBUNmC0X9LBiEB7ElI4ZIQ84/g+T+c
	 VX/6x2gmTqZUSa7CrZ7f3SZgzlMousBj2Y9cG8OAHqrwz0G2MAkdH4df7i/Y7xl4yk
	 BfF2YQT7UR0k89j2NJB3WFdx4T1bfhBoVHvZGwetfbPNDVE3Z1aAub+lOmIA9Wroi3
	 0pbf1tW3/LWrmrEqWsE1WfHqgaf9qZA/TO1+OcAbJhmXHv8OhE3j4ZPspRBHmBY1hW
	 +TjMKtCaDNkUQ==
Message-ID: <sashiko-outbox-253115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:19:27 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] clk: premature parent clock disable when child clocks on other
  devices skip
- [High] clk: CLK_OPS_PARENT_ENABLE disables unsynced cross-device
  parent clocks
- [High] clk: unused clocks on driverless or pre-bind devices are never
  disabled
- [High] clk: clk_pm_runtime_get_all() in clk_sync_state() causes PM
  storms and aborts
- [High] clk: strict core->dev matching breaks sync_state for MFD child
  clock drivers
- [High] clk: unconditional sync_state deferral prematurely gates
  non-fw_devlink clocks
- [Medium] clk: repeated full-tree scans under prepare_lock in
  clk_sync_state()
- [Medium] clk: clk_sync_state() declared under CONFIG_HAVE_CLK without
  stubs
--

commit f6aeaefdce318bd250a127e2224f33ac06ea2386
Author: Brian Masney <bmasney@redhat.com>

clk: implement sync_state support

This commit splits unused clock disabling into a late_initcall_sync pass
for clocks without a struct device and a per-device clk_sync_state() pass
invoked once a clock provider's consumers have probed.

Link: https://www.youtube.com/watch?v=3DtXYzM8yLIQA
Link: https://lore.kernel.org/all/20210407034456.516204-1-saravanak@google.=
com/
Link: https://lore.kernel.org/all/20221227204528.1899863-1-abel.vesa@linaro=
.org/

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4d2cc86bfbeb6..2b983fcda3d6c 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -1513,14 +1513,39 @@ static void clk_core_disable_unprepare(struct clk=
_core *core)
>  	clk_core_unprepare_lock(core);
>  }
> =20
> -static void __init clk_unprepare_unused_subtree(struct clk_core *core)
> +/*
> + * Returns true if @core should be skipped during an unused-clock sweep =
for
> + * @dev.  When @dev is NULL the sweep is the global late_initcall pass; =
when
> + * @dev is non-NULL the sweep is a per-device sync_state pass.
> + */
> +static bool clk_core_skip_unused(struct clk_core *core, struct device *d=
ev)
> +{
> +	/*
> +	 * At late_initcall, skip clocks that belong to a device =E2=80=94 they=
 will be
> +	 * handled at sync_state time.
> +	 */
> +	if (!dev && core->dev)
> +		return true;

[Severity: High]
As reported by Sverdlin, Alexander on v1 [1], does skipping every clock
with a non-NULL core->dev leak unused clocks registered on driverless or
unbound devices?

For example, pcf8563_clkout_register_clk() registers its clock against
&pcf8563->rtc->dev, a class device whose dev->driver is permanently NULL.
Because sync_state is never installed or invoked for unbound devices,
those unused clocks will never be disabled.  The kernel-doc for
clk_sync_state() in include/linux/clk.h also does not note this
bound-driver requirement.

[Severity: High]
Can unconditionally moving all core->dev !=3D NULL clocks to sync_state
prematurely disable clocks on providers that have no fw_devlink consumer
links?

ACPI/clkdev providers (such as clk-tps68470 and clk-pmc-atom) and all
providers under fw_devlink=3Doff have an empty dev->links.consumers list.
For built-in providers, sync_state_resume_initcall() runs at
late_initcall before deferred_probe_initcall() flushes deferred
consumers; for modular or deferred providers, driver_bound() runs
device_links_driver_bound() and fires clk_sync_state() before
driver_deferred_probe_trigger() wakes waiting consumers.  In both cases,
boot-enabled clocks are gated before their consumers probe.

> +
> +	/* When called from sync_state, only process clocks for this device. */
> +	if (dev && core->dev !=3D dev)
> +		return true;

[Severity: High]
Does matching strictly on core->dev =3D=3D dev (here and in
clk_subtree_has_dev()) break MFD child clock drivers whose DT provider
node lives on dev->parent?

Drivers such as clk-rk808 register clocks against the MFD child platform
device after calling device_set_of_node_from_dev(dev, dev->parent),
which leaves fwnode and all fw_devlink consumer links attached to
dev->parent.  clk_sync_state(dev->parent) then sees no clocks, while the
child device has no consumer links and runs clk_sync_state() immediately
upon bind or at sync_state_resume_initcall(), gating boot-enabled clocks
before their consumers probe.

[ ... ]

> @@ -1546,7 +1572,10 @@ static void __init clk_disable_unused_subtree(stru=
ct clk_core *core)
>  	lockdep_assert_held(&prepare_lock);
> =20
>  	hlist_for_each_entry(child, &core->children, child_node)
> -		clk_disable_unused_subtree(child);
> +		clk_disable_unused_subtree(child, dev);
> +
> +	if (clk_core_skip_unused(core, dev))
> +		return;

[Severity: High]
Can clk_disable_unused_subtree() and clk_unprepare_unused_subtree()
disable and unprepare a parent clock while skipped child clocks owned by
another device are still enabled in hardware?

When clk_core_skip_unused(child, dev) skips a child, nothing tells the
parent that an unsynced or active descendant remains.  For example, when
a NULL-dev parent feeds a device-backed child (as in Rockchip CRU
parents feeding rk_clk_gate_link_register() children), the
late_initcall_sync pass skips the child and immediately disables the
parent.  The same happens across cascaded clock controller devices when
an upstream provider receives sync_state() as soon as the child provider
binds, before the child's consumers probe, defeating sync_state and
breaking child-before-parent gating order.

> =20
>  	if (core->flags & CLK_OPS_PARENT_ENABLE)
>  		clk_core_prepare_enable(core->parent);

[Severity: High]
Can CLK_OPS_PARENT_ENABLE disable and unprepare parent and ancestor
clocks owned by another provider whose sync_state() has not yet run?

If core->parent belongs to a different device and is enabled in hardware
by the bootloader with prepare_count and enable_count still 0 (for
example mm_config in drivers/clk/mediatek/clk-mt8196-disp0.c),
clk_core_prepare_enable(core->parent) followed by
clk_core_disable_unprepare(core->parent) transitions the ancestor chain
from 0 to 1 and back to 0.  That invokes ops->disable() and
ops->unprepare() on unsynced cross-device parents, bypassing both
clk_core_skip_unused() and CLK_IGNORE_UNUSED.

[ ... ]

> +static int __clk_disable_unused(struct device *dev)
>  {
>  	struct clk_core *core;
>  	int ret;
> =20
> +	/*
> +	 * dev_shared_sync_state() calls clk_sync_state() for every provider
> +	 * device, including ones that provide no clocks. Avoid the full sweep
> +	 * (which runtime resumes every clk provider) for those devices.
> +	 */
> +	if (dev && !clk_dev_has_clocks(dev))
> +		return 0;
> +
>  	if (clk_ignore_unused) {

[Severity: Medium]
Should clk_ignore_unused be checked before clk_dev_has_clocks(dev), and
can per-device clock tracking avoid repeated full-tree scans under
prepare_lock?

As written, every provider device invoking clk_sync_state() acquires
prepare_lock and walks clk_root_list and clk_orphan_list even when
clk_ignore_unused is set or when the device provides no clocks, and each
clock provider walks the entire global forest three times.  On systems
with hundreds of clocks and dozens of providers, this adds unnecessary
prepare_lock contention during boot and parallel module probing.

[ ... ]

>  	ret =3D clk_pm_runtime_get_all();
>  	if (ret)
>  		return ret;

[Severity: High]
Can calling clk_pm_runtime_get_all() on every clk_sync_state() cause
system-wide runtime PM storms, silent cleanup aborts, and stale
core->dev dereferences?

Each sync_state invocation holds clk_rpm_list_lock and synchronously
resumes and suspends every runtime-PM clock provider in the system
(including during the dev =3D=3D NULL late_initcall_sync pass, which skips
all device-backed clocks).  If any unrelated provider returns an error
from clk_pm_runtime_get() (for example -EACCES when
clk_imx8mp_audiomix_remove() disables runtime PM before devres
unregisters its clocks), __clk_disable_unused() aborts, clk_sync_state()
discards the error, and the device is already marked synced so its
unused clocks are never retried.  In addition, clk_unregister() leaves
clk->core on clk_rpm_list until __clk_release() runs without holding a
device reference, so dynamic clk_pm_runtime_get_all() calls at runtime
can touch a freed core->dev.

[ ... ]

> diff --git a/include/linux/clk.h b/include/linux/clk.h
> index db9cf184fd999..6da587c2462ac 100644
> --- a/include/linux/clk.h
> +++ b/include/linux/clk.h
> @@ -862,6 +862,20 @@ void devm_clk_put(struct device *dev, struct clk *cl=
k);
>   */
> =20
> =20
> +/**
> + * clk_sync_state - sync_state callback to disable unused clocks
> + * @dev: the clock provider device whose unused clocks should be disabled
> + *
> + * It is called by the driver core once all consumers of @dev have probe=
d,
> + * and disables any clocks belonging to @dev that are unused at that poi=
nt.
> + *
> + * If a clock provider doesn't have a sync_state callback, then the fram=
ework
> + * will set up clk_sync_state() on your driver's behalf. If your driver =
needs
> + * a sync_state callback, then that callback also needs to call
> + * clk_sync_state().
> + */
> +void clk_sync_state(struct device *dev);

[Severity: Medium]
Should clk_sync_state() be declared under #ifdef CONFIG_COMMON_CLK with
a static inline no-op stub for !CONFIG_COMMON_CLK?

drivers/clk/clk.c is built only when CONFIG_COMMON_CLK is enabled,
whereas this declaration sits inside #ifdef CONFIG_HAVE_CLK with no
stub.  Any driver calling clk_sync_state() as documented will fail to
compile when CONFIG_HAVE_CLK=3Dn (for example under COMPILE_TEST) and fail
to link when CONFIG_HAVE_LEGACY_CLK selects HAVE_CLK without COMMON_CLK.

[1] https://lore.kernel.org/r/10e75d2822a925c37dc28e8bc2d55c404f3f910f.came=
l@siemens.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D1
