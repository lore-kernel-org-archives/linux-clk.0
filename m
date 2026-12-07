Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609357;
	b=Qe/KHwbYPfgqNFX7cGXKulpdFjRFApLsq4uS0wbhLvd1wasV1s2gyetEUkTpcs4wb/Gh
	 ucaM3ZVsxK7JhdBrkLJ9cG6I0V53BcFraqINBtJJFhYdaavF6gaAZUtn4PF6X8RsLjTqX
	 0D5GI6QMAvO6r4ke3z7yCYOoV3oH5y+2eW2YbCnyYza5l1jyBRac14dtpsffu71D/di2e
	 mXKF1Og2/GxYPoyhJs/yMmEhSdAv7BcuULd6BRVXR56lhO2IAnbWaf3Cfq7MgC0S2C3T0
	 W/S9cYV9tH0fnLyraG+Ia1/xB6uA+YMEHj2LHw20XYYoey/pYLy51/jofBoT8eWElEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=63llpXh9MqgX3D5GyhThpTev93uRJgP+mayZ+bNhaFw=;
	b=P+r+ke/Llrw9P5ubWlX5rn5MQPANGqEo70Lz9hC5thzEUjO1ah8oiyf4R1OJ9de5dl40
	 ZvjT01hKi3H7aBHxDNMnWL4uxTESPxtUsQbg/I4SB9dPPGC5RTd3U1U9ujMKoMqA3KohP
	 Q6f5VMYC3caXeeWSCjwvMjyNtJwlNhXEJAkNvTb6v4IRxWWXpmot6JBXzgx3vO+aCqnJ7
	 aKjMIJdD47xrUX4F+QHTrku8rLQDXvgC4+aohnGZUyMG3fNeAKByX7VFBdHJBzjFBHMHa
	 i8e4vIrxYxwEhpbuSwgOFTCyqkRltmsloiDWO82H/DxGIrj3GYY0NbD/miUS2fx898g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOUk33Ef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A39606A321;
	Mon,  7 Dec 2026 02:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOUk33Ef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC901F00936;
	Mon,  7 Dec 2026 02:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609356;
	bh=63llpXh9MqgX3D5GyhThpTev93uRJgP+mayZ+bNhaFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOUk33EfVwIF5E+gc1f4D6t0ivnHowMPEl1j3g0uPTIxSE7xeMrcC/k7VRYdv+Me3
	 OB5z9FuzPLUH2GmmMZKrwvSKzageKlDk+12oS9z9+nXuY3WbsL9GKHUCdObgIvfzpe
	 yDqPYdLfdyKaMG6Kr53uUftgLFpD6DkjWGVcmDxNNH54innWC4K8nT4BlyH7hiEUmA
	 bpw0GnPeuP1uIv3RPQb+K1ugPfrklvq5AnQu+rFLChvrqsTsREvYx1Hgi8stbQnDdw
	 VXviqPs+AUHDid3x8EQQ/HFOg8MhJt7Iabrvi5YeKOGKumnQ+XOS2gbT1ABN6afaUH
	 o1cDhSZHTvxIg==
Message-ID: <sashiko-outbox-253106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:09:16 +0000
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
- [High] driver core: link error calling genpd_sync_state() when OF is
  disabled
--

commit 28dbe2da079b9ce2c5fe6a84afd91fefccdd30ef
Author: Brian Masney <bmasney@redhat.com>

driver: core: add dev_shared_sync_state()

This commit adds dev_shared_sync_state() to invoke the clk, interconnect,
and genpd sync_state handlers from a single shared callback for devices
that provide multiple resource types.

Link: https://lpc.events/event/20/contributions/2504/

> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0b..3d35becbc076f 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c

[ ... ]

> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +	clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +	icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
> +	genpd_sync_state(dev);
> +#endif

[Severity: High]
Can this fail to link vmlinux with an undefined reference to
genpd_sync_state() when CONFIG_PM_GENERIC_DOMAINS is enabled without
CONFIG_OF?

In include/linux/pm_domain.h, genpd_sync_state() is declared under
CONFIG_PM_GENERIC_DOMAINS, but its only definition in
drivers/pmdomain/core.c sits inside CONFIG_PM_GENERIC_DOMAINS_OF, which
also depends on OF.

This breaks non-OF builds that select PM_GENERIC_DOMAINS, such as x86_64
ACPI kernels with CONFIG_DRM_AMD_ISP enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D4
