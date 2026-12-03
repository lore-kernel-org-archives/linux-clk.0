Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315346;
	b=QZHc5aXjQxOHIPJRGphqYMZpikJqw7D6ikYiFnGlD9bxfmuvIwqT4sMZtbSWWJjAXUPj
	 Xpexj1E6Z6UdK0O3A+SIm+ot0zVLLvb9tmG1qLL6qB5OIuig8iJeBJS13znuwHyC1ZY0j
	 lTMueG5p9MHj8B4rGjLcn0J/YI3hwbyq2EZKkEax+uOGEwk9NkhOdJ3Xj9MGF5RPvdX6L
	 0Ca5V0nLFq4eoZWH+ODOXNyCnrhN79Xl4gYqebRyB/xnxAZqDv5yqHUu1Oj3qNRGAzkqA
	 p02cgAPkBP+kLKsVcyRwO00W6djFzT+9XhVMzDVGn44sHioB+4T7ig9b738hLRB3ptQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
	b=WMAjfYxkXuu3bYI78CdOdqxxsI5PGHFAFOKCzNqsPCrM2IZIEW/tFGYteimfqD6sVzLn
	 dwdZ6pTpbtq8HEVq2JlgDjPKvbl38ZnmBI1LVDZdok4BxCYWyaeKb79znUAHg7vZtMCBX
	 5Zz5uptB0CvuJoQRfVl6JhkdG9fEwJf/AxXeJhgWhJK/qphOiWHDLR+b90pRcdtFdrBYC
	 jczHVqII8j3uNC8RPIUdEU/ijdPovNZBd5n/eMa7ANpq4HwfadMTkUE0mDlIda61TWUuo
	 vJf45TigYVwi2p9yZV1zfzjpVLDXjjKyYD8BMpkhKuGJ7fTuuuaNP+Dd7Zdtov2DJvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=d8cu7FkY;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7110C606A336
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 16:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7110C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=d8cu7FkY
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4a76f63b243so906569fac.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 08:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315345; x=1796920145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
        b=d8cu7FkYF2biEOxsKnhvYf6RGBPXqnFI49KlT9aYUjFUnsBIOwaWm7IBDK6Rim7msz
         M3gYcmbfyYVhDRxyslC7gl+qUs6W/DGehb4+sdIBF5QKV+kq2nDn4WSXWV0kb+iJDbtU
         dIzWCiNfK+gyTKWNpfpqPIqytvP78cALMgk6xapp7lp0Jfs/ru0K6BONaGlPCGysFvyo
         0ASTh+zfcL8d6DFNhWojpKPqV8VelSoobci1ErZ7VJEJsCK8iNLnqpRsKdFUIj4/6D8a
         ddABxl3Q3hUZ8q7uPs/ySbutEWbdZVt/E/cxtKSrxDlRJhSOHx3zhHeBkkDZiw6wLA9Z
         vhCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315345; x=1796920145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
        b=lR/sygiMJtgjKZi5/q+UuGI4xr1+g0wgdEpqpiPB8XqLVxTOjOYi50TlYI8+vhAMi5
         jgpo5XPQJu90i6HAnaphOlOvv5By4TbrL3cqu6ABrT3VCCtQS/fugQ2A0zxd4xmDqTml
         SNsKB3eDsAVHurDLnTC6NkMhlhAvj2zR/h7s1BMzZOAu7UJ/ZvZN8PrCTMCRcdL/yCBg
         zFjU5f8BQLEbvMPz1McMFDpYBkXuhTaGy5VPyZTGBdi7x6raGjcqMPDv50Sf5DLIY0hv
         9lfo5gN2591TMT0VynBfnV5AmuWajlE4IiESsfr5DEoyt0C97YpyaueTPUVJs0r7TRJ3
         s2sw==
X-Forwarded-Encrypted: i=1; AL+hErHKJB+epEx5gl12n45RGZbOJwYE3eNQj29QiayfZcy94DkaF6vCOJyK9ICMJLgDvfy+W4PN8TzW0MY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2+cTYEJtXD+4T7ibSMCxiXeS8BR0uyctVrCb+MkF1eAc8nFcn
	DhtiuA7cgp5tagXrlmm9mfumtulpRfat4S9p5TcQER79WLEdCeY0HSXxzisNXpxn+Bo=
X-Gm-Gg: AZFdTZcs20XTr1G0Zzohpsp58myGUtOHedV/PbrqWzXK79yv4jE57s8O04fVdHnJdHF
	JeXpBBTqvCVAYij/3v4/zCNfqIby3ndehWWC5lQnNWcR+6QwTzWfoEPZFv4ZbwyLPBYduyQfTOf
	YBquapMFH3QJ4isweDQS78ZKwNUjuJTE8Zy85zJp+Pq1wLfMtzdtNGFNPmwGE8sregHxj/72Sc3
	GgrTxsGP/U3/rFHQa02gRArZaeg6Cw+4oOHIRpBoePd+1NeApfufrXlHzbj3rIiX8zE2BYlk4vc
	twuG1psBB0OE3Qa7mSYWSbOQNZxD36sK7n9nQdvaLWA68UmvXzj1t8Ky6ojLiyHNjbNTTkQPqdu
	Fj9rk5uWxCpeRbf59LPsR5j2AtdPabyjwz8SI92N2VeQc6D6HaD+sxS54+ee/vl+1hFdOm55Hva
	oCK7NQRTrlumFwp14hjJdY6sJc2JmCm6AZpLwzqv1AyAGcL1hpQoVoJLBhsBfizlVWamOyS0PxL
	GFhVSGATh4ig5/JmoRUxt2DpNULqYbEwPkmTob2u5WQX/xSqxkHfi02KqoGzwQP2b3svTdrhU/b
	WoH9vRnc0TilKZYIBMUJbSPvq8Sweao=
X-Received: by 2002:a05:6820:1343:b0:716:ab86:59f6 with SMTP id 006d021491bc7-71bdf4ea39cmr1448070eaf.8.1796315345391;
        Thu, 03 Dec 2026 08:29:05 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:05 -0800 (PST)
Message-ID: <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:03 -0600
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
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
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
 <20261201160810.2422466-2-elder@riscstar.com>
 <179630594987.3767986.13646328260055227206.b4-review@b4>
 <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
 <179631451873.3767986.6611381674974548207.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631451873.3767986.6611381674974548207.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 10:15 AM, Jerome Brunet wrote:
>> In response to patch 3 in that series, you asked:
>>
>>     Could you explain why clock PCIe and I2C that where critical
>>     in the previous version have been left out ? they are not critical
>>     anymore ?
> That question was about clocks. I honestly have no idea what a critical
> reset might be. I can only tell that providing an ID just to error out
> on it is odd.
> 
>> I explained (as I did above) that I omitted unused clocks, but agreed
>> to add these back again based on your comment.
>>
> The ID I commented on above is not a clock

OK.  So certainly on the resets, I will simply not
define the PCIE and I2C reset IDs, which means they
cannot ever get asserted.

On the clocks, I think I'd like to omit their definition
as well, rather than mark them CLK_IS_CRITICAL.  But
you suggested indicating they were critical might be
better.

Either way is fine with me, but omitting them ends up
being simpler.  Which do you prefer?

					-Alex
