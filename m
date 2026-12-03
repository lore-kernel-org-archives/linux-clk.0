Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320773;
	b=dJnB6GQpcKjrPAJ1hAhTUvL37z7dZ1/NmtHzTctYRUPK7rin5W+BpbHN27GZ1ZCfEYNo
	 xPWdr/5j87ktxYIwGAyKHhKNIF1OkuLelbq4Pm/zWHrBP5WEqXyd4Q04U9TapVMKY8kZ7
	 90gj+BUk1XFjUolQ07RHIFbkVaPHiC43oZMZvMnuhV08XSSbonkhMrWwtbw6nfVKKyyq4
	 lErEPfv3IACu2Y+QoWkD56zZ8mh2HorsKkhHnRkn1NkxhJk0g7/h/LPx/ipBiESWkoIgz
	 iLgaq5WVdnItkgdcD8n2kyICn4YAW3Bq/oXC9QAp5iE9kH/lK4xefTimV9VQn2QfuXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
	b=asOyjsawzeNw1CqWIOHyyqY1GClWbMX2IlGHWLCvmhq9DGATtdbnuuNFBEjSGdV7ur46
	 1PTD2BqD6EPTYRsoZCnQNr+s78Yefr0O9iVrUgYeHEfQ5WpW4ah+twaXXQb5YqH17O7p5
	 lFPo9mDXdTyXI8PxDWua3iv/H8I8wPtr/bFR1aAYPpb9/29DX2eGWnzE79yPvrPd75wfY
	 av9KbEwPE62SeW7wbGHDPExCN69Kw/qo+kyZED8tl6sGQI1KQZB08Q1/860nWjazTU1fH
	 jgR7MeFI4v3ZhY+LtGZBeRXmhjmOHaxWpHlX/BOLRPoTATISJwvgR36hQz9+umzS0uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5aTMauJo;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA3B606A690
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 17:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA3B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5aTMauJo
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8633b750a19so67839a34.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 09:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796320772; x=1796925572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
        b=5aTMauJoF3Bin7m8DNuGzox/CGZoqxO29j5FTfzPwdHTbFXfEpf4BNl5IVLsa5c3PG
         UiaskIr7GmjEiF3J/v6Zn0kYbyVCe7ty1N+NQ7wvBDG4vAlbv8P0Vq5qcwcXlmZL8C2y
         G9szsx1BIFf6+574cAGVJkdp9MmtWs6SO1e1qmSsHzmAwjbspMHPMHqgVV7Fr7NNGf3a
         fQLyt9S/bHOS+/8Ee4/uM+8sK6BfaZbRfUJ0WzA0oZUdvngbBjwQh1GOXvkRBh1uvKkY
         92GljMT6HCb6eoBFrETQDSVC98PpY1bRibwumuMtZ+8PO7OrbDKbV09ywjGksp7s8zrO
         BOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320772; x=1796925572;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
        b=wM+7VBdyOFgjgh9nLu0OtXy4pIWcd+7lVPpV4BdEQ74k2hjirq60neeyrPbU3eWFEF
         aRLJQiGTgR+jAq9qteidWh00Q8zN1barl/haesfihybE6J9iVc+/vMOhAm79XFfq/sfG
         fNYAs85GDnoqSTRoaEzMK6PhEEVdbgTfW0uKaQ+XsjZbRIH3o850V4fbbN+5u7sY4SfC
         t4mf0BHowCk8E/qfOEE+HV35dthZad/htvTqJISkAExXg0P7VdPSzcvgta/XS2HQYbAF
         Z3wsBCc/UcDofhTC6+HgJ0OqM5Js2fuLq2K8KlNIBbr8HkPoP4iYC74JsOU8TQ9QMBZj
         ihQg==
X-Forwarded-Encrypted: i=1; AL+hErGD8PPALYCgeLLQWAt5ZmZ0EEGGlGRl3fL1AS92uEIwJYNd7B+7Ye0VHU5WRjbOin58tVwJ/+6A46g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E+Xul1wiPy5X8N/rRFb8qxl7Cebp47e9ZnNakB1B0wg9xY+33
	GcKfw7IAwY0xUjpRtY9DRMvIKG4MU0eMvTBGLans7kRarxjPoTLqAsX2nAoezN7m9JI=
X-Gm-Gg: AZFdTZeIsCNsiXKCjh/A7rAkp3upICzZgpL5J25ie/eijW2yl56U9JL74Iu0B3W/lev
	91XaZkBOg97K+ezH7FzO7as0RUS+NoEAOgLwuZaiSgLPu6mLn5BnNDfDxqaC4YP46cEzDjNxbpZ
	T98nCigwADGLCVtHz9WZd4K17s99C6WvjekVN1q25tH7F6nCtKSo11oSvf7FEuiKj8UaBRDw4Ss
	IdWGvNo4PGpBMaKqHOjeHRRLJypCs8/HuQbKikyrGGsP2Oqq2O7xp4ieWg9Cu5sRlK/ETmYg5cy
	RzG0fzGeaX0L8a3sByCW4ptMqn8uniMiqLI57CgAgWHKVhvPiHUqD8ZvzKAi4rluOn+CiDnnYWV
	L6z5VmOVMYz3sSutTKmGyojNsD/NAv/Uc/C0LXt/vO3DFTOR911j/xl+oKMwZj3nVEfEXWrdZUL
	YMPionEvc+P+xTOPYH77if75bVDbDpxX8G5N1hc9JN4tTihAm0XTlZ/Iv/0WxD9GJYiAEftb9YL
	YMNY0Pwkj7jprMUqivegC3eZe37wlCQuDXqO2hazD8Da8a6BqHTJ69ZKmZTVHdm/dMuTrWre6rd
	ULi2ZdsZFVaXjTUHOoFp0J0NOY3sdBo=
X-Received: by 2002:a05:6830:2b13:b0:862:b4c2:d173 with SMTP id 46e09a7af769-863159c5830mr43952041a34.31.1796320772308;
        Thu, 03 Dec 2026 09:59:32 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690f53dsm32831942a34.19.2026.12.03.09.59.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:59:32 -0800 (PST)
Message-ID: <a09adc5d-2c1e-4257-99f1-ed8c8c1cccb7@riscstar.com>
Date: Thu, 3 Dec 2026 11:59:30 -0600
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
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <179630594987.3767986.3213089189763552642.b4-review@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630594987.3767986.3213089189763552642.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:52 AM, Jerome Brunet wrote:
>> +static const struct fixed_init fixed_init[] = {
>> +	[TC9564_CLK_312_5M] = {
>> +		.name = "312.5MHz",
>> +		.div = 4,
>> +	},
>> +	[TC9564_CLK_250M] = {
>> +		.name = "250MHz",
>> +		.div = 5,
>> +	},
>> +	[TC9564_CLK_125M] = {
>> +		.name = "125MHz",
>> +		.div = 10,
>> +	},
>> +	[TC9564_CLK_62_5M] = {
>> +		.name = "62.5MHz",
>> +		.div = 20,
> I've already commented on way to make a onecell here
> If you need to iterate per type, keep those table
> just add
> 		.id = <TC9564_WHATEVER_IT_IS_DT_BINDINGS>
> 
> and fill the right index of the provider table with it

Each fixed clock has a unique rate.

The gate clocks, each of which has a fixed clock as parent,
looks up its parent's clk_hw pointer by scanning the
registered fixed clocks and finding the one that has the
rate they want.

I therefore no longer define special IDs for the fixed clocks
(like TC9564_CLK_250M).  The fixed clock initialization array
is not indexed, and entries do not need to specify an ID.

If we someday get a clock tree that indicates the clocks
are derived another way, this can be change.

					-Alex
