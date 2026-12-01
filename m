Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109423;
	b=p5ddgCcY8JAaeAcL9Qpxa0haZPw2DDmqYWL8O8tllT8ykbCds0MR5z0QXvK2liutfP0j
	 pknRyyxxAX3GHEIC31iLWwNita6ctWnShv+8urb+my6BBuPuwcN3Qrs8bsqWsY7JPMW5t
	 /jVWKp11PMrJSWhu3OTHwvJ780T6chwuwLhzbVMkyj9jc1qnoiMuCSa5ubc2SpKwFALLB
	 RXqKV94mN56d0AG6lW/g0liq8M7SsfmQ8wftn6Jz3i8gbNwAX1CNLPB9RY+fH4sWn6iUv
	 pBp3pE54iGDPZAMPFGCaM2nTdcDF/Vwb8RENPj6feNwmcfl7v512wLe1W+Tnpqq+WgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109423;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FQ9j6pIs+P7BFiaEempdDEKpJ0D8Jdw1y7T9dNUj+Aw=;
	b=ce4igMhisi8oH124GEYr3WVVhispsrFB9UM+HotqK6jpR2OmggmT00S2fk6HgAFln7DA
	 DHprHV46MbFbDZ/uG1/x2bomqzUJf7VLlKhL5LdmVcLyPFTGXZOlbcR5MI2rVpip/y3dX
	 9AyJVoF6UNnZdiVrJRADXC9Xd6iinWeaV7yk6ggI+RcXy5DUdnwrsY72qM8OTx8urtkVx
	 8wA8KM4NBBkHvjHMgFGaTlup/MLdcgr8Emw5XrWeHY0vOSX1afN5R5lLC0WKEnGhnGVra
	 +RC6F+kXGHsq5wyzg8Q6vCsHOImZtI59TcfuZNd46tZNzjuhaoCARsUytZfC3sH7kQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nl3nZ13l;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51BD606A682;
	Tue,  1 Dec 2026 07:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51BD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nl3nZ13l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796109422; x=1827645422;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FQ9j6pIs+P7BFiaEempdDEKpJ0D8Jdw1y7T9dNUj+Aw=;
  b=nl3nZ13lW2igE/p+UkdQ8Dqv/QHydmw4hyI2ZefDio50h3hm6pl3mlV8
   AhEF2xtFg51WKcJsyCoH0NVjkvInV2yx/O/uziPjksishWqLbyfwGHNVf
   FlEjHiDmxOLcXmbkGnwsxTMkzkVP6s/Ow9H/buuHeGxxcHsm0QWXZCVIY
   xKXj7lkCFHwhrfQJdl0qurdvtFbAYuUGz1z5bwGoRJX8mgJdasAJlaaXv
   DhRi+1QIslTLYhn/59441PQhrWmzm0yif8w1+wGxojNrY5Jldri6R+1TO
   KfP3WAg7uqd5i3ubP+SI4pztdKo7I0eZf3XQxCLBiYrZK4K6SMZlPJcZJ
   Q==;
X-CSE-ConnectionGUID: emsUkrt0TCu9XLRsvNmliA==
X-CSE-MsgGUID: X4KD0LTqT1SC+mmCmiOXVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4933889"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4933889"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 23:17:01 -0800
X-CSE-ConnectionGUID: 5GtFPPKNTEydof82Fp/dmA==
X-CSE-MsgGUID: zaGeSXlOSBavoNGfzDg+7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13335284"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 30 Nov 2026 23:16:55 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id A0E8298; Tue, 01 Dec 2026 08:16:54 +0100 (CET)
Date: Tue, 1 Dec 2026 08:16:54 +0100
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
Subject: Re: [PATCH RFC DNM 06/15] thunderbolt: nhi: Clear ring interrupts
 when not using MSI-X
Message-ID: <20261201071654.GQ953667@black.igk.intel.com>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-6-a9b45c69cd38@oss.qualcomm.com>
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
In-Reply-To: <20261124-topic-next-20261116-fsm-mvp-v1-6-a9b45c69cd38@oss.qualcomm.com>

Hi,

On Tue, Nov 24, 2026 at 09:01:35PM +0100, Konrad Dybcio wrote:
> Commit 468c49f44759 ("thunderbolt: Disable interrupt auto clear for
> rings") made the hardware stop clearing the ring interrupt status on
> read for all routers except Intel ones, and added an explicit write to
> REG_RING_INT_CLEAR to the MSI-X handler. The single-interrupt handler
> was not updated though, so for such routers the status bits are never
> cleared and the interrupt keeps firing.
> 
> Write back the bits that were found set in each notify register to
> REG_RING_INT_CLEAR, before handling the rings that they belong to.
> 
> Fixes: 468c49f44759 ("thunderbolt: Disable interrupt auto clear for rings")
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Applied to thunderbolt.git/next.
