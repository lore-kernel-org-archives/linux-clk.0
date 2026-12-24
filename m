Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082233;
	b=TvWqIAKFN1k0vY55R/3gwJ0DkPze785TqQNgy+FDDN6wOviwhusOufxf9Y0vVV51mpF6
	 sx6bMZBaVTN1CTYB4r3WjZ8ssrT5nBGxkvMLZYfR5Evn/8CzpYMYJp2CbB+EvbZuMi/i3
	 ghbB5GZohzHmseObsYCbux0uJA4jRvkE0qr45/wYdAuqv3483YMqwl/Q0OU1klBr34WdP
	 WCSgAvKUPQTm8eQwK2Y0I8TymigdLzBYQdSusoaJCBvyQ6VHvcGEBqhg5umztQ4rsdHEm
	 sCUjRVqgLwpPmNjuQPSBm1qJtiKrFqLa9mAkb17+wZTNMR4lHf5I/9+cbs6+5u2oz9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082233;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=V4KQkqsFDNQvP70QVx41k2koarnQ1leoTPLaIxmK7ew=;
	b=x10h1XQfw0vFWVc87Zn4VeioxDIOSTQ4mYG76MSbzY3RdK5a5yBTv0RXRsukMHfIGo8T
	 ZNmObGGRIYEqxuKgLkfbFWg0Eiv0FwJM5p8BKZign2oLagq9ylMwo45pn7VWTysrVNXBY
	 I9Wzv2cHexjJfe+cbzNfRluDYlZax+zCMiq0mrSun9rV07/A2BNYA/yV5H01Kp8vBpJhf
	 dU4K2M7t+RmSZDEpcydMkKYobVA8hMJJJ4+fVSdxMPw68baMRh/qt/64ktQeDsMLNXF4k
	 B2PUZ97exScLTuIh+m7sXx8vtwpwpMK3SP9mWkT/lzSzDcoIxrfL7xamUNFc89OhTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPUhqeYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517A5606A31F;
	Thu, 24 Dec 2026 03:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPUhqeYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57D111F000D9;
	Thu, 24 Dec 2026 03:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082232;
	bh=V4KQkqsFDNQvP70QVx41k2koarnQ1leoTPLaIxmK7ew=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JPUhqeYVbaMWy0/EoB6mCHbBPNXo19lA6bRjMhvI3b2IBrZa6PAL6JKSeM5Y64OJL
	 j0cLEOSyNTK9OZ3rRJ4O0OO9XGuGGeuDkVn08eUk7bjIJ0l2XC68CT7wp4L76WOzn6
	 EM5CZjtOOmnBCkEf/zU7bosDSm73Wu7CoIovNSs53gGo6pktczox0pBAb92erM92hl
	 LudCv8G6CbwTiphIADkUMj0r2OgNkg91ez82I2x8Oaiy5dZyDBTot+i2tfnDmLt4eD
	 hRMGOBpGKAmUEmWs6TRH47Wmj8QTnNyWEIvShKOIhw1duXcOQfwDZj+yzLXupRbjtv
	 EFaltN4OUq1+g==
Date: Wed, 23 Dec 2026 22:17:11 -0500
From: Brian Masney <masneyb@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] clk changes for the v7.5 merge window
Message-ID: <ayyOtwojXSwBplZA@x1g10>
References: <ayPFFdcwOgrNBjrV@x1g10>
 <CAHk-=wgfwy8aQkYnffQV6U2TeYxwQ=L36Y-BJXO_omUjP2igyg@mail.gmail.com>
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
In-Reply-To: <CAHk-=wgfwy8aQkYnffQV6U2TeYxwQ=L36Y-BJXO_omUjP2igyg@mail.gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)

Hi Linus,

On Wed, Dec 23, 2026 at 06:58:00PM -0800, Linus Torvalds wrote:
> On Thu, 17 Dec 2026 at 03:19, Brian Masney <masneyb@kernel.org> wrote:
> >
> >   https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git tags/clk-for-linux-v7.5-rc1
> >
> > for you to fetch changes up to b16947c0b2ff451ae8071dba0707be23cb2427c7:
> 
> So this has been merged, but it hasn't gotten a pr-tracker-bot reply
> because that tag was changed without notifying me and updating the
> pull request. The commit you claim was the "up to" is not the commit
> the tag contains.
> 
> Don't do that.
> 
> I checked, and the tag that I merged did *mostly* match what I pulled.
> I say "mostly", because there was an extra merge in there of yours and
> some minor commits that came in that way.
> 
> So the changes weren't substantive, but they were *annoying*. You made
> me do extra work just to check.
> 
> In other words - when you change a tag, LET ME KNOW. Don't just
> silently change the tag to update it.
> 
> It annoys me, and it breaks the pr-tracker bot.
> 
> Don't do this again. Next time I'll just start ignoring the pull
> requests from you entirely as being something I can't rely on and that
> I simply won't bother with.

I'm sorry about that. I had the tag ready early, and those last minute
fixes came in, and I changed the tag before I sent you the pull. I
didn't rerun git request-pull to regenerate my template. It won't happen
again.

Brian
