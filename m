Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124985;
	b=0Q5EkMJgPScYtjRHQgn8B/H/tSHGQqoQB1ZFtc0mbe12aQYdQpSBRzPic4j+pj0soLOe
	 nOLW8WDKvRekLrRecus8r1PW+OT3+3wrD/QiiW58Z8CuHEoE7O/lunpK4elhD+MJUHGxZ
	 uTK9FnvSZwgWinx2E5ownmQ4mkePQGABw7P26Md3Tu1aFPF4DNiRr2XN/wKR/5iMr65nU
	 ZI0ClrANuOzmmfqHesiuawUUIlx3XQoYAXQdfNuXeXKD4wJQue2bR3Y1RZ52oLkYw96xL
	 p3RQ1OWb8kpilAavTefjVvGYkhxC1Iouu+RT6DMPVE8iYKAe7xCFUQBcqgLWA+RNRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I7iCzMPuO5FravPWTz33OGykLg3TWKllq68o8yAkFuk=;
	b=Arh/OTfVJ+Ykww+DIQ54iyFjQ1Kv8Rt4Vf84z0xZMLckuWE0eyxw6t1jGRCVGZCA5QN8
	 DXkeKK7su8lT7CueGd4cr8w9XHlXGKJr3l6IixZVILEFQgYPN8so4pN0PFquJh+ZoQaGU
	 U2NM/eUEvPJkMAsUMQU4D7zwHOad+QO4gSnGwPf+rZSaAUwdwpMWV+TpSD8cxOIaUq3JA
	 ZDdQAxwMNxKLVksCY4LXJcqhBFlUlolewVdFDPeU8rV/G8JLvLbHW0/Adcyl/S2i/La03
	 9eTLA8zOFaxyn3asN2lREzmE6mGBiYp0uYHRw7tqhfOend9Zk496DPc+6yvg3UQ6gAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7ceK8Es;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EFD606A31A
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 01:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7ceK8Es
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3801F00936;
	Sun, 13 Dec 2026 01:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124985;
	bh=I7iCzMPuO5FravPWTz33OGykLg3TWKllq68o8yAkFuk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E7ceK8Es3UAqq+sQy2SH1nqY4LEX6UVGHIyQOGqR8zwAmFKzSdC31cwvNvM8RzTHd
	 Fsv1dYR0QXHTjmY+pOavYFcV42rmOlPkTWrUWyzkbQhbS+KO6lHT7irIhgX2QCyuLo
	 LAjwWE/YaHFIn+dYRoDHsjuYXgOZ9U2rdd3ulU7ceADXr3m/QbABQ7luNJNgyglT7K
	 dT0KBLrF7ifmwXQ6Z8NNpn0vJ1lrU4P0URwFWgBN1liuJUsV19shEuG5DQFiOn/nTk
	 0iiLqm0wgchxydkvnYGPcCp3PXprqZ/IUuUlawu96cjIeSxBSbSQ/hwd8nqSxPcies
	 9sVOI3gaHNOgQ==
Message-ID: <sashiko-outbox-266172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] clk: Migrate orphan counts directly when
 reparenting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Golluscio" <gollusciolorenzo@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213-clk-orphan-reparent-unprepared-v4-1-da71f7f604e7@gmail.com>
References: <20261213-clk-orphan-reparent-unprepared-v4-0-da71f7f604e7@gmail.com>
 <20261213-clk-orphan-reparent-unprepared-v4-1-da71f7f604e7@gmail.com>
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
Date: Sun, 13 Dec 2026 01:23:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: unchecked prepare/enable in
  clk_core_reparent_orphans_nolock()
--

commit 4e7d268384fa3f276227ed3e6aa4da8eea8f751c
Author: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

clk: Migrate orphan counts directly when reparenting

This commit replaces the __clk_set_parent_before() and
__clk_set_parent_after() calls in clk_core_reparent_orphans_nolock() with
direct clk_core_prepare(), clk_core_enable(), and clk_reparent() calls to
avoid toggling parent clocks during orphan reparenting.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f63967250573..da3f7258840ad 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -3949,16 +3949,23 @@ static void clk_core_reparent_orphans_nolock(void)
>  	hlist_for_each_entry_safe(orphan, tmp2, &clk_orphan_list, child_node) {
>  		struct clk_core *parent =3D __clk_init_parent(orphan);
> =20
> -		/*
> -		 * We need to use __clk_set_parent_before() and _after() to
> -		 * properly migrate any prepare/enable count of the orphan
> -		 * clock. This is important for CLK_IS_CRITICAL clocks, which
> -		 * are enabled during init but might not have a parent yet.
> -		 */
>  		if (parent) {
> -			/* update the clk tree topology */
> -			__clk_set_parent_before(orphan, parent);
> -			__clk_set_parent_after(orphan, parent, NULL);
> +			unsigned long flags;
> +
> +			/*
> +			 * No hardware parent switch happens here (old_parent
> +			 * is NULL and ops->set_parent() is not called), so
> +			 * migrate prepare/enable counts directly instead of
> +			 * using __clk_set_parent_before()/_after().
> +			 */
> +			if (orphan->prepare_count)
> +				clk_core_prepare(parent);
> +
> +			flags =3D clk_enable_lock();
> +			if (orphan->enable_count)
> +				clk_core_enable(parent);
> +			clk_reparent(orphan, parent);
> +			clk_enable_unlock(flags);

[Severity: Medium]
Should the return values of clk_core_prepare(parent) and
clk_core_enable(parent) be checked before reparenting orphan?

Previously, __clk_set_parent_before() called clk_core_prepare_enable(), whi=
ch
bailed out on prepare failure and rolled back prepare on enable failure.  N=
ow,
a failed clk_core_prepare(parent) on an enabled orphan falls straight into
clk_core_enable(parent) and hits WARN("Enabling unprepared %s").

On either failure, clk_reparent(orphan, parent) still links the active orph=
an
under parent with unbalanced counts, and an enable failure also leaves pare=
nt
prepared.  A later clk_disable(orphan) or clk_unprepare(orphan) then
propagates to parent and underflows its count or drops a sibling's referenc=
e.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-clk-orphan=
-reparent-unprepared-v4-0-da71f7f604e7@gmail.com?part=3D1
