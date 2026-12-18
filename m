Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621699;
	b=mVhLTCr7fqe+tvF1Pkw9czP4yWenvW1umO495bFtLSeUnYLkme3DETve4BjyFUxer/fu
	 lsd2T6Jxe1DJWNqd4VVzQsD2k06v4zZEiUp3JO4EEGd2NLRZ62EZAQUWlHDEN1NUHz2Vt
	 71IBK5SZb5G4Q9y5ydVwqwrBy4ZRuaQ5mpbJkFdhGVQty87/1JSuVDZO1CgBzgsXnjccd
	 e5vFylTz6oql18/d3BrgnLq8wNPUb6WeKOeaUALjid605jVH4Sd0zpL4wu2evj/NqmmYw
	 FzGUCPB/iSeftn705hHvyTXdcqcUHqvMjTFRiGGuYQp+YFehU1wz/HBifQKvP1MXJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1toWwkZojqhcBsla/E6YWqZiPjvwhaOGJ6eB68/5gws=;
	b=NlIBKj0oPf75tRMh73jjWS3pTKRO03e440oxrw1gRgmlG1aruej9cpT5VPK5C8syaLIo
	 VXoLlN2pQbcHHOX3pNuz2A//m9lzpkdKgKMukeYlZo6+5Yo9vjLVPbfg4PNBgA0puHJJd
	 2Tqh/q8mOKF5x3539copRHlm7VA7HG70Ga4s40M25ok985JerRoCeTJXnFAoVOc4WLXag
	 ijSJUR8cwH2yIlF4v9CR+Kjn+ndXSLTodcoc92mmualj0qrwJxYCvEphelvkpfH/AxSf9
	 CQIdatrn0v6N2/J6rEzGx3nhTpPDSJtXW5PMnJoqwqj93H09O2Tp5ARBmkLTB4gFIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjaLkUiw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F923606C693
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjaLkUiw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02A021F000DB;
	Fri, 18 Dec 2026 19:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621699;
	bh=1toWwkZojqhcBsla/E6YWqZiPjvwhaOGJ6eB68/5gws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QjaLkUiwazpgG8B+rNUNehhyYn2YkGWWGtCzIKELQNF0r1ZT103BdiFlbBUwFnmlW
	 K3H3hQVuDuSBBrsbtKVfX+yLm1qm0XK5ReypBq/CvXVbqiRFwdLL3O8AG3o36BsJHv
	 km7dXLwPJZbXNnrV/ltRQjYNG4PPsBu/X2WTY839q+xAo0Vou2fX2DVRqJC66JMqbP
	 Us1EQXbUsguBO72Fu7sBwBfzgDSZcke9K40WW9+JLjY332vPMIMl/317aik2w/CWXe
	 jGkeInTgbCz7HHVBbLJWtRjEsCrzGZnrVPM6zxeqtL0M5IeZpjMewi5FlsQOWq5W1h
	 /W4CW5Wt5nH+w==
Message-ID: <sashiko-outbox-278502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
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
Date: Fri, 18 Dec 2026 19:21:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: clk_reparent() corrupts active
  hlist_for_each_entry_safe() cursor
- [Medium] clk: clk_reparent() rollback corrupts clk_change_rate() hlist
  traversal
--

commit 485f6fd641bd582c8ddaf434143068aeeb311365
Author: Jerome Brunet <jbrunet@baylibre.com>

clk: use __clk_set_parent() to switch parents in clk_change_rate()

This commit replaces the open-coded parent switch in clk_change_rate() with
a call to __clk_set_parent(), extending __clk_set_parent() to call
set_rate_and_parent() during rate changes so that a refused switch rolls
back to the old parent.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index c8ab47762194a..16ca51eae7507 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -2499,20 +2509,10 @@ static void clk_change_rate(struct clk_core *core)
>  	}
> =20
>  	if (core->new_parent && core->new_parent !=3D core->parent) {
> -		old_parent =3D __clk_set_parent_before(core, core->new_parent);
> -		trace_clk_set_parent(core, core->new_parent);
> -
> -		if (core->ops->set_rate_and_parent) {
> +		__clk_set_parent(core, core->new_parent, core->new_parent_index,
> +				 true);
> +		if (core->ops->set_rate_and_parent)
>  			skip_set_rate =3D true;
> -			core->ops->set_rate_and_parent(core->hw, core->new_rate,
> -					best_parent_rate,
> -					core->new_parent_index);
> -		} else if (core->ops->set_parent) {
> -			core->ops->set_parent(core->hw, core->new_parent_index);
> -		}
> -
> -		trace_clk_set_parent_complete(core, core->new_parent);
> -		__clk_set_parent_after(core, core->new_parent, old_parent);
>  	}
> =20
>  	if (core->flags & CLK_OPS_PARENT_ENABLE)

[Severity: Medium]
Can the error rollback in __clk_set_parent() corrupt an active ancestor
clk_change_rate() traversal of old_parent->children?

clk_change_rate() walks core->children with hlist_for_each_entry_safe(),
which caches tmp =3D child->child_node.next before recursing into
clk_change_rate(child).  This only tolerates removing child itself, not
moving tmp.

Consider a bypass-mux topology where old_parent is an ancestor of
new_parent and core follows new_parent in old_parent->children.  When
clk_change_rate(old_parent) visits new_parent, tmp points to
core->child_node while recursion reaches clk_change_rate(core).

If set_parent() or set_rate_and_parent() fails, __clk_set_parent() now
rolls back via clk_reparent(core, old_parent) and hlist_add_head(),
overwriting core->child_node.next with the old head of
old_parent->children.

When recursion returns to clk_change_rate(old_parent), advancing to tmp
reloads the next pointer from core->child_node.next, skips core because
core->new_parent !=3D old_parent, and rewinds the loop to run
clk_change_rate() a second time on already-visited siblings.

Note that on a successful switch in the same topology, relocating tmp onto
new_parent->children already causes the loop to jump into
new_parent->children and skip any remaining siblings after core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-ra=
nge-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D3
