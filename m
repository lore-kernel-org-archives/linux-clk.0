Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978764;
	b=WtN7zAKJ2Y5tEOL6TV4GIoid96clOC4E6bw4doJxt0TGqyN8OoYRRHsVTd0bcb8HqBcU
	 oVkIgXAIhm+UUpTuxLuYFloKnk9A5c+hQQ5Mhfw4jD5R2OmNZgDLM5M+ssXgC72Z7TFSp
	 57Fv3juNwy23iHR/s4o+xquLVOuhoP/kTQcvBzoxAUgKSyJyU2vpbD4DAZ5hxs6Dtjo3C
	 KjVRXHMpN2t1PkJDsBMNbF/VHOSjrPHhDnCsJiwroPrWQBUg3S8Jxoz6nIRowBj/hSGPS
	 1WdKOESF/dBpXfpwWeEDXa0rYTdv4k3bPXrYo5nfUYC15Ab267E38zWG8OjpWvjyn4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FPLTTFaqgGbimoTzMIaLIGzD82xK5g8e651mfTvZL1c=;
	b=wNfQsjAmSQCDwPFYvdQWSF+Aa2Q/M4G15/JAl1O5loK/o/GmHL0OzrlHb9xYnSN1r5h7
	 qhm4BR57FEr9GL1SO/BMY1QJKsmsnzHW18m4krRRWDqABU41pKpkebpvHJyQS3T7D1tug
	 gW70Bo/whSd3/NmnOEM4iK3jYX4Lr+7cmS+qiiBd7eQ2uZHWwQjbhUSJk2q9dczEEYiY3
	 Fl+x//3wXqxxcL8NEBYd1Ox+35fyjc+Gm7wEjVdMO/eyt/41oE+Wl3xo063YXOX1lXp+9
	 FewQXDbI5PKf+of2yU1Gi32S0Bz9RlpMKz4aw205RiqRt8v/loy01HwaTvN+oiMEjlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ABr1prIe;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15147606A686;
	Fri, 11 Dec 2026 08:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15147606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ABr1prIe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796978759; x=1828514759;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FPLTTFaqgGbimoTzMIaLIGzD82xK5g8e651mfTvZL1c=;
  b=ABr1prIeBd8MSuBp9GPxefCIeGKKsGFhZ5MTFSHUAQ1ePofM6H9iHaNj
   v7n3t9jP7Dqe1HG2ZOuABn4WzB08olbJx9mhL9m8+8Dq6dQc3qr1PIyAz
   jH/MieXvMbf32R41GVr4F7Z3x43iDTZhSy8DCBmTvC9Gjm64S2wTmmGW1
   n5iLdau3vXoSzOzNFdKbEu8zMr/WZx5euYl1aGugzgn1BiWU9XjyDArNE
   YCXkfLlzbqwAzRLc/pN8a8g5DYFGRmXN9cKBzcdkw/fo87ctda/EE8wUF
   sGcPlSLqnQB7CAlg9jSh7j+AfRxESlwcG9br1y5rGcm5ufDWzSEjE1B0r
   Q==;
X-CSE-ConnectionGUID: SI3KBMWdRlKOR6pDPdlEOA==
X-CSE-MsgGUID: cmz1eUk3Sb2zRPE2vE1cUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5872560"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5872560"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 00:45:58 -0800
X-CSE-ConnectionGUID: EIJn+kDpSYuLSqBtmv5R2w==
X-CSE-MsgGUID: KHWSSIKGRzCUm9snpVqx0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16227752"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 11 Dec 2026 00:45:53 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbwGD-000000008pv-1iYC;
	Fri, 11 Dec 2026 08:45:49 +0000
Date: Fri, 11 Dec 2026 16:44:54 +0800
From: kernel test robot <lkp@intel.com>
To: Alex Elder <elder@riscstar.com>, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de,
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
	arnd@arndb.de, gregkh@linuxfoundation.org
Cc: oe-kbuild-all@lists.linux.dev, daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
	marex@nabladev.com, changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
Message-ID: <20261211163734.QvXumxWf-lkp@intel.com>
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
config: alpha-allyesconfig (https://download.01.org/0day-ci/archive/20261211/20261211163734.QvXumxWf-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211163734.QvXumxWf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211163734.QvXumxWf-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/clk/clk-tc9564.c: In function 'reset_adev_id_free':
>> drivers/clk/clk-tc9564.c:233:27: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     233 |         unsigned int id = (unsigned int)data;
         |                           ^
   In file included from include/linux/device.h:31,
                    from include/linux/auxiliary_bus.h:11,
                    from drivers/clk/clk-tc9564.c:7:
   drivers/clk/clk-tc9564.c: In function 'tc9564_reset_auxdev_create':
>> drivers/clk/clk-tc9564.c:255:65: warning: cast to pointer from integer of different size [-Wint-to-pointer-cast]
     255 |         ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
         |                                                                 ^
   include/linux/device/devres.h:283:49: note: in definition of macro 'devm_add_action_or_reset'
     283 |         __devm_add_action_or_reset(dev, action, data, #action)
         |                                                 ^~~~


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
