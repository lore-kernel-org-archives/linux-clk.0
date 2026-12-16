Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384326;
	b=Qn/OoFtrKSAWTp/nC1DbqznkQO+1hwOtuIKvZ0t5t/4dmoABhL9sfkcZk01t+mlyjVy7
	 AYbvOcQk+9c3nlVYlZg/DyKfh2qPma+SCG1YJ9jFnYVvxMDaZBGQQ6YAceZbEaqeGXiT+
	 dKptnSqGd7vmxee5HQYAP7ffrbUnWYQgAnmJGPy6JW6KkFXH3caGC46OYAgbLWGp6HH4d
	 ecV8NCHKl24ZakyioX8yjOKqkBGEBy2uIcMi1Gl28jcKipqcBYCx1k0wk8WD0pxDBf9Mm
	 eI1ikQ1DXv1RWRCy1LMMdfG8S+/DtjWwIvNm2pmMEVJRPtKmWJk1hVogEyl1IUH4lsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CIgroJTqKCdwlmtn/0fKIfvjLOhtkicFREfhWkkJM4Q=;
	b=FZHkqcVv9acafkZ5DGoD5Ry1WhN6nZ2BGNhBRIYPCkjrk6VvPjrslU4BX2UZJLXy5vhK
	 sj72zDpISnliVmOeZZZkF+Wns3dGMjFP1qDRJWOYoAT2sYnECZj5j+TwQ/FV6DXcd+Bhu
	 A9IMonoEtlZUkTd361KEsnubBjM6tPTQb38zG1Vi9iUVLJxTKVOSa1OGxUfeb2zEAf5h9
	 qPneEB0XV6xrgM3+p9bGdaIpFC3WwF1BJFmMg3X14LtmdoRfmB1acRqvByk+UtF72kJE0
	 QwqiM5pvLt7wBViN+zeT/N0m0MAL8B3KmTLydxEjfmutpXEiz0BMs/m5ftaMNLjlliA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0YhZiDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDA3606A31D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0YhZiDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C131F00936;
	Wed, 16 Dec 2026 01:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384326;
	bh=CIgroJTqKCdwlmtn/0fKIfvjLOhtkicFREfhWkkJM4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o0YhZiDSZz7RmhD+pwWVLuqvD7IZQBtzF2Rf5GJhchp+A8eT+R4PV+9UFquyC6rVZ
	 vxfin/s/G6dxXZoJOG03bHUVGB1gUlUd3Lmmatq/UVRr8YgfmJwOvIZVet0AgHYlTH
	 gWmIH4hMXQ5ewp0xuqCg2EFyG5gk4oEdzDOfHLl33I+vCbQsG7+C9nuqQ3J0NhZfVH
	 22otBatU+xPkhOjW1vkbYO5v228sL19RkKMkP+Uu8ZOCCUJToQoqUrmMJuM7gf677H
	 ID1ZiLVeWBQpM6c6KpIMNWLG3JQXpDaOlkxaZ28faSMnVnoHrd15eIKDIXqMoS7CzP
	 DnndO8YxC7DXg==
Message-ID: <sashiko-outbox-271775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/20] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-10-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
 <20261215-submit-clk-parent-abort-v1-v4-10-fbef37de800e@gmail.com>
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
Date: Wed, 16 Dec 2026 01:25:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mediatek: mtk_clk_mux_notifier_cb() leaks guard on PRE
  set_parent error
--

commit 802dad84f5144d231d4513eeedb5ba7a7e88a6d2
Author: James Hilliard <james.hilliard1@gmail.com>

clk: mediatek: Restore the bypassed mux parent only for its clock change

This commit adds a clk_notifier_guard to struct mtk_mux_nb so
mtk_clk_mux_notifier_cb() only restores the saved parent for the rate change
that switched the mux to its bypass parent.

> diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mu=
x.c
> index 5f4b07e7c757b..a1a49a8352132 100644
> --- a/drivers/clk/mediatek/clk-mux.c
> +++ b/drivers/clk/mediatek/clk-mux.c
> @@ -414,20 +414,31 @@ static int mtk_clk_mux_notifier_cb(struct notifier_=
block *nb,
>  	struct clk_notifier_data *data =3D _data;
>  	struct clk_hw *hw =3D __clk_get_hw(data->clk);
>  	struct mtk_mux_nb *mux_nb =3D to_mtk_mux_nb(nb);
> -	int ret =3D 0;
> +	u8 index;
> +	int ret;
> =20
>  	switch (event) {
>  	case PRE_RATE_CHANGE:
> -		mux_nb->original_index =3D mux_nb->ops->get_parent(hw);
> +		index =3D mux_nb->ops->get_parent(hw);
> +		if (index >=3D clk_hw_get_num_parents(hw) ||
> +		    !clk_notifier_prepare(&mux_nb->guard, data))
> +			return NOTIFY_BAD;
> +		mux_nb->original_index =3D index;
>  		ret =3D mux_nb->ops->set_parent(hw, mux_nb->bypass_index);
> -		break;
> +		return notifier_from_errno(ret);

[Severity: Low]
Should this release mux_nb->guard with clk_notifier_complete() if
ops->set_parent() fails?

clk_notifier_complete() is expected to be called before vetoing a failed
preparation.  Without releasing mux_nb->guard on error, the subsequent
ABORT_RATE_CHANGE from clk_core_set_rate_nolock() matches the reservation
and attempts an unnecessary restore to mux_nb->original_index.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-clk=
-parent-abort-v1-v4-0-fbef37de800e@gmail.com?part=3D10
