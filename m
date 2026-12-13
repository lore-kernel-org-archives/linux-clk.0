Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.45.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182339;
	b=gYStoNcBFPcKo8EFDa+ybkg/Jxw7w6sIa9DUQqVCM++hfFJ3+udpnwglAr+G1jTtV0lc
	 k/mkphmAgpzxFGUDZJq566FJXkg+cqtuv8yNSZY9/h/epxvbm7K3OEqD+wa9DW84QM9w7
	 AFmYTZObd+kQQFDuhQThmVlUocnSsvHGMbTk0ACQ0r2w1bugVF9foeffbIEjLoNeYrJyc
	 iqvIFR7xoATLkIK5giRqnJMAfa8Sf3xciSF3v9x/933r99V/j+jUrZMH2ZnqA7fs4qVYy
	 0e3h49wL2VLWlfbCsO+rFTjQlyU0IzoHn4dzdQcXvaYhIh4mSxUu4/vDDBG5EYyuLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182339;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:CC:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 DKIM-Signature:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE;
	bh=B3DVe4ufZ4kAcOMVGNQqjf0CtnuenZmperDURwPhG0Y=;
	b=szSb2l27kKoh0kqa+VgfrbvXO4IEAF8eMZGiWUjdrGw8dylmvPFFrWKv5RdqEncjqWNu
	 Y5YF3fnlh8VpUYFnwCILvrW/TM7h/naFsFNW1iaqj35xOtTwRVeb7DIr0qpsutDw/aa7S
	 /eMLtubCec9c7TV2bCbjlO/ehxj8UXGQB+2/JbDciVzpRh71hVA8NdyP1QubOcUVSC0yZ
	 Iuz9S6yshz7kqZCz0f1LQE+abvrNHuJdHp9F0l8019dpFJHaCzGrm3sNzAy94W0aewIjS
	 04WycuFqgqo+czE4gzxyJm6ZJcDByAZpKh6XjNWZhl5cWMfw0eDCAXGKrdtZCRayM4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aliel.fr;
	spf=pass smtp.mailfrom=aliel.fr;
	dkim=pass header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=Q17rabpj;
	arc=none smtp.remote-ip=46.105.45.191
Received: from 4.mo545.mail-out.ovh.net (4.mo545.mail-out.ovh.net [46.105.45.191])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1664606A329
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 17:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1664606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aliel.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aliel.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=Q17rabpj
Received: from ex.mail.ovh.net (unknown [10.111.174.249])
	by mo545.mail-out.ovh.net (Postfix) with SMTP id 4jnVQd1VxNz9sP3;
	Sun, 13 Dec 2026 17:18:49 +0000 (UTC)
Message-ID: <8aa64fd8-a045-40ec-9666-045cfab49107@aliel.fr>
Date: Sun, 13 Dec 2026 18:18:47 +0100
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
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate
 and determine_rate support
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>,
	<robh@kernel.org>, <conor+dt@kernel.org>, <neil.armstrong@linaro.org>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
 <sashiko-outbox-266016@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-266016@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CAS1.indiv.local (172.16.1.1) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797182328; h=from:to:subject:date;
 bh=B3DVe4ufZ4kAcOMVGNQqjf0CtnuenZmperDURwPhG0Y=;
 b=Q17rabpjCLQQ3AYPndAzpZC7TyhKt48ZeEfi0nG6DWhPDzsS1bsjc9jhUbwQ+92a3qtATXMu2ZWRn68LlpkJhCxtcsC3VsAblgQ5CMEIzP4Tk5XYeqkDGGnkSLNgeUUp1EQNADsCdJovHsMx1kKSxXy3aMaNi+a7I56LLImBXyh8G8VxKcu9Wx0ScPPuiw8y0RCeq9mANsjSwqEdLQ87NhQvP4AKfoNbClhcyRx56/1SJwWc9XorsYW0kuUWj6JJAGcvHaKeM4/4cULsOwFSYTxZGRK7nrfPrUYSk4xgGGWO0OENz5LMBWjngN6GHYhYCU0TGGJAcsTXlNlHxma92Q==
x-ovh-tracer-id: 15238210815680253347
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGb4UtpDKFOUERE0fiKXaojZi6l925u2Etn/YSdbQOeIeRB8uERGjFPN7NMDwVeZDSyjr6RjnzQ0/FdUWdojxjFwsh0YPNNaTovX/wcu4ntxU+VWZzFmSpJtMSNovIKVKMw0XR/aih9yrIQ1NlcFUpJf6wz1syKhQyFiI8OOQy2BHfYzytjMyUJZ9KdlKKBrklMukg6WrMonyyzXqD/P34FoQimgXZjjg0Vj7pvlRh8wwYfgX6XomVm25I3vHlojzM1asZGZCgb7kVCYYML37GtyhJnM6fS5t1gTm/fch6q8f9NUUJAlMMdyhFl7tfPJJJrF5k9d/rl+lywbcEtu77YWXZRG5rQB7juulOpcKEJK+2G9Osxo0Vnemuf3BkXZsj62PTnaqCzEZ7gegEDxctubtimMUWBz8TZ09uqJElwoenNjMItRxGsPoyWkMcJBhXB7c0Gp5xDoD9A9GSZgj6pa44owRe49E3b/rJkw1hGFHtB+XrolFkS3zuy1CEsycjkiaGHAs+JtR0OKV7QsQfreY70tv/xbu8r5l++zYXuU1e3U7zPs94mESGuFMkqJqxYTY4CfWs8sT75cVWM2OakI6IqzEJKnlP6fjQtDKWkVd1oRiHUwWTc+8IwWsI0CPYjTPIbstNKxt1gCKIIi8OMOECuwHTcOHEK9vGzt5vC7w

On 12/12/26 22:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] clk: meson: vid_pll_div recalc_rate() and determine/set
>   rounding mismatch
> - [Medium] clk: meson: vid-pll-div: ignore min_rate and max_rate in
>   determine_rate()
> - [Medium] clk: meson: vid-pll-div: ungated shift-register reset in
>   set_rate()
> - [Low] clk: meson: vid-pll-div: reject diff == ULONG_MAX in
>   determine_rate()
> --
> 
> commit e8cf5291654bc3a78164b1b213f140c213f121c3
> Author: Ronald Claveau <linux-kernel-dev@aliel.fr>
> 
> clk: meson: vid-pll-div: add set_rate and determine_rate support
> 
> This commit adds a preset parameter to struct meson_vid_pll_div_data and
> implements determine_rate() and set_rate() callbacks for the Amlogic video
> PLL divider, exporting them as meson_vid_pll_div_ops.
> 
>> diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
>> index 2a3cdbe6d86a8..0cf1657dd0935 100644
>> --- a/drivers/clk/meson/vid-pll-div.c
>> +++ b/drivers/clk/meson/vid-pll-div.c
> 
> [ ... ]
> 
>> +static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
>> +				      unsigned long parent_rate)
>> +{
> 
> [ ... ]
> 
>> +	/* Clear sel, preset, val */
>> +	meson_parm_write(clk->map, &pll_div->sel, 0);
>> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
>> +		meson_parm_write(clk->map, &pll_div->preset, 0);
>> +	meson_parm_write(clk->map, &pll_div->val, 0);
>> +
>> +	/* Setup sel, then val under preset */
>> +	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
>> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
>> +		meson_parm_write(clk->map, &pll_div->preset, 1);
>> +	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
>> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
>> +		meson_parm_write(clk->map, &pll_div->preset, 0);
> 
> [Severity: Medium]
> Could reprogramming sel, preset, and val here glitch or stall an active
> video clock?
> 
> Clearing val to 0 and asserting preset=1 holds the shift register in
> load state while VID_PLL_EN (bit 19) is owned by the separate downstream
> vid_pll gate clock.  On a live rate change or initial modeset after
> bootloader setup, this can disturb downstream VCLK/HDMI logic.
> 
> For comparison, drivers/gpu/drm/meson/meson_vclk.c:meson_vid_pll_set()
> disables VID_PLL_EN before clearing these fields and re-enables it only
> after preset returns to 0.
> 

The divider does not own VID_PLL_EN, which is controlled by the
downstream vid_pll gate. The sel/preset/val sequence is the same as the
one used by meson_vid_pll_set() in meson_vclk.c, minus the VID_PLL_EN
toggling, which is left to the vid_pll gate clock.

In the DRM driver, meson_vclk_disable() releases the clocks on
atomic_disable, so the vid_pll gate is off when set_rate() is called on
a mode change or DPMS cycle. Only the first modeset after the
bootloader can reach set_rate() with VID_PLL_EN still set (vid_pll
keep CLK_IGNORE_UNUSED during the migration). This was tested on
Khadas VIM1 (GXL) with the bootloader display enabled, with no visible
glitch.

-- 
Best regards,
Ronald
