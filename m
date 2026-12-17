Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517941;
	b=OQsn/vVM9vc5XSl5Mj/9nODCtsVjfqaJWW1IP+W1im87j0igmghwu0ydcI0MJ1P1r3WE
	 nWeN1MBz7r9jUWZLw70BtFs7qkCS2/YNM3IP6vX9etUdRCQik5wgvaPsr7PYPp3AO0eoW
	 DVg2wdbCMJNJVnWEYdrbPuX17WRFG6oY/7LHJ/yJtfdHguP9Xo4sTo3vhUhZCaAtWzyTc
	 T1cgkwfY1JLOM6j/32QXw2+VDtIdoIgCe+NFUDkClhXH3N/NxlYUkbA3MjuvpztHUUosS
	 rtLjAv/TXg9fVcO4XpWVZMu4x2wH1mrcnjGYuQCz7ih3sqRIeZ5dh6bgQ6pOf7eNXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517941;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=m6M81g4mRdLsSM3MDbTAlOKUtEXWXylhvkuhfDeh36g=;
	b=1T7o02BaegkUSVdLT/ouCmJ+VN/hAX99rZfIiky41/5J9l4kR45Pah8XX9y0e8ts/xax
	 6Po/W7BK4rSUwGJ+wAtTuQ5Y/g5NIkP57ZB6+HK/fFnW7NS02YPqbHRko7XnEkMwvj4GB
	 8vr3MNShlLfN/pM9spsMhCqIJ1Px5xXlcT5Hp7KFVcCbIhlf5SA4ZRzBqD+QWjoYg/5Ka
	 /79+Yjkq1QOdpB4VYZqIz6yWdGNTM+PUN0kK2Tce2MZ13tic0RQ8H+VKy5NmP/7/EdDh9
	 0ALSTYNTJrP9fEOt6fZoGMwfwOzEbvevCjZyAAQcuK57MD3sHmqQnG1JKoAUf1ecClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1gnfhf0o;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698FC606A339
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 14:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698FC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1gnfhf0o
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E08914E41A00;
	Thu, 17 Dec 2026 14:32:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE685604ED;
	Thu, 17 Dec 2026 14:32:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 24A05103C1C62;
	Thu, 17 Dec 2026 15:32:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517935; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=m6M81g4mRdLsSM3MDbTAlOKUtEXWXylhvkuhfDeh36g=;
	b=1gnfhf0oo5t2+CQFeq60AOigK486yRvZ6IAnVjjJ7C9LFf56ONUHS0+8BSrMiyEyzQhnbN
	cGJGinmTc0cqoOcG6rG5nLVGObnMoPSVVNMsul+tyT6pQnbLhs9esPIQ6TMqnbGC20hZKa
	ndbKFsZOXqXUj3WipiirmSkzTV6TsZNuNyxWicU9WlX7TxzsNCNExsPuChJkNeb2TA+uuk
	n5nrqLZDJI/dLxUFIAoACDXkhVPbVA6autK1qTHkeXm1dr2+xllQuHgX+e/+6e3UgPx0sN
	vA2YzhcNSzOsAj7nRAWqcVc2pfqVWM0ADiJ2qAz8ZoBwAM1wkFsLj70Y/BpDRw==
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
Date: Thu, 17 Dec 2026 15:32:12 +0100
Message-Id: <DNN2XE6RLATO.1M9N4XRKQCAA1@bootlin.com>
Subject: Re: [PATCH] clk: divider: Skip odd divisors for
 CLK_DIVIDER_EVEN_INTEGERS
Cc: <linux-clk@vger.kernel.org>, <benoit.monin@bootlin.com>,
 <ccaione@baylibre.com>, =?utf-8?q?Gr=C3=A9gory_Clement?=
 <gregory.clement@bootlin.com>
To: "Li Ruijian" <li.richking@gmail.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261217105119.1325815-1-li.richking@gmail.com>
In-Reply-To: <20261217105119.1325815-1-li.richking@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Li,

On Thu Dec 17, 2026 at 11:51 AM CET, Li Ruijian wrote:
> With a 1 GHz parent, clk_round_rate() reports 200 MHz for a 200 MHz
> request even though the divider cannot divide by five. clk_set_rate()
> then writes 1 to the register, selecting /4 and running the clock at
> 250 MHz, 25% above the requested rate.
>
> Treat the fixed factor of two separately when rounding with a fixed
> parent. Rounding the halved parent rate up preserves the result of
> rounding the final rate up, even for odd parent rates. When searching
> parent rates, step through the even divisors starting at two.
>
> Encoding the rounded rate can still yield an odd divisor. For example,
> 32768 Hz divided by 254 rounds up to 130 Hz, but dividing 32768 by 130
> and rounding up gives 253. Subtract one before halving the divisor so
> that both 253 and 254 select /254.

Do you understand this commit message? It is super hard to read for me.

Please make it a brief paragraph plus a concrete example (human written
ideally).

> OpenAI Codex found the mismatch while checking clock rounding, wrote
> the fix, test and commit message, and ran KUnit under QEMU.

This brief sentence is good and can be kept!

> Fixes: 6a136805e3c1 ("clk: divider: Introduce CLK_DIVIDER_EVEN_INTEGERS f=
lag")
> Link: https://lore.kernel.org/r/20250903-clk-eyeq7-v1-8-3f5024b5d6e2@boot=
lin.com
> Link: https://lore.kernel.org/r/sashiko-outbox-167746@kernel.org
> Cc: <stable@vger.kernel.org> # 6.13+, needs adaptation for older trees
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

This patch doesn't need to land into stable@, you can stable+noautosel@.
It can never trigger: clk-eyeq is the only user of that EVEN_INTEGERS
flag and the five clocks that use it never have their rate set.

> ---
> On next-20261216, booting the clock KUnit suites with QEMU 8.2.2
> (TCG) on x86-64 and i386 exercises the public round/set/get path
> using the existing in-memory register. The test reproduces the
> 200 MHz prediction and 250 MHz readback on the unmodified divider.
> Both are 166666667 Hz with the fix.
>
> For backports, older trees lack _get_div_round_up() and the KUnit
> fixture. Round the parent up as parent_rate / 2 + parent_rate % 2
> and omit the test where the fixture is unavailable.
>
>  drivers/clk/clk-divider.c      | 11 ++++++++++-
>  drivers/clk/clk-divider_test.c | 26 ++++++++++++++++++++++----
>  2 files changed, 32 insertions(+), 5 deletions(-)

[...]

> --- a/drivers/clk/clk-divider_test.c
> +++ b/drivers/clk/clk-divider_test.c
> +static void clk_divider_even_round_and_set_rate(struct kunit *test)
> +{
> +	struct clk *clk;
> +	u32 *fake_reg;
> +
> +	fake_reg =3D kunit_kzalloc(test, sizeof(*fake_reg), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fake_reg);
> +
> +	clk =3D clk_divider_large_rate_init(test, fake_reg, PARENT_RATE_1GHZ,
> +					  0, CLK_DIVIDER_EVEN_INTEGERS);
> +
> +	/* /5 is unavailable, so use /6 to stay below 200 MHz. */
> +	KUNIT_EXPECT_EQ(test, clk_round_rate(clk, 200 * MEGA), 166666667);
> +	KUNIT_ASSERT_EQ(test, clk_set_rate(clk, 200 * MEGA), 0);
> +	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), 166666667);
> +	KUNIT_EXPECT_EQ(test, readl((void __iomem __force *)fake_reg), 2);

Is that readl+cast complexity required? What does it test? Why read the
pointer that way?

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

