Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524084;
	b=A0NGzWh4wrSC6F+0yYOG4lg8Zg2StTvRQ9Yjgk09cUMHyqLF1Td5d9PVyYr3RiirW9LG
	 BgrXfrV2SzQ49CmeJI8rjdgZmxF4S65Uo+MavHrSVBanZUkWoUdF6FWiN+A+o3pYYDoGJ
	 MUIXtiTMdQ2urAqHe+im0VcAn/u2vyVdWW4/8WJKlAfyaKAQ08ITYxjTqQdNMstWPuA+8
	 yXcukDEhpQnmkEbvUbpt5dkicjUWNWUVKkRkwSAw+fr4ku2U0m7amZUtmVJhdFpLtVWvo
	 LbscVtkyDGuHe6psEeXBtH8PgzxrLR439By3pDAwOVUIx40V94+4n1+fjOTf1uI44Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524084;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZfscuMilKPkFsz/iMKTrDYPoWZziKJP+/aD+SkKlD/s=;
	b=u+00Bx1wY2oTKzZ7Na1LpvnCPDjkwO14EXlasv9C6H0WA7EI5G6SIpq9Nr/V0pKHJg6T
	 Z9kE0peNiouoWRixuaxKmbQ9yp1LJu89D/UXR7/iJ9JgY0seSREtkRifQkStqXL99KzhP
	 zCIoEQi6iJObHUJ/tu9PJqV/XRUuDLvw+bk2AUovbBSgw4evCyBxYbtOReib3PRvfYVX+
	 Nr1Etr0l1PKH166UZ4voXoZdwQaqlvkwk2pxwka3SXwisIxFcRnAP/C1em+k+GWQE115U
	 AnQW9JPVwuI0Bg2GTb1ZyBKIRrhTIwKHYSkrTRRjrn1M+KZhPyRqJf7T045378fXJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QTBRLbvu;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B25A606A684;
	Tue, 29 Dec 2026 06:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B25A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QTBRLbvu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798524083; x=1830060083;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ZfscuMilKPkFsz/iMKTrDYPoWZziKJP+/aD+SkKlD/s=;
  b=QTBRLbvubcJgDcQyRzytkaSGI1DD6whYmYVMvEQz0h2QRbJSIJkvRijU
   F5xQ1EEhxpXyb2br040fWSWHE3ROW1K9Uav8JJG4rfMtNsCLlgulY7r6I
   lHZuzFowfQAZOU9UkkNPXO3dfTyiHfODn/0oXxOyMRZifQDoUd+T/+JRz
   n7lhJfto4NpRLjQu7NMttwpZ767+ba448uZcTup9UkEcj2LvZvtrp8juV
   MNtyExJ7xNymI6ahXtDSM+WGswKhRlHLOS7LOSLF58szVo0Y1t6Vyzqt8
   q4nqqF/Wz7545JhP+u7uAN1UYcl8eA/ktdH/WyvwDc2FMxCY1ftATAJrC
   w==;
X-CSE-ConnectionGUID: qoMBrQcyQmGuJAFxTmk0sQ==
X-CSE-MsgGUID: HiBv2lR2RxmJub9aqlSSEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7392486"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7392486"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:00:52 -0800
X-CSE-ConnectionGUID: sO9SwPBnTwSgY7gbzfgUKg==
X-CSE-MsgGUID: 26uLEEQSSy+jMGBVpsMU5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20263318"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 28 Dec 2026 22:00:48 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiQGL-0000000045T-3oP9;
	Tue, 29 Dec 2026 06:00:45 +0000
Date: Tue, 29 Dec 2026 07:00:09 +0100
From: kernel test robot <lkp@intel.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michael Turquette <mturquette@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: oe-kbuild-all@lists.linux.dev,
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
	Maulik Shah <maulik.shah@oss.qualcomm.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: Re: [PATCH v2 07/11] clk: qcom: clk-rcg2: Add support for CRM based
 RCG ops
Message-ID: <20261229065648.0MbMj2IK-lkp@intel.com>
References: <20261225-cesta-sm870-dispcc-v2-7-236c24399aea@oss.qualcomm.com>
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
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-7-236c24399aea@oss.qualcomm.com>

Hi Jagadeesh,

kernel test robot noticed the following build errors:

[auto build test ERROR on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Jagadeesh-Kona/dt-bindings-soc-qcom-Add-CESTA-Resource-Manager/20261225-215737
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261225-cesta-sm870-dispcc-v2-7-236c24399aea%40oss.qualcomm.com
patch subject: [PATCH v2 07/11] clk: qcom: clk-rcg2: Add support for CRM based RCG ops
config: microblaze-randconfig-r2110-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229065648.0MbMj2IK-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229065648.0MbMj2IK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229065648.0MbMj2IK-lkp@intel.com/

All errors (new ones prefixed by >>):

   microblaze-linux-ld: drivers/clk/qcom/clk-rcg2.o: in function `clk_rcg2_vote_bw':
>> (.text+0x1af4): undefined reference to `crm_write_bw_vote'
   microblaze-linux-ld: drivers/clk/qcom/clk-rcg2.o: in function `clk_rcg2_crm_determine_rate':
>> (.text+0x21c8): undefined reference to `crm_read_lut'
>> microblaze-linux-ld: (.text+0x21e8): undefined reference to `crm_read_lut'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
