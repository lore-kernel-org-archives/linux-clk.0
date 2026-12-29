Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565265;
	b=XlKzW+9Bh8qOoS9GoanwHNP0P13wgbaaR652TfhZYCAisc91Qj91uJVNNknNNk8rzuUk
	 3/RSSjfjEM9CA22SXmD3dA+lKcD1xZCuBA8NupcunmnZNRy52dQhZy9co8Gn82bnHan7a
	 hn5WjDoDmDopd9VIP77EVTdioWcXwHFwo/ZdmHCBCeU/iigmRo+EwOxRNt9EfyXsSl5N8
	 1KOZvM/tGRFxRJHWMRru8RTgz8ITvtlCZk650QNkedzBm8H7/GPynhZveIaWI3XC+mZc6
	 oqStavoruwld9Cnr8eUAAlEMsHf8N6WKNjDDrUeFK8REAaCKxL6jB3MO2r3okCT1FMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
	b=TMprbnYSzY8GeGZRcloew7Whg3aiFnP+IFJwCTpXRcEY1X3zcca9TVRXRNURdaY2y60I
	 OvEULZeMgLXwSSBt9jmqGXAosrPUQtFdqPytCGnSP3DuIKbjfITtb13gNHGx1/CoF/ZhS
	 +gJnr0qWHXB6dpvoWNW4YnOGfB47Xs4J+fS4D/qCzruZ0q6H066/jMCRBoJTB1dv8hRZA
	 Pm5PaVrL6/GXI1wVqUalply5VkaFbPlK7AfgjxbPH0IisgplRgawHoQaxH27yALJ/FFTb
	 E2UIhU1o2cUSWewW3JiJtwM8C4kKUuixcbPyq44ZeSBEstqPmSCXQAfh2wfkxcoXwlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hif1nXCx;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A06606A683
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 17:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A06606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hif1nXCx
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2141652a91.3
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:27:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565264; x=1799170064;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=on+ZhttNp/BTV5J7UBF2PzY0EXmjumDgpdch76GQ2F9kCPjON0j5GIPfBto4gvUkT+
         D2ekkvj1nEUFQhcROyC12e905viNIJvd8a67x4uTUYXW8R/6d6/kcovIMJrRONwprr4v
         GoUDLyHqHosp0LTzJz0P0fecDhi7R9tlyf4LjdHoY5XWalgq42/wH5fhMJOSQX0Mx0kA
         KDH/e//ZBS8y4/ZJtsxrX0OstxQ0DE+okaj5ovaRqrgB1gttPWwjnXl0rHCj7DMSHZe4
         i1tbbg1RwUVfKNcwvJlSXgH8P7w3v4EeZU61gUjAqMEdjtpWGmavrOJdMYHCYfzv+Bma
         6vxA==
X-Forwarded-Encrypted: i=1; AL+hErG8rh22abKIwBtqS2J9P8mWcfgSsaDF/RlT1pEN0kfmtfGOrkdUtdJyogHWo6KnphNsmVyXYjaK/FQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfboPbsxAkt8728xDertZmUR/YZycE1q9hcEV43CbRRfviUaut
	7s2xsApgnA/ZUV5JLAZJ/2z50LO2AT4g2TmGuCgnvzxrTkYQ5FeJd5Rmmqlhvy2CvfqUXPwP1t3
	TQ5AB31gSmDn0lCDbxdTpWMYqU120vA2XLg9L33KIxV1Xb6LxrPykVZBydbfiDezm+4MpgwUFlJ
	pPNCDIJF9uK50YwM6kY/UEh3mbrf8V6ir3Z4v+4MYHOC3j8pdhtxtsGT1pGufrc6sH+m9SQ0uAw
	MQYiRHZjRoazSxczuV+
X-Gm-Gg: AZFdTZcJFWHoV2TXZE04aHQNKLAKXHh+TckJMfsh3vh1vp6e8001DSHHXRufjPpqg2x
	ZJWXAr7t1QVjxBz0/OCFbrj1E6L/RkdGjZtm4gHlTeK7FBFPfyFMpGoEVYBXwcYYDJWZ7shDdJJ
	96SKMrpOsu9aAfJCk2COJXTb+5Dkz2XPI40fOJhqT0SR6iXJHOMUE80Dye7OpOEhipnB6v8/8Tz
	QbMRTL/DLzsJNLeUOd//z9AOt1VS+TCxnroGCgAn+NZBP9AjPsHu8ssc7Y82tvzmZC8RoiTptyD
	dRsQogBoPq3YQku3ztlvvIz4uJcQnh7Hy5XaXQ/PTuV77i3arMLEy+22sGWsb8Lo0LSZFmzSlsR
	d/byvor/ixohHMPOv9ymnQQFd5PYdBvbu060nDA5GU2mlG9vwRGy96AZq6ZGPZXYNRpecOI6tC4
	/RYfBtFxAF5dOHGP0nRQAaw44eXFmrSF/miwb7/rRfR0CPcNav
X-Received: by 2002:a17:90b:2745:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3bbbbad0dc6mr18305910a91.63.1798565264284;
        Tue, 29 Dec 2026 09:27:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c7bc52b1sm22007287a91.4.2026.12.29.09.27.43
        for <linux-clk@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9174105eec.0
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565262; x=1799170062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=hif1nXCxIoXModHHc0kuc3IcxQvUV3c8UlRxTzuQ3CwlUlndQ1QgbrwNF/BWqWfdyw
         jgBapFofA2IvHgPcj+28Rz3m3XXpg/UpDPSRhkXKump0w024vhyy8Y3RRcwCH+lOAz1e
         zG5cYJKVBwmbaZBiDb0K29NTd7/Za3TzkIzjo=
X-Forwarded-Encrypted: i=1; AL+hErF+ZMsrA3lBRsojnV/zeEIvkX2Yyv6vn9k5MkdNnvBL95ib3GIeZ5U2owQ4rZ4mUFsC+3vazfdi2kw=@vger.kernel.org
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446863eec.28.1798565262213;
        Tue, 29 Dec 2026 09:27:42 -0800 (PST)
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446821eec.28.1798565261491;
        Tue, 29 Dec 2026 09:27:41 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79041007eec.15.2026.12.29.09.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:40 -0800 (PST)
Message-ID: <a5443e01-c444-4437-ab02-729f94488006@broadcom.com>
Date: Tue, 29 Dec 2026 09:27:38 -0800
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
Subject: Re: [PATCH 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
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
 <20261224073316.285601-7-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-7-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the bus and device numbers to match data and
> add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

