Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532482;
	b=nPFF21F8IV8NpCEQQBOX82UInrZUfbjDVxYGj7GckVd0HLiMO8wyBI5q+48NjEJiFXtC
	 z6jURDqglisbfCnzAOhyZVVgj/kpxJXPkf5lTY7ubjB+x7TDY+AwUkM3Bv998FUALmgal
	 fZyliNTByagBN7iMYDOaF+tdckVnEZtCSfl5dGiz6VWpfQ/0B0wYc1MaA8txxflGyg76A
	 1nhQhhZojxCdyfSeb6BY9zM4BVEnWz80k4vqT2mG9rs5ys5oyHhdz3RP6/rD298z9/Md+
	 jM22NRHgL8B3b3rIgPa7mU0yu93CJMuXFFkV2WSmDyF8vCVa424bqwXmBeyS33TA8tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ejnNsm8djoMkCsgES5rI1rq3UVmiSW+55P5FWG77JE=;
	b=KloD36qEs++EfPCbZQo6C6/Vkls/PcQoKZ0nIpVyh+8cpDE0nAu85NurgVZ/zvmdjsPJ
	 9M8FzLxWDNVQfiQ3CYWMf5cv6uWo3l9NL6uh5sAAt0to2gae2SqOY6cauyudh73jCrYJF
	 nDpDnPXOtSZ1DD+2oRXMT5MYfbpF+ddXuPVJWikx0u8Bt4i5ay6axiuVOccgUN/MHSltG
	 KULgTNhPpjbmE/YNTGkunVMqJJsmOWapfhQc/+fMMzNJ5RznMMVRIE2fzImc88upUtVPW
	 3BsARtRJJJBE5tSgs/SRF3lhwKC5TiI/zCqZvxB7qbNCIjwdyGJygdrOA9Ne///qLQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioIwE46c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98588606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioIwE46c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190101F000D9;
	Thu, 17 Dec 2026 18:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532482;
	bh=+ejnNsm8djoMkCsgES5rI1rq3UVmiSW+55P5FWG77JE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ioIwE46cmexrK3+Ue1q2TYA83XyL2YLTcxrG8xDzh2uWE/Tf3OozF3rBAGRKsu2BX
	 mIZiVPWhS8cSfHflw1kOwhXdugCH64Sv+97Pkzyu+6wdOAEKMa22Pu7L+ASZEil/3R
	 YwVEncPDxbFDMh2tMyFpEiMwJP0vX7jrKythEuGFJd5JvxTcmXseWkhK2tZXnPXd1W
	 UX+OedS4me7UJlALYaaYjM/U5jtERIoGQCLLzNycFJhYSIili4XaYrP9GgcGAXy1dY
	 /wERx1RjjlGy4JNts/c308rbKWp1qdKY5Bxy2tcz+8ueTagmZNkD0Mn48IhmLVAShG
	 nniLk7BunbqaQ==
Message-ID: <sashiko-outbox-275925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 07/11] clk: meson: pll: avoid infinite recursion
 when rolling back rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-7-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-7-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:34:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: meson: pll: inconsistent lock-failure logging and ignored
  rollback error
--

commit 0999243ddca83800940a348e97585c2b6d57c5a0
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: pll: avoid infinite recursion when rolling back rate

This commit splits meson_clk_pll_set_rate() into a helper taking a
try_rollback flag so that a lock-failure rollback only runs once instead of
recursing indefinitely.

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 72092e477c692..0f729ac1f9da1 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c

[ ... ]

> @@ -505,20 +506,31 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw=
, unsigned long rate,
> =20
>  	ret =3D meson_clk_pll_enable(hw);
>  	if (ret) {
> -		pr_warn("%s: pll %s didn't lock, trying to set old rate %lu\n",
> -			__func__, clk_hw_get_name(hw), old_rate);
> -		/*
> -		 * FIXME: Do we really need/want this HACK ?
> -		 * It looks unsafe. what happens if the clock gets into a
> -		 * broken state and we can't lock back on the old_rate ? Looks
> -		 * like an infinite recursion is possible
> -		 */
> -		meson_clk_pll_set_rate(hw, old_rate, parent_rate);
> +		if (try_rollback)
> +			pr_warn("%s: pll %s didn't lock with rate %lu\n",
> +				__func__, clk_hw_get_name(hw), rate);
> +		else
> +			pr_err("%s: pll %s didn't lock with rate %lu\n",
> +				__func__, clk_hw_get_name(hw), rate);
> +
> +		/* FIXME: Do we really need/want this HACK ? */
> +		if (try_rollback && old_rate) {
> +			pr_warn("%s: trying to restore old rate %lu\n",
> +				__func__, old_rate);
> +			__meson_clk_pll_set_rate(hw, old_rate, parent_rate,
> +						 false);
> +		}
>  	}

[Severity: Low]
Should the pr_warn/pr_err check gate on try_rollback && old_rate rather than
just try_rollback?  When old_rate is 0 (for example, when a pre-divider with
CLK_DIVIDER_INVALID_ZERO yields a 0 parent rate at boot), rollback is skipp=
ed
and the unrecovered lock failure is only logged with pr_warn.

The return value of the rollback __meson_clk_pll_set_rate() call is also
ignored.  On a round-down table-based PLL whose initial old_rate is below t=
he
lowest table entry, meson_clk_get_pll_table() returns -EINVAL and the rollb=
ack
exits early before restoring the old parameters or logging pr_err.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D7
