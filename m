Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912180;
	b=0W70ZUhbHuTpwMgESm23JeP/y9MTbsjg/aBHiAaRz+UNSFho9dCL4+UdjJd9KVLX1FIC
	 tHeKfa/0Tcu2jtOr3hYIdoBcoQ7woDMj8nwJyVCxvyufCwEsf32b4HaK7JpTYr5SonXtB
	 M7HiYyE6U7IthNiJhZhrkgzKkBxDCmI+1v5Esk8shqjJlbyGSfGB1Y7MtmqOn/oMIEfw8
	 2cTtIom9zzKSdUTmyBHcyPWe62UKRlgDnLaILuBvAUhG2yf+ubXc/DMV0EehevV1FL35t
	 +Cu6FgtvXmZ3MOdfQoGrzsFvAJmwVB6fIW/RVDyBk1ies9G++X4xjR/eZf2CqJqAbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9feFJnNzIbl8z6Ez9Q6zdfFtIxY0WRCs/VGOnbHAw9g=;
	b=ZKNQmB1BA4o0/iTtL3tMySBLG6b9qPjP9EcGYeSdmNpkryKWiwtdTYR3dUofOoWHwvl2
	 Qc6oHuCkaRZFAi6kFGMm/4N+vTmmCzaQmyLYsD90e+hZSH/EUQy57cbyoq/kbHsQRdPnm
	 9CFFHE0OejBqV7gBqhs8JweXn1qRmJhKuGsKioaVh+VSaAZQSYbi6+ny7iS9pet5Wpvpq
	 8q3wwXhF/Jcuo8Lg8VGOI9YOjOkek2Lea8XjZfGMC43toixt7ngkyp9R7qDX0biLSSvQ3
	 pYhvXGCxiNADAq7E23RMZKdL0UXuyS3wWftFaDLt42nF0G6KjR1OcxaowoLPhHIrIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3J+6ob4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D5A606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 14:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3J+6ob4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9F061F0092B;
	Thu, 10 Dec 2026 14:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912179;
	bh=9feFJnNzIbl8z6Ez9Q6zdfFtIxY0WRCs/VGOnbHAw9g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V3J+6ob4cbHrbllaRjLMA95mJvhHTaLXvapvQ1SKP8fYc0vZI492wAcDfvvzSDw/E
	 7E2+++73rlffVX3rGpMAWufCHKkhX9/zHb9J1qpIcFnv02roYZz1a/KZA+U9GOTabv
	 BjxW3anHocErNHnmS3fxXcqWS2e68Gx9O8lMsxO24tBBcaroX+1IyzavDfUscatB8g
	 gHTi9qpldz9Q9SfGIkcW2N2g4mZqPk71qYw+ynCMmMULI1nOCinGZHH87ToGkyFFjg
	 v+KGtrQsPLwJ3haWlpgBCAMQEPzeFsAvm8dugkCSUDvjGz+hG6QPpo2FzYMiQBK+/6
	 IY5Oj2TTYCvlg==
Message-ID: <sashiko-outbox-261254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/4] clk: Add helper function clk_find_hw_dev()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261210140456.147872-3-paul.cercueil@bootlin.com>
References: <20261210140456.147872-1-paul.cercueil@bootlin.com>
 <20261210140456.147872-3-paul.cercueil@bootlin.com>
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
Date: Thu, 10 Dec 2026 14:16:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: unused clk_find_hw() wrapper left in drivers/clk/clk.h
--

commit 21e2bcb4ebfcc0c594543b5453d67198ac49292e
Author: Paul Cercueil <paul.cercueil@bootlin.com>

clk: Add helper function clk_find_hw_dev()

This commit renames clk_find_hw() to clk_find_hw_dev() with an extra
struct device * parameter, updates its callers in drivers/clk/clk.c and
drivers/clk/clkdev.c, and keeps clk_find_hw() as an inline wrapper in
drivers/clk/clk.h.

> diff --git a/drivers/clk/clk.h b/drivers/clk/clk.h
> index 5009380863a9d..bdb48ab333a50 100644
> --- a/drivers/clk/clk.h
> +++ b/drivers/clk/clk.h
> @@ -19,7 +19,13 @@ static inline struct clk_hw *of_clk_get_hw(struct devi=
ce_node *np,
>  }
>  #endif
> =20
> -struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id);
> +struct clk_hw *clk_find_hw_dev(struct device *dev, const char *dev_id,
> +			       const char *con_id);
> +
> +static inline struct clk_hw *clk_find_hw(const char *dev_id, const char =
*con_id)
> +{
> +	return clk_find_hw_dev(NULL, dev_id, con_id);
> +}

[Severity: Low]
Does anything still call clk_find_hw()?

drivers/clk/clk.h is private to drivers/clk/, and both existing callers
(clk_core_get() and __clk_get_sys()) are converted to clk_find_hw_dev()
in this patch.  Adding the struct device * parameter directly to
clk_find_hw() or dropping the wrapper would avoid leaving dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140456.1478=
72-1-paul.cercueil@bootlin.com?part=3D2
