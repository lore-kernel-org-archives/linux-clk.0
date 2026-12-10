Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914344;
	b=HRzZjx9xmleBCjyRUF4xP8RoHdzvxik8Q0ksTYkXzEhtcA/CF7Ya6fxHFgzaJhCj1NP3
	 qf+no2GoYiGRmPiV07HEhEyHheIV7rNpIJ841zVys6D4Mys0hFOM2azCmYl5WuQSozZtQ
	 Bx7SdunaXI/dUPp7BlF1XPA5i8eImK49+WaSCpU8SOIkyxYkmPcvQQZI3Kj8dmIDnsV81
	 a32l1O8ae6CEBAqB//ugPKcYScOcfU1OQIOXzl7bsAKE8xuRwrol7ofjYnkG5KyahknAi
	 K5rZz/D8YsVsu3fyeAZV3pf0C8yAHDWJPRR9l5csayMES6z0JNq8bKQcFqy5oOKtxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=lgiNwGg35gQhafiT6hAqBZclySl9R5AKsKQEcAHjNZ8=;
	b=01pJr0SEuF2hr2pnufhlSTPwrBdofFAxYS3/9nMAh46GVCJdIg56gkfLSCrbXLEfL9lY
	 7Yf01ZnCB4D766RQZbDjk1K7MXKitsZSxQvZFXVFcs55C8T7HGzX9Ji/+eEbP2phLQ8XC
	 t9PJ3hyNHhOLmyLLLC1JjMuHp5aadmpYvolbH50rzfeRiZHma0owkkVciuFNWqXRcx+7o
	 Wlvc9vfXXF5DyXW0rd/uSauI5hCLeVvFDSg/EqqpKYowCHEhI+vrBq0M73w5yWfdjygAD
	 ipDz0Qv7UwL01M3LoCt4/xzkQZmRkQ484Cc5pYrTNtIoGR+fDqYks8e5+zStXePyxPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oV0SrszU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47831606A31A;
	Thu, 10 Dec 2026 14:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oV0SrszU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFAF1F0092B;
	Thu, 10 Dec 2026 14:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914344;
	bh=lgiNwGg35gQhafiT6hAqBZclySl9R5AKsKQEcAHjNZ8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oV0SrszUR3gMhxJPtDQzPMLCQaRZzvJtgjDfBZoFxqRWWsOtuhD2vYeednD2zGx+d
	 aoGSY6rKzWUcqkrzrOjQi5czCGtbnaDvsKfNbWOzi9T5HIHDambpLlbSEvvL7Cxdp0
	 yQH6ab3c8fkOqJgzGrgMDdDD3p9WJD8NmBbs1vn9ZmsKlgup23qjIzHJLtZzDvPKks
	 3wabZwJInarKTe0RrGtcC/lAt5vYOMjQOty8lYCnW8Rxfx9SL5Kf2bXFAsYoUFVIBh
	 zfEOWgAPqI0LXb1vUKOrwJkZxn1oWWeMLahkW5/DHnjUOi9vX1NnsEl2P3uUwXj3c0
	 m0LLkM+zS/ZBw==
From: Thomas Gleixner <tglx@kernel.org>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
 sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 joakim.zhang@cixtech.com, radu@rendec.net
Subject: Re: [PATCH v5 2/6] irqchip: Add the Sky1 AUDSS auxiliary interrupt
 controller
In-Reply-To: <87h5guoey9.ffs@fw13>
References: <20261120053529.371923-1-Jelly.Jia@cixtech.com>
 <20261120053529.371923-3-Jelly.Jia@cixtech.com> <87ecc0q2im.ffs@fw13>
 <axAQ8Yw7TW0U7p9r@ubuntu> <87h5guoey9.ffs@fw13>
Date: Thu, 10 Dec 2026 15:52:21 +0100
Message-ID: <878q1xi3x6.ffs@fw13>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 03 2026 at 11:07, Thomas Gleixner wrote:
> On Wed, Dec 02 2026 at 20:37, Jelly Jia wrote:
>> My understanding is that this waits until the resource accesses have
>> finished before suspend or teardown continues. This relies on GICv3's
>> ACTIVE-state support.
>
> So it works by chance and not by design.

I just figured out that it does not work at all. See:

  https://lore.kernel.org/lkml/87bj6ti456.ffs@fw13/

