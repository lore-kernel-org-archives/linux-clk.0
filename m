Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054273;
	b=HfGmB13XxRikBf4f9Vwtcy4dWD6mX+EcRlkUV2w6fS1bmxYMpOvohRhDya3TroTl9qFm
	 GNjDkTD1zkYoL4YZHNgGbYSC8CYsBjYzdFrdcB4QaMexUwt4B5g5dYSeLJBnFCjl7e0Op
	 SKw90uR9U4To32kAetsU6iCBSuRWSEowvJCcAnfZeKer5+JgOAOo/akTD/60mEuKGKxVV
	 sg1SlTA20kK40EFkIfgnVQYExis7Ukf8m/MXRF16p7U9a80WYyjvdZqoepUdcr3BshtBW
	 J5cUosHw40r88SDPkB7HnNtrJi9LzjkZlndAMv2rlt8ZVmdqfR15ZqgEN1RxwAWhoug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=0qC1BPO3CnteH8CHtZrmFusBya3BupQfTm8MKyxxCnA=;
	b=bEeczMqCQPv8nqPITQFGp84Y24gI9nr2oFGMXGSQkCkjc0QxH2GM3HEyi34mDkrh9UcK
	 gWv1lyXvwogxoXIcG9SRppadsbfKKJRBkf119WvmqbNm9ylyBq373dHKj9Pszu/u/Djf7
	 B3AN8MIY3P55e4ieJVwznxiRdUL2MgqnQwDmHHrawrr/BhzCH2yDr9GOPufksTxEKN35n
	 GuVvuyZr4mYaOZRNoLGqXgAbwOpbFUio5Hd+WFRO3h8a2xnmxc1nlbI7m2KjdFLiUwSiM
	 XUSk1AFbMvACfr8dsX7K2vpxfe6NZcS5347O9aOJndAV6mZfWhIFeY0aIlQetNAmfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii46rzYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1FD606A31C;
	Mon, 30 Nov 2026 15:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii46rzYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67C11F0093B;
	Mon, 30 Nov 2026 15:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054272;
	bh=0qC1BPO3CnteH8CHtZrmFusBya3BupQfTm8MKyxxCnA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ii46rzYv1TTgmeBGOgwvezvUajFaoRIg1DSfSyY70iUkCbr4AZCFse46SHu3PPfrb
	 e9IZJfkhIGYTYP9ZqdjYeIv7C8zZvWTgRD4sQFSaO+jP2ODC9DlZ6iU12Wn4iMp54a
	 SxtQ4ds02hjjLi0REm76D5DZy4UtR7YZe2CRXnAsfYSzCh2lxOqE1muInIRjWuQcSo
	 BLyL79hrqM527R4EPhAtRWesUHN/5R0BQWn9Y4JGhbXEwNG/6Jd5ptiMJ+3BLXtBGr
	 Q6bvUrsxHLMQ16g/1fa/+NuZz6vnynA5rW4TX2R0BH5OZq3hxoBMGaknWg69DMMbRp
	 18mGB+tJfu6cQ==
Date: Mon, 30 Nov 2026 10:57:50 -0500
From: Brian Masney <masneyb@kernel.org>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Michael Turquette <mturquette@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [GIT PULL] clk: renesas: Updates for v7.5
Message-ID: <aw2c_kXvu26eOcDV@x1g10>
References: <cover.1795540869.git.geert+renesas@glider.be>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cover.1795540869.git.geert+renesas@glider.be>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Tue, Nov 24, 2026 at 06:29:03PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> 	Hi Stephen, Brian, Jérome,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git tags/renesas-clk-for-v7.5-tag1
> 
> for you to fetch changes up to bec018a5d8f37ac890ce0b4eb6c46a919b2f6388:
> 
>   clk: renesas: r9a09g056: Add ADC clocks and reset (2026-11-16 09:40:39 +0100)
> 
> ----------------------------------------------------------------
> clk: renesas: Updates for v7.5
> 
>   - Add I3C clocks and resets on RZ/G3L,
>   - Add ADC clocks and resets on RZ/V2H and RZ/V2N,
>   - Miscellaneous fixes and improvements.
> 
> Thanks for pulling!
> 
> ----------------------------------------------------------------
> Biju Das (1):
>       clk: renesas: rzg2l: Use str_enable_disable() helper
> 
> Diogo Ivo (1):
>       clk: renesas: r9a08g046: Add I3C clocks and resets
> 
> Lad Prabhakar (2):
>       clk: renesas: r9a09g057: Add ADC clocks and reset
>       clk: renesas: r9a09g056: Add ADC clocks and reset
> 
> Tommaso Merciai (2):
>       clk: renesas: rzv2h: Forward PLLDSI mux rate requests to the parent
>       clk: renesas: rzv2h: Report the DSI duty cycle from the LVDS divider
> 
>  drivers/clk/renesas/r9a08g046-cpg.c |   7 ++
>  drivers/clk/renesas/r9a09g047-cpg.c |   4 +-
>  drivers/clk/renesas/r9a09g056-cpg.c |  22 ++++
>  drivers/clk/renesas/r9a09g057-cpg.c |  22 ++++
>  drivers/clk/renesas/rzg2l-cpg.c     |   4 +-
>  drivers/clk/renesas/rzv2h-cpg.c     | 195 ++++++++++++++++++------------------
>  drivers/clk/renesas/rzv2h-cpg.h     |   8 +-
>  7 files changed, 162 insertions(+), 100 deletions(-)

Pulled into clk-next

Brian
