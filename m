Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999965;
	b=AOOda8gCp1OFvkJzhiWjy3wi1Hf+TB/BpvTCSF1LFb3+O6iQYn01EYp295jUHAh4KT+v
	 oucI7/spITS7h+aPjJI9L8G7R9eyHiedxwXCJQu2QJkW2ZkqxlxrlHQT1hvjzkepP3u/2
	 r1t/oMMeeZ+vkvUKcHNZws+CpG76jw/UCHVtYi20sTnaz1kV/xZd8Oa+tq2eJnK8msbVy
	 6WuJdLRdA2oMnno+JbMeFq77uTAWrm/AAtyJmRTQAiy7zi/SZGhZYNq5G96iL/FhWVgiH
	 nyclc2Vtx7azEexUb8E2xZlCzXyhDdyk9a14f2vzi1CIZuhA66uonadTF+EH9N3bEZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999965;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gTPuE9qEx/r8adDJKbihIjqi/mNxC2hqxTsvaJhOp8A=;
	b=J+OIbdoFbz1FX/95w96jOuIFygZ0CuLoqiG0jXN6/4ID/H5Vril7KIZgcIIKT+GjWKXR
	 zQf5B3eN1SS8jbe8HtfBSHVci4B7s2VsBdur4TCCCqw4QMgTeESyaQNHVIA7/AsclO4tX
	 axBTWX9cV1MLFLeERustQ0Hw2O0MJu06nT7Z7lJH5PGNDJcHoBlcKUVZ38PMYZOFqDRkc
	 F11HwSgZOV25KJSdt8hfzw/QbDfyjDtUDj3OtlfZxhqdbi9BysDkpb4q1KTIVeLmxhS8h
	 BJQ7s0TP3o4EsrTIIpo8hImUYL2jOWAapf6OKoKhTNZ7fS04FTgd87W/o3M0nlzVKIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0952F606A31A;
	Fri, 11 Dec 2026 14:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0952F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1402:71fc:cde6:631c:ea80:5413]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xc1mL-00110q-2o;
	Fri, 11 Dec 2026 15:39:21 +0100
Message-ID: <3caa3b1f-b690-420b-acbe-b260c1e099b3@phrozen.org>
Date: Fri, 11 Dec 2026 15:39:21 +0100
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
Subject: Re: [PATCH v3 4/6] clk: en7523: add support for Airoha AN7589
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261211074444.1685895-1-john@phrozen.org>
 <20261211074444.1685895-5-john@phrozen.org>
 <sashiko-outbox-262833@kernel.org>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <sashiko-outbox-262833@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11.12.26 09:01, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: en7523: an7589_clk_hw_init() omits REG_PCIE_HB_RST reset
>   pulse
> --
> 
> commit 3efc8cd2eb62a8f3a88134d97f65840896394861
> Author: John Crispin <john@phrozen.org>
> 
> clk: en7523: add support for Airoha AN7589
> 
> This commit adds clock and reset controller support for the Airoha AN7589
> SoC to clk-en7523.
> 
>> diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
>> index 5a9b2d09f7698..775f114d071eb 100644
>> --- a/drivers/clk/clk-en7523.c
>> +++ b/drivers/clk/clk-en7523.c
> 
> [ ... ]
> 
>> @@ -1692,6 +1980,24 @@ static int an7583_clk_hw_init(struct platform_device *pdev,
>>  	return en7581_serdes_phy_register(dev);
>>  }
>>  
>> +static int an7589_clk_hw_init(struct platform_device *pdev,
>> +			      struct clk_hw_onecell_data *clk_data)
>> +{
>> +	struct en_clk_priv *priv = platform_get_drvdata(pdev);
>> +	struct device *dev = &pdev->dev;
>> +	int ret;
>> +
>> +	ret = an7583_register_clocks(pdev, clk_data);
>> +	if (ret)
>> +		return ret;
>> +
>> +	clk_data->hws[EN7523_CLK_GSW] = ERR_PTR(-ENOENT);
>> +
>> +	return en7581_reset_register(dev, priv->base, an7589_rst_map,
>> +				     ARRAY_SIZE(an7589_rst_map),
>> +				     an7589_rst_ofs);
>> +}
> 
> [Severity: Medium]
> Should an7589_clk_hw_init() pulse REG_PCIE_HB_RST in REG_RST_CTRL1?
> 
> Both en7581_clk_hw_init() and an7583_clk_hw_init() pulse REG_PCIE_HB_RST
> during init, added for EN7581 in 584dfca970a2 ("clk: en7523: reset PCIE HB
> on init for AN7581") to prevent PCIe instability and link training failures
> on warm reboot.
> 
> AN7589 uses en7581_pci_enable() (which does not touch REG_RST_CTRL1) and
> maps AN7589_PCIE_HB_RST to the same bit 29, while no in-tree PCIe driver
> asserts that reset.  If AN7589 shares the warm-boot quirk, omitting this
> pulse can leave the PCIe host bridge in a stale state across warm reboots.
> 


The AN7589 does not need the pulse, so it is left out on purpose.
Tested on the EVB with multiple warm boot cycles.

I will send PCIe support for the AN7589 as its own series, with a
patch that adds the correct PCIe reset logic for this SoC.

          John


