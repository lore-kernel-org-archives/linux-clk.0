Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749449;
	b=PZpSNUaaxC+G0zqTMVedq8ydu/A9t7TFT0RdSOFD8po8/FfKz51QmUtgGtU82Ozy27Aq
	 FoBEl13bvTUxzvn1jzGD79KC9Uq+l4mBGeNfivSkglaW1BMSYyXODrLtJC5bzrzFamKO4
	 +YzWOsMqgxAl7koYDzt3r/040oWPi/R2ATRK/XQsLHst/15gE0sKWiWmW3sinQQDYwb//
	 N+ILwFqEp79jnaQpPpB+ePnzDlAoxp3N/GD2LZXbI0SwPkE+qYAQD5b+gP3f6brf9fFY0
	 sh/yMY41aOtHZMj2vvTVEbmzMHf8tJdIc3i0rWWWayJ+shXA5LeahhNuiZU4n80E6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749449;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=jk5VWamGHSoVq6314RWXfVpz/EcYG3bwuaaqZaPhgvY=;
	b=XAS6Jr4RCSEXth7D6+bT42/X0j6OJJgeMkBWMxxAiPxVElnqLnNmaPPNfeFPBbd2Dir0
	 lOh0bSyaFtTVreXOJI/S6ghFDt4c14VQrA0lIdD4Yn3a6FhS7a2UMZFYshcfKaeco080f
	 OI3e24wYWA+A7wIxqV0+IL0p6coQiWf+hPgYNMniBVuDf1JXXw3UUkjgdUAbt6gthYsSK
	 Rymm6BydMInAtyPQVSvPtB/EIgurVqXXAvernAT5IKy/tv49ozP6iEgcJerFQ/6czzZ8u
	 fd+X+9+guqV9XapWTdhDvO9tx814jpFfzeFRTtLDIun76W3oPyMIFqABsO/K9AH0IRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJXIWgbG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B1E606A31D;
	Tue,  8 Dec 2026 17:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJXIWgbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B561F0092B;
	Tue,  8 Dec 2026 17:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749449;
	bh=jk5VWamGHSoVq6314RWXfVpz/EcYG3bwuaaqZaPhgvY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TJXIWgbGYOFcrFjsCUzo901mgJTWevLKrTgs5+lCAgFLTgpyFMDZ7s9gddml/DNRD
	 BNnKJrI7rI9e9Hf+YMy8Nyl1jXfOXNNdHmZdAseYex5izut/5oueiIgZVr6ay8eZW3
	 /1Pi0T0TNJTQa8OwlczdMJMZt7EvXODMhJZF4OHKh4Qu2y3/N5aouYPmrLAQ8aklz6
	 qfVESDbx8GS/PiAM+zeWMjA/6lPe4J6vJaSCeuCwjcMqZN6ETanDXthqHS606BxzVs
	 3gyT2q9CHjAaPuoQZ+qRNqVlMbL9Sgurps5ZzFHtUjk2O6QfGRfH8kgdkm4x8eebU2
	 7rpwLQbcCWvog==
Date: Tue, 8 Dec 2026 12:04:06 -0500
From: Brian Masney <masneyb@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, lee@kernel.org,
	mika.westerberg@linux.intel.com, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
Message-ID: <axg4hnUdVvF_EgEd@x1g10>
References: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
 <179668937303.102703.17716783764338773590.b4-review@b4>
 <axe6Jo5MI-cCixrU@ashevche-desk.local>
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
In-Reply-To: <axe6Jo5MI-cCixrU@ashevche-desk.local>
User-Agent: Mutt/2.4.3 (2026-10-09)

Hi Andy,

On Tue, Dec 08, 2026 at 10:04:54AM +0200, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 07:22:53PM -0500, Brian Masney wrote:
> > 
> > > Clock cleanup walks the parent chain with clk_unregister(), which
> > > does not free the separately allocated providers. It also misses the
> > > enable gate when divider registration fails before updating the chain
> > > head.
> > > 
> > > Track each successful registration and use its matching destructor in
> > > reverse order. Export the fractional-divider destructor for modular
> > > LPSS users.
> > > 
> > > This issue was found by our static analysis tool under development.
> 
> ...
> 
> > > +EXPORT_SYMBOL_GPL(clk_hw_unregister_fractional_divider);
> > 
> > This would need to be a separate patch. Take a look at commit
> > 39b44cff4ad4 ("clk: fractional-divider: Add hw based registration
> > APIs"). clk_hw_unregister_fractional_divider() was added to
> > include/linux/clk-provider.h, however it wasn't actually exported, and
> > is not used anywhere. This looks to me that the original intention was
> > this should be exported.
> 
> Maybe because it was never needed in the current design?
> 
> I think the patch is bogus. It states that providers are allocated separately,
> which for instance is not true. It's a subtree with the following link
> 
> Root clock (per device) <-- Enable gate <-- Fractional divider <-- Update gate
> 
> If it fails at any stage of the creation, it removes them in reversed order
> (from a deepest *successfully registered* child to a parent).

The clock consumers are freed, but not the providers. Look at the call
to clk_register_fractional_divider() in drivers/mfd/intel-lpss.c. First
this should use the clk_hw variant so that the consumer is not in the
provider. But that's a separate issue, so back to the leak.

There are calls to clk_unregister(), however that only frees the clk
consumer. It doesn't free the clk provider, so the struct clk_hw still
exists. The provider for the fractional divider needs to be freed with
a call to clk_hw_unregister_fractional_divider().

Using the devm_ variants here is the most straight forward fix for the
provider leaks.

Brian
