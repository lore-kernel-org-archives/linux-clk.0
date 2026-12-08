Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715379;
	b=aV0M9eWiVeqJJ5rC1gKPDOVKQDKRSHfUhA8iwB5SRQXPGhXJq4yTHQrpQWjnw4HLQ6sZ
	 EyYQ7atlmCXroEhZdhK2jioXYBrwtPjP4E+7B/4m1PSuHLptAkVMyXUv3GbEkRhF4TRIj
	 tqtDvO9uN8jchpEKHqguRTwcrak8+JtXoS5Y+UnKDk40jNXLihmTQWFdlz1WBAcVxlo42
	 eLqXdcZIEHO/N91bE9iIziGQ5pOICY+IEHyudpETCv4pKbo2xw8YLCt1MKgWsAY/wVGYD
	 /4EYt7ngAyr3f+QfRSKagwHdRi5hcsjb2xU9QFgzKd5jVEOJb4hYGg7UkhQ8k24S/mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715379;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Wyl/x1rhKgznAGieDEdIJtH6Xk5hKjgAeWKshGAbge4=;
	b=d3JX8IV3b9sJVS8N1VjPjemr0WTEQbjk3+PA2bOAdzYoWnJuggs/vbaFvO81LDZBdJbu
	 HJIarn8LjEecaxHSoq7yExkGpEV1epskV0njWcrfw7nSlw09Dc6rbCF9EAYafOYJdJKu2
	 iYj9MIxUIoRHWXB7iueLMwqjP91mF3meEZhhzQ0XfUahymSYYtzDPdwiOzBHcgcH3SiQP
	 rCah/AUbUg35z8HjzF0VVY1Q5JYrDsX68mxgKt7zH/oQF/1pT7HTQ/qKHYaBDUtklW0ns
	 1ODegLvN8TtP9DDufRgr48ljbmwyYk50+vNZ/OkPoGrLppDt6WnGI7MzuOzj8/4l6hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gP9gMSS5;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FDB606A31D;
	Tue,  8 Dec 2026 07:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gP9gMSS5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796715379; x=1828251379;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Wyl/x1rhKgznAGieDEdIJtH6Xk5hKjgAeWKshGAbge4=;
  b=gP9gMSS5k0T9LzVAaTvH4oGs4OMVH1wy0Y+OpDjtUa4ECZc5Ue33OaWD
   0KLs3oqDQybiG0RCIkiUIGmx7w3IBBML7OhrJb5s/jw6i+7VwZRWATn+7
   FrGYGhoqT+iTsy8YzwhBty3r7jVpT8c6LTLtP9eWXSH980USGT7zdPZ1O
   GjNYXODn+MCP/a+in98qA7iNr+jKEOjuTO3b7YtLODLiWxOFstiV2JBQq
   m/MfyhcS9zv+mp38tNKhqrBjW6jyQ8eGOBRTZnY23jiP+hQxekbMe4Yf/
   RrodlColn8WDk65yCwX/iKQQ8CKuyvOpW0Ju64u7u6qZ5ZtP17noNBYyJ
   g==;
X-CSE-ConnectionGUID: 7XdXZyCRREiHQpKCh8xmXQ==
X-CSE-MsgGUID: LE/3RnhcRG+/unwmQReQsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5550482"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5550482"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:36:18 -0800
X-CSE-ConnectionGUID: fCGaMomtTtyqxntRd2Ws3A==
X-CSE-MsgGUID: 9cQQE4E9T0KNuqdR7e2NSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15047659"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 07 Dec 2026 23:36:12 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 3008699; Tue, 08 Dec 2026 08:36:11 +0100 (CET)
Date: Tue, 8 Dec 2026 08:36:11 +0100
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
Subject: Re: [PATCH RFC DNM 08/15] thunderbolt: nhi: Add pre_switch_suspend
 hook
Message-ID: <20261208073611.GE3985361@black.igk.intel.com>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-8-a9b45c69cd38@oss.qualcomm.com>
 <20261201074132.GS953667@black.igk.intel.com>
 <4c624d11-4528-4b3b-937a-2a4e784de8be@oss.qualcomm.com>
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
In-Reply-To: <4c624d11-4528-4b3b-937a-2a4e784de8be@oss.qualcomm.com>

Hi,

On Mon, Dec 07, 2026 at 06:01:18PM +0100, Konrad Dybcio wrote:
> On 12/1/26 8:41 AM, Mika Westerberg wrote:
> > On Tue, Nov 24, 2026 at 09:01:37PM +0100, Konrad Dybcio wrote:
> >> The Qualcomm router firmware requires a three-way handshake during its
> >> suspend routines as the OS writes the SLP bit to a connected device.
> >>
> >> Add a hook right beforehand to allow synchronizing right as it happens.
> >>
> >> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >> ---
> >>  drivers/thunderbolt/nhi.h    | 2 ++
> >>  drivers/thunderbolt/switch.c | 4 ++++
> >>  2 files changed, 6 insertions(+)
> >>
> >> diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
> >> index 71f750451aacae6ca2f8cb37bd8ae7fc5a029818..9bafb84cf60adbdee1f1f083732719e951b88c20 100644
> >> --- a/drivers/thunderbolt/nhi.h
> >> +++ b/drivers/thunderbolt/nhi.h
> >> @@ -53,6 +53,7 @@ extern const struct dev_pm_ops nhi_pm_ops;
> >>   * @release_ring_irq: NHI specific interrupt release hook
> >>   * @is_present: Whether the device is currently present on the parent bus
> >>   * @init_interrupts: NHI specific interrupt initialization hook
> >> + * @post_switch_suspend: NHI specific hook to call before suspending a switch
> > 
> > pre?
> 
> Yeah ofc
> 
> > Also the tb_nhi_ops starts to look like a collection of random hooks. I
> > would really like there to be some logic in it rather that let's put there
> > everything.
> 
> I think that's what every 'ops' struct trends toward, in general.
> In this case it's vaguely "a set of function pointers that the
> NHI driver can provide" and I think it doesn't diverge much as
> compared to other function tables across "<protocol name>
> controller driver" in the kernel

Yeah but it cannot be that each "vendor" adds their own without even
thinking if there can be some common logic everyone can benefit. Now we
have Apple/QCOM/MediaTek adding their "ops" so we should find some minimal
common ground here.

> [...]
> 
> >> --- a/drivers/thunderbolt/switch.c
> >> +++ b/drivers/thunderbolt/switch.c
> >> @@ -3660,6 +3660,7 @@ int tb_switch_resume(struct tb_switch *sw, bool runtime)
> >>   */
> >>  void tb_switch_suspend(struct tb_switch *sw, bool runtime)
> >>  {
> >> +	struct tb_nhi *nhi = sw->tb->nhi;
> > 
> > USB4 side should not call into the NHI like this.
> 
> This was my immediate idea for how to synchronize this. There's
> already a couple other functions (nvm_authenticate(),
> tb_switch_add_dma_port()) that do it for the exact same reason,
> to get the ops pointer and perform some NHI-specific action
> immediately preceding/following some event

Those are bad examples, they predate USB4 and I would like to get rid of
them as well. Definitely not add more.
