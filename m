Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206911;
	b=riVmZThC6ZbXk9hCEygJ+4bZSW48pQOeInL1tkRsT897dX9lu91nGdriQkSqZgeH8sii
	 2snQaHzRqetRzcwIX0oneXIKFDIPv9yZfyCu5OLbtFzl+pblUE/btmgOAoQjl7PI+IhaE
	 0KmOBxlD/B24UOiZWcJWQlDvwK4zGWuBFbMNPn4QhAptCM7AgrtOn5r95Eu7kGWyxJpR5
	 YOlX7tjPyzxkYpq3fIEnXZqH0gPjGYCVmcAj8Cd8KFcaFlsZ1V2OqWYd+1ZkDEb0nQY0H
	 MR5t6Rutww/VQ0YNtH+oIzZOXsZToUslZDTTuruLtMoPm6d1TUeP7Fp3aO2O+rsyo4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MsZAqv8++J/gUsHpUybuu45lSpPUaNInQcKwOZnsMEk=;
	b=FiRmf/QlXJ7dePqZpxbP6aAzLOr1z9PmyGA8F9i56U6aBJCjvP36wgYXLtvOzaXnIV0y
	 /HFYerOlHS8FCoLY/ZC5fw4/mbNhosd+CuvmSKGc/4ojjPeBMR+SRmGqbTYjjj/Srgx7k
	 odbbvEX5zEf/fu5jD7Mz8PcuDcVIc4CR4/Qc09j0Hlx8a4sMgUOG4OliB0yd7qcxk0Rgy
	 PzjZvBgEhNjeXyOVoiFKeJZ3l20HnHzSQJVfQPd5ezD4ov829UmGVD4UHDaoh/fAa/BSI
	 dSKoDpUm/A+bcfJWjUT2fxmIZBzMHvgQeAwH5BO8ZmC/1rFzrxZdbYcRKL52qNTM0Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=MDC2Ubn8;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65026606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 10:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65026606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=MDC2Ubn8
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so162042155e9.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 02:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796206909; x=1796811709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsZAqv8++J/gUsHpUybuu45lSpPUaNInQcKwOZnsMEk=;
        b=MDC2Ubn8RHEuxUwMOrYO5kg633q+Vhh/f3zHAA3DnMAy4HrVhp8wuPrcCwq7Uix83T
         2dOR3Ieebhd8fp7oXU/vIVGTZJI8tHEweuBpeop6GOTKQq7CKxj8asdbVpG7d6ixMrv3
         lwo23fu1FCps5R/5OZH4/SoHOlPbn/o6hw+ESC4+fFHTKzEDZaO3q8Dud+5F3nLiI3sc
         s9th7bOAP7vd6Ihs7B7+P/Wv76REIJcZWRbApwEpuxQEy74+UiYoj5ACQzMU+TzvPle7
         f6799IIjm+aKldvuJeFgLq06OLXzlFh3VienjH2rNZ/Crea55YZpaNTWdBhJKIQWaljx
         sMwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206909; x=1796811709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsZAqv8++J/gUsHpUybuu45lSpPUaNInQcKwOZnsMEk=;
        b=z4F51OqwCbENzenx+ZdFd0mjoKBAVS8O44DzZQ3oQaUa7f0XqAUVG9gpVgLMnC0Sq6
         x+VI0WEBoJayUqCR8+rli8AaeMVVt6F/7984+/SJ9T4vT6SBmt9GQvQT573B4BqTQKIS
         klmNotzYwBGu0U7jFhE9GAAgKq1iT8qyJXUlR0Lg/pykeTU4wWMIC1AfM3/FvCIMGm/z
         h9ze7Q19xg+X4AkUndx5KF2v+GkjGOFO9pB8oLU+ut8Fg0D4ytMNuYZZIzm0c+LlFO1O
         MTWYWqb1PTxZWpdUYrV0EnjaptDVWv7NHRXp7/VvA2SxwdvJOn3Xck9Y0uX5glYVHpmC
         dWHA==
X-Forwarded-Encrypted: i=1; AL+hErHi6Rp3GHJAtkAhttUZYTfd7W2iBtr5+0lulVfqbTvXycYxaA5jk97leMKOtXpCb+IUWm7/CbKODnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WHrEwFhDlC1OforwiYflHQrCAMVXLBwzEwfCVOLt0oiOA8ssG
	2Q7yg68WGRt+H2ZpTE37Ijnt5MhPCyprmyWFZmSJzZgAdQnVcXdtDRiOEhpSE4kydVk=
X-Gm-Gg: AZFdTZc38a/4tDo1wkdshrvD3Kk1M7zAIbt7y+3XHwKH6+lcK4p5o1qL7zrCQiZfjzy
	C+0c5j8Re8UPxZs05HW0BTGh+Cin9/ULtIstc3BIMJ3qtMupqslYtrtg9P2XpZ58vlf3QKFQwNO
	SwypE0yD8wBKEhSvb1G49n7/oPHUTSxstajCzU0L+YzCPMW/tkhSexj5WtPehOBB40tYrF1D4IE
	SbIUVX0p7WiKYl/nY+kYkZoPlvjqCxrzBH4ce2tAir3MUCFJinaTdfxF5cU8+S68G1qu0lmI4UG
	oR17zCABasgII4eAWSfyC5BSZ9xUgcRu64pFuMG8rqC8HNQAbNH3GVNfaCTGVE2yRla9ruFO7/Q
	ar5qz8pGF7na+s9ch0iWtXPKXYaMj40kZuyh//Cg9S6FXo//OZVUeX8PxLbO3ORB7HGpAFZtojj
	DojGx4Vn7QrcB75b2D3NevpMDHs74Nyq9HTvf5p77UgmIUJ6n9KGrrbvlycgIAMktmsBdLEa1i5
	MnVZff/d1jfbMACW0skYP6m7Sby/6kEhg0enW785EMzWgCMx0hAwBI0j9JOgKtHT3dfeJ4G9s9+
	y69CselPb//jayHPc2oe1C8LgweQD8psuxzysxvfatg2sAy0GbetLFft
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bb8881099cmr748768165e9.12.1796206908678;
        Wed, 02 Dec 2026 02:21:48 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1470472875e9.11.2026.12.02.02.21.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:21:48 -0800 (PST)
Message-ID: <5b0fdcb1-aaf1-4b1a-a774-99fc9d403b5a@tuxon.dev>
Date: Wed, 2 Dec 2026 12:21:46 +0200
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
Subject: Re: [PATCH v2 1/7] i3c: renesas: Fix zero I2C SCL rate on pure I3C
 buses
To: Diogo Ivo <diogo.ivo.sx@renesas.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, stable@vger.kernel.org
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com>
 <20261026-divo-ssgrlpcsrc-2966-i3c-v2-1-2e76b87209bb@renesas.com>
 <bd8014fe-6a77-445d-b73d-e87404638593@tuxon.dev>
 <d132b7e9-ead1-4f6b-a3c2-7240b89156ae@renesas.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <d132b7e9-ead1-4f6b-a3c2-7240b89156ae@renesas.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi, Diogo,

On 11/27/26 15:51, Diogo Ivo wrote:
> On 11/27/2026 10:12 AM, claudiu beznea wrote:
>> Hi, Diogo,
>>
>> On 10/26/26 13:35, Diogo Ivo wrote:
>>> On a pure I3C bus there are no I2C devices, so the I3C core leaves
>>> bus->scl_rate.i2c at zero if i2c-scl-hz is not specified in DT.
>>> Deriving i2c_total_ticks from that zero rate programs a zero-width
>>> open-drain SCL into the STDBR open-drain fields, which are still used
>>> in pure I3C mode for example in DAA.
>>>
>>> Fall back to the 1 MHz FM+ limit instead, the fastest rate an I2C
>>> device could have, so that a sane open-drain timing is programmed.
>>>
>>> Fixes: d028219a9f14 ("i3c: master: Add basic driver for the Renesas I3C 
>>> controller")
>>> Cc: stable@vger.kernel.org
>>> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
>>> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
>>> ---
>>> Changes in v2:
>>>   - Substituted if/else with ternary operator
>>>   - Picked up R-b from Wolfram Sang
>>> ---
>>>   drivers/i3c/master/renesas-i3c.c | 10 +++++++++-
>>>   1 file changed, 9 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/ renesas- 
>>> i3c.c
>>> index 8b264f72e55c..78d0a2c4a19e 100644
>>> --- a/drivers/i3c/master/renesas-i3c.c
>>> +++ b/drivers/i3c/master/renesas-i3c.c
>>> @@ -579,7 +579,15 @@ static int renesas_i3c_bus_init(struct 
>>> i3c_master_controller *m)
>>>       if (!i3c->rate)
>>>           return -EINVAL;
>>> -    i2c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i2c);
>>> +    /*
>>> +     * A pure I3C bus has no I2C devices, so the I3C core leaves
>>> +     * scl_rate.i2c at zero if not explicitly defined in DT. The
>>> +     * open-drain SCL fields of STDBR, which are used for the DAA
>>> +     * pending read, are derived from it though, so fall back to
>>> +     * the 1 MHz FM+ limit instead of programming a zero-width clock.
>>> +     */
>>> +    i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
>>> +                       bus->scl_rate.i2c ?: I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE);
>>
>> The manual (at lest the RZ/G3S, Rev.1.30) mentions on the documentation of 
>> BFCTL.FMPE bit:
>>
>> Set this bit to 1 when using the transmission rate within a range up to 1 Mbps 
>> (Fast-mode Plus [Fm+]) of the I3C-bus specification. Set this bit to 0 when 
>> using the transmission rate at other rates (up to 100 kbps [Sm], up to 400 kbps
>> [Fm]).
>>
>> In case the i2c_total_ticks = I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE should the 
>> BFCTL.FMPE bit also be set for the operation you mentioned? If so, maybe set 
>> the default to I3C_BUS_I2C_FM_SCL_MAX_RATE to avoid any further changes?
> 
> I checked the RZ/G3L manual Rev 1.00 and this same block about FMPE is there. 
> However, in that case shouldn't this be applied to the whole driver? For example 
> on a pure I3C bus with a bus speed of 12.5 MHz what
> this section says is that the bit should be enabled. I checked the driver and 
> neither the BFCTL register nor the FMPE bit in the register
> are defined, so if I understand this correctly the FMPE bit seems like
> something that should be addressed for the entire driver on a separate
> patch and here we can keep this speed, but please correct me if I am wrong.
You're right, it should be applied to the entire driver. I overlooked it. Sorry 
for the noise.

Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

