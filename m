Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833965;
	b=HADyb/Zv2oV8IUschdPDPUKriT3o4hXslXqABmqN9E+Inc21f2wxypwVoibjKIsSEZy2
	 Fz8/XXoI4/DYck3L15YyxpaVm84lvY92o42dG+kbZzr6YtT7cWISwVUCCJyUBn2KTYmNa
	 C2hzfRfbju6J4qdEgT3NOLz10FhRJmSwwnZTZtqWMO4YCsLfZxq6Q7z819n30FhKfJNgN
	 AgZ/Rr19mL5WWo3CErBdeJOgcxp3M9o4mxf0rXw8ZmiIPN5RVQrgzX6mYgcdHXy+Ii2IM
	 rgIZ4yBvBlE/A0O6JrAxurFSCXXK9LW6aue7iwKwr87p5JXlGISne5MJRobTxiyR83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833965;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p3m4N7tIWEQBjeMv0+PbAIf+kgshHOGZL2U/wUcyC6M=;
	b=YrDs0yk1ruD/9JLzY7a48djeJFFh18cLVlX8m1EMcOQhp57Hm63NoFlbLYYe+Ix4bzAU
	 PjVK9bUUCOgRgjy38abfdrvP4qaqZJStox1mz7AI8LPTMNIrLRni5iyGIlJgN+YP4USBY
	 +AutS5xVgK6klO3L1kthzBtPX1CAxg2slwGNOE7s6sGa+Da0y054xU07RuZoxo0/0Awne
	 KXxSmviTj9AGmRpjYnhEfYxi+0qhXjqTjGdua7aq+Uca4P/N/amxqeqOk8Mkx1Jmpdzt1
	 pTdSAdFLQX1/EFDT/O4fAfBAm2NXAGQWr+nImn72izcnrkXSzCbw2cA7mLQ0FRqpgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY1FurPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BE2606A31D;
	Wed,  9 Dec 2026 16:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY1FurPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0857E1F00936;
	Wed,  9 Dec 2026 16:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833965;
	bh=p3m4N7tIWEQBjeMv0+PbAIf+kgshHOGZL2U/wUcyC6M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aY1FurPhPmNfTE/crK0GUZiqWaIF8cXdcNqIaNeaBZRC2223wJBvbEXkcDXStVdTv
	 aWWa+IPOFthTQNwoW2yRQk4pdSQfOY0vJfL6eSV/4Nc7NhI88V/CaRSMjCDjJ9xK0I
	 aUh4YE4wa34vkVH48Ap6AY2nIGb+19JXC+7uYzu9Tef+YRg6QfyAmtV3RkZL/aGyiN
	 UI8wOA6K58fMEWR3BGBfvPlLr9QHQE2FFER5jEafwpN51i4lHpkLWoGh4ziCVan8/E
	 OkcYWqYSj4K3dzm2VeHzkuuCo0HNARPD2mXvvh+l/zwYgt7G6y1HYfYCE0W1Z7UL4a
	 a9LbcS83qOYBQ==
Date: Wed, 9 Dec 2026 16:32:41 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev
Subject: Re: [PATCH 0/6] Move DB8500 PRCMU clock policy into the clock
 subsystem
Message-ID: <20261209163241.GR12361@kernel.org>
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>

On Sat, 28 Nov 2026, Linus Walleij wrote:

> The U8500 clocks will need some extended features going forward
> and I don't want to force Lee to review clock patches just
> because there is half a clock driver in the MFD PRCMU
> driver.
> 
> Move ARMSS rate selection and CLKOUT, peripheral, PLL and DSI clock
> register programming into the Ux500 clock drivers.
> 
> The MFD driver continues to own the shared register mapping,
> SoC PLL/SYSCLK firmware commands and mailbox synchronization.
> 
> Drop the unused partial-25% APE mode, which was emulated by
> changing clock dividers in MFD.
> 
> The final patch removes a bit of policy from the PRCMU
> driver, it will be managed by the clock subsystem.
> 
> An LLM helped with the mechanics in this patch series.
> 
> This series requires the following prerequisite patch:
> "mfd/regulator: db8500-prcmu: Remove EPOD regulators, v2"
> https://lore.kernel.org/mfd/20261127-ux500-epod-regulator-removal-v2-1-0ccab0f430fd@kernel.org/
> 
> ---
> Linus Walleij (6):
>       clk: ux500: Select ARMSS firmware operating points in the clock driver
>       clk: ux500: Move CLKOUT programming to the clock driver
>       mfd: db8500-prcmu: Drop unused partial APE clock divider mode
>       clk: ux500: Move PRCMU clock register handling out of MFD
>       clk: ux500: Separate the PRCMU DSI clock implementation
>       mfd: db8500-prcmu: Always submit an explicit APE OPP request

MFD patches look okay to me.

I guess you'll need clk Acks before it can be taken?

-- 
Lee Jones
