Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637762;
	b=DnrVzsZbjne+sN83g4uNSTX+exvn3nfSg88FNBp5tckuQaRFmfPZkauSrkf1zXmnAtK4
	 M6RdzonJCa3gOxffZ/3b+Wzc8bvct/NlnMT464P9gEft9bCH5r4DLxQPpDEvVt6cFDYlK
	 pU9Mad6xoAnORPQ9XMyMZAel18fZqqkv6KWG0oqqoGOrgHTq2Bu6sPpEK85lSmSUOLdP+
	 8QGG9jeOHQANHB2p007yQKmQ1lywe1jKON8zvRV9FdX9L4ZlvnCyOvI1iALKqeK3OJzkY
	 QGPQtpMoJOKK6EQCWCaplFA2AcYsyngLbEj4q4pdyY/cy3TwnCcmuBTenDoIUNkzUGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=tYNUVqkryZDkUhN52ZjTYEaYAtLFi1RoPEq/4dHKTSQ=;
	b=xRTRpj/AVsQDAuM8yVEtet2Hb6A4jSwWhUHWiKAHIG3a2f8hxE01vxEbV+dWtfD3TQik
	 5esLmzaKPOK2CEEOJm073HbJmZW7IAMLXjpFR2H6ua/rYuAXZJCEADUtnTRxww+jPV7cf
	 Kxe07KviFS7PV7n5ZuuEd7n5SJqs+TH8cmJ7lsdQpsn9dZpMyoK0Kbn9WdLEMUpLje6N6
	 /vxAa1yNY14SDdZ25QZH2dRhLMUEH5hLJpuTHMa9bQGz4Vv6reR//QLvd7O23Osjma9KY
	 sxlUu7TExr2ChLNtc+VMhGHHWwjRbzT9LKN7go8t7C1SFHiQuVP/uZ/Ey1KPn3zGpcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bnrKODsz;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B0D606A31F;
	Mon,  7 Dec 2026 10:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bnrKODsz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796637762; x=1828173762;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7peK0ei3ZctdqhqQh++X8BW9htdNpZnZB83BDuEgxLI=;
  b=bnrKODszuTfZgwQqM9JEWCS7+qW7M1N0hE1Mvn+FfIRcd73gdACFS1y8
   zA02xq3lk7v9lPl71UX9ZNWbmya/eB2VBpm2fp73fSrjk4gjWF5+vVgs9
   ygNFBqGU8IpZoQHGewX8P6v+9Swu/QI/mC1pivKOKKbbWd1He05BJUEtg
   42WkVEeW92Kz95TWz7Be/7UUiPdVCepTOCddsz3B0jMiyalJtaGQsbNeY
   SjgEUKVPpb+y4OQRuep/cr6pGB+nOWx6akuNDl3Tssvwy8Mar6K6Tc8v5
   Lzq5hAEKirSTfQbWjMe0lN185m7/Yac+gbtYZhZouupXBkBz+I8/o1514
   Q==;
X-CSE-ConnectionGUID: 8vhQDc5ISzeIKFYDShplkA==
X-CSE-MsgGUID: ljobLZULS1e/9gws9Kh/oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="46357"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="46357"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:02:41 -0800
X-CSE-ConnectionGUID: JwFX4Ru8RBqeSeTSo+tu2A==
X-CSE-MsgGUID: qWT0R5O4SgiCwCeTNJ0duA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14460339"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:02:39 -0800
Date: Mon, 7 Dec 2026 12:02:36 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
	lee@kernel.org, mika.westerberg@linux.intel.com,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
Message-ID: <axaEPEQrl9X9kbQk@ashevche-desk.local>
References: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 09:42:38AM +0800, Tian Xuechen wrote:
> 
> Clock cleanup walks the parent chain with clk_unregister(), which
> does not free the separately allocated providers. It also misses the
> enable gate when divider registration fails before updating the chain
> head.
> 
> Track each successful registration and use its matching destructor in
> reverse order. Export the fractional-divider destructor for modular
> LPSS users.
> 
> This issue was found by our static analysis tool under development.

Are you sure about all this? The clock hierarchy is made as a tree, where the
parent is part of the subtree for each of the LPSS devices. Can you have a look
at the actual tree on real HW? Do that.

-- 
With Best Regards,
Andy Shevchenko


