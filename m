Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565333;
	b=CmEAE+nYZU3rnHNVaMCqO7zynv7OkQaRLs5uvng/fq08OmpS6INMvNk2PTVBinVgRLlJ
	 IFAOfaML+j5099oq0TV6slXdFK0q0GohxvL3JIGfYvs+VbvDeVxxcyMlBmOpOwLioWQhw
	 wQlCZpMnk4UKB360dNqUaT9NQU7uyb8Onrb2B9ORv25J/JywIj50N2XTVCWzTyp2K96U+
	 EYUn0iPfv66zQKPPGJsjscmcZOiLQNzjrh8J4BRQwcwrt72BU5pOXBL4sAE11stPKJV/8
	 +jra6cnnwXVKI7n6iMtNr4YwYWpNMx4pFG8QyImdZVgwSDmuiC3MDuE6c7KAM9720PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565333;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
	b=aMu0HZReB8HZE3UPztnKl2Iv/8GDDehxg0dIk7TEEadiKZTrVCnYePiGZje9TK7JjK+y
	 apaguThaVaX0qD20C+rKUNirUFuEZa06yhKAZjs9f9hGiv+Z1Vc+fC0PbKPGvkg0CS5ad
	 qkkOqp+EOIOzVKg4+QkE5W1raO9BpgX23w4pn/UY8azpbxn4Sd/5Nthp7j6tn1hYSU7Hz
	 5zhArRqZPE7BN8VtKJA6prI815cf5DVbbzPv6PgsWYh1ZzUraKQdWVbrUVAYl9bAZmzTw
	 0/HkH2LIR3z4pf7zX9FNxY+nVKwEPhpSlWgsCciQGUaogOQPlpdE1LkkBW+KOYVyRew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk;
	arc=none smtp.remote-ip=209.85.161.100
Received: from mail-oo1-f100.google.com (mail-oo1-f100.google.com [209.85.161.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C2D606A685
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 17:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C2D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk
Received: by mail-oo1-f100.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so3942843eaf.2
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:28:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565332; x=1799170132;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=hWZko4L/Ojn9b3KNlk9sKkFvf0DxiEs0YA1wA0jcMfShpP7oOrIBh/jLxLR9YwhiP5
         xxQ/Znh/MTutdjq7yhQEsfBNEUjtyzh6rNNL7MwTBVWhe8mZWUvf996eI7UYL+xq0RFW
         XwMUJlygHiK9xf+XAMRVZi7oNwAWy6PE3xTBmTL/Ppua4uk/Y/G3xrF+7NU1tOMa6dBc
         /PHREfZ8G+b2TMcOnZmg8TKWfArr9YqwBrwnCv2YCwUxAf/p5zbzL2Mm+DEoGV5P7EZx
         C+/RWRKyU5uMuZM5z9ZV4vE1EDYtEQXTsftz75c++w7SwF00DvSkv+FHvvC/IaNZHjSM
         4YhQ==
X-Forwarded-Encrypted: i=1; AL+hErH4UDrYE+zGVqUS8YpnZM+XTzDl0D9M8lFv+4ccg22qdlWLRbpxSCYLN04vUVQLBiBsHLDUEj8EfFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiQoXIMQVX2U/8Ejl1NnjFi0xE7jUdD+RykSxOCSoezxA3iTp9
	NCzLgesq4RozrzmGmynjkXo3FXzBy4lRSXF97DqYyZUrd8ReqCdcarHKIv1MNf//QaV6C8MnF33
	dvj9czp9cFRF+7piQT4Dk0YH92HaM/hxmrNUUgvmZ/m9SItw51MnO05jtAycVnpzJBRHjf/9pTr
	TTkTp3dgG+KXKcdH34Br+IWeGwkLpaYsmf3IdCU5gYM3SGCUntZXpHREgcPMiKD9xHhUcOIHS1P
	GzA+5HaSrl+qFVtMBlI
X-Gm-Gg: AZFdTZfTXYobKJT5OszxvZCvDSZaQudV13args/ThPI8g/JI/Pmf7PBLUzMrxD1H24O
	4zsxC33W0ZsHYRONub1Ul9UheRQLxDI2UdAJNwVBWCCNbEmMXY3/aqKHlUTaGRW3Fgau9cN4wYV
	qtIItAc/cz2RjljGO2JpiiTWBByH4qS4YMq4/jg7sgLqE3K2bziHMgdH0OGmkyytc64w+os3tQq
	U1u47MNnFy7f5xt7ztzA3IyN+Rg92h23+BrU4br1j48bBad9bRJPtAb9a2EA3gPXgenHAKcNfaU
	TbWpqanCvW31zGqhwyRm+GPzPzHB98BSc/gSa8Km0EA321nYsv9e+d5bBqTDEind+NHmaAbh16S
	Qd6mL/V8y6FUkEfZXvrRdjVAkQW5CxI0gwoE8N0nFG4bGYTuCUTw8RAk1iPUvJbj9pIkNaTnrCR
	DubmJ5I6IeJDIxPqkZuyS9OOnHWdKvL2An5L+phr/+Q3pO/rPi
X-Received: by 2002:a05:6820:2d05:b0:71a:f0a6:e2d3 with SMTP id 006d021491bc7-73ac4e6fdbfmr18708585eaf.33.1798565332341;
        Tue, 29 Dec 2026 09:28:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-72e65e2cb33sm790711eaf.6.2026.12.29.09.28.51
        for <linux-clk@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aac41160eso615245eec.1
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565330; x=1799170130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=A7JTLsXkCdxLQy/PPYnbQuEo9osGjjF/Gp0gsKtFPQriCTMB0DQUZAdkZAubzQ2ghW
         7lkVigBYmYhCFzCq2DCNn2XIYdfcmZ3RN90+3/th1JAKpXpqqiH6KorAenCozE1H0Eoi
         5iNGv4lee+Y3i8zX4Kg1S0iyGsj8D2abi0FzI=
X-Forwarded-Encrypted: i=1; AL+hErEE+OL8RbYAsIFJgbhJK7Q+nwi9VfXsPZTJh13QFUJiJuCICk6effUmHOPqpWrhqEhnVE45Sms8ZO8=@vger.kernel.org
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533769eec.10.1798565330004;
        Tue, 29 Dec 2026 09:28:50 -0800 (PST)
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533717eec.10.1798565329192;
        Tue, 29 Dec 2026 09:28:49 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79046831eec.15.2026.12.29.09.28.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:48 -0800 (PST)
Message-ID: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
Date: Tue, 29 Dec 2026 09:28:45 -0800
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
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-8-hjf3108@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261224073316.285601-8-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has a PMC3 complex with the Power Management Bus.
> 
> Add it with its own specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

OK, this one will have to go through the same tree as the binding, I 
could take patches #1 and #7, or provide a tag for this one, which ever 
way works best.

Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

