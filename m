Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608741;
	b=Okn2K0huOsNZ2elwBBNGMbVPW3fXN/wYovPiPB32dZKLv8eGvdzcm6UFt04gRxXjrbS7
	 SieKH4k9XGMwL007O7mf6W55uQekui3KpTIXulF4H+RaJkkVHcGk2rF1wqryfWcr2vhph
	 uuurESFfXQyYevyivLUpRI2WmRu/PVglZ8vNxCoioppqrvKQNMMXMdcSuB++Ae0RuBW3k
	 QC/ATW/f86vHJKkJn3WK11ImObecnTQie4e2/tcgrGOBT41KcV8IR3onulwylRcbhBedk
	 sLL2vTDMSctDcVwhkkyffMun//YD48isJ04VzV2I04aRgU2UBLYrdyYyDPe+xT4DDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YyW8w7gQW0dtIXFjNUPovmBeQjsDrXX/BPg6M+GgjE0=;
	b=a7QDkh+vAHOBoZwrnwBtL94DVU7Z3nIJrK2ifu6aAxudmA5P9lIb/xBBmFH5uNkAKZxj
	 RaZ1u6DaXHo12jf/ld8y3dQ3/5+GW9f5uzJNZtRAS9sDWKtHuHzIusIMJcuMIPL85ia6W
	 0BFlYvfwir1FVNiJK0FNBaqMywCtkiz1TGCKB7X/VnOXTAKxPS5TitT46oiP7v6oBVN3u
	 7DLVl+05W0sbm8vatspdr4NGxmE/9RDUwwjfgWUyOXVxFV+Tzriigy4BKtW0OZoCOZSjh
	 v+Y0yUDerTq/HJcXfe5NOea2UXMVkh7JQXHtq2CUYrKcydFt8yvmH09GEQOa06HDfBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsAgY2Io;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E3B606A31F;
	Mon,  7 Dec 2026 01:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsAgY2Io
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD701F00A07;
	Mon,  7 Dec 2026 01:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608741;
	bh=YyW8w7gQW0dtIXFjNUPovmBeQjsDrXX/BPg6M+GgjE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jsAgY2Io0aKoYFY8PpBxOjg4465EY38FgQPnketGsa4p34CHbRCkmxSACfUF/5tJ7
	 7D6aNeRP5JPnDXqiUDO8V1nRH1Z+7ZJZqD7lJdUS0k/pPdZTctO6c5FsjmBStUHLY0
	 N9UQpfg69JXvFsuu4lc/liH2OShNw/nNk0BnexVLXUrN5BqIrRAgOYXqDcnnHdQ678
	 8OYn8VgA4+LgR7/f+twD6LIF4ospsc421FepnmFcGA+Gvvf2XtJzsUwWO/ub3cqvGx
	 lugWtn4/z9el9Xv+UDDTaM7hp5G8+2+Cg3bv0jlzqutCgo7QcDpm28yNQpk7dqWoCm
	 tMNaPzDwKyifQ==
Message-ID: <sashiko-outbox-253103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:59:00 +0000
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
- [High] pmdomain: core: Kconfig guard mismatch for genpd_sync_state()
--

commit 5c12bd445d8f2a0876dc7d6f4a30725c04a974e0
Author: Brian Masney <bmasney@redhat.com>

pmdomain: core: export genpd_sync_state()

This commit exports genpd_sync_state() and adds its declaration and stub
to include/linux/pm_domain.h so a shared sync_state callback can call it.

> diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
> index 14e0e346c610a..709f53bd63e38 100644
> --- a/include/linux/pm_domain.h
> +++ b/include/linux/pm_domain.h
> @@ -340,6 +340,7 @@ int dev_pm_genpd_set_hwmode(struct device *dev, bool =
enable);
>  bool dev_pm_genpd_get_hwmode(struct device *dev);
>  int dev_pm_genpd_rpm_always_on(struct device *dev, bool on);
>  bool dev_pm_genpd_is_on(struct device *dev);
> +void genpd_sync_state(struct device *dev);
> =20
>  extern struct dev_power_governor simple_qos_governor;
>  extern struct dev_power_governor pm_domain_always_on_gov;
> @@ -437,6 +438,8 @@ static inline bool dev_pm_genpd_is_on(struct device *=
dev)
>  	return false;
>  }
> =20
> +static inline void genpd_sync_state(struct device *dev) {}
> +
>  #define simple_qos_governor		(*(struct dev_power_governor *)(NULL))
>  #define pm_domain_always_on_gov		(*(struct dev_power_governor *)(NULL))
>  #endif

[Severity: High]
Should the declaration and stub for genpd_sync_state() be guarded by
CONFIG_PM_GENERIC_DOMAINS_OF instead of CONFIG_PM_GENERIC_DOMAINS?

In drivers/pmdomain/core.c, genpd_sync_state() and its export are inside
#ifdef CONFIG_PM_GENERIC_DOMAINS_OF.  On a build with
CONFIG_PM_GENERIC_DOMAINS=3Dy and CONFIG_OF=3Dn (such as x86_64 with
CONFIG_DRM_AMDGPU), any caller hits an undefined reference link failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D2
