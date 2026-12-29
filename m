Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561604;
	b=GblcTpzZ4tMNK7FzjIhQM2wDIfeAAcIyT0eGU0mnD+wSlK3uRXIX9WuviRyGXKMFpjTY
	 S7GzxMT4YkYRAWb0+bEKQQ0CxeTILkanbTFM69GAZrnS1YrEQIQ1/neDNiVKM/HLbzFFL
	 7kJzYIw93DeMzaJ8FaJ3OnzN8D/Yri1SAH6smv5WzEtWdPI4Ku/4AZAD136sj9WIHu1A+
	 wWuUF/Bx+mwipRc+jlUrpblDZ7Gv3Jjl7zZzl42dQBIcbgOPhBGIkmVQj099c9Y929rWe
	 A3iMJleEj45w5xZ5ngsYvgOKOiwEepgneXMjli3DJ0ucDDdylnNC7l0bpv/3W3/7HFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561604;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=djmIonR4DAaS9f1ypUhAmO3aGhHeOpNpbHzLRCnT3ms=;
	b=uH5Q1joAWuvi6rWRFTQbfaAxaVM5BrqnH1W9RJvyEJ3TSI/KDtabh1x41KztrrBfKYkU
	 hTGUnNFh2xJqf/sCsPSsKCWI65k8ZDL7P81eV3GgFS2/oDQlF6LOuuIG5KMTcaFtwORpD
	 tBN0kJsnxT6Vo65HWAfyQE05U/Qx0tUSXeevjxdqOeSqXfApmTcfLJDqJd6XiB/Ur4X9Q
	 Eeqz5K3pSE7Jf2v97P91ZymEtrsmq11onCeV/k8cwRU4vMd0x241XwMb9HN8DtWEyhYev
	 +9Jhyx60OAOod5oeOGGaN+FRaYW55CxPKXo0SKQi3YKPvAVZ0wlmqsg0jYm68PN/yNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=UpHl7Epe;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480E6606A335;
	Tue, 29 Dec 2026 16:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480E6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=UpHl7Epe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=djmIonR4DAaS9f1ypUhAmO3aGhHeOpNpbHzLRCnT3ms=;
  b=UpHl7EpeZThsBeJhZ2CIFL5F/kxxhXLAzCmbwhc5qGC8h/vhDI2XJYkJ
   BwSKi2vtTzeQoM9ewhYMQk//hlBlClSKcCzOXG3nQMhlksd8AB2ld49LI
   ckeveISTXGWS/A/ByN5uchAEwB3i/XAA6cpveBd+jKmGrT3Wd1Z8NOAvc
   k=;
X-CSE-ConnectionGUID: QF67/6QHSlOSdQ9t3P1WuQ==
X-CSE-MsgGUID: JcfbIi7eQ1yTpOnqmWUfAw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,134,1794870000"; 
   d="scan'208";a="312194758"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 17:26:40 +0100
Date: Tue, 29 Dec 2026 17:26:39 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Jerome Brunet <jbrunet+clk@baylibre.com>, 
    Brian Masney <bmasney+clk@redhat.com>, Stephen Boyd <sboyd@kernel.org>, 
    James Hilliard <james.hilliard1@gmail.com>
cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
    Marek Szyprowski <m.szyprowski@samsung.com>, 
    Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
    Russell King <linux@armlinux.org.uk>, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v6 20/25] clk: Finish pending notifications when a rate
 change skips POST (fwd)
Message-ID: <8460b5df-8670-f6c-b5f9-da5cefd1ea2c@inria.fr>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 17:07:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v6 20/25] clk: Finish pending notifications when a rate
    change skips POST

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-20-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-20-711ca1c55cfa@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Brian Masney <bmasney+clk@redhat.com>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
CC: linux-clk@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: James Hilliard <james.hilliard1@gmail.com>
CC: Marek Szyprowski <m.szyprowski@samsung.com>
CC: Thomas Gleixner <tglx@kernel.org>
CC: Arnd Bergmann <arnd@arndb.de>
CC: Russell King <linux@armlinux.org.uk>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b8fd42bc9aa0277d658e13ec485df7eabf04772e]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/clk-tegra-do-not-stop-clock-change-completion-notifications/20261228-180108
base:   b8fd42bc9aa0277d658e13ec485df7eabf04772e
patch link:    https://lore.kernel.org/r/20261228-submit-clk-parent-abort-v1-v6-20-711ca1c55cfa%40gmail.com
patch subject: [PATCH v6 20/25] clk: Finish pending notifications when a rate change skips POST
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: m68k-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229170255.gNL6Vsfz-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229170255.gNL6Vsfz-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/clk/clk.c:1265:1-20: clk_core_disable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:1324:1-20: clk_core_enable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:851:1-20: clk_core_get_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:885:1-20: clk_core_check_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:971:1-20: clk_core_rate_unprotect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:990:1-20: clk_core_rate_nuke_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1046:1-20: clk_core_rate_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1059:1-20: clk_core_rate_restore_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1124:1-20: clk_core_unprepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1186:1-20: clk_core_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1531:1-20: clk_unprepare_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1557:1-20: clk_disable_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1645:1-20: clk_core_determine_round_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1766:1-20: clk_core_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1918:1-20: clk_notifier_begin_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1935:1-20: clk_notifier_is_prepared() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
>> drivers/clk/clk.c:1949:1-20: clk_notifier_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:1961:1-20: clk_notifier_complete() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:2091:1-20: __clk_recalc_accuracies() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2170:1-20: __clk_recalc_rates() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2425:1-20: clk_notify_parent_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2790:1-20: clk_core_req_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2973:1-20: clk_set_rate_range_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3218:1-20: clk_core_set_parent_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3332:1-20: clk_core_set_phase_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3405:1-20: clk_core_get_phase() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3496:1-20: clk_core_set_duty_cycle_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4466:1-20: clk_core_unlink_consumer() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4898:1-20: clk_core_evict_parent_cache() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)

vim +1949 drivers/clk/clk.c

2f16685cfdd6383 James Hilliard 2026-12-28  1945
2f16685cfdd6383 James Hilliard 2026-12-28  1946  bool clk_notifier_prepare(struct clk_notifier_guard *guard,
2f16685cfdd6383 James Hilliard 2026-12-28  1947  			  const struct clk_notifier_data *data)
2f16685cfdd6383 James Hilliard 2026-12-28  1948  {
81dedfd782fb2fe James Hilliard 2026-12-28 @1949  	lockdep_assert_held(&prepare_lock);
81dedfd782fb2fe James Hilliard 2026-12-28  1950  	if (!data->context || guard->cookie)
2f16685cfdd6383 James Hilliard 2026-12-28  1951  		return false;
2f16685cfdd6383 James Hilliard 2026-12-28  1952
2f16685cfdd6383 James Hilliard 2026-12-28  1953  	guard->cookie = data->context->cookie;
2f16685cfdd6383 James Hilliard 2026-12-28  1954  	return true;
2f16685cfdd6383 James Hilliard 2026-12-28  1955  }
2f16685cfdd6383 James Hilliard 2026-12-28  1956  EXPORT_SYMBOL_GPL(clk_notifier_prepare);
2f16685cfdd6383 James Hilliard 2026-12-28  1957

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
