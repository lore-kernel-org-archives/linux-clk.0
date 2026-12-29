Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565234;
	b=e+mXO4Colslvmiwk5NzDrXwKj9CZ+MzhIborIzZHljdDn2SkUN6yWR3bCkEXxXDTuJsk
	 9gJXoPsZA6xKsxAmWJ4uRFVzvXJUyhEWs/h8D6cIERvJPog1WEa8lFATYs2sNknX4WQym
	 bP9bvcS/xc4suKa63R9vTxYUBFgwdwHw2RnfqwCjZAlTlNOxZ6HVrQJp/cKBHiZLycNCU
	 9S+2Niw9rS38eYHdNv2fFKLEVvktOkMlujIby/dFEtFlWzpjqAx5uHlifNqONUeneeg6Q
	 ONzdR5zcg5LZf+ZjfQ6Th9/+lQ4V8jpsTn4gM8E3vaSFVjL9fdj9Hj0Nfe8yGrPw4Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565234;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
	b=el3o2l8N26m6Jl152rgFE0hscZhHIGe7AMuEZHtqOpyjBZdfZ7q4c0FEtvb4nwxYsuli
	 IGjo3fX9wPyLl9VYkyOwBTvqlN2VYivCxYWfvtpGiu8daY+LoyVE3jnb9zUhySdyin7Ky
	 zD2NwtAZE0tecq/yqtfdnUekokTSSdQHlJw0TUyjEbQyID+C/SCwXN8GkjFhygJnbZtrI
	 CxJdoXIZGF7CE0FAUO2nsQrEMx7Dl8BpxDpIIY1h+YCR44LAv4dghckb+TNxUtBEOfmfL
	 4Sj2r+TIBrBnABYYXbz63UWa4uQYzElT/98P1YKlexEWviTCl1GN9lQEmPA9t8tg+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="IfMfT/jH";
	arc=none smtp.remote-ip=209.85.160.225
Received: from mail-qt1-f225.google.com (mail-qt1-f225.google.com [209.85.160.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A4F606A69B
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A4F606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IfMfT/jH
Received: by mail-qt1-f225.google.com with SMTP id d75a77b69052e-5603e0fe3bcso73398941cf.1
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:27:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565233; x=1799170033;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=EQxnf0EYybA60l0CMHAEn4KSnmtxcQqm3iAKM2LWZWkqeuARA/jMOtCf5DnF+LvjAm
         Ttulbn7cilfWnveuO+XbbEy1tXXAXQLptSeAdzUhVro2IXGzB0NsHBe9mUNGULAOTQj9
         0ps+VjwwGS3300HxGhNEAQa7ErE3aJivjKpMh+GbFGAbPq58wCg3eGBASVkpB31cjpl+
         zV54sfxOXdp8eNgAkIilxOrFX9+XLq4YpW0V+eeu5Y7iCbhrGr5UXKb/gRbZRUaPcCy1
         2xjkl9wq8oV0Yj2FSAoS7O4ae8bcJXKEu37wHCj3RdwAyNSRHn3QFrJm8cvCv2Xc18fP
         b4+w==
X-Forwarded-Encrypted: i=1; AL+hErHR2S95Hvg9rGKmW1ybZO2oMo/t12TIcc1ICULHmOiAm/1nPSknRY4HwvL43KH4e3RdlB7z2N1doQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrJY3gBYNG6p4KCLTQEv4krpVib/eVzAQeGEkOnxDZNApJvpLd
	3i1MFPOYmA/b7nuEXiojWgTfCBemXcWtVJiahWKu9HNT09WsM9q57IoNXe3du4/QBdYj0hCgeH+
	GPxQOuSSD2xgk+H5XaJzycRjB4dAHUfzQYTi1zCw/9zPu8a4E6+eB+dV8zd/5+SWnNTxbAYU3K9
	v3Ji8glz1evVqlVpmAvApCUi75HiNq6QNuKSQdWsQRF/+WaU6jQyXLCGZEalrBPfAcrY26lJahO
	q/Rj3FS6ZgwLQtV29ei
X-Gm-Gg: AZFdTZc2oR3Tl/1bYiGDlp9DwEQNCTJpJcR5jml7cjO+z/vTd00kdYuc4mMo4y+IXHn
	ITHx1VmAZT4WtCO5w/fa4gwKh6ols4xSadwM8hx5FzInbg99FAUF69eI+SLLIDX1zXqqxzIOkeb
	hiX2kOkLFDj/0d6VLjfmeFBdcCnR5+xntPipejQglMcqH+lcKJ8PpuqKJkYRiCyWiTfdrP+eg4K
	sZlJxVdFSRkoJghDGyLSfgY1daf4LI0Pjlgi8aaZ4qkxvmE6fldO5sGRm0EHrmvaoRa5sL1Wh7y
	VRhzMJLcQSqGYlkbGShgpKviJC0D6hDHM5nNLXXv9oa6V249RxmDaVVNdOZe5a7G9GUOIMvqLcH
	XpTA42RlDOPdm32ycpm8d5QnktUDccaymT5pdFYOD1Z9Vsf4wy9OI4O3JHN7J+Zx6Kpt1vacN4U
	2GnxbXtkgsgngFn+XX1qT4W6FpdkeOu9kmZYiej5xyaXyHVf2E
X-Received: by 2002:ac8:5748:0:b0:562:4bc3:cdd6 with SMTP id d75a77b69052e-5624bc3ce73mr29005701cf.19.1798565227656;
        Tue, 29 Dec 2026 09:27:07 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-56241bf34a1sm340291cf.28.2026.12.29.09.27.02
        for <linux-clk@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:07 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa7b42477so11594368eec.1
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565221; x=1799170021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=IfMfT/jHRkLcxV9mzjo5Ht5BCpn9oMCmoFhrlv8aXPPpovuXa2oI+i1pJSFlbLV7U3
         AGh+MPfIwvFL1deTshORdY3Lz4C4o35C9JPDDILhMk+57pBeKTjVg2PiW3GLQnw8g5cF
         uP8sREHOIsS4swF1flZdgy+dKPL0eup5ONEU0=
X-Forwarded-Encrypted: i=1; AL+hErEO9See0eQq6PaZs0TZPlrXrbrn4LmOpOweEst55rH5U2FLZ+h5OwLz1uAddzeR8KGdfKrXBq/WXjI=@vger.kernel.org
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965896eec.8.1798565221190;
        Tue, 29 Dec 2026 09:27:01 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965856eec.8.1798565220553;
        Tue, 29 Dec 2026 09:27:00 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm89665563c88.3.2026.12.29.09.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:59 -0800 (PST)
Message-ID: <6a398b0d-58ba-40af-ac43-e1a46348ccac@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:55 -0800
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
Subject: Re: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-6-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-6-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the clock table to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

