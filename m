Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189809;
	b=qItIv98sUfbQCoAqi/RwE1HiWptHtFLcdEdWnINNWpBuqtu05rO7yyCv8J5sr0i+1w4H
	 hsJPaRGm+OWswuyDyvAMLc5drNiHvwWr6hETElmMK1OUSEW/mjHlH6ydzndxPKvDbC1LS
	 I609mkKSKbsxJxaAlYbEnbqdQrgoHYyx0JdQ1UOxbn3Qs4ZULH1ZVKUrQGPNB3JWBEC1m
	 kTeqPezYM30iEDeG6JcMI1UlaEQs6An6HR9K2ATBkQeD53CbFXwbXDiftDso9P9uaMLpR
	 wL39be/UVKyn4tps3ho8Nb0WbjfqLgNvdNkdUwHjYCTeU2tvBl6yXIwX+9r6r4EnFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=38JvpJl+eijE+U6ABUTSgYqB0RmodiSht8AWITdy5uA=;
	b=1G6TE55CF5AcvtvJkmMRRfoOidm9Mnern8JcNsR3ZtxstnKe1a4hkzrpK7H/mWlvGJnZ
	 zgpKoxZ71ErcJ4VaqPud/GW8nR1T9uFSF+d5bTMbUaCrfH36LasJHvM/fy6Z4LqHBupjS
	 mILPRi7j5UdwEVmg/yVtfoWAQgEfUN9JEZBmrpYWhD4rLip7BVaVzCNHtLN8cC84YmNeV
	 yxn8MqNyN/FrclFEkXdeI+yMNnW3ILGHC8W7P0nEZAc7bF87nOAGavHI0O3eGNpaf+Sgd
	 Dg88Slxq4KQoH2kXo6YDZDevSqya8+kLcixUPjfMI7oZFVr1IW6Dsl/tAcx1R3tj7cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwZsz9Pr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027BE606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 19:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwZsz9Pr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7469C1F00936;
	Sun, 13 Dec 2026 19:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797189808;
	bh=38JvpJl+eijE+U6ABUTSgYqB0RmodiSht8AWITdy5uA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TwZsz9PrH92sPdoPcD0bZsM8JIWyTZe27CihVQxpzbyCZ7hZbwJ0YL8mF3Y5MfcGv
	 mTUnhJRrr5DzXteZIrce3lJFL9CUoUJeFAEFypR1nv+YBbLJhqaOW5gdM/KMODjBCy
	 194xxjDLYcgK/SWp3DSsU2Kea/W06BAIzrqIkg8BveovyLNE3rZgep8iPptYVKqovY
	 z+zrsJY9y9oktT5OtF4P+Hcx1qvQkFYVuZDJMYPkCuOQG2MOn7rGs3RCHn4yEcRzj7
	 6fw0PqRE4cTsM/2Bu5zeo5xv66quIv+zhi8mWpJkTdvxYh0Wcm1XV2lQJSTcFKOIBc
	 BKcaMB0KccxGQ==
Message-ID: <sashiko-outbox-267181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: don't power up the parents of unused, disabled
 clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213191457.29051-1-zy349931@163.com>
References: <20261213191457.29051-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 19:23:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: clk_disable_unused_subtree() skips unused
  CLK_OPS_PARENT_ENABLE clocks
--

commit 4a361f6f9340a36c44ae77aa2a6fdc9fda29111f
Author: Yong Zhang <zy349931@163.com>

clk: don't power up the parents of unused, disabled clocks

This commit moves the clk_core_is_enabled() check in
clk_disable_unused_subtree() ahead of clk_core_prepare_enable(core->parent)
so that already-disabled unused clocks do not enable their parents, and
skips disabling the clock if preparing or enabling the parent fails.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f63967250573..de2ff02cc8035 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -1541,29 +1541,45 @@ static void __init clk_disable_unused_subtree(str=
uct clk_core *core)
>  {
>  	struct clk_core *child;
>  	unsigned long flags;
> +	bool enabled;
> =20
>  	lockdep_assert_held(&prepare_lock);
> =20
>  	hlist_for_each_entry(child, &core->children, child_node)
>  		clk_disable_unused_subtree(child);
> =20
> -	if (core->flags & CLK_OPS_PARENT_ENABLE)
> -		clk_core_prepare_enable(core->parent);
> -
>  	flags =3D clk_enable_lock();
> =20
> -	if (core->enable_count)
> -		goto unlock_out;
> -
> -	if (core->flags & CLK_IGNORE_UNUSED)
> -		goto unlock_out;
> -
>  	/*
> -	 * some gate clocks have special needs during the disable-unused
> -	 * sequence.  call .disable_unused if available, otherwise fall
> -	 * back to .disable
> +	 * The parents are only needed for the gate operation below, so a
> +	 * clock that is unused and already disabled must not wake them up.
>  	 */
> -	if (clk_core_is_enabled(core)) {
> +	enabled =3D !core->enable_count &&
> +		  !(core->flags & CLK_IGNORE_UNUSED) &&
> +		  clk_core_is_enabled(core);
> +
> +	clk_enable_unlock(flags);
> +
> +	if (!enabled)
> +		return;

[Severity: High]
Does calling clk_core_is_enabled() before
clk_core_prepare_enable(core->parent) cause clk_disable_unused_subtree() to
skip unused CLK_OPS_PARENT_ENABLE clocks that are still enabled in hardware?

drivers/clk/clk.c:clk_core_is_enabled() {
    ...
	if (!core->ops->is_enabled)
		return core->enable_count;
    ...
	if ((core->flags & CLK_OPS_PARENT_ENABLE) && core->parent)
		if (!clk_core_is_enabled(core->parent)) {
			ret =3D false;
			goto done;
		}
    ...
}

When a CLK_OPS_PARENT_ENABLE clock has an unused parent without an
.is_enabled callback (such as a divider or mux, e.g., i.MX7D
imx_clk_hw_gate4() gates under imx_clk_hw_divider2() parents),
clk_core_is_enabled(core->parent) returns enable_count (0).

clk_core_is_enabled(core) then returns false without querying hardware.
The same check skips hardware-enabled children whose parent is already off,
regressing a4b3518d146f ("clk: core: support clocks which requires parents
enable (part 1)").

It also skips subsequent siblings under a shared unused gateable parent,
because disabling the first sibling turns that parent off in hardware.

As a result, those unused clocks stay enabled in hardware, wasting power,
and clk_unprepare_unused_subtree() can subsequently unprepare clocks whose
hardware gate was never turned off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213191457.2905=
1-1-zy349931@163.com?part=3D1
