Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182705;
	b=GrdOJcPtGsMr7jqnxK2ArMkkCgR4gYbsQtya4Xu+JbjHt65P6piZfS13i8F+MzZw3xtz
	 SHtQ5Sc6fWa9jJEqahwvMwppJRhLLFKoOAY6xKNrn/rDUGG/KMKuwCdd56lwK5DkdzPqI
	 NONLzkvvtFfzBQTFrjhv85RlFPekHHGXppeO5lYqrakxdp7Pt7BUGFjkZEf8inOhrX05o
	 QYHrIwcp2GeXyKBsToXwVN2yM4FHbo9EWhgq9InUPuzcD5j/drIgMpDLPSFXv+uWxPop1
	 56sG5g8X1imh8PopdsdVjXAZdkbguQRRW1M3sOUmLxiUG9R/UvtcTd41AJrE42H3cKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ba7VfzBD05l0kFRzYRVwdZy8A/3immohMiyZUVt674o=;
	b=MX7hMyEZuQsP9OynGK0XOhebJiSEIv0O1fL/WxyVph/6pQlUortwN9qfe72uwxSA4oBX
	 A/8zlnb/HenwX5u4zsxGQ3+AszytEnzhetKR87xbxdq9Qmz3TAM+ZvtoqwRBf/VLDKw2J
	 H5sLJAdrjX/i8hG4l2KE9ZKEuPj0fWMoBFMIm/8UTIzWovDFenWoYaSVuZTargci6uV3U
	 Q2ePnhThsFwl4OJNBsIEnxw7nGxGy3FrcR7N51Cjw+5uYhCY9AxODZIH2hvCgTIswl/yI
	 tOFkUAsEy1tXWo13pZpSMX3rE/jPaqJue/kZCyIPOQTiI0RDGov9m0SnHdkfNfq5XQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wi40eFEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA43606A327
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 17:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wi40eFEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C321F01563;
	Sun, 13 Dec 2026 17:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182705;
	bh=ba7VfzBD05l0kFRzYRVwdZy8A/3immohMiyZUVt674o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wi40eFEFD4dFx/zaxiBmxxeCtz1hv6qFakAcODp+kZ7wRuxFsXdfxvWKYZG9qkH0/
	 k336u2dP8OTFrhsVxkWALiBYLQQ2Hdmlkh1HP4eDx/sOKg/BCwwIr0CCcnuVZI5xuP
	 aHWFn2jVw5g6Y53nTnC0cDAdsYvMRUP86hv2N60t7IIzmqgdaXZ0hZaWGpAIO9z6pA
	 YxHanXnTj0fdMAJOtHqDxcFPXWNYRMlPGSO2khILYmau+z9AjSaEjFdtr4Qui8+8OV
	 hY1G50HXNn8CZgL1SapOa6AuACTh4P2BpjvYsJ8kEuIcjONtgJnax9NIOLSQwlx6Xv
	 SvvjOBrZU4dBA==
Message-ID: <sashiko-outbox-267076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: don't enable parents when reparenting an off clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213171647.25490-1-zy349931@163.com>
References: <20261213171647.25490-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 17:25:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: gating CLK_OPS_PARENT_ENABLE breaks unprepared hardware
  reparenting
--

commit 20f0f8dba6786d498bff1bd706b27d52d557a92e
Author: Yong Zhang <zy349931@163.com>

clk: don't enable parents when reparenting an off clock

This commit guards the CLK_OPS_PARENT_ENABLE parent prepare/enable and
disable/unprepare calls in __clk_set_parent_before() and
__clk_set_parent_after() with core->prepare_count so parents are only
enabled when the clock is prepared.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f63967250573..1a574f61b132e 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -2188,8 +2188,13 @@ static struct clk_core *__clk_set_parent_before(st=
ruct clk_core *core,
>  	 * See also: Comment for clk_set_parent() below.
>  	 */
> =20
> -	/* enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set */
> -	if (core->flags & CLK_OPS_PARENT_ENABLE) {
> +	/*
> +	 * Only enable the parents when the clock is prepared.  An off clock
> +	 * does not need a running parent just to change its parent, and the
> +	 * parent may not be powered up yet when orphan clocks are reparented
> +	 * after a provider registers.
> +	 */
> +	if ((core->flags & CLK_OPS_PARENT_ENABLE) && core->prepare_count) {
>  		clk_core_prepare_enable(old_parent);
>  		clk_core_prepare_enable(parent);
>  	}

[Severity: High]
Does gating CLK_OPS_PARENT_ENABLE on core->prepare_count break hardware
reparenting for unprepared clocks that need running parents to switch?

CLK_OPS_PARENT_ENABLE was added in fc8726a2c021 ("clk: core: support clocks
which requires parents enable (part 2)") so set_parent() runs with both
parents enabled while off.  When prepared, __clk_set_parent_before() already
enables them below, so this guard disables the flag whenever it is needed.

Clocks with both CLK_SET_PARENT_GATE and CLK_OPS_PARENT_ENABLE (such as the
i.MX7D root muxes) can only be reparented while unprepared, making this
branch unreachable.  Qualcomm RCG2 clocks reparented via
assigned-clock-parents time out in update_config() with WARN() and -EBUSY.

In clk_change_rate(), ops->set_rate_and_parent() ignores its return value,
so a failed switch silently desynchronizes the clock tree from hardware.
Skipping clk_core_prepare_enable() also drops parent runtime PM and
enable_count pinning, letting a concurrent clk_disable() gate them.

Since clk_core_reparent_orphans_nolock() only updates software topology
without calling ops->set_parent(), would it be better to skip enabling
parents only on the orphan reparenting path?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171647.2549=
0-1-zy349931@163.com?part=3D1
