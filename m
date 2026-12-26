Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798269919;
	b=GkbPAO6GyaNo/w4FPnYzK8SBnSprz0phsIdBt6+mXT1eQdpPX2N/dF7wFdbS/5veFSmR
	 2wap6M5ptd1T2xqfwnr5MN4toulxujat01bDCzAN0CN75630xMwa8181lF2bvfl/ptFix
	 u1dEf3w+wrYmE6vZ1no4S3LAEGCMrlF/Ayn0IKNrWzkxameKTPY7rzkGsIvvAMrnJJ6Tn
	 x9JNUftmKnTxpFS3yKrrtFFCDq9N9KbzAmNVsBsqq2D1r3kzEG3lVDwhu40dk3M7PHgdN
	 YVBJ/tilZx+03p6/PfoVPqqNsnXJEyV7174ol4bwHkkJc1OzuoO2LQXmcSApO9EEAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269919;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=m+vhhZQYXxAbMe/dH44nX9LOCVgi4EIkHRSQh0utDFM=;
	b=z1Ky15+I/sZEBMKkDSXBehTIYLd1ycIbopxzcUxf0SzDHotY8z7CkowPoGKErlQmWYu+
	 G90S2jVGHk+/aMiWSrY5kAVD16ot2oTJlZMdVj49SPVZGIiwu60+gws6a2cqruDzekgAN
	 9KFnAL0p90I1ji5rD8L8eDLE/7ls9+P5pdm2QINWya+idNJKd2gjhwV9jfbZ5+HChzmil
	 KYGBtOSoyl0FaQvxLJRaCVGO5EvOkVs4WjZUT46sDyoMLb/+DXDWuFZyPQ6kOo2EoYtgV
	 1HvLsnpOfn/uFWMxzERx7UNZ1Yf4EWorhzMTgGWtrlVCrQN+ZLI5tygDZLDf/suiDRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CBVqYpdH;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20707606A31A;
	Sat, 26 Dec 2026 07:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20707606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CBVqYpdH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798269918; x=1829805918;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=m+vhhZQYXxAbMe/dH44nX9LOCVgi4EIkHRSQh0utDFM=;
  b=CBVqYpdHs1o60RbYwrMwzxdWqJtUtcTP1rPyIH4R63eFZZKQioSKMJE0
   Q9YjsK23KZP4iAn4oKzYoEpcbClc+JTYcITquWl8UaEQ/ZJucsHVqlcw0
   wbPVKEdn8soqTFm9MkiVQDaNMjTqFhV/zDGkuOiRNBE9ypETA/+lHg1Kn
   SdwAql20O4ivenQG/+nrbU7yPeCYwOAnBmmZ88EnAUGwA8AsaRzkDs01e
   WCQb3ZGpUtv8Z6dPB+LezLRIO9uTLc0unquaJQq6rxDyvpRezYc2eblkx
   GkUEyMx07e678y1uZGhurEOiUm3pe0QoGxfKDP84VFgebOBtCDehKWUxn
   A==;
X-CSE-ConnectionGUID: 1bXrTNBKQFiHePRfQxpOBw==
X-CSE-MsgGUID: 8nuop8EUSvK7CyE+Qp1qdA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7307130"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7307130"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 23:25:17 -0800
X-CSE-ConnectionGUID: JZ9I2x1PSJaNl0wmOANfyg==
X-CSE-MsgGUID: KWZXxLPJT8mVPntlowd/NA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="21576268"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 25 Dec 2026 23:25:14 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhM9P-000000002rP-1MCV;
	Sat, 26 Dec 2026 07:25:11 +0000
Date: Sat, 26 Dec 2026 08:24:27 +0100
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
Subject: Re: [PATCH v2 03/11] soc: qcom: Introduce CESTA resource manager
 driver
Message-ID: <20261226081534.RtsURcdS-lkp@intel.com>
References: <20261225-cesta-sm870-dispcc-v2-3-236c24399aea@oss.qualcomm.com>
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
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-3-236c24399aea@oss.qualcomm.com>

Hi Jagadeesh,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Jagadeesh-Kona/dt-bindings-soc-qcom-Add-CESTA-Resource-Manager/20261225-215737
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261225-cesta-sm870-dispcc-v2-3-236c24399aea%40oss.qualcomm.com
patch subject: [PATCH v2 03/11] soc: qcom: Introduce CESTA resource manager driver
config: arm64-randconfig-2005-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226081534.RtsURcdS-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226081534.RtsURcdS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226081534.RtsURcdS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/soc/qcom/crm.c:235 Enum value 'ACTIVE_VOTE' not described in enum 'crm_client'
>> Warning: drivers/soc/qcom/crm.c:235 Enum value 'SLEEP_VOTE' not described in enum 'crm_client'
>> Warning: drivers/soc/qcom/crm.c:235 Enum value 'WAKE_VOTE' not described in enum 'crm_client'
>> Warning: drivers/soc/qcom/crm.c:235 Excess enum value '@PWR_ST0' description in 'crm_client'
>> Warning: drivers/soc/qcom/crm.c:235 Excess enum value '@PWR_ST1' description in 'crm_client'
>> Warning: drivers/soc/qcom/crm.c:235 Excess enum value '@PWR_ST2' description in 'crm_client'
>> Warning: drivers/soc/qcom/crm.c:235 Excess enum value '@PWR_ST3' description in 'crm_client'
>> Warning: drivers/soc/qcom/crm.c:235 Excess enum value '@PWR_ST4' description in 'crm_client'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
