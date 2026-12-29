Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557364;
	b=EcYx1JUPxBfGXGHcRwVtTxu/SYvyhfFcsz5JUxej6JDkovrQwCluzEMIgwQOsyQ0bWgG
	 hjlAc1RYrVpYWjE/Zoa7066RN2f0XVHjp2sOD2dEzuYbnbLHIgoRkI64lFT/+5fyWHSvP
	 szO8fS/9toBhpkvmG5QnkKJj6TmHZb7/TrgVYyXIVuDgu0GZJ5FYadZGIiTYaLPhzOyDy
	 A251mKEkF34plF0XiQNDY2gLMWjc6QpX2+IK/VKpue/rZOb/7Oa6cNUEp/UZLzttwCAGV
	 QYRjXwSLP7nrTPmpdMJ8dqPXVyHdzB2RgSJgXK6eXMUYIFh+afhGIjAU6hbBYXm1ywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557364;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TdcwyswGTE3dToHv3ppk3H62QUhudMz5cl1NjX0xtn0=;
	b=mwErCjEPK3Zmq4szgJUa16C2tRTvmUYf1vu7k4pmzJCf66QRsA5l2entPeqAFuw+xRsw
	 CC24a6R0qBddfC4nHz+RXUQUnxDQCFJW4PK9PjjSMJuhNFgvjxpg2qIaxHRKkm7p/It0I
	 zdKAm1TKUKTNcT23Z8/QmYuaZV2CFqf5banzfT8L9cpskB85zobOCOSBkhYUK/4xn26VH
	 ckkHYQp5AUUOVGq3x8/nD0ycQ/utlCxc4hNUku405dgkNOYzOlJjGKfdiGyhtMM6/GYLO
	 ETsensEOY+VsD31nmhVHyTmozX4acH0hQO1VD4S3zeuVn7yidH6WF3bwOQFoizCJfgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDdOkEUC;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E3C606A682;
	Tue, 29 Dec 2026 15:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E3C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDdOkEUC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798557364; x=1830093364;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TdcwyswGTE3dToHv3ppk3H62QUhudMz5cl1NjX0xtn0=;
  b=GDdOkEUCOhXty/Q0vh9fVkXW++UGxwMom5OnCQr+gwHZKRobMd86ui4/
   dxct7SG6pl0D47ZB74UtJVxPyOZdU1mh6aYrnBGWfHCpr88dV6Ck+GPsh
   PIPzhMd6yRfJqKvc9boXX1rVNzlgylZEo1L7if/d2GL7H575DFgC9WUD4
   6/O011wzQyyp3sTPH6FUveVeGN9j7YutJha+2weX0MxcMS6rD9dALSjGd
   WI/ft43R4tN+839px5T8/4Y/KsY64vzZ9tj3mL6bLHT/WyGcZjDxlAywZ
   o/nMEhWrVhCergZ4ltFDE38eQov7FlJNPa7HCkEswh8ItgKqJezmGe0Kx
   Q==;
X-CSE-ConnectionGUID: zfIvEg6kRzyboJR7D/hb+g==
X-CSE-MsgGUID: Ugg2RXCzQDSDlIhx9EFCeA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7503932"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7503932"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:16:03 -0800
X-CSE-ConnectionGUID: xtFbE1HWQny2xvR9ufzy6Q==
X-CSE-MsgGUID: V5V2q0CLSaKTpZqPB48QLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20531586"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 07:16:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiYve-000000004FL-49n3;
	Tue, 29 Dec 2026 15:15:58 +0000
Date: Tue, 29 Dec 2026 16:15:06 +0100
From: kernel test robot <lkp@intel.com>
To: James Hilliard <james.hilliard1@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	James Hilliard <james.hilliard1@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v6 25/25] clk: tests: Check rate change completion and
 runtime PM errors
Message-ID: <20261229160758.XU0IQv9R-lkp@intel.com>
References: <20261228-submit-clk-parent-abort-v1-v6-25-711ca1c55cfa@gmail.com>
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
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-25-711ca1c55cfa@gmail.com>

Hi James,

kernel test robot noticed the following build errors:

[auto build test ERROR on b8fd42bc9aa0277d658e13ec485df7eabf04772e]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/clk-tegra-do-not-stop-clock-change-completion-notifications/20261228-180108
base:   b8fd42bc9aa0277d658e13ec485df7eabf04772e
patch link:    https://lore.kernel.org/r/20261228-submit-clk-parent-abort-v1-v6-25-711ca1c55cfa%40gmail.com
patch subject: [PATCH v6 25/25] clk: tests: Check rate change completion and runtime PM errors
config: microblaze-randconfig-2001-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229160758.XU0IQv9R-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229160758.XU0IQv9R-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229160758.XU0IQv9R-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/kunit/device.h:16,
                    from drivers/clk/clk_test.c:17:
   drivers/clk/clk_test.c: In function 'clk_mux_notifier_unregister_pm_test':
>> drivers/clk/clk_test.c:3061:61: error: 'struct dev_pm_info' has no member named 'usage_count'
    3061 |         KUNIT_EXPECT_EQ(test, atomic_read(&parent_dev->power.usage_count), 0);
         |                                                             ^
   include/kunit/test.h:840:22: note: in definition of macro 'KUNIT_BASE_BINARY_ASSERTION'
     840 |         const typeof(left) __left = (left);                                    \
         |                      ^~~~
   include/kunit/test.h:1037:9: note: in expansion of macro 'KUNIT_BINARY_INT_ASSERTION'
    1037 |         KUNIT_BINARY_INT_ASSERTION(test,                                       \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1034:9: note: in expansion of macro 'KUNIT_EXPECT_EQ_MSG'
    1034 |         KUNIT_EXPECT_EQ_MSG(test, left, right, NULL)
         |         ^~~~~~~~~~~~~~~~~~~
   drivers/clk/clk_test.c:3061:9: note: in expansion of macro 'KUNIT_EXPECT_EQ'
    3061 |         KUNIT_EXPECT_EQ(test, atomic_read(&parent_dev->power.usage_count), 0);
         |         ^~~~~~~~~~~~~~~
>> drivers/clk/clk_test.c:3061:61: error: 'struct dev_pm_info' has no member named 'usage_count'
    3061 |         KUNIT_EXPECT_EQ(test, atomic_read(&parent_dev->power.usage_count), 0);
         |                                                             ^
   include/kunit/test.h:840:38: note: in definition of macro 'KUNIT_BASE_BINARY_ASSERTION'
     840 |         const typeof(left) __left = (left);                                    \
         |                                      ^~~~
   include/kunit/test.h:1037:9: note: in expansion of macro 'KUNIT_BINARY_INT_ASSERTION'
    1037 |         KUNIT_BINARY_INT_ASSERTION(test,                                       \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1034:9: note: in expansion of macro 'KUNIT_EXPECT_EQ_MSG'
    1034 |         KUNIT_EXPECT_EQ_MSG(test, left, right, NULL)
         |         ^~~~~~~~~~~~~~~~~~~
   drivers/clk/clk_test.c:3061:9: note: in expansion of macro 'KUNIT_EXPECT_EQ'
    3061 |         KUNIT_EXPECT_EQ(test, atomic_read(&parent_dev->power.usage_count), 0);
         |         ^~~~~~~~~~~~~~~


vim +3061 drivers/clk/clk_test.c

  2984	
  2985	/* A failed detach must release the old parent's inherited references. */
  2986	static void clk_mux_notifier_unregister_pm_test(struct kunit *test)
  2987	{
  2988		const struct clk_unregister_test_param *param = test->param_value;
  2989		struct clk_unregister_parent *provider;
  2990		struct clk_dummy_context *parent;
  2991		struct clk_fixed_factor *div;
  2992		struct clk_hw *gate;
  2993		struct clk_mux_notifier n = {
  2994			.nb.notifier_call = clk_mux_notifier_callback,
  2995			.test = test,
  2996		};
  2997		struct device *dev, *parent_dev;
  2998		struct clk *clk, *gate_clk, *parent_clk;
  2999	
  3000		if (!IS_ENABLED(CONFIG_PM)) {
  3001			kunit_skip(test, "requires runtime PM");
  3002			return;
  3003		}
  3004		provider = kunit_kzalloc(test, sizeof(*provider), GFP_KERNEL);
  3005		KUNIT_ASSERT_NOT_NULL(test, provider);
  3006		provider->test = test;
  3007		parent = &provider->clock;
  3008		parent_dev = kunit_device_register(test, "clk-removed-parent-pm");
  3009		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent_dev);
  3010		KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(parent_dev), 0);
  3011		parent->rate = DUMMY_CLOCK_RATE_1;
  3012		parent->hw.init = CLK_HW_INIT_NO_PARENT("test-removed-parent",
  3013						    &clk_unregister_parent_ops, 0);
  3014		KUNIT_ASSERT_EQ(test, clk_hw_register(parent_dev, &parent->hw), 0);
  3015		KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_unregister_hw,
  3016							      &parent->hw), 0);
  3017		parent_clk = clk_hw_get_clk_kunit(test, &parent->hw, NULL);
  3018		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent_clk);
  3019		gate = kunit_kzalloc(test, sizeof(*gate), GFP_KERNEL);
  3020		KUNIT_ASSERT_NOT_NULL(test, gate);
  3021		gate->init = CLK_HW_INIT_HW("test-removed-gate", &parent->hw, &empty_clk_ops, param->flags);
  3022		KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, gate), 0);
  3023		gate_clk = clk_hw_get_clk_kunit(test, gate, NULL);
  3024		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gate_clk);
  3025	
  3026		dev = kunit_device_register(test, "clk-removed-divider-pm");
  3027		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
  3028		KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
  3029		div = kunit_kzalloc(test, sizeof(*div), GFP_KERNEL);
  3030		KUNIT_ASSERT_NOT_NULL(test, div);
  3031		div->mult = 1;
  3032		div->div = 2;
  3033		div->hw.init = CLK_HW_INIT_HW("test-removed-divider", gate,
  3034					       &clk_fixed_factor_ops, 0);
  3035		KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, dev, &div->hw), 0);
  3036		clk = clk_hw_get_clk_kunit(test, &div->hw, NULL);
  3037		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
  3038		n.clk = clk;
  3039		KUNIT_ASSERT_EQ(test, clk_notifier_register(clk, &n.nb), 0);
  3040	
  3041		if (param->prepared)
  3042			KUNIT_EXPECT_EQ(test, clk_prepare(gate_clk), 0);
  3043		if (param->enabled)
  3044			KUNIT_EXPECT_EQ(test, clk_enable(gate_clk), 0);
  3045		if (param->exclusive)
  3046			KUNIT_EXPECT_EQ(test, clk_rate_exclusive_get(gate_clk), 0);
  3047		KUNIT_EXPECT_EQ(test, clk_hw_is_prepared(&parent->hw), param->prepared);
  3048		KUNIT_EXPECT_EQ(test, clk_hw_is_enabled(&parent->hw), param->enabled);
  3049	
  3050		pm_runtime_disable(dev);
  3051		kunit_remove_action(test, clk_test_unregister_hw, &parent->hw);
  3052		clk_hw_unregister(&parent->hw);
  3053		pm_runtime_enable(dev);
  3054		KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
  3055		KUNIT_EXPECT_EQ(test, n.pre.count, 0);
  3056		KUNIT_EXPECT_EQ(test, n.post.count, 1);
  3057		KUNIT_EXPECT_EQ(test, n.guard.cookie, 0);
  3058		KUNIT_EXPECT_FALSE(test, clk_hw_is_prepared(&parent->hw));
  3059		KUNIT_EXPECT_FALSE(test, clk_hw_is_enabled(&parent->hw));
  3060		KUNIT_EXPECT_TRUE(test, provider->terminated);
> 3061		KUNIT_EXPECT_EQ(test, atomic_read(&parent_dev->power.usage_count), 0);
  3062		KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(parent_dev));
  3063		KUNIT_EXPECT_EQ(test, clk_hw_is_prepared(gate), param->prepared);
  3064		KUNIT_EXPECT_EQ(test, clk_hw_is_enabled(gate), param->enabled);
  3065		if (param->exclusive)
  3066			clk_rate_exclusive_put(gate_clk);
  3067		if (param->enabled)
  3068			clk_disable(gate_clk);
  3069		if (param->prepared)
  3070			clk_unprepare(gate_clk);
  3071		clk_notifier_unregister(clk, &n.nb);
  3072	}
  3073	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
