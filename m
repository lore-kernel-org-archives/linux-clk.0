Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035865;
	b=kVgGvdm9688gneTmZcdvVPX4ADB/LwnCml5RV4dLWgv/S7afu3BD4xi+R/aJ7uKUSvmM
	 ftXl7WVLcTnZJF06b91gc2im7Xbq3bbvsxPSGzvCwj60KReWifPMhCsFklIplvrrK2ScW
	 qc7BuzjkfOUtc8j3SuCGTj7epHlBhqq6vEW4qleIGft9ckSIQEOPGAtssUbXNPrLb7Zb/
	 NxS5TFoPFijRqfzedN4ojTnhrlPKedOk+pgLRCzwMU2qeUlZwkI36j4Gzer/VcwiAFVJQ
	 dm76qsiOmJbfbHWxTAu7t2TOXc4wPU/dqsFvEyQPeUNzUcxD3DLN034KsORWcsfH9/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
	b=cTMeo85l2iTki9Aq54f6l/enMFyV7fQyX/gj+aoIfy6UWC3aLUuu5PbD1SmXTjMQbx0g
	 xSHepT8BzBdyXozcpzshH4HM6cWPMSn0+4N7zkg1+/zVsC4+uMT+E0eEXVcGix/oZC9ea
	 y16IbyI/Vm+bYeYcanweXxdpe+x5XxxmJ80Sqy9PSgrqkVq/ba/ny4BiYAfuDF35T90N2
	 IJ8crIy40WEQoHBuZtwIyoqEKr2Zvd16lWJ/ca5Od789Yyzs84kP96JQ39wmiETQJBbD+
	 x0pAOPbJw1NRlKrEgvdyqFEZfJ7y5EhOh2SQJ6Vauc/MPR0ckDRS/NEubCXK+ufDEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=emORc1Hj;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568F8606A320
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568F8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=emORc1Hj
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso13622182a12.3
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 02:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796035863; x=1796640663; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
        b=emORc1Hj96HY1p+uEsuO+P1y0Yzzly/qU7Bon8tHTDWVncgwhr+fdw5zI0+VJoecYm
         HaI6Abr29MfbJgzKXjd8icI6RXM68CERYG5u+mJ/nqNifWachfbrCqQfH28SkitlTOXK
         JjgfaHRgD6O+n/cKDXu17do03Lwoyg7iJta26p5HPhe/dV+IXLG5rsiHkQwjfa/jOkK/
         7/VBgxY+1SHASHitdA85DuuhobyYODCPtrcPvDrqImbc7ao8wp4ISgI0CMDM5+j0dTrV
         /ox0EbqbEw9aYcIbUOgtNcnbbnSbKyr2qrnGDCoCOlHABOAnK558oRYk56JjAvOs8ujz
         Pv3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035863; x=1796640663;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
        b=BVaYVMQzFt88bdERVNW1CmEMQKFhYWbTFhKk7ptE48PrggYhTkSSdqmTOj7+KOLdOs
         FnHU7dhzlxtBL4Dbf98htoPQoKRqATtWq+Ihl1aR//okVuGsPYmAQL86aIRWubXH3LCY
         CpygmYyilQlZAJhroL8EKOhb+If9LCfjMiI4Ssb16VGJw+jsaMWK5qgW4DSE9ZPBl4iE
         J9wxB5gLnLsfC7n/c5uiu0jiutsGiEnAZ3MiUwRijwWfUP9d/1FuSXRFjnFSwUDgnILn
         apclTD/5cEdqTqWJwWh/KDc2YQYOoYF3JJEiE3Ua/Uoth59gAAg1B0RbV3+A7vwgEsXs
         HEhQ==
X-Forwarded-Encrypted: i=1; AL+hErHphSZayb7lT9Wedv1UAexGNMPDM+xJpyuFrlw0rjPO70opwIr/GRpeQ7C3LJqgfQonTZercR+Lkzw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ofYMHMBk5QvPueI65uIdhGtBRd9iEeA8cct3wXiql3ZAnQGxS
	KPvUBKAMBao4co61wXH5HDCbdZjEKouPCazNbR2TJ698r1fEAEw5EGz5ZdcC1WR+x5Y=
X-Gm-Gg: AZFdTZdsP6A0ck7wqSweM8PONvOg2p6tZyfHbkj//34ayrsgI2x3usOjkerNsVBUoMJ
	/2UQgDZbTkAqYJ8xQK3FrznurzboB47U2fWVa9ttlZG/NA5INQTcAOgrczOmYLvqkFbWQdwu6m7
	OvUd53bK/sKs9bkXjD6Jg8k0y7NMCfD0K3SCc81LBwK/PpwPGd64KwmRfR8WP+Obd7pb4gXYjiC
	uXNI0XTS8tXQv3tqcbQZa70FMPdZW/CYH7rwn3EEgcXOY/U2AWfzRUcQaQtAan2UY1EpVQ+iGqE
	S6C4MnMqVoqYbqJ5/XDdKRPT6vIM3E6IwwOrNaISJq8kA0iXT1pTTwYdZ4B93WS0IFqjqRH+6OJ
	x28+OBsulVU1ARObsggh44PemU2EzRcxi52WU2687jgmTAkm+CXL+LLGIvM8rZJFO+o90odfrs3
	zxPA2enhlLN07zPX1hY+ROPs4yTonIOVwoH7tN1y2fpiWAQVS8pfVFJWmnchA2pguN370ThCZye
	WvRSlMecLiGPnBE/JHfAqOpXNWj47fryhhB4MLRRq73jGF9dF48jf+64YaajfhbHQcSo9mVDyCo
	g/tOu9JBauhwzVPbPlbbsocWaEYSb1BKUuOLUPvmq/EJzfWb
X-Received: by 2002:a17:907:3c92:b0:c50:51e1:c141 with SMTP id a640c23a62f3a-c513a4aea6fmr2718248466b.2.1796035862686;
        Mon, 30 Nov 2026 02:51:02 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b01e242sm1110794166b.82.2026.11.30.02.51.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:51:02 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman
 <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH RFC RFT v2 2/3] clk: divider: add
 CLK_DIVIDER_INVALID_ZERO flag
In-Reply-To: <179390104085.2573818.16461908615505096359.b4-review@b4>
References: <20261029-meson_refactor_n-v2-0-ff4ac74e527b@amlogic.com>
 <20261029-meson_refactor_n-v2-2-ff4ac74e527b@amlogic.com>
 <179390104085.2573818.16461908615505096359.b4-review@b4>
Date: Mon, 30 Nov 2026 11:51:01 +0100
Message-ID: <1jjylusicq.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On jeu. 05 nov. 2026 at 18:50, Jerome Brunet <jbrunet@baylibre.com> wrote:

>> When a divider register reads zero, divider_recalc_rate() currently
>> emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
>> the parent rate.
>> 
>> This behaviour assumes a zero divisor acts as a pass-through, which
>> does not apply to all hardware. Some dividers, for example PLL
>> pre-dividers on Amlogic SoCs, come out of reset with a zero value
>> that does not produce a usable clock. Returning the parent rate
>> hides this fault behind an incorrect, plausible value.
>> 
>> CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
>> reporting the parent rate, so it cannot represent this hardware
>> behaviour.
>> 
>> Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
>> is invalid. When this flag is set, recalc_rate() returns 0, making
>> the faulty state visible to the clock framework rather than hiding it
>> as a pass-through.
>> 
>> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
>> ---
>>  drivers/clk/clk-divider.c    | 3 +++
>>  include/linux/clk-provider.h | 6 ++++++
>>  2 files changed, 9 insertions(+)
>>
>> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
>> index f68216c65d3d..6c1523d22477 100644
>> --- a/drivers/clk/clk-divider.c
>> +++ b/drivers/clk/clk-divider.c
>> @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
>>  
>>  	div = _get_div(table, val, flags, width);
>>  	if (!div) {
>> +		if (flags & CLK_DIVIDER_INVALID_ZERO)
>> +			return 0;
>
> While I think CLK_DIVIDER_INVALID_ZERO really makes sense for a writeable divider
> only, to gracefully handle a reset value at zero that we would later correct,
> we should still handle all paths correctly. This include a RO divider and its
> determine rate path. I'll try to send something for this soon.

Hi Jian,

After looking at it, I think you should keep divider_recalc_rate() as
sent here.

For the RO divider, return -EINVAL in divider_ro_determine_rate() after
_get_div() since it is now a possible expected value.

The documentation could read like this:

CLK_DIVIDER_INVALID_ZERO - A decoded divisor of zero indicates no usable
output. recalc_rate() returns 0 instead of the parent rate.

>
>> +
>>  		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
>>  			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
>>  			clk_hw_get_name(hw));
>> diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
>> index dc8e161f9c2c..fe2dbbba49e3 100644
>> --- a/include/linux/clk-provider.h
>> +++ b/include/linux/clk-provider.h
>> @@ -744,6 +744,11 @@ struct clk_div_table {
>>   *	big endian.
>>   * CLK_DIVIDER_EVEN_INTEGERS - clock divisor is 2, 4, 6, 8, 10, etc.
>>   *	Formula is 2 * (value read from hardware + 1).
>> + * CLK_DIVIDER_INVALID_ZERO - a zero value read from the register is not a
>> + *	divide by one / bypass but an invalid setting which does not produce
>> + *	a usable clock.  recalc_rate() returns 0 so that the broken state is
>> + *	reported to the framework instead of the parent rate, without
>> + *	triggering the CLK_DIVIDER_ALLOW_ZERO warning.
>
>
>  CLK_DIVIDER_INVALID_ZERO - a zero divisor is an invalid setting with no
>  	usable output. recalc_rate() returns 0 instead of the parent rate.
> 	Takes precedence over CLK_DIVIDER_ALLOW_ZERO.
>
> -- 
> Jerome
>

-- 
Jerome
