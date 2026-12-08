Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717099;
	b=gwdpljOpJlIqMxZw+HKYndPhO/FUTQZ5gN+WhmiPEAfFSfCkx8H24nh6ksZIYVGtf8HV
	 HvsUvz4eNiHmArM7m3MjOSMu3FEzwDRW/Nb3oz5cF9WBK2/nezoIAoXwc4R6EChyz40K0
	 MnzQmRoBksgMtGYLcxrSS2z/udA/E3HxkQOfGLJAXVKjpZwi2J4GtiGxjBiKhRzkn5cD6
	 hj+vMFOHmta4jC6i1XWN7lGGFueCazwI7JxakEbaPxX9JPqREJ4u/xJskVe8OB9dNW8ny
	 XrIYYl4Xf479Mj0qpT2ZLzyQsW4Ig9by+Hfwt8H15zMOV/jeQpmmLxni6JBBW4K0oYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717099;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LO0l5uyjM0zOk2B8s+64ldGtK/jJ6OYZn+ssv4OJmPY=;
	b=0tdG2g1buh6s7cKaar+Uf28BUhlZu0CvqyDVJ5+TYOPWjb4bhzXXIUL5Lio1wvjh4B2i
	 BEoJrrJNkjpuIK+S5P+t1vuVHYsJhl1b0oNy/xQcFywbwlGsGqGOuR0oYn6+xClI5xMkk
	 KvVZUGt2H9kHe/XX5o0wF/eERybzme1IcM78Kna5iVAmQZWCFQS5qs1C0ycbEUWZPahHx
	 06VzLi/fSNw8J6tPFXjzVePRsTf1i6fGd2GncmEBooNncn+Hqm9/rpWTDp7pqUQq0wSvz
	 Z8tsL0FYLclK2wPcCljJTal/fqwQt3OKlwJMH/Czgyt6WaNz9bGYxioR9PYc/J4a6Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgAsWGR1;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66447606A32D;
	Tue,  8 Dec 2026 08:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66447606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgAsWGR1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796717099; x=1828253099;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LO0l5uyjM0zOk2B8s+64ldGtK/jJ6OYZn+ssv4OJmPY=;
  b=WgAsWGR1wjSKu9vPaNz1D7MmRoayJ/mpGl7gHflw2Z7gsBSYmroN4REI
   GoN1nGB1DzInwxyDR6BjAQU0iG2LyIlRdEoPCiH4LcX6K1J9CXM7CAmH4
   kDtE+rSTOeq4i6Q21tXyt3tPjgR2XsVazogqwFMndaqybFVcTr0s7GDlr
   W626B4cexOGU5c/oultSjLw1ZDJsBdPRllPp1ofXiUiLdxdQn8PeG0jcn
   CHJBxbU3+qn6PGSl6RWsA/z9yQMP95YgKnKx3hAEVZB3KzJl/RBWYFTjg
   oRvxuFlf+Z3RYEiRA3B/NPgMjCSpw19sAqdGMRlB+H2uyUj1oqD6gM4g0
   A==;
X-CSE-ConnectionGUID: WdTF8bOMSBSd5pHBwNzNKg==
X-CSE-MsgGUID: 2Tpi0cGKRz2pi2qEYR+Weg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5653482"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5653482"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:04:59 -0800
X-CSE-ConnectionGUID: xVC5ZY1uQ9y5m8H7mop1DA==
X-CSE-MsgGUID: rZfMgUncRC2mEUSX3UUhEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14700915"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:04:57 -0800
Date: Tue, 8 Dec 2026 10:04:54 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, lee@kernel.org,
	mika.westerberg@linux.intel.com, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
Message-ID: <axe6Jo5MI-cCixrU@ashevche-desk.local>
References: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
 <179668937303.102703.17716783764338773590.b4-review@b4>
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
In-Reply-To: <179668937303.102703.17716783764338773590.b4-review@b4>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 07:22:53PM -0500, Brian Masney wrote:
> 
> > Clock cleanup walks the parent chain with clk_unregister(), which
> > does not free the separately allocated providers. It also misses the
> > enable gate when divider registration fails before updating the chain
> > head.
> > 
> > Track each successful registration and use its matching destructor in
> > reverse order. Export the fractional-divider destructor for modular
> > LPSS users.
> > 
> > This issue was found by our static analysis tool under development.

...

> > +EXPORT_SYMBOL_GPL(clk_hw_unregister_fractional_divider);
> 
> This would need to be a separate patch. Take a look at commit
> 39b44cff4ad4 ("clk: fractional-divider: Add hw based registration
> APIs"). clk_hw_unregister_fractional_divider() was added to
> include/linux/clk-provider.h, however it wasn't actually exported, and
> is not used anywhere. This looks to me that the original intention was
> this should be exported.

Maybe because it was never needed in the current design?

I think the patch is bogus. It states that providers are allocated separately,
which for instance is not true. It's a subtree with the following link

Root clock (per device) <-- Enable gate <-- Fractional divider <-- Update gate

If it fails at any stage of the creation, it removes them in reversed order
(from a deepest *successfully registered* child to a parent).

-- 
With Best Regards,
Andy Shevchenko


