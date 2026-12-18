Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554150;
	b=hc+i9ZoIQ2QaVSGHSVFE/los77b/vmN4SsSZNd3JiYMnP+yPGJdnvkyhAOtBwYuqUXIK
	 N7QNbs/wF4BwsbObPPyD2tHTT+R5l2D40YlaDSYZLAkX92gR4sh7tplJ9P3o2PLFrs4iN
	 XodtzGBy4LbgpQ9A4eWb0FTm6jlxnUQ0z60eN+VBDfhSHUtnGO1nYF1JobEBOcEJ6DXg+
	 unjyIFUhHhwRaOTe/MY1CRvrGh5LdmHjSDX2MT354MpkxyEyGVYAz/jpxnIiKkO4yzqyh
	 Zr9iP+hAr8SINlc1jX6Jzm4EC541d/7XRXghsnOcRw2pW/ZA4NWfjREgzdugcZN4evA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554150;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ROpByYyPyK6f/OnEM0OgN7YEND5l2njH5030QJ8cwNg=;
	b=VRMgLMVWXsqHG3sxQFxySifs4ai6d2WWcieFCrS+hlZWwcHJztSf4vcnv6gfptD5P3P4
	 d/3+k1h4fIp2IwVsJDh9aoj2aOtWVEhMHAfYKWEq4hk0q10UvlOK471pfVct+w61Lba7D
	 xe3J9XpPTGWUTGHSv4PJxEOQjnFgQ8cd9upxsM0LkIP7nOoe8lGajYers6L2YHLFiAHGV
	 ToacJZ/qX2auyQEU2AsC/0dXbw0HV7A75GZ8S5iSdMivt7dP/fC6lIO9IYUb57K5I4zV2
	 GSmyN5qHJGimZvRnFPizT8zjSIIxsAcD3w7e7Fv+a3jfT5xOEkzdzIOVL75qMdKGKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iel4GGFc;
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF362606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 00:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF362606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iel4GGFc
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ybn3yuibFTmFmJxIcgCpgPLGZekOxaCHV12CoE7Gpns=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797554146; v=1; x=1798158946;
 b=iel4GGFcWw5/pbZusnn6NS9weisjY1ueQNBWaKjmgDjzQcVltY1xkW+vld5aqlirR/FNb3Fb
 nw4TyhKnkjlvTmKgsaN1P9+zL/zneSbxFmz0yL5AP1ig1RXgnz3AA4ZAf0+b/oRhq9Yfs7V9sC6
 QvZe3EhRlD4NWsy6ox7Tyv7w=
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id af55eb163a223885;
	Fri, 18 Dec 2026 00:35:46 +0000
X-Mizu-Trace-ID: af55eb163a223885
X-Migadu-Flow: FLOW_OUT
Message-ID: <ad18dc28-2aa1-4984-9714-6907999e26e8@linux.dev>
Date: Fri, 18 Dec 2026 08:35:36 +0800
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
Subject: Re: [PATCH 1/2] clk: sophgo: sg2042-clkgen: Keep the SPI flash AHB
 gate enabled
To: gaohan@iscas.ac.cn, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Inochi Amaoto <inochiama@gmail.com>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-clk@vger.kernel.org,
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org,
 Icenowy Zheng <uwu@icenowy.me>, Yao Zi <me@ziyao.cc>,
 Han Gao <rabenda.cn@gmail.com>, stable@vger.kernel.org
References: <20261216-sg2042-sf-gate-v1-0-da9acd6ad1ad@iscas.ac.cn>
 <20261216-sg2042-sf-gate-v1-1-da9acd6ad1ad@iscas.ac.cn>
From: Chen Wang <chen.wang@linux.dev>
In-Reply-To: <20261216-sg2042-sf-gate-v1-1-da9acd6ad1ad@iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/16/2026 9:12 PM, Han Gao via B4 Relay wrote:
> From: Han Gao <gaohan@iscas.ac.cn>
>
> GATE_CLK_AHB_SF clocks both SPI flash controllers. Firmware can still use
> the boot flash after Linux starts, for example for UEFI runtime
> variables. If Linux disables the gate, the firmware loses flash access.
>
> Mark the gate as critical.
>
> Fixes: 48cf7e01386e ("clk: sophgo: Add SG2042 clock driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Reviewed-by: Chen Wang <chen.wang@linux.dev>

Thanks,

Chen

> ---
>   drivers/clk/sophgo/clk-sg2042-clkgen.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
> index 6abc2c973c4907463d4422753e340f4927bf655b..4a95a4dfb5a533eb72bc3036ab611ab9fc3ac9be 100644
> --- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
> +++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
> @@ -743,7 +743,7 @@ static const struct sg2042_gate_clock sg2042_gate_clks_level_2[] = {
>   	SG2042_GATE_HW(GATE_CLK_AHB_ROM, "clk_gate_ahb_rom", clk_div_top_axi0,
>   		       0, R_CLKENREG0, 8),
>   	SG2042_GATE_HW(GATE_CLK_AHB_SF, "clk_gate_ahb_sf", clk_div_top_axi0,
> -		       0, R_CLKENREG0, 9),
> +		       CLK_IS_CRITICAL, R_CLKENREG0, 9),
>   	SG2042_GATE_HW(GATE_CLK_AXI_SRAM, "clk_gate_axi_sram", clk_div_top_axi0,
>   		       CLK_IGNORE_UNUSED, R_CLKENREG0, 10),
>   	SG2042_GATE_HW(GATE_CLK_APB_TIMER, "clk_gate_apb_timer", clk_div_top_axi0,
>
