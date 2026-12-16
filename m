Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403016;
	b=o6Ea6NKK4zTpJgwkhDGbHl5zDFVb/iuPZhHUUqyxzNnL3d6yG3+OMsE9JaeMVlp662tf
	 encwdHuTpXWFu83LKYEqh3DVNpavf1sD1AIV8n6anxpPwn34vo4yIlOV4l12/t/1Dx9g+
	 kENxAWXtbPUk0MWtghu//IU7B6E1CFvk1wceclwo6Bocb4TdgNJBRIWUql/tPMdWYLr+g
	 pJvSlk8nG/Ac2GAUE5eoPjIdLDNVPCaCD5weAXuIVkAJO+m/Qh4JwV4yW2snFO/gvntlZ
	 m5Wsd89O3QOC8YQtMAEEbI0E20WUpFxeKoG7LyybiPZI//cGIEpwUwgEDDUArBJHPmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403016;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jf6SR7R1RhxGVf0whnHzuiPmG6rD1aFtNYrG8Z4v0dM=;
	b=U+TMRf7VuGb57WNryx0GHn9JCfaDzr0noLvfhtAK8Kcex0+VChsRHe+a7JQXmYKHaKGj
	 /+hW3ERfrLUUZ1Ss8J3bRf+m4x2nZYkcyN8lEbWK8l8HzRq9IEJvq0bhkYKM5gRM1Q9gq
	 3HT8eWN56mZ5t34H8Z3vKCbwCY6J4kPBDVScyyNSeC5fRSyoJMZATgBq6DoTotjzTyeAm
	 ZOT1/NtkabkP+fbz0RZooQ8TDKohJRIoVaBa6eBFVslGFLHPE4FrK9PDnd0Q8krSsW1ij
	 FQDc4G2jSFBpn9AO65nKG9xS8kcI6hGmcw3iir/pcU30esKHm9lgka4ibXZuiFEQxCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LrU6Zz2f;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45539606A326;
	Wed, 16 Dec 2026 06:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45539606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LrU6Zz2f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797403016; x=1828939016;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jf6SR7R1RhxGVf0whnHzuiPmG6rD1aFtNYrG8Z4v0dM=;
  b=LrU6Zz2fHIas2X++7QpRzwpD/704hculoUcceNPJefZrxdk+4P45Sm2I
   zFPAr93m9MVp2Nhyhq/x/7z4Anlxx/sv2uuf3oTZKoLORSe5FnUkeYdSJ
   tphbAaV+EdApN7aUFQ8A+PACljC4YfhrVuj94xnDUtyCYdrxEwdgaSgtr
   yQeuzKyMHB2U1753GfgcDl3//EGQc+CVwYQKlO1libhI9pRYCwJ3F+Ojk
   hv6WFEoO7kqZbpNS48HoBMBop7xrYOGajR77wagT4aiN/xPrvbQbiwjvx
   s5givMcL9kSJzBAL44TCjp010is5JnK1FBR65u6PVsb9rkf/1o278PrKK
   A==;
X-CSE-ConnectionGUID: 3HIJtiJ6TISFbqiARHPn8g==
X-CSE-MsgGUID: W/FvegtPToyeUp5mQt0btw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6431257"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6431257"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 22:36:55 -0800
X-CSE-ConnectionGUID: Qs5bVpEyQV6ptRXDAGpGCQ==
X-CSE-MsgGUID: al9lnEmHT5yUopB6rEt3mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17089987"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 15 Dec 2026 22:36:49 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 8337C99; Wed, 16 Dec 2026 07:36:48 +0100 (CET)
Date: Wed, 16 Dec 2026 07:36:48 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
Subject: Re: [PATCH RFC DNM 13/15] thunderbolt: Introduce Qualcomm USB4
 router driver
Message-ID: <20261216063648.GH210128@black.igk.intel.com>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>
 <20261201083618.GV953667@black.igk.intel.com>
 <b5f9834e-2e28-4083-9b23-e136cada9896@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <b5f9834e-2e28-4083-9b23-e136cada9896@oss.qualcomm.com>

Hi,

On Tue, Dec 15, 2026 at 06:27:32PM +0100, Konrad Dybcio wrote:
> On 12/1/26 9:36 AM, Mika Westerberg wrote:
> > Hi,
> > 
> > On Tue, Nov 24, 2026 at 09:01:42PM +0100, Konrad Dybcio wrote:
> >> Introduce a driver for the in-house Qualcomm USB4 router driver.
> >> It consists of resource enablement, uC firmware loading and
> >> communication, Type-C infrastructure and power state handling.
> >>
> >> Unlike many other implementations, the power state of both the router
> >> and the native protocol controllers has to be manually coordinated,
> >> which much of this driver ends up doing.
> >>
> >> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >> ---
> 
> [...]
> 
> 
> >> +/* ROUTER_CS registers */
> >> +#define ROUTER_CS_CS_1			0x4
> >> +#define ROUTER_CS_CS_5			0x14
> > 
> > CS_CS? And we do have ROUTER_CS alread in tb_regs.h. If these are not the
> > same perhaps prefix them QCOM_ or so to avoid confusion?
> 
> I know, I know.. The router has >20 register regions, some mixing
> either backdoor-access or shadow copies of standard registers with
> proprietary tunables and I tried to make *any* sense out of it.
> 
> "router_cs" is the name of the region that houses the spec
> registers as they are (with the correct r/w semantics etc.)
> 
> I named it like this to say "register CS_1 in the ROUTER_CS
> space" lacking better ideas.
> 
> [...]
> 
> 
> >> +/* ROUTER_CONFIG registers */
> >> +#define ROUTER_CONFIG_CS_6		0x18
> >> + #define CS_6_ROUTER_READY		BIT(24)
> >> +#define ROUTER_CONFIG_CS_7		0x1c
> >> +#define ROUTER_CONFIG_CS_8		0x20
> > 
> > Also ROUTER_CONFIG_CS and ROUTER_CS_CS? Its fine if these match the
> > datasheet but if you invented them then I suggest rethink the naming so
> > that it's not that confusing ;-)
> 
> "router_config" is the set of proprietary registers housing a
> couple of backdoors to a subset of the spec registers in
> router_cs and some impl-specific tunables.
> 
> The precise name of this region is ROUTER_CONFIG_PROP, should we
> go that route? (pun not indended ;))

I would use the datasheet names, so ROUTER_CONFIG_PROP_ or or some
abreviation that is then easy to match and makes sense to you.

> 
> [...]
> 
> >> +	/* The router alone can't differentiate between physical and logical disconnects */
> >> +	FW_CMD_PHYS_DISCONNECT = 0x6,
> >> +
> >> +	FW_CMD_DEPRECATED	= 0x7,
> > 
> > This is not used anywhere so drop it (also ditto similar if there are).
> 
> This is the only public place where the commands are enumerated,
> so I thought it would be good to plug the holes. I can drop it
> if you prefer.

Yes, let's drop all the lines that are not used.

> [...]
> 
> 
> >> +	/* The uC is either down, or about to be */
> >> +	if (!qcusb4->uc_online) {
> >> +		dev_warn_ratelimited(qcusb4->nhi.dev,
> >> +				     "Dropping cmd=0x%x arg=0x%x, the uC is not running\n",
> >> +				     msg, args);
> > 
> > Does this happen how often? Is ratelimited needed? Maybe this can be debug
> > instead or drop completely?
> 
> This is mostly a defense against the system being in a messed
> up state.. I'll drop the ratelimit but keep the warn, as I
> foresee the PM flows breaking a nonzero amount of times in the
> future..

Okay.

(While there try to be consistent with the log messages that match the rest
of the driver).
