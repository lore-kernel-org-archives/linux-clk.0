Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609967;
	b=YfWGX4NbCpvoVhQcAUstBdlfS2oTZYwvHt2QIZJF4YMO5d6aSBFwkIIqWvmNmlby3R+m
	 ZOiF+7PINL6U49Y+6gpTrO3VH+f9zciviXUIzLqZM/Dtsg8AZWgO6SKdxiUHwtvPl21z6
	 EoCaZ5UX0eoJzVzkgD9Bi54AtHFPRJzL1A2scLj0RxhR0UdHuqMLYqXZ6fIedaHHVYnbB
	 g1AoYayF9lWtW6uMvx5tPRoE0ES1rwysEnieztA9teeromtgQLHAY0ro0dv2kd9TVx5s4
	 N6Rh0LfrQs6ArLZwn5sE1dLqCHGfXwzbesZ93hW1X0WeFYCuzNygu92lkt0Zp9Go5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Kvw4NK0UL2w/O/brovgxwCboZDGOJZe0HzyiskwLI1c=;
	b=bV24kDj+RgMsGuwwIOCO3Bg+cwhrA1nhS1blLDuZIq7GDCuQJkJXwEkfIJlRO2o/5jb7
	 PxlvcepPLFe+jml0FqAbgBrPokZmIkq7kXghBej3eRUbaLk1xgouwkOZ95/PWDkdt6Ipz
	 eFtTOOBC3+gdQfL0r/FzP6mj28lKHxpOcIEZlpT1JB9lYOVALVPaFEw+GYKynY9S0dkGy
	 x5ndM9hmb4DOW+CNlcbiX3JrHIrrZYLpAITvcZ5iCxYvRrZueWAJ04tKwscKicO63J0Iz
	 F5meAZBjlt1nitJJ3HD36CKpkh+Okfwr6f5NT90Z0Wnj5HeV9ladLHoAXwYhMZZH5yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9CoGem3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3DA606A31F;
	Mon,  7 Dec 2026 02:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9CoGem3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFBF41F0093B;
	Mon,  7 Dec 2026 02:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609966;
	bh=Kvw4NK0UL2w/O/brovgxwCboZDGOJZe0HzyiskwLI1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h9CoGem3kPBaD6Q4UBMDcq0zfNwj20fY5OFhz9J13q1wWxBTdzUxqviUzy2RDZhpG
	 xE880tiiLXhiFg2yKaCQokGPmlxjy0Q2cezNhUIXV676h38z05GNujTt9E0Lvn3u6J
	 biA2UVLba1UHh7y7WDxlzCjEPRjSrWgDf84E7GF9rPzY4md79qhFSZNg9LuuhfRj6f
	 Td2/aWnM4JXFwFqyXeiTA9OokGPYSVfiC/ZwugcO9gtxv3dFncIpV9ARBevpCWlQBa
	 Wp1nhR6Lhhp9SA7jPAn/BgZTbV0Un1cPzRqsZmLf2iSHDilvVBnv+/fqzrQdOEVcZ2
	 O1Gyz0A0sljUw==
Message-ID: <sashiko-outbox-253114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] interconnect: configure all providers to use
 dev_shared_sync_state()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:19:26 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] interconnect: icc_provider_register() forces sync_state on
  opt-out drivers
- [High] interconnect: icc_provider_register() mutates already-bound
  parent sync_state
- [Medium] interconnect: data race on drv->sync_state via
  dev_set_drv_sync_state()
- [Medium] interconnect: unlocked dev->driver access in
  dev_set_drv_sync_state()
--

commit 35bb06a0edb4bad8ad75d546034bafe17c21c800
Author: Brian Masney <bmasney@redhat.com>

interconnect: configure all providers to use dev_shared_sync_state()

This commit configures interconnect providers in icc_provider_register() to
use dev_shared_sync_state() as their driver sync_state callback when no
callback is already installed.

> diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
> index 88b9f5552587e..ac719026edc90 100644
> --- a/drivers/interconnect/core.c
> +++ b/drivers/interconnect/core.c
> @@ -1203,6 +1203,10 @@ int icc_provider_register(struct icc_provider *pro=
vider)
>  	list_add_tail(&provider->provider_list, &icc_providers);
>  	mutex_unlock(&icc_lock);
> =20
> +	if (dev_set_drv_sync_state(provider->dev, dev_shared_sync_state))
> +		dev_dbg(provider->dev,
> +			"already has a sync_state callback; it must call icc_sync_state()\n");
> +
>  	dev_dbg(provider->dev, "interconnect provider registered\n");
> =20
>  	return 0;

[Severity: High]
Does this regress Qualcomm interconnect drivers that intentionally omitted
.sync_state?

icc_node_add() keeps boot bandwidth floors in init_avg and init_peak until
icc_sync_state() clears them to zero.  Several existing drivers rely on
sync_state remaining unset because they lack keepalive protection or
complete DT consumers: for example, drivers/interconnect/qcom/qdu1000.c
sets .keepalive on none of its BCMs (including MC0 for DDR), so clearing
the boot floor causes bcm_aggregate() to commit zero votes to RPMh.

Similarly, drivers/interconnect/qcom/msm8916.c (as well as msm8953,
sdm660, and qcs404) leaves .keep_alive unset on critical buses such as
msm8916_bimc with no DT consumers, so qcom_icc_set() votes 0 kHz to RPM,
and sm8150 had .sync_state explicitly removed in b95b668eaaa2
("interconnect: qcom: icc-rpmh: Add BCMs to commit list in pre_aggregate").
Dropping core bus and DRAM votes to zero risks losing bus access and
hanging during boot.

[Severity: High]
Can dev_set_drv_sync_state() be called safely here when provider->dev is
an already-bound parent device?

Both imx_icc_register() and exynos_generic_icc_probe() set provider->dev
to their parent devfreq device (imx-bus and exynos-bus).  Because
drivers/devfreq/ initializes before drivers/interconnect/, the parent
binds while parent->driver->sync_state is still NULL.

As a result, really_probe() skips creating state_synced and
__device_links_supplier_defer_sync() skips queueing the parent.  Setting
sync_state later from the child probe never delivers it when no unbound
consumers remain, leaving synced_state false (Exynos pinned at INT_MAX).

On Exynos, once one child sets exynos_bus_platdrv.driver.sync_state, a
sibling bus can also run dev_shared_sync_state() before a deferred child
registers, causing icc_sync_state() to drop it.  On i.MX, mutating
imx_bus_platdrv.driver.sync_state also affects non-interconnect siblings.

[Severity: Medium]
Does calling dev_set_drv_sync_state() here introduce a data race on
dev->driver->sync_state?

dev_set_drv_sync_state() performs an unlocked plain store to the shared
struct device_driver::sync_state, while driver-core helpers read it with
plain loads without holding device_lock(provider->dev):

CPU0                              CPU1
icc_provider_register()           deferred_probe_timeout_work_func()
  dev_set_drv_sync_state()          fw_devlink_probing_done()
    dev->driver->sync_state =3D fn;     fw_devlink_dev_sync_state()
    <-- plain store                     dev_has_sync_state(sup)
                                          if (drv && drv->sync_state)
                                          <-- concurrent plain load

Sibling devices sharing one device_driver can also race in dev_sync_state(),
which loads dev->driver->sync_state twice before invoking it.  Using
READ_ONCE()/WRITE_ONCE() (or cmpxchg()) across dev_set_drv_sync_state(),
dev_has_sync_state(), and dev_sync_state() would avoid this data race.

[Severity: Medium]
Can dev_set_drv_sync_state() dereference a NULL or freed parent->driver
during concurrent parent unbind?

When imx_icc_register() or exynos_generic_icc_probe() passes the parent
devfreq device as provider->dev, device_lock(parent) is not held.  Both
parents unregister the child icc_pdev only in devfreq_dev_release(), which
can be delayed past devres_release_all() if &devfreq->dev stays pinned:

CPU0 (parent unbind)              CPU1 (child probe)
device_unbind_cleanup(parent)     imx_icc_register()
  devres_release_all(parent)        icc_provider_register()
    devfreq_remove_device()           dev_set_drv_sync_state(parent, ...)
      /* release deferred */            if (!dev || !dev->driver)
  device_set_driver(parent, NULL)       if (dev->driver->sync_state ...)
                                          <-- NULL deref / use-after-free

Because dev_set_drv_sync_state() reloads dev->driver multiple times
without READ_ONCE() or device_lock(dev), a concurrent unbind or module
unload can cause a NULL pointer dereference or use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D8
