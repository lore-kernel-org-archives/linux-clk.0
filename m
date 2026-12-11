Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962260;
	b=qe+Ctwmj/dcgg4i/A7mLwUNtvciiO3AcZxYjXWHs3yuDOgpJajlqIG0nY0Ohc5CHsm8W
	 Cq+hiOQPcGleEoc+WTuNiU3JwIbBc7iuHbUE4cJxbZ8kAS2sHMmYnDiqUmPNBrRJsLoIT
	 WUAZrQXKMy3W8KrgH0URY8dD7wYNswHbfX0vjs0an6wJyoBj1xCWXgGrJ5NU2Vyw/5boV
	 2A1qvRr9y1c71WGOSQoBxluBy+DmGUTgAkh5N0wA10Qj3Rmpy4w2rGYZVDPhUNfOEOrJy
	 cgJFxsp39TW/cqKK52c+8JFx34zMQBWtd3ahEYS2tqdvQmKMiZ/0ZjrMpFA6UUHEKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q8dCBA5pkDMK0Le4kh9qTUVhV0AldqYRhjPDX48nruk=;
	b=BFi/EbCxqup3AOJWn4ZMy85Q1vwa1ekFhRECFCXXis8K4GIiXvWa3EpksBZdJcF2Eb0H
	 MSr0kKpOyjlwlRR50yEHLVy/TWe9mYCcIsY+q7gJ2ueweK4uiapxtFfHY0J6+qmzb6jk7
	 lrBGEXRklJnEySXZeOu45SLFP2YjckiSZGM9Ewfcmj/0vrPm52ACvm+NBeiftvXzQryJx
	 yn5UOtKuCJoBFz8VTq2hFeNqeplFQFn+wWemYJkyl0x7ReYQDBwPN/t4A4PT9S3ULMFxi
	 jgEhlewf16PAfccJKcCiXA/kF4ZtbI6QrKxXvRw8oUY1QXMT0x7hz6b/f/uNZ+4lnjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oDD/i9op";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE36B606A31A;
	Fri, 11 Dec 2026 04:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDD/i9op
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16BC1F0092B;
	Fri, 11 Dec 2026 04:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962260;
	bh=q8dCBA5pkDMK0Le4kh9qTUVhV0AldqYRhjPDX48nruk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oDD/i9ophHtMwdPVIc8HmA93kyDznuYa81/eMnaBFpyr90OGdwNtwwMUEr1J/qYCb
	 BuvA1MOAt5Df5x+f4BEXTgMEbLrn9umytKa74bEDA+fMuQju4TZAm+GCg5wnoeSa5i
	 1/q4ZhwmEM31qcBLco4CU1trPGyLHuWnWUif2EnqgEufaZB8Pa+1JNTPjr4xT6J3Oj
	 sKg3H+iQ2Yz0XqeUR4LrRmebtlpf6g7nLVqxe7gAIMr97iW5k6nWaypG4KwLmcBatc
	 CbA9xV4ECLvdieTPecoNMpz+Dos3k7IuJjvLOW5BtL0d7Mqj2SOJ+KlzfB1xdclTyX
	 xdeOAaGLgTEdA==
Message-ID: <sashiko-outbox-262556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/6] clk: Allow handing out a clk_hw before
 registration is complete
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sf19a2890-sysm-v7-1-5a360dda8091@telaak.dev>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
 <20261210-sf19a2890-sysm-v7-1-5a360dda8091@telaak.dev>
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
Date: Fri, 11 Dec 2026 04:10:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: clk_unregister() leaves hw->core dangling causing UAF in
  create_clk
--

commit 1ef20b5584d8e072c05ce1f48bf02248cebcfcd6
Author: Brian Masney <masneyb@kernel.org>

clk: Allow handing out a clk_hw before registration is complete

This commit reads hw->core and takes a kref on clk_core under
clk_prepare_lock() in clk_hw_create_clk(), returning -EPROBE_DEFER when
hw->core is NULL, and adds READ_ONCE() to of_clk_hw_onecell_get().

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f63967250573..76fdfb82175e5 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -4267,10 +4273,18 @@ struct clk *clk_hw_create_clk(struct clk_hw *hw, =
const char *dev_id,
>  	if (IS_ERR_OR_NULL(hw))
>  		return ERR_CAST(hw);
> =20
> +	clk_prepare_lock();
>  	core =3D hw->core;
> +	if (!core) {
> +		clk_prepare_unlock();
> +		return ERR_PTR(-EPROBE_DEFER);
> +	}
> +	kref_get(&core->ref);
> +	clk_prepare_unlock();

[Severity: Medium]
Can this hit a use-after-free on clk_core when a clock is unregistered?

clk_hw_create_clk() assumes hw->core under clk_prepare_lock() is either
NULL or a live clk_core, and unconditionally calls kref_get(&core->ref).
However, clk_unregister() sets clk->core->ops =3D &clk_nodrv_ops and drops
clk_prepare_lock() without clearing clk->core->hw->core, then releases the
last reference via kref_put(&clk->core->ref, __clk_release) and frees
clk_core:

CPU0                                CPU1
of_clk_get_hw_from_clkspec()
  returns hw
                                    clk_unregister()
                                      clk_prepare_lock()
                                      clk->core->ops =3D &clk_nodrv_ops
                                      clk_prepare_unlock()
                                      kref_put(&core->ref, __clk_release)
                                        kfree(core)
clk_hw_create_clk(hw, ...)
  clk_prepare_lock()
  core =3D hw->core
  kref_get(&core->ref)  <-- use-after-free

The same dangling hw->core is left behind when a split early/late provider
fails probe midway and devm rolls back earlier clocks via
clk_hw_unregister(), exposing the freed clk_core to concurrent lookups on
probe retry before __clk_core_init() overwrites hw->core.  Clearing
clk->core->hw->core =3D NULL under clk_prepare_lock() in clk_unregister()
would prevent clk_hw_create_clk() from using a freed clk_core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sf19a2890-=
sysm-v7-0-5a360dda8091@telaak.dev?part=3D1
