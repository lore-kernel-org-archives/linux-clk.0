Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565089;
	b=Wejm3zzGYoaS1IXgG37r0iAHlVerebYUOKhcghefBn30udP9fe/kApKW8X8Ptup0KZA6
	 8EHEyb870kyO2NsCjKThakMqOmWTR7AXYk85O9Of4sazvITpc4HJ2hB848elmvSRXW1g6
	 e2d+EsAtQhoihT1Bjkv8jdex8tNBBIY5v65uJm8Gog5JzMXRn3cinnvS81gdXpS/NqN/C
	 HZyt2xkyoWU6em/HriV/Qw3D689WprRgo8cYh77psPhG4v7nqbvp9MNpYWnAM4op4ct25
	 u1Xx9AZWmTq6ehPdA+dCSNyjcrI4YjrDwu1NVqjMc+mCFBW7Spu1cF8phpXmvwzonfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565089;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
	b=dqewwvK78deAk5lXywucG+bT8cBl+aRLeVBuHR++Krq0Z42HYjsw3TxPtbIe1QpGuYZA
	 P+H6xko99VKpDpLWpDRaL2kr336fOewdGFqXR3Pu0Ix4vqjiyyc7T9L98cC0M6glTDpmv
	 IEYd4SFto6yIiki5lGHdBZz3GiUm+pYgZ2veCh4pHLJ8quv91VsHHaDup637HutWm7N2R
	 NE4Tuietb8O4UmV463If2Cl8reZZtFfpdIaxFpS9pBP+lMmoEqpD/mS8Wm5XfYSHr6Y0i
	 CE5cwbj4qmpWt2wH/6zeLmx7ZR2G+aBgFdldNLGBGKQYxIfGwOlFqtya8KG4VW2pWDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GKR+DlbC;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19327606A684
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 17:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19327606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GKR+DlbC
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8f22cb83019so3051550b3a.0
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:24:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565088; x=1799169888;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=V3UgRTFJVt7UfyrbBK/5eOPOcVWq3izjtZfZQO11VWzC8so67p239UD2PThhdxqU2z
         I2O/zygfhIJ9qdJznKlY1eShf4Qm2ukNQ1ISQUVr8Jkeuw8xkyKAQHr0mqk+M97tOrPC
         b9kOnWT8y3KYiJTnh/9fOEaXKrHJvM0r9PYADI+iRfWQYH+8QwLYkNa58UfgIc94b5nl
         ElHcGwxCWS21cGcyFeVIBOz5yndy5rANC4fYwLiHFB+opnOzMoWswZ3p5g2xOGdftt8/
         /KrqPrvbcoL4HazewVGsRFYkqNcO7QmHZjy9SiYdVJiB4yT2yJcN0tfebJvt2ujX4rMx
         sfeQ==
X-Forwarded-Encrypted: i=1; AL+hErFbTOtP6iA8fAHvzk5vWBLHKxput/dnbPdZEtKdtaR9PEouLOth4zJrc0IqayQ0ZUjhHdHD1BwNEnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/rR5kxJdADSV6ysz6Nu3L9zqZS6qh6+DoxTeOD604dmkMPbNh
	X/2z1c0U8fYrd8VTsW1wxQsIdDCGyxp5XcmmyRKIG8Yv4FTt69Z5bbeml4BHIQZlRXzboC4YpaF
	Xn+a2/cW4Hz4+Lk0KOzkdbsuPnv4voF8UMwIwHibK4t4EzeDn0fNuMumweE7U16SpCsfvXg5OpL
	xlExsl/KIARhuJrugbJ4aFmY/IffWJwm17Fkte9ZW8l74+rWBDqg4EHPIn411otQsyko80wgkGm
	+gd9NS8/IbV2kN0KRTT
X-Gm-Gg: AZFdTZc2+45jdrdMQX4UC+mNzxQSnJeycdxW6K6ttkMRc/cEfdYSoHHTHMJJ6t5f4qv
	/jUIxyzpiLm23acnQ/KKvb7vIXiNI9XD+GgrRUYLfAWUI+6Sv/i8G9tzsmp2pCIRfa6wZmbi9zR
	FaBAZt81cc2SzK05oSHHU8wXESpHsgc0Z2DgAnRMjr6tRxiF2zMkInETmQDNN5JDOeRZay5dXGF
	X368I9/ytCwQt2tcjw+NNe9BZ1WW7QBRw3hdroRqUH4rS7t5Vj6G1GtVhXo6ee4u6UkUlV7qRZ8
	ZeQ/o2GFsODifFARhxHI0EG51/lFaks0f84i70bWlfOzxjcCcPszgPF1Lz5bjLk38nFxmmqcqQf
	Yyxhidt63R3H7P+fqR3zECDBoD0bBscUsnKVDmzXdaQqPnBbgDyyeaMQAw0ZJ4CKrdP4WnDhs5e
	D+QPN5yZXBFD/ozFywSV3lFgEpm0KsqfFNEFpTzvML/KoqsDGeUzM=
X-Received: by 2002:a05:6a00:4396:b0:8e9:4ebf:8a50 with SMTP id d2e1a72fcca58-8f274b9d3d1mr16672131b3a.2.1798565088387;
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f2d68444f2sm192944b3a.8.2026.12.29.09.24.47
        for <linux-clk@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso9327065eec.0
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565086; x=1799169886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=GKR+DlbCNvSNSXFi1OMi+WswKuZ12AlyKHgsJsBMhVWEnmle2ntx4hwSw86QvwM+8q
         rq3h2QrVmWErKLCIEttTw9ZqhzP8VNx3ORqFXGrf+msuoRSB/qAToqUEZED/vmDRje21
         wqQKpzPSVgUb+aqC2+KluK/Zu3bm51fZD3AXg=
X-Forwarded-Encrypted: i=1; AL+hErGCG4oNtnY6vhxfEGvhcfBRFslP150AuS3lWlU7Gd8ta40CigLZRajf/WxDuOLxyWjYckBKPv8ETPE=@vger.kernel.org
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032221c88.0.1798565086534;
        Tue, 29 Dec 2026 09:24:46 -0800 (PST)
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032191c88.0.1798565085872;
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92976535c88.6.2026.12.29.09.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Message-ID: <41ded3d1-9f1c-478b-ae10-821ce2d11b01@broadcom.com>
Date: Tue, 29 Dec 2026 09:24:41 -0800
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
Subject: Re: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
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
 <20261224073316.285601-2-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-2-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
> 
> Add its compatibles, and BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

