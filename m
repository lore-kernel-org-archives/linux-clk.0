Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438077;
	b=zkF56zNk5oeiWVm35hlGusJHIKTRpdMkqiGf5Z9SJwqWJ1tThV6OBKi6QqMXTSYLPBdr
	 xOlOUY2UnOU24lZ9WDkX5kCFmL31ifUH4ku0Q0+CSc14V2VGaqTBOHqdxgJfVY3IgUnf8
	 xegpynNKfz3L2bdcvSuGCmIy0RAlbTfXh6DLvB34YQZADY67vcxxCOYEVNiyG1hxxknNC
	 gM4HcO6yegN6m02KvHMUzRchlPfQS+uyhqc0PnkAjmgtPUd2P6uLCAzrbHJTEwXQsJs9m
	 m0xlI2qpWeO6GSBwNi1OyA6g0RumCRerUtWQCA4XArL30dSbTQc6fbQ65Go++p2g41Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+5jzIMF5XGj/j0L4ofQHCmWkpJAvZUzvbPRgWTCr1dg=;
	b=SoMbHO+GYT1yuICiFpVzlVTVl4YpgXoU+jgaXKFq7ctfqXc0MsXPDOeXZoRCm6B4bV1G
	 ZWfNYbLWfGJw5BWIaCfE1l+3pnlHJL13UEKldWt9RSn9Scs/Lto/MDFT3ckFYRD5U1Yhg
	 7uwr8SzboTuwJ8QXm22BCGPrBd3kKHGfPMKEv7Y7PLOY/cPLxQ7F7PGJIWu0rFePItpd8
	 1ncXEY6fUzqJzoTxJqOWbThbwCK8xP4+laIW+HLVxDuzg/NFtqTYPSK0Y9tM9RlX5VGPn
	 rRxqsXzWuUsOMcItGdxTbn/MZ8y1nB68GtEVKPuS+Z60OSWys7sa42Lv+mJNrdXek5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CI4/J4bh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D091C606A333
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 16:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CI4/J4bh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D861F01566;
	Wed, 16 Dec 2026 16:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438077;
	bh=+5jzIMF5XGj/j0L4ofQHCmWkpJAvZUzvbPRgWTCr1dg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CI4/J4bhsx6rhTwaLgTVLgpaSpVlyHOaz5sWUdX6nFbkiQFDOU/SvWq5fOeMCuiLR
	 ++Q4qOEk1TbAkl1B5Y0jyU5TNhi3WuWFpgYo+5Z33TMnrGcvDWGP/TyjbVytQ2Ea48
	 TFSsIJW+YwM856zkB5VvUTNxAYpoynS1tFYTe582N5Bj5X0+LT+0Get+KQj3WzKUMw
	 f1AhgpA7brXoq+LGukkA8UnEzk4LP2+5pQkN1Kru1k/zZnxbESNNwNKy1uRBB9vmMr
	 F+rEbjgmf89AIoC85mveI/giINSELyy0fOKKmOlHwgKTQu/iuGSEdahO24+/5j7toX
	 zSvd/4ioEV2og==
Message-ID: <sashiko-outbox-273456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] cleanup: Add a nullable conditional guard helper
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGVuZyBGYW4gKE9TUyk=?= <peng.fan@oss.nxp.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261217-clk-guard-v2-1-dc9da41ff2d6@nxp.com>
References: <20261217-clk-guard-v2-0-dc9da41ff2d6@nxp.com>
 <20261217-clk-guard-v2-1-dc9da41ff2d6@nxp.com>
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
Date: Wed, 16 Dec 2026 16:21:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cleanup: DEFINE_CLASS_IS_NULLABLE_COND_GUARD() drops pointer
  qualifiers
--

commit e9ff2aeea11de9bc88ca45250243fec78e35f48e
Author: Peng Fan <peng.fan@nxp.com>

cleanup: Add a nullable conditional guard helper

This commit adds DEFINE_CLASS_IS_NULLABLE_COND_GUARD() to support
conditional guards for pointer classes where NULL indicates a successful
no-op and ERR_PTR() indicates failure.

> diff --git a/include/linux/cleanup.h b/include/linux/cleanup.h
> index 1e09aead4b080..a4aee8f893b73 100644
> --- a/include/linux/cleanup.h
> +++ b/include/linux/cleanup.h
> @@ -391,6 +391,19 @@ static __maybe_unused const bool class_##_name##_is_=
conditional =3D _is_cond
>  	__DEFINE_CLASS_IS_CONDITIONAL(_name, true); \
>  	__DEFINE_GUARD_LOCK_PTR(_name, _T)
> =20
> +/*
> + * For pointer classes which encode acquisition failure as ERR_PTR(). A =
NULL
> + * instance denotes successful acquisition of an optional resource, not =
-EBUSY.
> + */
> +#define DEFINE_CLASS_IS_NULLABLE_COND_GUARD(_name)			\
> +	__DEFINE_CLASS_IS_CONDITIONAL(_name, true);			\
> +	static __always_inline void *					\
> +	class_##_name##_lock_ptr(class_##_name##_t *_T)			\
> +	{ return IS_ERR(*_T) ? NULL : (*_T ?: (void *)1); }			\
> +	static __always_inline int					\
> +	class_##_name##_lock_err(class_##_name##_t *_T)			\
> +	{ return PTR_ERR_OR_ZERO(*_T); }

[Severity: Low]
Does DEFINE_CLASS_IS_NULLABLE_COND_GUARD() break when used with a
const-qualified or address-space-qualified pointer class?

For a const pointer class (such as const struct cred *), returning
(*_T ?: (void *)1) as void * discards the const qualifier and triggers
-Wdiscarded-qualifiers, which fails builds under CONFIG_WERROR=3Dy.

For address-space-qualified pointers (such as __iomem or __percpu),
passing *_T directly to IS_ERR(), PTR_ERR_OR_ZERO(), and the return
statement triggers sparse warnings or GCC named-address-space errors.

Converting *_T through (void *)(__force unsigned long)*_T, matching
__DEFINE_GUARD_LOCK_PTR() directly above, would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-clk-guard-=
v2-0-dc9da41ff2d6@nxp.com?part=3D1
