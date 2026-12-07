Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609331;
	b=oIJhk7FwH4MGMunJe+10p1VGYxxY6DIEUJNeK5gHoSKYOY+qjVH32I8U3o+0HGPFvUE8
	 uMcWmdAPPcabqb6FTNzJ+wGHFZjd6fMTRW9pn9Nxd0jRUcX7SmcLaP3wnSVFSsE8zwZMO
	 cKLYHL28bj8Nf1wqBjF4+a2XhybikJZHUsyp3uYzgw1k7X/+YKR1sdEx1tlrJr5rSX4IH
	 UOOxtgR+IIYk1QKTxZPkmgTHOXxYpzhXXVrnku6Ixno7xAw2afdOF3BKJOlacVWLmF7io
	 aTL4HNERPf/unzX/RaUieWb1YkKf9b+dQpEgGSzKETUGZoCWc7FsKlGEWj+KWwpLcrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Bkw7VOIlEYitjBzEE6ZF3pvda7GWiRQJNxaRSZbkfeY=;
	b=nKIP4fRVFsKvduE7btxDbHjB/G/yzGHpP22PfGsk6jxnEkbj6uTE0AGyOeLX0E4VuxyE
	 fcrhqxx4WVpOKN4MNTpxnkNopOnDsHWed4NS/u98fRIC7o+FVIuVp0pkEZ8XQhvypeuP3
	 XKgfihHPTddyt+ndlSoDuRN0nT8TEzziGTEq+LO63blEVqj90aRTLFLLuxJpVksh3O80R
	 8IRA722nh24ucKC9z/ubXbh6hizhLt3pWnH8Vl06eDVAOdo1UcurNuPlYvO3QM3RoTBTH
	 XmdU+Wx1JThXXQDp+DgyWK6/jBasTDfdEl3MbRp6Vz0uonnvxRMrSQw3hBMhkVtCi6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MimKdpf6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8556E606A321;
	Mon,  7 Dec 2026 02:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MimKdpf6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A91B1F00936;
	Mon,  7 Dec 2026 02:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609331;
	bh=Bkw7VOIlEYitjBzEE6ZF3pvda7GWiRQJNxaRSZbkfeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MimKdpf6Rz0SV9ywC9RvqBcLxTOM/d2evWRGF+ESZhmMgOGFnTDlVIHW4wVH4tf9d
	 YpjheeCzZZ4ZAqaAYi62RjDx/QYJozLuPXNiC+n6e7sSkKbxtSj3CHzFoCvUsfoHfO
	 LSgaGALhGC4op0VX7qrgkx0mc1twv1fK0uSoCmeyCU6NdeU9xbgNnojnz0WnkdXZpj
	 5OsRtTz2Qx1ov99uJCjdHjtwoAAhFFzXV+rHTrm7KhohmtH8+ZlQeX1K0HDnS4+F+K
	 XM1uC8yR+mWCwC4d+U0WP4jah8XaH0oeSLkjKCGjboI+06zUGiS0KKQtc1fJrCSf4W
	 ijHTngM+tYmgA==
Message-ID: <sashiko-outbox-253105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/9] interconnect: allow sync_state to be called for
 any device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-3-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-3-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:08:47 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] interconnect: icc_sync_state() p->dev match skips child-device
  providers
--

commit f6e8638531a919e6696b507cc5d608e14fb5b03a
Author: Brian Masney <bmasney@redhat.com>

interconnect: allow sync_state to be called for any device

This commit updates icc_sync_state() to check whether the given device is a
registered interconnect provider before incrementing the synced provider
count, returning early otherwise.

> diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
> index 802f07e806d5a..88b9f5552587e 100644
> --- a/drivers/interconnect/core.c
> +++ b/drivers/interconnect/core.c
> @@ -1253,12 +1253,30 @@ void icc_sync_state(struct device *dev)
>  	struct icc_node *n;
>  	static int count;
> =20
> -	count++;
> +	mutex_lock(&icc_lock);
> =20
> -	if (count < providers_count)
> +	/*
> +	 * icc_sync_state() may be called for any device, including ones that
> +	 * are not interconnect providers. This happens when a device provides
> +	 * several kinds of resources (clocks, power domains, interconnects,
> +	 * ...) and a shared sync_state callback is used for all of them. Only
> +	 * count devices that are actually registered interconnect providers,
> +	 * otherwise unrelated devices would bump the counter and flip the
> +	 * interconnect framework into its synced state too early.
> +	 */
> +	list_for_each_entry(p, &icc_providers, provider_list)
> +		if (p->dev =3D=3D dev)
> +			goto found;
> +
> +	mutex_unlock(&icc_lock);
> +	return;

[Severity: High]
Does this p->dev =3D=3D dev check break interconnect providers registered f=
rom
child platform devices such as exynos-generic-icc and imx8mq-interconnect?

exynos_generic_icc_probe() and imx_icc_register() set provider->dev to the
parent devfreq device while .sync_state =3D icc_sync_state sits on the child
driver. When the driver core calls icc_sync_state() for the child device,
p->dev never matches dev, so synced_state never becomes true.

On Exynos4x12, provider->get_bw is unset so icc_node_add() initializes
init_avg and init_peak to INT_MAX. Because synced_state remains false,
those boot floors are never cleared and bus devfreq stays pinned at max.

Later commit "interconnect: configure all providers to use
dev_shared_sync_state()" does not avoid this regression either: by the time
icc_provider_register() sets sync_state on provider->dev, the parent devfreq
device has already bound and __device_links_supplier_defer_sync() skipped i=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D3
