Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147898;
	b=3JyPKz7qdkaKY7dXHbAalGtIQGwGMBm6w/UOJYR5a0qlljPlzbvBYxKG4JY5fIUPyyAr
	 82Dpp4jMxUVrU6J+O7jaU1XtkoWDXIZa9HqgXpiXMP+qoZ5GC4CmcGnHXf9Xmkb8uKUIl
	 JgPYn1+8GWgyhN7Yf+KCZlfkxfZtaK4XbLJtnd6M/IbmuGgq7ImVlE9KABDFhwwm9YSTb
	 N1ro9xlxKl9orDNLbG8TkVCF9YDBck9kzcqnqCR26AE7Tgy2nuE8J1mxIZ+jMoPMsLGTS
	 xK0Bqw4xQZCLXRtR/LcRGB+13f5K9+PzcVdmgu2+F/32/LIrAL5tzWQzkltkoL0RDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
	b=1hENrRQsZghfsRZF8dYtD+nznsH37yDCiVgPowBLXqzNyK2IK9ZmVkfBSmKnozUnUGX6
	 /j72qKhS+Aqm0hoZrfR0UxTc0W//UOh5vFla/Cm9VUKBMSTiusHnX1MqFnLGjRSJ0V24M
	 g7V0w7DJKtfW5vK9CqQHPIbDslP3sR3ZejcUyCq0k64ve5v5LrSkmAeF+h12T/M9KdbOV
	 roSfDdAHt7WD6Ys+GG6p3xHEKjetq9rWdIdOk070akz3BLI2AmbO7AqI659DmFIlOy0pS
	 B+KgjpM80MLSd0yG0pWQrT3qwbo0GWnSBYucFz/j1xvVVkrYPB2u+EO4YiiFeC5f72g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fEj2rbii;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C16A606A327
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 07:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C16A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fEj2rbii
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso3398301eec.1
        for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 23:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797147897; x=1797752697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
        b=fEj2rbiiC1eGgK1m/3TA0SwJKqwt3g3nDVnsob0dBp/vLbNMGOQ6ZfzgIbYSOp7S0E
         itNjnNnMZ+Rc/u4qgoBmxD7ktkIJlHQqHNCR1V5xBXJPlvh/mMudLZxk8xxFYXKRnxrs
         Vn5jV/BnnPqFuj2o5SVZWbynd3MakghF6XlLD8JHdfnLGwudGp6dJsPgmbGd5KFhNJru
         TNKnHPdPpnSjnvmhyQPlmjLZVJUyLRjLw6pGUoGQin3FcdVAeO9nd9Bwq8qsPOnGX7Yy
         IwFZfgZkm0Rv4PSmOa3mrutTmyQ67D6ZUBGO3azm240BO3gRaOW5SzAMUMvIF928oGCy
         n9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147897; x=1797752697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
        b=SuS0kq5ofeGySjlNRyFWxeCOt0XrXLfBZKW2UwHbKVX2ypd7dc1YbK7QqWcKRSrizU
         hd7R4fcrywhrx/QvIyfJJmExyoNtd8nIfYxlUCPS9L5k+4s54dZYFS/SHWlhfF+pvOxD
         BsVyt7JW6EA5NXPjg/cjFuSOucUBOah0Yd8CkbGrjYx1d3K8LyAYuaHQmQDpUglw6NKY
         HGz11M4wMJ6jxuVjwDK6WKIVS+Epk5yfn/1JriSySlST4Y3CI7vLp68HRTdCbZujcSVb
         C+GXF9p6ferDNMFSGPYDVQrutwHTdKmaXTGbIpLaO86gsIUHIF78030JGLBxW97T8/GQ
         uukg==
X-Forwarded-Encrypted: i=1; AL+hErFa5SK/Z0JnNyJ6EGfk2Z7ZjGjK5UhxxnKBb/fGzSdFJANqBjSQwMqJ1V/fI6a1UaLtMIzSKhvL1MA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkYk7RhjMQ783iTYl8l9tVdnpEYKOCbdhYkEaNN1n5ANLE6qvW
	maIkfd3FCrMylw9f7CewRlQkidTOJPcESh2H75uT+I9Z0YiMbaG8KSX2ctPi/Fm+xrA=
X-Gm-Gg: AZFdTZeo5NWTaISEEqEsBe5S1RIoT85wjyrGHMpwOw3HsOb/GxorzfNtMk2l1spAABH
	SFC+JsGjtf+Sm65jr1SnAS5z7JMVQfAvbZawTuIgVvQjnMJ7WXaSHC/UuuRw3tY1pD4GyUKwY2j
	axD9VXsKneuBIJPwS9h4a4sycTiGHmCSBdB/H94qDjgjE1APHumDpqbCYNUYgHMycfGFxbHqYQJ
	NpUJcGFlj4YnXd55IBx1QjoIjf+a4My4Go+wBFA0nAd7yl9TSuDn9SSHtlPv8dAZjuTM0EEjtrs
	Thxa4muq3vTaC16yxmyun98lFzpAU3hSFYhxoONBns0iwqI+mEPUkP8LBWgbKK3QuzhxGSSvaP+
	wHPNOJY7KhNJLa0lKM8laL4aAbDGSzHXXb18qvIZgMxltRse25klG5J0SFOpuJ3WaHiqrA7JI9M
	XzdfSG4hIfhFz9Tby1BIxrgOTDPQND0/W0GzONF5CmsHOGTs2udlyqKJS0zgTkx0yqpM/O8e8ER
	T6JDl1O7mBnsmFf2PZAZ0WC5x6abG35RoUlw0jGrvd2b6jI9afViAbF/XBQAWAr9R3M6XZvgGDJ
	n9Ya1ZY1kV4oXFV67W7Q9qXp1VFB+NhFOxze2SiHtzoErqle+DI0rDGSZG30+xvHix19cJzft0r
	5Hc0Al/I=
X-Received: by 2002:a05:7301:1f15:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-389fc97a737mr3413435eec.34.1797147897252;
        Sat, 12 Dec 2026 23:44:57 -0800 (PST)
Received: from ?IPV6:2600:1700:5ae0:228d:e58:7bff:fe94:34ed? ([2600:1700:5ae0:228d:e58:7bff:fe94:34ed])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm23268682eec.15.2026.12.12.23.44.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 23:44:56 -0800 (PST)
Message-ID: <007498b3-9da2-4b2f-86b1-ba164f15651b@wkennington.com>
Date: Sat, 12 Dec 2026 23:44:55 -0800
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
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
To: Jerome Brunet <jbrunet@baylibre.com>, Tomer Maimon <tmaimon77@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>,
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org,
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4>
 <20261130214633.4152707-1-william@wkennington.com>
 <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
 <179631255656.3767986.10531041529023754732.b4-reply@b4>
Content-Language: en-US
From: "William A. Kennington III" <william@wkennington.com>
In-Reply-To: <179631255656.3767986.10531041529023754732.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 07:42, Jerome Brunet wrote:

> On 2026-12-03 11:54:37+02:00, Tomer Maimon wrote:
>> Hi Jerome and William.
>>
>>
>> On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
>> <william@wkennington.com> wrote:
>>
>>> On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
>>>
>>> My bad, we have been carrying this a while and when I first glanced at it
>>> I thought it would be a good idea to just send as-is. You are right, I
>>> don't see a good reason to keep it.
>>>
>>> Unless Tomer knows of a hardware constraint I missed, let's drop this
>>> patch. Thanks for the review.
>>>
>>> William
>> This is a platform design decision, not a hardware limitation.
>> On NPCM7xx, BootBlock is intended to own clock configuration,
>> including the SPI clocks that feed the FIU.
>> BootBlock selects rates that meet the board and flash requirements,
>> and Linux reads and uses those rates without reprogramming the
>> dividers.
> Are you sure it applies to *ALL* the clocks in this series ?
>
> I mean AHB I understand but SD, EMMC, SPI or even GFX are all stuff
> that tend to change rate at runtime. That is not ever needed on your platform ?
Agree, it's actually annoying on our current systems that the upstream 
drivers do not respect the clock divisors and silently discard the 
frequency settings that we set in the device tree. Technically we are 
able to set them in u-boot or the bootblock, but it's surprising for new 
developers that linux does not set them.
