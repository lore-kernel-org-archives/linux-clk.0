Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352181;
	b=bhw3YW72AGsqJls9OI3maLbbGQeZ+eADhww+hSqNYRwEOPL5Xxuxol+Hn/Gc0kwKMUE9
	 HJZBxtTInI95JjLaSoo34+wHo0V728Ju9/rPI2Y6mmx+izIbE8RNcpbGQAIKjxZm8cYOL
	 1TLfgJ1TB8z3ykpfryt6x2JGEmwAfVa9FbRPGk2bXHu90XMuJOXBX0ZJ4X+VBkGHykntI
	 2SMkBAxh1YHS5UFy/GLjkNfe6zcn7wInU6VQrJJ9irpBRgLQN6vPGAwTnHfzfq+AOeL6s
	 IglEWL9Py2DRU4hKSfxssdFKy1y7AMESH8O3TjxhxkTj+Lr2gWxsSZwfaRvEz8QLguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mGJlxinzVdmwxy37EUo4ErdSCyub0RUGqjMx73uETvE=;
	b=vZ5vsv89P2hZ7FKlab+VbYYppB1SMuIXDXEh472wW7hEF0nZbbnflQQ/LljOz7bwniL0
	 3zFWhzQKuCA5XiTXHlh0BfFgfCyjF+VR4d+DFwGt4OGkJXc1ZZtWz9f7wwsJxoiTBJeCF
	 bJKy/L7hIEdF/je2ASXjsIyQgNMKzpg3clwioC/8nBpiFs/0Zy0gPLL/MmSurobGrNkL7
	 IsLTS5glvvao63vTbdrQI5nmdYcmfeemcIkYWzAOjViIRvpzDb9MefV4oXYPuFPYzE0iW
	 rpM0FKYhkXFHjlHqT0qvXnuUyZWwKPYLzo7RdGveD5Fj9YNdeoedPHhadqHVjfor3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Va2eOkCx;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B029606A322
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 02:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B029606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Va2eOkCx
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57f0b8669c7so263803b6e.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 18:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796352180; x=1796956980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGJlxinzVdmwxy37EUo4ErdSCyub0RUGqjMx73uETvE=;
        b=Va2eOkCxywAAQX7AI030v9a95y/BgrI9Ay/rO5Q5nbvpdZMX3T1bgubw2EIvVuR6ot
         S6b/OPMpw6DJdFhDA+cMCoBoEtCbqmTgLoTUEwF0D4pEe+2opvHy07r0SQSxRycEA2Zj
         9LMhXBVPORGSLvKGeNchJMVRTaZ6GSVjFhAYpKmkyHIPduM5+bpKlgLzH3a6HIzntOGo
         zQYE6QTuHkNjXZqcwBapGYRzbesNN0IxeN62UmHUYillf1+p9XJHywIlzkUcOOdAAvXm
         BCMmpWtpCpyeZnOveyadExSCkA5DnHbgyaVTwUA2/sA1yz3NU51exQ9tS/6yr54PgxZb
         YixQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352180; x=1796956980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mGJlxinzVdmwxy37EUo4ErdSCyub0RUGqjMx73uETvE=;
        b=NYGwhJnyKUg/fOgFOxRgNYI7Sg49JhBTHtHjiB/TLBvqbyb6V9J0e/VbYJ10Z4ONEw
         6t5SA9wPsTKrSPAOgK0/I25DcFYg5qImIX1LtoBxE8JKJ4hNv54wPd5y7XkwEl7gwfr/
         PNbDVbqbhoXfNtQjKW45k3g8o5kwuGpyhxpP5b/0t/a8RxpLmh2HoMWS53Tb0FcixYZo
         TZTaoM98oylf/PF+9k5APABoyBGbpJHO+GO0HBE0zBPrUL6bmaFD+Q6VWmk7CbH+ioeU
         puZn53U3bCawTsb6BxRm1wDbCV1IbDI6phT55B+UkDGaFAMpUF5nQl/wn5iroob55Brz
         sA2w==
X-Gm-Message-State: APuU4Z/YHxaeAJISbhFwqZ05FMuuCq0L2BKsCu13Bu5gS62IByhFa/v3
	0owgV4MyOjHPNpAf+EnYvRC8Q2oH9oMtMgRs6UkAvTwPtLCUCeuYFV4q/vQHxAoy+Rs=
X-Gm-Gg: AZFdTZd4e8Fjhtop3i4zhhQ7OeowzIoremFQ0x8watj0oGPe6rt4MtxdljpYcYr5MLu
	bnQhf3a85fSKG/RauS9xArJgQXrJwyOh6xTWIjYmQMwSENxvJRYG1kmBquedEKi6Ye2nVoWZ3M7
	KhcJ44ub7VT3H5TUvpJ2LEnl2sYZlN4W1pSJFXLQV4ih2v+xizqF/BTUEralZcP/jqtQP4zDxyX
	YaMcYw1cD2xgk7TtEhD2824VpNqUv2I891tFJ1DXmY1X071KHQtNeRKoNBJExwyeQsmmprP7CUG
	ZFi0kiuIOwArWasUA6zc7zYmmWl1N5qCgOzBTpFfPzkYYeGQ4HsJ65mj9kcBiVDMJP376m26WVp
	7FEPTtgpVUGUCymClriwcSVwjvvG/ebzZwy8t+dRNl8BNoNvWdFqWXFUs0Ke0RIzKFd0ojW2r+h
	Dji9WctS1Jh+5NB+AtcYtTHuIc7MGiD9lckB+cER33KP9/aSR13dfXquzR+p0XCy22c+JZgSd7M
	tRBylvlFv5+5FoEl1T9rUvbRPmNW0+AN8MPhRMc497WsJShwPHQhxbqq8oU7X6jBlGbfz52Few/
	CEpNp6ki0Wpz1EjrIy9nI+xt+d9MCVk=
X-Received: by 2002:a05:6808:4441:b0:531:3bcd:41a with SMTP id 5614622812f47-57f208aa950mr717678b6e.59.1796352180354;
        Thu, 03 Dec 2026 18:43:00 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm572711b6e.7.2026.12.03.18.42.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:43:00 -0800 (PST)
Message-ID: <0918abf7-9730-45e0-860b-362403e24dcc@riscstar.com>
Date: Thu, 3 Dec 2026 20:42:59 -0600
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
Subject: Re: [PATCH v5 3/4] clk: toshiba: introduce a TC9564 clock driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-4-elder@riscstar.com>
 <sashiko-outbox-248624@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-248624@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 2:22 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] clk: tc9564: reversed devres order frees aux_data before aux
>    device destroy
> - [Medium] clk: tc9564: memory leak of aux_data on ida_alloc() failure
> - [Medium] clk: tc9564: rate-based parent lookup breaks orphan clocks
>    and probe order
> - [Low] clk: tc9564: duplicate of_clk_hw_onecell_get() and unused
>    clock_data slots
> --
> 
> commit f8b60dd77f8cd8c579ca740b036d26f6d05abd3d
> Author: Alex Elder <elder@kernel.org>

The first one of these (below) was a surprise to me.  The others
less so, but I continue to be impressed with the things Sashiko
catches.

> 
> clk: toshiba: introduce a TC9564 clock driver
> 
> This commit adds a platform clock driver for the Toshiba TC9564 SoC that
> registers a PLL, fixed-rate divider clocks, and gate clocks controlled by
> two MMIO registers.  It also creates an auxiliary device for the embedded
> reset controller.
> 
>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>> new file mode 100644
>> index 0000000000000..fb429d2ffe039
>> --- /dev/null
>> +++ b/drivers/clk/clk-tc9564.c
>> @@ -0,0 +1,326 @@
> 
> [ ... ]
> 
>> +/* Return the clk_hw pointer for a fixed clock having the given rate */
>> +static struct clk_hw *fixed_hw_find_by_rate(struct clk_hw **fixed_hws,
>> +					    unsigned long rate)
>> +{
>> +	for (u32 i = 0; i < FIXED_COUNT; i++)
>> +		if (clk_hw_get_rate(fixed_hws[i]) == rate)
>> +			return fixed_hws[i];
>> +
>> +	return NULL;
>> +}
>> +
>> +static struct clk_hw *gate_clock_register(struct device *dev,
>> +					  struct clk_hw **fixed_hws,
>> +					  const struct gate_init *ginit,
>> +					  void __iomem *regs)
>> +{
>> +	const char *name __free(kfree) = clock_name_alloc(dev, ginit->name);
>> +	unsigned long flags = ginit->critical ? CLK_IS_CRITICAL : 0;
>> +	void __iomem *reg = regs + ginit->offset;
>> +	struct clk_hw *parent_hw;
>> +
>> +	if (!name)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	/* Each gate clock's parent is one of the fixed rate clocks */
>> +	parent_hw = fixed_hw_find_by_rate(fixed_hws, ginit->parent_rate);
>> +	if (!parent_hw) {
>> +		dev_err(dev, "failed to find %lu parent\n", ginit->parent_rate);
>> +
>> +		return ERR_PTR(-EINVAL);
>> +	}
> 
> [Severity: Medium]
> Can fixed_hw_find_by_rate() permanently fail probe when the input clock
> provider has not registered yet or runs at a rate other than 25 MHz?

The physical input clock is a 25 MHz oscillator.  It is
represented by a device tree "fixed-rate" clock.  It actually
didn't occur to me that the parent (OF indexed) might not be
registered after devm_clk_hw_register_fixed_factor_index()
returned without an error.  This report has forced me to dig
in and understand this more fully.

> If the input clock provider at index 0 is not yet registered, pll_register()
> succeeds with pll_hw orphaned at rate 0 instead of deferring probe.  Each
> fixed clock inherits rate 0, so fixed_hw_find_by_rate() returns NULL and
> tc9564_clk_probe() fails permanently with -EINVAL.

So devm_clk_hw_register_fixed_factor_index() can return a
valid clk_hw pointer which represents a clock whose parent
is not yet registered.

And from what I've read, the way to ensure that clock is
registered is to do clk_get() on it (or something similar),
and only proceed if that doesn't return an error.

--> Clock people, is that a correct statement?

I believe I can immediately drop the clock reference
once I know the input clock is registered.

--> Am I mistaken about that?  Is there any reason to
     hold the input clock reference for the life of the
     device?

With respect to the clock rate being 25 MHz... the hardware
documentation says:
   TC9564 requires 25MHz clock input with external oscillator
So a system that defines the input clock at a rate different
from 25 MHz is erroneous.

Nevertheless it's basically harmless to check the rate
of the input oscillator, so I will confirm the rate is
25 MHz before proceeding with initialization.

> clk_hw_get_rate() also reads core->parent and core->rate without
> prepare_lock, racing with clk_core_reparent_orphans() if the input clock
> registers concurrently.  Selecting each gate's parent statically by index
> into fixed_init[] avoids both problems and supports any input frequency.

If I understand it correctly, this won't be a problem if
I use a successful clk_get() on the fixed rate oscillator
to ensure it is registered and provides a valid rate.
Once that's ensured, that clock will no longer be an
orphan.

I *can* add indexes into the fixed clock array though
(or identifiers that get searched, rather than computing
the clock rate of each), and indicate each gate clock's
parent with that.  This was how I did it before, but
Jerome said "not sure why you need this."  I don't
think I understood what he had in mind though.

For now I'm going to rely on the clk_get() avoiding the
problem, but if someone asks me to add indexes or IDs
into the fixed clock array I'll gladly do that.
> [ ... ]
> 
>> +static struct clk_hw *
>> +gate_of_clk_hw_onecell_get(struct of_phandle_args *clkspec, void *data)
>> +{
>> +	struct clk_hw **gate_hws = data;
>> +	u32 id = clkspec->args[0];
>> +
>> +	if (id < GATE_COUNT)
>> +		return gate_hws[id];
>> +
>> +	pr_err("%s: invalid clock ID %u\n", __func__, id);
>> +
>> +	return ERR_PTR(-EINVAL);
>> +}
> 
> [Severity: Low]
> As reported by Jerome Brunet on v4 [1], gate_of_clk_hw_onecell_get()
> duplicates of_clk_hw_onecell_get() only because clock_data prepends pll_hw
> and fixed_hws slots that are never read after probe.
> 
> Keeping fixed_hws in a local array during probe and sizing clock_data to
> GATE_COUNT allows passing of_clk_hw_onecell_get and clock_data directly to
> devm_of_clk_add_hw_provider().

After this I have a better understanding (and it might be
what Jerome was suggesting all along).

I previously had three distinct sets of clk_hw pointers, each
held in a of_clk_hw_onecell_get structure.  It turns out, that
was OK.

The problem was that I *added* all three of those as hardware
providers, which is an error, because the device supports
only one.

My fix was to put all the clk_hw pointers into a single
"onecell" array and register that, and then do a funny
version of of_clk_hw_onecell_get() to only respond to
a subset.

Instead, the clk_hw_onecell_data structure can represent
*only* the "public" gate clocks.  There's no need to
keep track of the clk_hw pointers for the PLL and fixed
clocks once all the other clocks are registered.

>> +static void reset_adev_free(void *data)
>> +{
>> +	struct auxiliary_device *adev = data;
>> +
>> +	ida_free(&reset_ids, adev->id);
>> +	kfree(dev_get_platdata(&adev->dev));
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device; called by probe */
>> +static int devm_reset_register(struct device *dev, void __iomem *regs)
>> +{
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	int id;
>> +
>> +	aux_data = kzalloc_obj(*aux_data);
>> +	if (!aux_data)
>> +		return -ENOMEM;
>> +	aux_data->regs = regs;
>> +
>> +	id = ida_alloc(&reset_ids, GFP_KERNEL);
>> +	if (id < 0)
>> +		return dev_err_probe(dev, id, "failed to get reset id\n");
> 
> [Severity: Medium]
> Does this return leak aux_data when ida_alloc() fails?

Yes it does.  That was an oversight.

> 
>> +	adev = __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
>> +					      TC9564_RESET_DEV_NAME,
>> +					      aux_data, id);
>> +	if (!adev) {
>> +		ida_free(&reset_ids, id);
>> +		kfree(aux_data);
>> +		return -ENOMEM;
>> +	}
>> +
>> +	return devm_add_action_or_reset(dev, reset_adev_free, adev);
>> +}
> 
> [Severity: Medium]
> Can reset_adev_free() free aux_data while the reset auxiliary device is
> still registered and cause a use-after-free in tc9564_reset_probe()?
> 
> __devm_auxiliary_device_create() registers auxiliary_device_destroy() as a
> devres action before devm_add_action_or_reset() registers reset_adev_free().
> Because devres runs actions in LIFO order, unbinding the clock device frees
> aux_data and releases adev->id before adev is removed from the bus:
> 
> CPU0                                  CPU1
> devres_release_all()
>    reset_adev_free(adev)
>      ida_free(&reset_ids, adev->id)
>      kfree(aux_data)
>                                        tc9564_reset_probe()
>                                          aux_data = dev_get_platdata(dev)
>                                          reset->regs = aux_data->regs
>                                                        <-- use-after-free
>    auxiliary_device_destroy(adev)
> 
> Freeing adev->id before adev is deleted also allows a concurrent probe of
> another TC9564 instance to reuse the ID and fail with -EEXIST.  Allocating
> aux_data with devm_kzalloc_obj() and registering an IDA-release devres
> action before __devm_auxiliary_device_create() keeps the teardown order safe.

So:
- Using devm_kzalloc_obj() to allocate the aux_data structure will
   cause that memory to be automatically freed--last.
- And setting up an action to free the ID *before* creating the
   auxiliary device will ensure that action gets performed *after*
   the auxiliary_device_destroy() action that's set up by
   __devm_auxiliary_device_create().

I'll plan to do things that way.

(It looks like rzv2h_usb2phy_reset_mux_register() exhibits the
second problem as well.)

					-Alex

> 
> [1] https://lore.kernel.org/r/179631464066.3767986.13287406761565723851.b4-reply@b4
> 

