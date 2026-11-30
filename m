Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032198;
	b=isYyKUGrRmeaw5/XHsXdfni4zlURDq0aRvlBfB6bGUOBiRs3FhjzyvfME8djPifx9cLl
	 CDqpquKV8oquwQMmn3bS7I9tB1xoZ70u0C7oIAtZIGvEOwjLrZnyzH6oZu4gJ1TWIrT4B
	 14ZA7wCadbamF3Wrfvp8iLjXr3V6HYb1EG2X4+vxOMtH5yKVYw5G9ravxODFWr1D5MNUC
	 +Ns8yDJUFqAUJ4ExMcYepI9Hrp5qfllzWbO6q1BcITc7wiv82ZkCxD/i/BrtmR3Bth+YJ
	 aesbtfkpX4EdJMKe686vRswM5k1lDGZ0O6GVfz0XeUM1KgTWeG/q83Z0Hcr8WfHk8zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
	b=OMol0n4+rT1UX4RuGlRoKkcjQgsPPrl6/LTKD0l/NZgup3EdOc9nuK7ZxZrhgnXEEi6l
	 dmHX8EMMfuQo146lAFuslAyRRykmqufD44sxqwr7dtcilQlX54l3KW2WV/48ImJiqxYku
	 GrG5RUnnxMGbZGfH69b+cMisTmqaOtpOGNn0krA44vQQPHaQEyY8Hjrz1RhPcw+/bzynS
	 guryJYkpsEgqXtqbgC9QhzOV5IcBjpng0I9VicOUA2S9aZJSSq+9V1Jt+4qW17LHSko9G
	 LdsDC+1ScGUavyUuXq4G2tsqvBniyB/KQiOKVc2F4XSk+arjqHX5iilXmwLpfEE6rBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRNmWbQ8;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BFF606A31C
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 09:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BFF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRNmWbQ8
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5254059f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032196; x=1796636996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
        b=vRNmWbQ80hNvP94QUZnJZgd/f0teTMCy/40jYs/sG/6l+886MbzPh2v6UcsRhDKWHr
         BDvKcNoBakMPFRK1Zq10SJ+A4JUJhHSb+yfTfPt0Pqs+sH1/IESD456s5z1tEV3asiei
         wfvNa1Sg3g0uWe9hckYwMmffteM6ssEO+Vm7hqgXKL6gEiXR/RsKZvg6fmYfXENk+ml+
         JkaQdRvgapaGImAn372AtzxvJp2Gq6kgYfBm813Yp9rftNJ7mavOsGWw9WIDGnDlpVWl
         ari1TMegfSJv9FL6tsyO1L7j/oRa8nZvjVLSgktjcG5GEX0S6RPQK+HW9wNCgYvoKMx8
         iHjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032196; x=1796636996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
        b=QufdEYaGNXYqFBdr6/wDuekXgWsMoYL1f7cVqXFktDGiJ5TG+kgFxoE+0Q/hywBQqt
         87cWp3kob9cXiVRn3XCJcYXQbEdDdXzUOU57z/jzlQZ9rs297wpdarLabxakwimBg/vK
         OvFu7AOZj5JJtQbcWqmLuwt8Eq6aWrlgw5MPzfjdcrELBG8f5CuS6uI/kgrDH+xbq0Xl
         bYV+IBWicHHrumVU497HOjzwmZDuLFQsgN/DUjF7N9i1NqvogXbDlcf/sghjxfDoZ/oa
         RrlSblhjoGP2NWOL65V/jKXRuaWmjTE1LcSj3YcvPqeOE5ROzWx8ePd/oenNK2T7M628
         AdIQ==
X-Forwarded-Encrypted: i=1; AL+hErHniXpX8s9KRTpu5adA7UGw7vHZo1+G+L6rQEp6ufjLZmyArvbQBr0ZJoQM35nsIqOm1UprjsYKdFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MQQwTk9yaZ88PuvcWpsOHCXJI97rq/OEdTcdYPwsm8trCfiH+
	5wXPvR6wlFvL5d/4/02q/nwYfX7hEKKV6vIfUWkP2u+2IUtCt4un8U/P
X-Gm-Gg: AZFdTZeSOvocc2WLdAPZJOsAGoJKzgrYtoFx6EBZOCosr3GosKkXCmVbRQyQj8HoeHP
	MwUklFIOkWx5BcS9wJAKyVGHWRyqsGoYdnvBXfwUe7Z1wECxQO44MWaFqr+MumT5daKPtP+u4DI
	+MeAaF6SyV33yivTnishvcQ5j4A1lYkPfYGObpfT4RpP/0NNaNN/qyw0lLnWVwGXkwicTPjk6OE
	4ae3Td7i67okdzB3evzVavWaw4t6wV/iL5xo3rlMnmxyhxoWICqmei0OtZn1IFzaJsXTuSvbnWu
	ED2W7j4tj3NPRtrNoOA+3wOTj/cTxu6XECIWNBdVmw9o2jfrtYVvJtFMWYw2bsozLp7wxCy4tf3
	iJaGd4CLe+IwoxFPWrav2Ejz6/8AYgIHN5uXZ/TIR7jHUbfuFhbiur9AmJ9V1p3LwesjNRL7OE6
	Lr+LO14Itbqk6+XHyNKwIxTA7lR0EjbFicGBJJsvt3stiFx/b3m7F7LYcS7qr41Tk64oZSXIsTA
	KSVR+m54gAqXRCpW3LkZS766yc359kxYKgRhqLgIESE88Vw1663gBOyqMy6cI1+vAvdjeE5YUZu
	0TUndDVqa0MDFP6cKqrEZEBbpvZ3TrZ9sBkXcq5av/4w6HXPr8JbpshEkFIeU3werQ==
X-Received: by 2002:a05:6000:200f:b0:4b7:6dcb:e906 with SMTP id ffacd0b85a97d-4b76dcbea3emr35601290f8f.43.1796032196253;
        Mon, 30 Nov 2026 01:49:56 -0800 (PST)
Received: from [10.51.13.84] ([193.118.38.73])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm62244237f8f.49.2026.11.30.01.49.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:55 -0800 (PST)
Message-ID: <4475424e-4a72-4b10-a813-1e992ab788d3@gmail.com>
Date: Mon, 30 Nov 2026 10:49:54 +0100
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
Subject: Re: [PATCH v12 0/2] A proposal to add a gpio-enabled clock driver.
To: Jerome Brunet <jbrunet@baylibre.com>,
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Michael Turquette <mturquette@baylibre.com>,
 Stephen Boyd <sboyd@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Brian Masney <bmasney@redhat.com>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Jyri Sarha <jsarha@ti.com>,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
 <179603166961.3729322.2241747840642770671.b4-review@b4>
Content-Language: en-US
From: Vyacheslav Yurkov <uvv.mail@gmail.com>
In-Reply-To: <179603166961.3729322.2241747840642770671.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30.11.2026 10:41, Jerome Brunet wrote:

>> ---
>> Changes in v12:
>> - Use new devm_kzalloc_obj() API
>> - Make poll-timeout-us mandatory, use polling inteval as a max of 1/10 of
>>    the specified timeout or 10us.
> 
> What is the reason for this change ?

Since there's no upper limit I didn't think having a constant polling 
interval would make sense.

>> - Remove range check from the driver
>> - Link to v11: https://lore.kernel.org/r/20261121-feature-clock-guard-v11-0-00c633a667a2@bruker.com
>>
> 
> I had also asked to wait for the DT guys review before reposting

You point seemed reasonable enough so I just resent. The v9 was already 
acked and the only difference was "clock-output-names" was not a 
required property.

Slava
