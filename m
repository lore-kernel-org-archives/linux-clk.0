Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754503;
	b=SOMEmo4X1kcBbxKQ/h6I1jjP5DIwPYf8U5VAOj1W2M14YXEKfUrF/Pc8FDQAQl3lmIVX
	 Ja3NEQFMIoI3MpAVzSVctl9aHN9yT/SmCjU+KLHz/9TY/y/AcoDoMMc9cmwzG+TxeteiX
	 qkb+qpjLywAOrZIPfZG1GGP/bfvPmR0mG3onJaCtAAUxl44m32zvX2v+ZqBftA5Q6WpMC
	 mUewyNpsK1lgCVmYPy6fy723bwgR+VuLKcd+x1VONCPyZMUfvU9Ylf9jRQaXMyi6o4m7A
	 9jIlGmhRzRtQacFoOYdFG3sqc8ZZEyikaOIZCCvZ5GNbfDiVUZKfof1Yh6f+wliymUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754503;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=D+IkcDzH6Y6sCvOvxPlq3yUndSXiOY0Pq9ew9z50Id0=;
	b=KNE4CRVAXZuhGFOS0tY7GZYmsfYySU5CiPyWK/L3xYCXrYzYHxmLoqF9mGYifIJ246V+
	 Fgf8NdIOy9aj4ujKF1TnZaxZ4PxZPG7/trN3nVK/EUxJDfuEwgRhsCa1HTvM1r1bR6jx1
	 GbO2SDBUMqhcyQVVnq9Z6MPlhmtFzp99yBsvbhnjop8nZP1BzSaoFP+N2kLq17Ah8wS7q
	 XM18dfIqodPdsLVpHtZ2n04GfzXj8pSCayI4VB1TkXSP+QUA9a4w/T3v6cDVmGzRghb8Y
	 424WevxqI2Lp0wPgcU/kz21lSuXjElbrhaZ4p/QXKtxdZv07sdt4l1KhW2U+D9S+Hvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swg8CAXb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF30F606A330;
	Tue,  8 Dec 2026 18:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swg8CAXb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518FE1F00A06;
	Tue,  8 Dec 2026 18:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754503;
	bh=D+IkcDzH6Y6sCvOvxPlq3yUndSXiOY0Pq9ew9z50Id0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Swg8CAXbzCvXwRfxxg5O2PEafCwf/1P/xzQuPKlpcjjMjrwjyPcknfBHFv3PD3BCW
	 f2ZmriIwl7LSmwU/T9BrOW/CQpc5ALOhmuO26L12VS/IOSey31Gvgb+g57rC8+UDIw
	 w38LrNT6Z2gDtQGmcbcmZA3O3fKxphr9EGDk+x5GC3jv/ZItjRHZ9XsLeyPcBcnV9y
	 6j/oKl8Z1SUs370VMijWFwEk091ABTECfTc6x13TVjGqENvQnTdkoYq+F8eoSm6lRB
	 pHHXx2w2IB6vzqgSstX6Xn7C3nx6M4aENkOmwKffgpagkYOfccu7EO9Q951GCc2ADj
	 aJo8LTJxx1pvg==
Date: Tue, 8 Dec 2026 13:28:21 -0500
From: Brian Masney <masneyb@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, lee@kernel.org,
	mika.westerberg@linux.intel.com, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
Message-ID: <axhMRaqsSITHJlM0@x1g10>
References: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
 <179668937303.102703.17716783764338773590.b4-review@b4>
 <axe6Jo5MI-cCixrU@ashevche-desk.local>
 <axg4hnUdVvF_EgEd@x1g10>
 <axhGtbg89qDLDYCC@ashevche-desk.local>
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
In-Reply-To: <axhGtbg89qDLDYCC@ashevche-desk.local>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Tue, Dec 08, 2026 at 08:04:37PM +0200, Andy Shevchenko wrote:
> On Tue, Dec 08, 2026 at 12:04:06PM -0500, Brian Masney wrote:
> > On Tue, Dec 08, 2026 at 10:04:54AM +0200, Andy Shevchenko wrote:
> > > On Mon, Dec 07, 2026 at 07:22:53PM -0500, Brian Masney wrote:
> 
> ...
> 
> > > > > +EXPORT_SYMBOL_GPL(clk_hw_unregister_fractional_divider);
> > > > 
> > > > This would need to be a separate patch. Take a look at commit
> > > > 39b44cff4ad4 ("clk: fractional-divider: Add hw based registration
> > > > APIs"). clk_hw_unregister_fractional_divider() was added to
> > > > include/linux/clk-provider.h, however it wasn't actually exported, and
> > > > is not used anywhere. This looks to me that the original intention was
> > > > this should be exported.
> > > 
> > > Maybe because it was never needed in the current design?
> > > 
> > > I think the patch is bogus. It states that providers are allocated separately,
> > > which for instance is not true. It's a subtree with the following link
> > > 
> > > Root clock (per device) <-- Enable gate <-- Fractional divider <-- Update gate
> > > 
> > > If it fails at any stage of the creation, it removes them in reversed order
> > > (from a deepest *successfully registered* child to a parent).
> > 
> > The clock consumers are freed, but not the providers. Look at the call
> > to clk_register_fractional_divider() in drivers/mfd/intel-lpss.c. First
> > this should use the clk_hw variant so that the consumer is not in the
> > provider. But that's a separate issue, so back to the leak.
> > 
> > There are calls to clk_unregister(), however that only frees the clk
> > consumer. It doesn't free the clk provider, so the struct clk_hw still
> > exists. The provider for the fractional divider needs to be freed with
> > a call to clk_hw_unregister_fractional_divider().
> 
> So, now what I get the whole leak is in missed kfree(hw), that's being
> called by clk_hw_unregister_fractional_divider(). Is that correct?

For this one clock, clk_hw_register_fractional_divider() calls
kzalloc_obj() to allocate a struct clk_fractional_divider, and
clk_hw_unregister_fractional_divider() calls kfree(). That's what's
leaking. The struct clk_hw is contained within this larger struct.

> 
> > Using the devm_ variants here is the most straight forward fix for the
> > provider leaks.
> 
> There is no devm for fractional divider.

Correct. Tian can add the devm_ variant in the next version.

Brian
