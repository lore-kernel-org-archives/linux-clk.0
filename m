Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110900;
	b=jj03Si2Vz/DrrBP65lpXmaNZIzpEAUmQJGU8gscSgiIc9SPh7nMElhFLOdvQjhaGViOd
	 1cphRUMX9MrpyyrHCxkuEW6eGqkbQWqI0gBjitbHAB2lZt8dzB4EsCqgC0hBS6vf66OF1
	 CydvHnguB71CFA9FWDN+laWQ8/rZCMAbd8f62bxb5dBJrMy1FLJgkJZ4BpF2gFOg1WMQy
	 tFvtudJyI/TNYQT/Ac5aYDdiVi2+g4m7evCY3Sw5Fw5EhFa551q5rX+9DHpxfDvu48/Ji
	 8Y/UfAd+r0X4Egq8prbC8O0xfyQpt5y/VbhPwaWrtxw8aU9B2N5s6e4vE+Z/n3+BKKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110900;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BSk31GnYt2eAxMowDfPDv+DcW7N5pMfBENkwr7GQeV8=;
	b=fbjFEQ5zBSK2MFjWZLu7nRF7g9NKf2aUSgqgTRut93B+HpYpZN3csRd4Jx9q5lBxhwUj
	 rG35/bz+BUK2dBA7MD7Dva6PgVXWfhUZq96651iGnbu4TCSvuxZ0kOTxgghe3m7UgxsPj
	 O/mrfWnqGEUwsvobtNn+HMeN33OIXmQJr0b0/4pzFP1m+MNdA3uWM6J1XuWl7BaVAeVcb
	 DZJlfdZFSQEWFcp4j//C8G3AuEc6c8WtZaoEukDiWk4i/oNjUO5TjHns3p0vweK8UTxPM
	 N0vDR5Vb6tcsx/BVLG8ZMHa5FXdpPFkjuOXqI8tg4HxML+OHFvTnlCKUuaK639E8uSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VyaXAAAZ;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E00606A31A;
	Tue,  1 Dec 2026 07:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VyaXAAAZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796110899; x=1827646899;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BSk31GnYt2eAxMowDfPDv+DcW7N5pMfBENkwr7GQeV8=;
  b=VyaXAAAZCRO7gTug2RYl0DqQ1+5rcjhbiz1/xmRGY/IW/+Z5gOmDW50V
   6PjEx2jLL5bTWr1mnYLZVbi420f+fIIcCE6U2+KcroRZa0GfXE/ALc4Tm
   dA07C6FWjD0aG4O+8DcDAqYDohdycq1NvEI9Rq0fjtmBXAARHu5rztzFs
   4gfK7LiZDqiLb6U9509l9jWXICIqIpYibcDborXzpgIWkxMhtpAqIr3N9
   bcAoM+7Z+afnJEgl1LYAmGvMFxD3Vzk7GywSk1syMCAuPIKmSdPdHn43z
   LgxQhhORK8fcWZ6syhPx/mqmITSZVsUFXdMm+GuBxyuXNe/Rl4oeUcgR7
   A==;
X-CSE-ConnectionGUID: 606cXuoeRSqnCF7Sekdw2A==
X-CSE-MsgGUID: RW5Xic2tSFW8n4XxYd2NsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4879152"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4879152"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 23:41:39 -0800
X-CSE-ConnectionGUID: fkGJDarrS1SOSVm6oCfq0A==
X-CSE-MsgGUID: SuCSbL19Qou+LBkMeo/Scg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13387101"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa002.fm.intel.com with ESMTP; 30 Nov 2026 23:41:34 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 9840398; Tue, 01 Dec 2026 08:41:32 +0100 (CET)
Date: Tue, 1 Dec 2026 08:41:32 +0100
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
Message-ID: <20261201074132.GS953667@black.igk.intel.com>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-8-a9b45c69cd38@oss.qualcomm.com>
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
In-Reply-To: <20261124-topic-next-20261116-fsm-mvp-v1-8-a9b45c69cd38@oss.qualcomm.com>

On Tue, Nov 24, 2026 at 09:01:37PM +0100, Konrad Dybcio wrote:
> The Qualcomm router firmware requires a three-way handshake during its
> suspend routines as the OS writes the SLP bit to a connected device.
> 
> Add a hook right beforehand to allow synchronizing right as it happens.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
>  drivers/thunderbolt/nhi.h    | 2 ++
>  drivers/thunderbolt/switch.c | 4 ++++
>  2 files changed, 6 insertions(+)
> 
> diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
> index 71f750451aacae6ca2f8cb37bd8ae7fc5a029818..9bafb84cf60adbdee1f1f083732719e951b88c20 100644
> --- a/drivers/thunderbolt/nhi.h
> +++ b/drivers/thunderbolt/nhi.h
> @@ -53,6 +53,7 @@ extern const struct dev_pm_ops nhi_pm_ops;
>   * @release_ring_irq: NHI specific interrupt release hook
>   * @is_present: Whether the device is currently present on the parent bus
>   * @init_interrupts: NHI specific interrupt initialization hook
> + * @post_switch_suspend: NHI specific hook to call before suspending a switch

pre?

Also the tb_nhi_ops starts to look like a collection of random hooks. I
would really like there to be some logic in it rather that let's put there
everything.

>   */
>  struct tb_nhi_ops {
>  	int (*init)(struct tb_nhi *nhi);
> @@ -68,6 +69,7 @@ struct tb_nhi_ops {
>  	void (*release_ring_irq)(struct tb_ring *ring);
>  	bool (*is_present)(struct tb_nhi *nhi);
>  	int (*init_interrupts)(struct tb_nhi *nhi);
> +	void (*pre_switch_suspend)(struct tb_nhi *nhi);
>  };
>  
>  /*
> diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
> index d22d8db8f89064b3ed9c2b8beb8d5f0398640f11..4908c8b0e580a500acf9cac000e66a25e2102d47 100644
> --- a/drivers/thunderbolt/switch.c
> +++ b/drivers/thunderbolt/switch.c
> @@ -3660,6 +3660,7 @@ int tb_switch_resume(struct tb_switch *sw, bool runtime)
>   */
>  void tb_switch_suspend(struct tb_switch *sw, bool runtime)
>  {
> +	struct tb_nhi *nhi = sw->tb->nhi;

USB4 side should not call into the NHI like this.

>  	unsigned int flags = 0;
>  	struct tb_port *port;
>  	int err;
> @@ -3693,6 +3694,9 @@ void tb_switch_suspend(struct tb_switch *sw, bool runtime)
>  
>  	tb_switch_set_wake(sw, flags, runtime);
>  
> +	if (nhi->ops->pre_switch_suspend)
> +		nhi->ops->pre_switch_suspend(nhi);
> +
>  	if (tb_switch_is_usb4(sw))
>  		usb4_switch_set_sleep(sw);
>  	else
> 
> -- 
> 2.55.0
