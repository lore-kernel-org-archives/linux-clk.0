Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825861;
	b=2ke5Z2QHT+ro5fYWTQi+js0IGccBlylTBFOmVFCPFm4v1xp/KZ0FHU/eAKKREPzZc8B3
	 zXv1YgvMQK5d4j+rMHyRxhODqaVTFMNQ+rfBBPgHMYXNTh3S4KAPrx1patdct1BOg+CHe
	 HGPryJ5BttTHDPGmFQawWlNt2wwNTDvnGCF/Lp4HIvM6bfaMtqVWDxHmBzH3JMCCCyFbJ
	 6oKgUFbKdD/ty1fiNv+Ek7ZCfQMnYK1X4iM+qeOMDadvILfpzc4Bpn+eCWF0fsJtGEObt
	 9xLGXezAyLF4RKqJgE7FBLTpJgCnavE8pXRLSMZ0HqxNWRcKaI/5JBdhaYdc6IFN5eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QOPwYOWkUmNwkIg7i1crwVbFsCasOYDyPLM9QURWogM=;
	b=chxnU3/wPMb4xG7Auqr+dmf0M6+5FqtKbIUZ/zWIAXaVO7rWLDtATATuk5aBy6TlLTuj
	 aY0CXL+NuQoVFlobZMKnflEfr6bS8OiB9GbK6Qdedz5qRqlJsfCqDl8Nk/xl+sc/1SyFi
	 6OjvsMOMed3inF00l7FIRmw1uRt6PImNgMmCcIlvLd1o0FxjPg45jD+YU/DGarb2dODSn
	 I7cJ+hdK/VtHADSSs9wCNPzNSnnLuTOAtNuR+xgdfsRHsOkrHZ6ZLfpGiytqUMGRtrDp6
	 5dHm107dY6rGBW5VIoNA/07QxfKRWJO351BAtIc00zpRkmQDKUMfcpj5hGIv52D5OmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=R1mLQYFI;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824FD606A334
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824FD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=R1mLQYFI
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b98b2e47so412894a34.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825859; x=1797430659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QOPwYOWkUmNwkIg7i1crwVbFsCasOYDyPLM9QURWogM=;
        b=R1mLQYFIm44BdGOLXAIUy7TbGM1rx6P5272lCGs8FQOyHu5bGMxlc3WkMbamgSlHLn
         z45nSOc/sx1wBk4JRBP+0ed92qgyekvlOnpdEenCQm4cfNsIBUnDJwk1fmPj2HHwuHeW
         lPGjKWWrOqhW4UMVRdPngv5paLzWwNB8Jab3Q5cJOS097G+Mvql4240+c0GQwmPUEM9k
         xlWzyzZuSdIeYVyBe+h5Aa3sdis66pL8y3lsho/JAhCTIv8cICNOF1A8AwPpqwXsXOmp
         hkH/3SJwWCJLhkIFkxoHrNk7QTQkz6lSlsRJmXD7PGIx/cHr/p4J7KLF3lOk1obiNInp
         XcOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825859; x=1797430659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QOPwYOWkUmNwkIg7i1crwVbFsCasOYDyPLM9QURWogM=;
        b=gwpibZhB2PCdYoFlvO+K0A34YEIBCA+2jq0on7/nn+eQD2le5sIGYEOcCoLOWP7nf7
         RRACS3xsNHb77v+Wo+U/NOYPporVaiDYQM21HezNNcw7FkNuu81gCDf5gi4NIUJCuEgy
         /zNkGxONIcIQikoDGartBn+7zxWlPwcEwV3J5vGBkuZKxhGnIZNzosHRAj3hS8C7PMcf
         rs6bRQPYikINWAIHG10gLm/HmFSKXu2ES9hbV7MRQ32vLCs+6EkRYgCThG6TlTnLBvXz
         ube8kjw66TRX0JU25/wSFM/HoiWDjaodZKnL6o9WHoSBOm5nI3Hx9BVDuMhzV7SGlAMx
         v0bQ==
X-Gm-Message-State: APuU4Z/JFKQqzQW7eNlNLaK7tY8Kao/LQ+H+NblrcZyoXjB+1sKS7bPC
	0o9HzOMH+A8sQ9y8q4yjdqdef8vHZ7zdri2bFJM2vDadj1qlY54gMwQROhInBeecIek=
X-Gm-Gg: AZFdTZehF1JBFQs3ACBuy/L7HP9j7wwUcIhYkd8ChNtf4j2BVk+XAVcSv5AzXZziI6R
	Q6c04EKM2Uuz8g16nAWxJjJqq26FJAmXDj6h94QelLzKH6gmmdOc3pYJVHNcKdlKQMLXyn2YOKG
	JfpXpiEyuT15oeWWjeT93MmRCN6iw6Zz4vM8mrjnEmHQUVVD7C8UOV/DoFa83tuBt+y+D/52Q+4
	8xmIb5nyp4GpwaREzJtscNWJXsLNK1shQGmJsDj+/TXbjywIJjfpxDAtfHcajzkrElgzJwayYc8
	83GH/JuhsmEbKFrLGDJbCLjXciBUvut4bXd6te+81yEhwT2jvAMjD351443QDWBwWqk7bl9Kvhp
	ax2EBJdUbUVBF5bC7ImYNg0P/WY8Uiafr3lqWmQ2T80iQIlT9vZmjp0qWrLKC65qRUWmvKHgdde
	a6766rCmTP6CvYp2wBKW7jfdSQcF6K9Qz/Vbwoj4JIY8WuUCQNHx+LyVpMaTQO/BRu3th/4mcWP
	OfackPEqMHAQ5OG6Ep1HDn1h7Jt5SXn0iD7LiZq1yeksjlyGjoX6rNdCVJiD7NdtjWsBwR5a7z0
	Tr9o3N4fHLK0DAqHPUaljoYw1KMCelk=
X-Received: by 2002:a05:6808:50a5:b0:4c4:9f7e:92ce with SMTP id 5614622812f47-57f93d9df0bmr2578272b6e.38.1796825859498;
        Wed, 09 Dec 2026 06:17:39 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95b42b31sm1699725b6e.0.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:39 -0800 (PST)
Message-ID: <9fda8573-e928-4d6b-ac45-52bc427c65d3@riscstar.com>
Date: Wed, 9 Dec 2026 08:17:38 -0600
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
Subject: Re: [PATCH v6 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209132001.1163105-1-elder@riscstar.com>
 <20261209132001.1163105-5-elder@riscstar.com>
 <sashiko-outbox-258809@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-258809@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 7:30 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: qcom: BAR4 translation fails for TC9564
>    clock-controller@1004
> - [High] clk: toshiba: uninitialized adev passed to
>    devm_add_action_or_reset()
> - [Medium] clk: toshiba: parent clk reference leak on rate mismatch in
>    pll_register()
> --
> 
> commit 71aa52800f2c08068f27365fca805867db36286b
> Author: Alex Elder <elder@kernel.org>
> 
> arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
> 
> This commit adds the TC9564 clock and reset controller node under
> pci-ep-bus@4 along with its 25 MHz fixed-clock crystal source on QCS6490
> RB3Gen2.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> index 6cdaf5d235461..dc62fc487645d 100644
>> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> 
> [ ... ]
> 
>> @@ -979,6 +986,14 @@ pci-ep-bus@4 {
>>   					#size-cells = <1>;
>>   					/* Map 0x0-0x1fffff to BAR 4 */
>>   					ranges = <0x0  0x4 0x0 0x0  0x200000>;
>> +
>> +					clock-controller@1004 {
>> +						compatible = "toshiba,tc9564-clock";
> 
> [Severity: High]
> Does tc9564_reset_auxdev_create() in drivers/clk/clk-tc9564.c (from commit
> "clk: toshiba: introduce a TC9564 clock driver") pass an uninitialized adev
> pointer to devm_add_action_or_reset()?
> 
> drivers/clk/clk-tc9564.c:tc9564_reset_auxdev_create() {
> 	...
> 	ret = devm_add_action_or_reset(dev, reset_adev_id_free, adev);
> 	if (ret)
> 		return ret;
> 
> 	adev = __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
> 					      TC9564_RESET_DEV_NAME,
> 					      aux_data, id);
> 	...
> }
> 
> When reset_adev_id_free() runs on probe failure or device unbind, it reads
> adev->id from stack garbage and crashes while leaking the IDA id.
> 
> Even if adev were initialized, devres runs in LIFO order so
> auxiliary_device_destroy() frees adev before reset_adev_id_free() runs,
> causing a use-after-free.  Passing id directly as (void *)(unsigned long)id
> avoids both problems.

Yes, this is a problem, and I will fix it by passing the
allocated id, cast to a void pointer.

>> +						reg = <0x1004 0x10>;
> 
> [Severity: High]
> Can reg = <0x1004 0x10> translate into a valid MMIO resource without dynamic
> updates to dev@0,0's ranges?
> 
> Because dev@0,0 is a static DT node, of_pci_make_dev_node() returns early
> and leaves the placeholder BAR 4 range (0x84000) unmodified.  Translating
> 0x1004 yields 0x85004, which is below pcie1's 0x40300000 MMIO window in
> kodiak.dtsi, so of_bus_default_map() returns OF_BAD_ADDR.
> 
> As a result, of_address_count() returns 0 and tc9564_clk_probe() fails in
> devm_platform_ioremap_resource() with -EINVAL on every boot until the
> prerequisite PCI DT ranges update series is merged.
> 
>> +						clocks = <&tc9564_xo_board>;
> 
> [Severity: Medium]
> Does pll_register() in drivers/clk/clk-tc9564.c leak the parent clock
> reference when the oscillator rate is not 25 MHz?
> 
> After acquiring parent via of_clk_get(), pll_register() returns
> ERR_PTR(-EINVAL) on a rate mismatch before reaching clk_put(parent).

Yes it does.  I will get the rate, put the clock, and then check
the rate instead.

Patch 4 has two duplicate reports, and a third report that was
expected (related to dynamically generating a ranges property
for the pci-ep-bus).

I'm going to post v7 momentarily, hoping to avoid anyone
wasting time on v6.


					-Alex
