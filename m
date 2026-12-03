Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313567;
	b=jokF1DBpkOeRLZwJ3Ind2dE3NeEzFWITZkjVUSnlEEBEBZkHjzyivS7JOcvYH7LZK4tQ
	 8K/eR9vn0I8zQ5rxBhINK8pMZUhM+69HSQKx/WvTZBQ/EcgB26N8lqjLTMF+/giu3U2cR
	 yHuwZFP5kAPpocwQyLUNpFPYaVdLOtPQDf78fActx7l9+TgSJ0eB0c7t3Kt2XnC14x/vu
	 SDkrzPSD8xYkQoKOUxY8opMVRzbhhg0vr+VeSPcP8mn2h0WQGCbGJSWKdtub8xrVRXLel
	 YCaDW35fzx/HAHdqYYsaHyadK+U0hpq91zbeSW4rL4e1NObfyxH3w4npu+dFx2o/Jwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
	b=HIVz6k85lsikrq9vdOa6sk3xeQDcnoZD4XzSzMpzORo9K10vdZWmOL0lqvpFWXyDK8zq
	 2W+A7bCXbc/atBPGWuVZYxa3SfzU2EtqTvYIVXwkwZOwv4Fo+heB6TiRjGrV4BbjjgqY1
	 F9e4c5BV/0kohvkYHdXnQo1pTBnVBLj9FTCrlkY2OlQSDEb1Y9tPs0A4BUVtboxv48zzF
	 lg7qr0zQo00MAnDEhVo+V1TT1yk8H1H+Xf9HTDqroA1hmeGu38E3tRk7Ma0CWvh5KU+2L
	 Tbxu4qVUxYlnMTuQLB3R3AIUk4vQBaPPwXb6CqPko1NQwxhhzIOwKAxv5v7p7xjOABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hT2t3rST;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B97606A680
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B97606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hT2t3rST
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86210f31496so1119a34.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313565; x=1796918365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
        b=hT2t3rSTYvEUNM691EH3EDLUZu7INdI50Ig75jGXE6JUbF4XUKG1kjiKlq96xcUB/5
         rvENBaxwACKARP6dnTBku6kZDkFLLyXEUG3kUYrGqBE2nHx+vWTn05s3fOYi8IrVlr9t
         WwKR0cyhNKOvplQeZRCutMGl3eOwTvnvt1VymhmsphswEgxHwHuvyfPYMKQLjBNAEj0N
         +ikMeZKPhxva6ndMGUYmRpLnVzu7I7F0QSbljRcNVHvBN4zEtqKtjqq6fNkGOQLAIi8L
         PLsbvKsqa9dXeC6d8gEeEw8dCMV7Rn7LrF4yktGrihEsW2HFN/corguzFo8SBoB7YwCg
         Gh/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313565; x=1796918365;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
        b=EJGlcE6P2fTv5rSkCUMAaRS0uQWHISlWB7w2ehrfyVETwc99x/Jo0KwXF44368jN3b
         JYTfeNxJsDV3tn0TOfvt/xdBLeV5Dpw4VlGxJcuAlJsNr14WxkmPp4LZvcf49sQxOcqs
         +xouRk0jRY+XZYBtMUlpNMeBs1F5vOZ+WTj7x/yakZK2bq/MIpUScla9IwdJOkoPaFiS
         n/ExsPBQdmv+V8fKVBRosvZm0FYsO8qbVaksDuS5uW8Fr9XF/l64pDo4NQ7c2P1L6pQq
         zz1hPsLRuI1a82z4HxVIRzJiDRo1EDV0zgApJECZpj0Rk1t0fmNvIN1P1ovX4wdc9z0S
         oadQ==
X-Forwarded-Encrypted: i=1; AL+hErG/zQxTEMx73NsI/cnQtCrpyu+EqTY0estCnkbI6QuREoYpAGKkfGyUx9V3tirPrYSbqB4TltUgGBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PiAts7kTLGQhAjLjJNfVXJAaV7D9X/m3eRc/ORXfKEwgNHegf
	GlZ1fFs0s9fGi0elpE2Gk6+12sUGmo+Jr9c5/ofkjpPOZuQxkku8ibKpyej8uNcrqTQ=
X-Gm-Gg: AZFdTZfbMMY7Ld9XOGrP6pgiOMvEKDXK9M55npIFggucI9EIb8H8q9eVV8g+Eqt727a
	zDGLTNjdQScmw9ubnuCuZHHXU/PsQdjUjix2WEwJfF4ovBzl1ssb3R+fOh8l4KPNifj2j+OngqY
	+BPvl8I83uY/6knRnSbQtd8Ou1czCXquGV+gAw3I7IIp1ysQcQ7/wJAuzSvGbK5Ld1rGpT/o0EK
	mBRvZWnnYPIaTIG0swI7sOtQmVdXgIdEqK06e9E7rwygLdePXynQ4I8/hKMe7mEf9JpKAUvi+Fm
	6OxxrpiMiEZv/eCOYKo2Jc44BwfDQKsohlzbJ0K2RVuWJFLuaM+sQjPF2AISFVeuuKAcjX5T2/j
	VhamTcrpX0NF1I1gE5DtJOSQBxVbLriuw0adkI6SuiwOmbiHi9qmh3QZ3XJsxXYhJuy874ZVT3d
	DQc+x9IPqQpyNzo0DepJgVzPem0U4RSq9Y+PuFkxzalCj+wF/H32/hToxKC8h3hrpOxvT8Vfo2W
	vW0GMzZjt4aX6ewelN6irECleD8xSLl321ye10XGPN37FjEXJbp/RLoWTppv31nsJkTkP5tM6Ur
	hZjhIrOfmequZtnbjq59Z/gy9VHwDZJq3QhAAzv0m/fiTiHw/r4z
X-Received: by 2002:a05:6830:2b0d:b0:861:580a:e3d7 with SMTP id 46e09a7af769-86315948fd6mr50031282a34.14.1796313564861;
        Thu, 03 Dec 2026 07:59:24 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:24 -0800 (PST)
Message-ID: <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:24 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
 <179630455194.3767986.11607648073194181268.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630455194.3767986.11607648073194181268.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:29 AM, Jerome Brunet wrote:
> On 2026-12-01 12:22:47-06:00, Alex Elder wrote:
>> On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
>>
>>> Thank you for your contribution! Sashiko AI review found 5 potential
>>> issues to consider:
>>> - [Medium] clk: tc9564: conflicting OF clock providers registered on
>>>     same DT node
>>> - [Medium] clk: tc9564: premature kfree() of reset_aux outside
>>>     reset_dev_release()
>>> - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
>>>     COMMON_CLK_TC9564
>>> - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
>>>     multi-instance
>>> - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
>>>     header
>>> --
>>
>> Summary of what's explained further below is that all of
>> these are legitimate issues that I will address in the
>> next version of the series.  The first one will take a
>> little more work to resolve.

Thanks for your review.  I acknowledge what I'm doing in the
next version (to be sent most likely today), below.

>> 					-Alex
>>
>>> commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
>>> Author: Alex Elder <elder@kernel.org>
>>>
>>> clk: toshiba: introduce a TC9564 clock driver
>>>
>>> This commit adds a platform driver for the Toshiba TC9564 SoC clock
>>> controller and registers an auxiliary device for the SoC reset controller.
>>>
>>>
>>> [Severity: Medium]
>>> Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
>>> auxiliary_device_init() and auxiliary_device_add(), which are only built
>>> when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
>>> references when no other enabled driver selects AUXILIARY_BUS.
>>
>> This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
>> for exactly this reason.
>>
>> I ran COMPILE_TEST builds on a bunch of architectures, but never
>> saw this problem.  It looks like this already gets enabled on all
>> the architectures that allow this to build (arm64, arm, riscv,
>> loongarch, arc, mips).
>>
>> Anyway, I will add this select statement for version 5.
>>
>>>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>>> [ ... ]
>>> [ ... ]
>>>
>>> [Severity: Low]
>>> This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
>>> be unused leftovers from splitting out the reset driver, and
>>> clock->gate_data is only written in gate_clock_setup() and never read.
>>
>> Yes the lock and reset-controller include were detritus that
>> should have been removed when the reset driver was separated
>> into its own file.  I'll fix this.
>>
>> It's also true that there's no need to store the gate_data
>> pointer.  It gets cleaned up by devm_of_clk_release_provider()
>> and we don't need it once the provider is added.  I will drop
>> this field from this structure.
>>
>>> [ ... ]
>>>
>>> [ ... ]
>>> [ ... ]
>>>
>>> [Severity: Medium]
>>> Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
>>>
>>> Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
>>> and gate_clock_setup() registers three OF clock providers on the same
>>> dev->of_node.  Because the PLL and fixed-factor clocks are wired as
>>> internal parents via clk_hw pointers and the DT binding only exports the
>>> gate clocks, the extra providers mark the DT node initialized and run
>>> of_clk_set_defaults() before the gate clocks exist.  Also, in
>>> of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
>>> gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
>>> instead of -EINVAL.
>>
>> OK this was something I obviously didn't understand.  I followed
>> the suggestion of setting up multiple hardware providers on the
>> same device, and now Jerome's "That would means have a 2 cells
>> controller" makes a little more sense to me.
>>
>> I'm going to have to look further into this and reconsider how
>> to implement these different types of clocks.
> 
> You've registered 3 providers here on a single node but all you
> can do in dt is <&clk N> and this will basically return a clock from the
> first provider that does not error out.

Sashiko pointed this problem out as well, and I proceeded to
address it.

> Even 2 cells is way too complex for the job as I previously pointed out.
> 1 cell is more that enough. If you don't want the provider to expose
> all the clocks, you are free do to so (though this is type
> of filtering is rarely correct in the long run)

The next version registers a single provider for all clocks.
That means there's just one clk_hw_onecell_data structure
with a hws[] array covering all clocks.

The provider only exposes the gate clocks, and a custom "get"
function passes back the clk_hw pointer found within a subset
of the hws[] array that's associated with a (public) gate
clock ID.


>>>> +
>>>
>>> [Severity: Low]
>>> Will hardcoding adev->id = 0 fail when a system has more than one TC9564
>>> instance?  A second instance registers the same
>>> "clk_tc9564.tc9564-reset.0" name on the auxiliary bus and fails in
>>> auxiliary_device_add() with -EEXIST.
>>
>> I mistakenly thought that this would be unique, because
>> each TC9564 instance would have a distinct clock device.
>>
>> I'll add an IDA to assign a unique ID value for each
>> created reset device.
>>
>>> [Severity: Medium]
>>> Can freeing reset_aux right after auxiliary_device_uninit(adev) in
>>> devm_reset_setup() and reset_adev_remove() cause a use-after-free on
>>> adev->dev?
>>>
>>> Once auxiliary_device_init() succeeds, adev->dev is a reference-counted
>>> device whose memory must be freed in its release callback.  If another
>>> reference to adev->dev is still held when auxiliary_device_uninit() calls
>>> put_device() (or when CONFIG_DEBUG_KOBJECT_RELEASE delays release),
>>> kfree() frees reset_aux before reset_dev_release() runs.  Moving
>>> kfree(adev_to_reset_aux(to_auxiliary_dev(dev))) into reset_dev_release()
>>> and dropping the kfree() calls after auxiliary_device_uninit() avoids this.
>>
>> The adev pointer refers to a part of the reset_aux structure
>> (which also contains data not touched after the auxiliary driver
>> probes).  The lifetime of the reset_aux structure is therefore
>> the same as the lifetime of the auxiliary device.
>>
>> The auxiliary device structure won't be touched again once
>> its release callback has been called, so the device lifetime
>> ends after that.  That means the reset_aux lifetime should
>> end at that point as well.
>>
>> The comments above auxiliary_device_init() explain that
>> memory cleanup is expected to be handled in the release
>> callback.
>>
>> So this is a correct observation, and the fix will be:
>> - Do not call kfree(reset_aux) here.
>> - Do not call that kfree() in reset_adev_remove()
>> - Instead have reset_dev_release() call that kfree().
> 
> IDA or not, please use the helpers provided by the aux bus.

Yes, I now see devm_auxiliary_device_create() (created by
*you*) is there to use, so I'll use it.

Thanks again.

					-Alex


