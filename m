Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612647;
	b=oYpZePoOQxNKHTRlXuqPIXxNcJPIb4xPaQtYV5irlSLPjSfo2VNU19r2hCFSIvighsmK
	 XYR/r3WG3RoiBKT6INVIz8iWL4JvTbolWQdMEMwqNinQ51d0YBNrsbCEMr7bDSGEZfBY0
	 kriCaWHbdDlozXQ+mNlm2S3d0B7kTsPeEktQErCP7pIvHz8AxlRXsZaTtiG3vW3TTW4BJ
	 ZP8uhS4mBw1MtF4mypzxaCSMoqbVvNoP5raXUyjMgZIzsQN7HYKefiuPLhMOvbZgWab9o
	 ccN6HY3zvZaLZw297Cesr8z3QUt1hX8PQa9jCBaOIlbiAaaUA7Z7sISjIlP5+vurclg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612647;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Vm5X6cwjlVSnWO9tyNyT4mak7lAlkkeUmIuwtA9tAK0=;
	b=eGOc6Ip/0G7UKGqd3D0LV4A9+JojfMEMO92WVMwpx0xGnadsG3lrSVhP2uNlwiqc4jYP
	 sWTcdx4adGNM47vjQXEXbWvlIA3Q7G43rQbEvAfvV0XRZOJIgFoAbb/hGBL3effkKve5P
	 SWSNg/EgcAMCKQmj4AlW0C5ymVAHUa1WKdaX7GSuO6d+Do5yjjOS6ytWjP9wyICfGkJQe
	 vT+yrn4heCPVG5eXTep0CQZ59Ssf8HS9p9fo8vZ/xP8iLziC0lWbRwP0nPubw2x+EXDKp
	 Fooq184KLQWIj4v8LWr3mCo6QOb60JFMN8ChR5LjKIJ7fxA53xM49zi1g48sOEBi24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7ioRV1q;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B600B606A699
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 16:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B600B606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7ioRV1q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797612647; x=1829148647;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Vm5X6cwjlVSnWO9tyNyT4mak7lAlkkeUmIuwtA9tAK0=;
  b=X7ioRV1qG6A1jBqYhPO6RrTBrfrCZBkrHhArf50bebGcrI7bRcOACxht
   F/kPRvCRcIjLeoifcB1miR42rky5ieLbTFkuNIzq81jqKt6jiL4h81KKf
   +3Gr0VQOCSLRfSKq5Hd5LWas3Nd63GzwW7bdIDL+SAhnwALHc8a5JwG7T
   3TJbBSAzjz06qqBLOai7CixGrjxOEc28XD43jjHue4RqYw2uMIR3EFf9E
   ed6MkRPuN20AyjmrtEmqXM0XWuiGcNlEJ73upZFGnO5SJbV05jc7Khh23
   oUvGsNZsbZHUOZlSbZpHe3dO8WJSU6R9REZqEYbxgsyGf7NAgSDd9Q1wa
   w==;
X-CSE-ConnectionGUID: NY7nvNcaRuOJHtKLVMWG9Q==
X-CSE-MsgGUID: 474uWTCBSFCGK+Psi306PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6715727"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6715727"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 08:50:46 -0800
X-CSE-ConnectionGUID: pFVzZWk0TwGgPvqo7PK3fQ==
X-CSE-MsgGUID: wTmYwH0mTMaNl5aNcdKRpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18550429"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 08:50:45 -0800
Date: Fri, 18 Dec 2026 18:50:42 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Li Ruijian <li.richking@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	Frank Oltmanns <frank@oltmanns.dev>
Subject: Re: [PATCH] clk: fractional-divider: Clamp low rates to the smallest
 fraction
Message-ID: <ayVkYgFzIdvmYvjz@ashevche-desk.local>
References: <20261218030719.2620958-1-li.richking@gmail.com>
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
In-Reply-To: <20261218030719.2620958-1-li.richking@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 11:05:00AM +0800, Li Ruijian wrote:
> With a 24 MHz parent and the zero-based 1-bit numerator and 3-bit
> denominator used by i.MX ULP clocks, a request for 1 MHz rounds to
> 0 Hz. The closest fraction returned by rational_best_approximation()
> is 0/1, but the smallest fraction the clock can encode is 1/8.
> 
> Subtracting one from the zero numerator in clk_fd_set_rate() sets
> bits outside its field. The resulting fields read back as 2/1, or
> 48 MHz. Without CLK_FRAC_DIVIDER_ZERO_BASED, a zero numerator would
> instead bypass the divider.
> 
> Use 1/max_n when the approximation gives a zero numerator. Share the
> calculation between rate selection and programming so both respect
> the same limits. Keep optional prescaling in rate selection only.

Do you have a HW to confirm the issue?

> Codex found the mismatch, wrote the fix and regression test, ran the
> tests and drafted this message.


Move this to the comment block.

> Fixes: 82f53f9ee577 ("clk: fractional-divider: Introduce POWER_OF_TWO_PS flag")

How? You need to be sure that HW wants what you described. What I see is
a potential regression with this patch.

...

> +static void clk_fd_best_ratio(const struct clk_fractional_divider *fd,
> +			      unsigned long rate, unsigned long parent_rate,
> +			      unsigned long *m, unsigned long *n)
> +{
> +	unsigned long max_m, max_n;
> +
> +	if (fd->flags & CLK_FRAC_DIVIDER_ZERO_BASED) {
> +		max_m = BIT(fd->mwidth);
> +		max_n = BIT(fd->nwidth);
> +	} else {
> +		max_m = GENMASK(fd->mwidth - 1, 0);
> +		max_n = GENMASK(fd->nwidth - 1, 0);
> +	}
> +
> +	rational_best_approximation(rate, parent_rate, max_m, max_n, m, n);
> +
> +	/* A zero numerator means bypass or cannot be encoded at all. */

Would it work on all the spectre of the HW this driver supports?

> +	if (!*m) {
> +		*m = 1;
> +		*n = max_n;
> +	}
> +}

...

Having a common function makes sense as a separate refactoring, though.

...


> +/* Even when 0/1 is closer, the smallest zero-based fraction is 1/8. */

Why? What HW is this for?

> +static void clk_fd_test_approximation_below_minimum(struct kunit *test)
> +{
> +	struct clk_fractional_divider fd = {
> +		.mwidth = 1,
> +		.nwidth = 3,
> +		.flags = CLK_FRAC_DIVIDER_ZERO_BASED,
> +	};
> +	unsigned long parent_rate = 24000000;
> +	unsigned long m, n;
> +
> +	clk_fractional_divider_general_approximation(&fd.hw, 1000000,
> +						     &parent_rate, &m, &n);
> +
> +	KUNIT_EXPECT_EQ(test, m, 1);
> +	KUNIT_EXPECT_EQ(test, n, 8);
> +}

...

TL;DR: Without an evidence in the field, this patch is quite questionable.

-- 
With Best Regards,
Andy Shevchenko


