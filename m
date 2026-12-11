Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009939;
	b=qVyDzca9g/KJIyfsp27LD6t6UflLGFDBsQeU8oQpIWVFBBrYZ3qa+NKTNcTwogvRe9ot
	 rwHe1ZG3yyQkRWgJ/zxoJRYy73tf6qGK/DDD/pMnI+5rT7pfl5TOg6AC69iXw6FfPYlmG
	 GE9sMT2B5bTxymZcDVxVV3c8Zje08x++4sFIFrFyLLIRDW2SsVVIcMyD4tyBdeDz2KBTb
	 MV/mlrPSdUjELaUzCCP7pDmeYimGVs5Y3As7v4rXwsm+J/pi+gidhol6A+9Yc51Ce9Xaz
	 rbCSlrMvymfse6nvkCVE9Uhuu70NL0H8V2o/zompmTKSYRSr7Z6lr7A1uoM2/AcbCCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009939;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:From:Subject:Cc:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C28aMv4g2Oh3l4XBpNhImy8gSWNHHaoWawXzxUYJkgk=;
	b=SLB2NJ8qxT8babmS+bA6tuPqL46Oxmu5dn19QQa8e1whpD9pCn4Gzkw24YlF6FA007L9
	 hQswROoVnRoVStImuPQD5qc5YZhtEfvsErxCD1b1+fRNW7PsrrOpyHS5+lTLsmTvbwnVY
	 VVGy9/tqb7twyUK+fGgi39Yxue6DQsHI61S3paEhF7PXZa4Dcrog7yGDF1hQV0ucNYjS2
	 EYRA67gsHbmPdTBAnDXZL+GBGjh3GZoybslVI9NqTqbnUeZE8HECyofM2wUG2q70SZycp
	 B8aJQcVQ+CAjcqljOqIDFlCs2+HlOJnPS5SIlc4dKLj28NlgxwHPRTHbwqClThrfqWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=TqSQaEpz;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41823606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 17:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41823606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=TqSQaEpz
Received: from [192.168.0.43] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 07623448;
	Fri, 11 Dec 2026 18:22:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797009770;
	bh=3JpKzxVFnW1Tps/gmKdqkwV8e2O6cT4swvZrx0TthYc=;
	h=Date:From:Subject:Cc:To:From;
	b=TqSQaEpzb3st+NmYLtLfM1WCpvUE9YG9UwvhKhrj33Ae+Eqs7DCyd8iLUrtsv9C9W
	 yD4XkWKEO7FwDddOxjINSFAp6vWkGRBTWr29vDiFxOxVdYQYz6inHASn1nYOlHkjff
	 zE6dKMOMBdspBSNOeCIZ+LCBuAp++VkV+L4wc8SU=
Message-ID: <82f4c16e-11cf-41e7-97b9-172b9eda6958@ideasonboard.com>
Date: Fri, 11 Dec 2026 17:25:32 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Dan Scally <dan.scally@ideasonboard.com>
Subject: Storing and restoring clock state through hibernation
Cc: "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>
To: Abel Vesa <abelvesa@kernel.org>, peng.fan@nxp.com,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello all

I'm working with the imx8mp on the CCM driver at drivers/clk/imx/clk-imx8mp.c and need to restore 
clock state on the other side of a hibernate-to-disk event. I see other drivers 
(drivers/clk/imx/clk-imx8mp-audiomix.c for example) do a fairly straightforward readl() of a table 
of registers at suspend() and a writel() at resume() which is an option here, but I would prefer a 
nicer API. I see a couple of drivers (drivers/clk/at91/pmc.c and drivers/clk/tegra/clk-tegra210.c) 
call clk_save_context() and clk_restore_context() as part of their syscore_ops which seems like a 
promising approach, and I'm just looking for a bit of advice on it.

I can't use clk_save_context() and clk_restore_context() directly because the functions check the 
entire clock tree and many of the clocks come from different devices which might be sitting on power 
domains that have been disabled (since syscore_suspend() comes after the device power management 
steps in hibernate()) and so they can't be handled through syscore. For similar reasons we can't 
just export clk_core_save_context() and clk_core_restore_context() and run them for a provider's 
clocks - some of them will inevitably have children that sit on shut-down power domains. We could 
add and export something like clk_hw_save_context() and clk_hw_restore_context() and run that 
explicitly for the clk_hws that are created by a driver and that might provide a nice way to access 
those callbacks in a provider driver's syscore or device power management suspend and resume 
operations for just the clocks that it itself exports - I gave that a try for the gate clocks from 
clk-imx8mp.c and it seems to work nicely.

When I try to adapt the same method for the composite clocks that clk-imx8mp.c creates though I run 
into issues; for example I implemented the clk_composite_restore_context() operation such that the 
mux_ops.set_parent(), rate_ops.set_rate() and gate_ops.enable() / disable() ops were called (in that 
order), but when restoring the vpu_g2 clock I hit a stall when writing to 0xa180 to set the parent.

My questions are; does this come across as a good approach (I.E. implementing .save_context() and 
.restore_context() ops for the clk_hw's that clk-imx8mp creates, and calling them at syscon 
.suspend() and .resume() time) that's worth persevering in? Particularly given some of the clk_hws 
use ops that are not imx8mp specific my hope is that this would make it easier to extend the same 
thing to other SoCs as well as being nicer code-wise. If the approach is thought worthwhile, should 
I be aware of any constraints when working with the clk-imx8mp clocks that might be behind the 
stalls? I haven't delved into it to figure out what happened yet; the implementation was fairly 
naive and didn't check for enabled or correctly rated parent clocks nor account for any of the flags 
from include/linux/clk-provider.h, and my assumption at present is that one of those pitfalls is 
behind the issues, but I thought I'd mention it in case something else sprang to mind!

Many thanks
Dan

