Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585756;
	b=xU9dfiyLzvGNdM9GodDl2RcbWqgU81yrSYV0hIJepbNiWLhiVWMxy/oRtAF10HaZnl7C
	 U8nJMub+RB3TSem/CQQfWbjbunbf5qeK3FmarTuSNGjsFvDi2UACMPN7yYUgo0inDHrhN
	 YBgTBfMG9WUD228XCvllu/tGHoCDv+uWLhJnW+iAXATBbYWX4KsFbjQg5StfVxF9t5znR
	 OS9Ch0jwjUZLPWn37B9uaNdE2ghmYLeosdsZ1DZfSH9KzMw8aA4VnR1sgGdFP83AiAaCY
	 FXcPTzn3kptJjJqwRWs535YiRiNNPvC6UetL14pSaUfV9Iwyqrc9Z2gmYiXBZWAnnoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585756;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=ehr2vnt5hwWEeQramG8GZiEEC2RSPBEnGv9xNOw7a00=;
	b=BiNhlRDZY2DrnlLyR+jB2b2fwcIN+gIK+XFEHO39NFkz3TcNJ0FVuFMq0+A7wBbtBdPw
	 T+vyoWONw/DDImiqUY+LMohg2xSOLkUb66zP0HdTyEfxenyPw6OVrDatuur2F8iu3c1Fg
	 Zmf9DEXBXw2Yoq0RvknIFU9r5u+W5IkotoMZhOVnks+jrwVsGjqyR8VsTo4E12htskZ3B
	 RINlFKDXqjr98KZmfdrs74dIL4Zp9aVAGdGvWcMPguAstWpsLKQpmH43mIXIeHelQ4NpS
	 GRBKGgVJhmpeoBK19ghHYT4Lvd5WXpYHC8j4Gh8THlKlQvaPihRphNJsYahFkb6aJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uO7rUsbQ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA77606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 09:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uO7rUsbQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3C5EE4E41A14;
	Fri, 18 Dec 2026 09:22:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 123AC6054E;
	Fri, 18 Dec 2026 09:22:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 10399103C14F1;
	Fri, 18 Dec 2026 10:22:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585752; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ehr2vnt5hwWEeQramG8GZiEEC2RSPBEnGv9xNOw7a00=;
	b=uO7rUsbQ1F+HSelvuJSJB0scJ0ksNdllvz5Ggs2HuSQMqhjmRNBHGi+2CFTLl+JitFuhoI
	XiN/u12aBeFmiZundpM26TolquSjVS2IfKcMWEIkPh7SnJVSGtYD5Xt6lszi8amGpqIpMJ
	WqJB+ebefv76baWwjdS7zkexNhRUQ7AMhYpyShHBqwQqLPqhzjqfkXzlVlJSaZ6FpDI+2+
	zRDpLUFRvasXdCv3+3kNHp6x1vv2W4EN6MKSfVIQy95ivw2FXG2rU5AVxXOP1V5lSH15ts
	24nB8Pr9KuW0yOuS9qRW4FYvyWKi9WF2NdgDW7IA7L7H3gJhzEaDeMFvt1qfnQ==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 10:22:29 +0100
Message-Id: <DNNQYSUVP6ZC.1Z11J5C61QOVA@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH v2] clk: divider: Skip odd divisors for
 CLK_DIVIDER_EVEN_INTEGERS
Cc: <linux-clk@vger.kernel.org>, <benoit.monin@bootlin.com>,
 <ccaione@baylibre.com>, =?utf-8?q?Gr=C3=A9gory_Clement?=
 <gregory.clement@bootlin.com>
To: "Li Ruijian" <li.richking@gmail.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218030453.2620583-1-li.richking@gmail.com>
In-Reply-To: <20261218030453.2620583-1-li.richking@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Li,

On Fri Dec 18, 2026 at 4:04 AM CET, Li Ruijian wrote:
> With CLK_DIVIDER_EVEN_INTEGERS, the divisor is 2 * (val + 1).
> clk_divider_bestdiv() and _next_div() still consider odd divisors,
> and _get_val() rounds them down. Skip odd divisors in the search.
> If the rounded rate maps back to an odd divisor, encode the next
> even one.
>
> For a 200 MHz request with a 1 GHz parent, clk_round_rate() reports
> 200 MHz (/5), but clk_set_rate() programs /4 (250 MHz). With the fix,
> both paths select /6 (166666667 Hz).

Still nothing human written sadly. Did you give it a try?
At least it is short, as requested.

> OpenAI Codex found the mismatch while checking clock rounding, wrote
> the fix, test and commit message, and ran KUnit under QEMU.
>
> Fixes: 6a136805e3c1 ("clk: divider: Introduce CLK_DIVIDER_EVEN_INTEGERS f=
lag")
> Link: https://lore.kernel.org/r/20250903-clk-eyeq7-v1-8-3f5024b5d6e2@boot=
lin.com
> Link: https://lore.kernel.org/r/sashiko-outbox-167746@kernel.org
> Cc: <stable+noautosel@kernel.org> # No EyeQ user sets these rates
> Signed-off-by: Li Ruijian <li.richking@gmail.com>
> ---
> Changes in v2:
> - Shorten the commit message and keep one example. The driver fix
>   is unchanged.
> - Use stable+noautosel as suggested by Th=C3=A9o Lebrun. Only clk-eyeq
>   uses this flag, and no consumer sets the rates of those five clocks.
> - Drop the extra register check. The cast let readl() access the
>   mock register to check that /6 was encoded as 2. clk_change_rate()
>   already reads it back via clk_divider_recalc_rate(), and
>   clk_get_rate() returns the resulting rate.
>
> Link to v1: https://lore.kernel.org/r/20261217105119.1325815-1-li.richkin=
g@gmail.com
>
>  drivers/clk/clk-divider.c      | 11 ++++++++++-
>  drivers/clk/clk-divider_test.c | 25 +++++++++++++++++++++----
>  2 files changed, 31 insertions(+), 5 deletions(-)

Reviewed-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

