Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275643;
	b=CMRvAsyR6+XCiQH3/vqotANSXdUJ3JPpkb/ADWC/QqVcvAklrnLXjscO1ZtiqkaJejyH
	 BVrDysuF+2hj7KWF7Bim4SO/VYWi89OilG9EZC39U6/gNfjOKp/G18zWaIDJOZiClpyqp
	 H0fRY3s4Xwmcvk64+MXW61mFPY6CtI8NU/bHEPUxw6aJgDJrheR34VyCi5JA9nn38OSel
	 Zmfa5ZMvI8KlBKIx/54C0cTwYfDtp/NtFwFm6ndljJp4bcooWoKM2bIZu0gDCK/G6/KHb
	 6nCb8abPOg3AcdQXRSGBYoCxqD2QslrcnFk1hxdbyeUfm7nYW/LqPEJ+qQD6jazuEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275643;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DB80WfWCcdVIP+eRFA8ymsm60xql7skdIbSd2N9OhX8=;
	b=iiWwKKKh3SP1L3VDjwkzqsMPZFpRnOvW2raImVMa1O/8ELvU9GkEyVJZNYKWwzG7aKvJ
	 CMxT4TESeXEOZSaIIT+RajZ6fLPs84g/vbZEw76RPq97DEvqIPoUrPckAcz3dpSlA5cn/
	 lpyAknDyUiqy2VZxWpjE7Xf2Jj7IganvSZCJxd6w+HwiQgR80A0mniU0Bc/5b2kh2YwSI
	 rN9KFVWttHYc856vAraNQ+9d04HAn5MfNJ9lEDqDloYhKPA4lj+b6lNQaBNH/XfcGocTu
	 Pr0GRcCI52nSkzE3IijKjoAHcAiKytVZyacvAzrI5jerWvnXENWfUWpOx4Uq1/JzZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Z4B/yioB";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA2B606A31F;
	Mon, 14 Dec 2026 19:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z4B/yioB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797275642; x=1828811642;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DB80WfWCcdVIP+eRFA8ymsm60xql7skdIbSd2N9OhX8=;
  b=Z4B/yioBrz6G/Qwu65rlc9gOGE5CVh70DHxTWVaMdTKOBxmQUnvADQwH
   Jp/FLxxeUcPdWZlulIAWgnwMEHJYwvS/zrdt80oZv+hfLClfTh/KrVxC2
   p84uXX9nX8uY2wHC3KM/6aZBtq5bH7/vl6VIP6h0fwZB0ae+IqXmR4Tuh
   pWVM0E6yr6h5yuhwSdTpoNxnxcQCwYc83hSabZpO3fU6js8L4xXeo2oFd
   +lzJG0rcQGWRq465FT3NgGpSqFrEh81vGYM6rNdm4zDVt7va/6bTa7+Ir
   08OgB7MDaTOECE/g4GZZb5tK/2t61Znze5uKKTHjhGkmnEjJQpSDYuoj3
   w==;
X-CSE-ConnectionGUID: L7nxZebvRBSVdVnSvo4iqQ==
X-CSE-MsgGUID: b5iqROwrSRK3sGR3SjJnxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6313273"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6313273"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:14:02 -0800
X-CSE-ConnectionGUID: lRuTylnpR9aceRjDSz66qw==
X-CSE-MsgGUID: ZGIusPYLR52slixTN8JUuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18459834"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 11:13:56 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdBUe-00000000HZ1-2gCv;
	Mon, 14 Dec 2026 19:13:52 +0000
Date: Tue, 15 Dec 2026 03:13:34 +0800
From: kernel test robot <lkp@intel.com>
To: Alex Elder <elder@riscstar.com>, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de,
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
	arnd@arndb.de, gregkh@linuxfoundation.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com, marex@nabladev.com,
	changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
Message-ID: <20261215030356.bIioZflN-lkp@intel.com>
References: <20261209141839.1235590-4-elder@riscstar.com>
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
In-Reply-To: <20261209141839.1235590-4-elder@riscstar.com>

Hi Alex,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9506959bd8b31926e29de94eb4edadf4ff2b1653]

url:    https://github.com/intel-lab-lkp/linux/commits/Alex-Elder/dt-bindings-toshiba-introduce-toshiba-tc9564-clock-yaml/20261209-081834
base:   9506959bd8b31926e29de94eb4edadf4ff2b1653
patch link:    https://lore.kernel.org/r/20261209141839.1235590-4-elder%40riscstar.com
patch subject: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215030356.bIioZflN-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 1058f33daddaa906d7b2bc7de985b161428b1190)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215030356.bIioZflN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215030356.bIioZflN-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/clk/clk-tc9564.c:233:20: warning: cast to smaller integer type 'unsigned int' from 'void *' [-Wvoid-pointer-to-int-cast]
     233 |         unsigned int id = (unsigned int)data;
         |                           ^~~~~~~~~~~~~~~~~~
>> drivers/clk/clk-tc9564.c:255:58: warning: cast to 'void *' from smaller integer type 'int' [-Wint-to-void-pointer-cast]
     255 |         ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
         |                                                                 ^~~~~~~~~~
   include/linux/device/devres.h:283:42: note: expanded from macro 'devm_add_action_or_reset'
     283 |         __devm_add_action_or_reset(dev, action, data, #action)
         |                                                 ^~~~
   2 warnings generated.


vim +233 drivers/clk/clk-tc9564.c

   230	
   231	static void reset_adev_id_free(void *data)
   232	{
 > 233		unsigned int id = (unsigned int)data;
   234	
   235		ida_free(&reset_ids, id);
   236	}
   237	
   238	/* Create the TC9564 reset auxiliary device; called by probe */
   239	static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
   240	{
   241		struct tc9564_aux_data *aux_data;
   242		struct auxiliary_device *adev;
   243		int ret;
   244		int id;
   245	
   246		aux_data = devm_kzalloc_obj(dev, *aux_data);
   247		if (!aux_data)
   248			return -ENOMEM;
   249		aux_data->regs = regs;
   250	
   251		id = ida_alloc(&reset_ids, GFP_KERNEL);
   252		if (id < 0)
   253			return dev_err_probe(dev, id, "failed to get reset id\n");
   254	
 > 255		ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
   256		if (ret)
   257			return ret;
   258	
   259		adev = __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
   260						      TC9564_RESET_DEV_NAME,
   261						      aux_data, id);
   262	
   263		return adev ? 0 : -ENOMEM;
   264	}
   265	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
