Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633512;
	b=mcLhWjJjHscUfxINZbASi6LTesiZlfInUtffRdeWhiaV36HeKxWyN2rRvaLBpVYTvv/H
	 JZF5+v0+QBRfLmYe5yvI9WdIaZK5QLO2uLEiDcccNjM5hSXMoVsm5Ah2zoC7mvtlwdxGG
	 lSThHz0ntVhEeKTzDjOHaQdXt0KMRZO9f4Hk17u4rrlYnRTcGuXmPuKaCyNQw70dohh2q
	 zWXEutMUOBzCYthdQs/1oA9VSB85hioE0LwHWoRzvojkr36WgHd40xUbAApOXLSUo149g
	 YLq87F6r5lqHx2gcdumINzZSxC95DehhYhhcTVCnN0/VNEl3ZMTA8qkWTqPutF1EM9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3ihCtUzqjwoArhVIGrdBiQoHdAet1/O1mSLGeeXCr6I=;
	b=lyGv4jGtSqDTiExG7BBnNoGPzgKI43HF3BCvcg85Ahf5tspti6aSjApI5nmu4OS3I0ZO
	 LCoN4vZ5VthWhard0iSauGZrNRwUR/YjzS9+iOMAWnkKmFz54qqHU4WHA8lqh45TG+VAr
	 TgJE8j2ZSuwjUzpaYoXEw5wO65qfkhH729zNgUnye9dRjfW7cD7nCu56DZiQILd7oSoe0
	 SJBqmKX6GVi02+8kVF/8tt2JrsBddvE95S/AxfsW4Ygjtw/lq8v3fEgFFkdMVtS339sLO
	 rZ4Mpfwel3XkLiLJLejvUDXxeadkY1yybS5AmskGypcMNQoutf5U6WvS79OFCltYGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvROWdiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3E9606A31D
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 08:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvROWdiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861261F00936;
	Mon,  7 Dec 2026 08:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633512;
	bh=3ihCtUzqjwoArhVIGrdBiQoHdAet1/O1mSLGeeXCr6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NvROWdiH1/U/9B3hLmxb+UVMeWPwofZ1W//t2budfawLerkPMENF29r2+78mjkXfO
	 UNXeZFk6yZEh03z2eaLwRT/7d7Pllm4J2dV+ygJvT2U42BvzitKdBEGN3FJiVl2I3G
	 IP1j8qmkN0RXcb1SjSkH07nc4zczEpZDuzoTnGoKIe9DrYaUdNzTnmMgx872Tob1jx
	 cBPgP7lJ1fMTLhhXO8O0p/tHeOKnlyyRvByAyURwBATK7okHTDJG8ty0eP3ipusU/J
	 s1RZXbIHPXZIOd905zkGvo2WgBZ+KWOyueMnQAvfrmIhl8dkBA2y8NRJ4GxiVlIlSr
	 4BB1AJmCka2ZA==
Message-ID: <sashiko-outbox-253631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: dispcc-sm8250: use
 clk_rcg2_shared_no_init_park_ops for mdp_clk_src
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
References: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:51:52 +0000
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
- [Medium] clk: qcom: dispcc-sm8250: mdp_clk_src left unparked on
  clk_disable_unused()
--

commit 5a475ea37d3bebd1d8e3c9126f25dae07469f731
Author: Robert Ijtsma <robertijtsma@gmail.com>

clk: qcom: dispcc-sm8250: use clk_rcg2_shared_no_init_park_ops for mdp_clk_=
src

This commit switches disp_cc_mdss_mdp_clk_src from clk_rcg2_shared_ops to
clk_rcg2_shared_no_init_park_ops so the bootloader clock configuration is
preserved at registration.

> diff --git a/drivers/clk/qcom/dispcc-sm8250.c b/drivers/clk/qcom/dispcc-s=
m8250.c
> index dc62eb18deeda..4a94b4c5a95d8 100644
> --- a/drivers/clk/qcom/dispcc-sm8250.c
> +++ b/drivers/clk/qcom/dispcc-sm8250.c
> @@ -564,7 +564,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src =3D {
>  		.parent_data =3D disp_cc_parent_data_5,
>  		.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_5),
>  		.flags =3D CLK_SET_RATE_PARENT,
> -		.ops =3D &clk_rcg2_shared_ops,
> +		.ops =3D &clk_rcg2_shared_no_init_park_ops,
>  	},
>  };

[Severity: Medium]
Can this leave disp_cc_mdss_mdp_clk_src unparked when clk_disable_unused()
turns off its parent PLL, causing mdss_gdsc to wedge when msm probes?

clk_rcg2_shared_no_init_park_ops skips init-time parking and defines neither
is_enabled nor disable_unused.  When dispcc-sm8250 is built-in and msm prob=
es
after late_initcall_sync, clk_core_is_enabled() returns enable_count (0), so
clk_disable_unused_subtree() leaves the RCG unparked and disables its PLL.

genpd_power_off_unused() then powers off mdss_gdsc.  When msm probes later,
gdsc_enable() runs before the parent PLL is re-enabled, which can time out
or wedge mdss_gdsc and cause display probe to fail with a blank screen.

This is the same GDSC wedge documented in 703db1f5da1e ("clk: qcom: rcg2:
Cache CFG register updates for parked RCGs") and 01a0a6cc8cfd ("clk: qcom:
Park shared RCGs upon registration").  Adding a disable_unused callback to
clk_rcg2_shared_no_init_park_ops to park the RCG would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-dispcc=
-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com?part=3D1
