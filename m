Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565109;
	b=lN3n0Yo20PG3j1jex4XgddF4/G0JHWJIbCthc267uKYBLe7wQkJsBDivy5XMwG2YzjkC
	 Oec+/MtLdE7MzWCi5CwqUWOFwAsYXGMnOuL2vvuaqzZaFy7ys7V+KZJ2YPRTsAX7k2LkW
	 NDMoiGQNR1FCcH2Kf2Nm49a3PiNSUG470KHWW9J58Rn2Zw+WjooTm6w1EQg4hVBNLmxYC
	 1mZMLiGb61gbp7ry6kdykIGJgmERiERo0p4LVagyyM7WtJo14KrvLNyTJpB1VC+bG8Ris
	 9K4xrbi1redjBQ7f9fLcOQnC0jrewOmG0VxDhScskTJUIRObln3Ulh/CaNdiysvUXgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565109;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
	b=QtkEhIbFXOm2vOvF7Hv1vU90SSSx+cJlj/c2t+rbxZKPzt1o1Imbaxvh2Y4J2jarWVuR
	 bo08smHacmO1E2Ljw3bqE58TXWWA6v6xPD9cSkRxogNQ8yn1Ays1wUbP8poHC2L0GDGMO
	 myjICuuzMIYL37XFC0NciEeIZkYrvHUM5MKLr55y6o2gX3prZxaxbb3p6OHTtUlkt8CWc
	 P1/szygOK7Rea4u0h90nCVv3L+vf9Cw9a/g9kRBOrSGdJIrsg3M2esB0ocLrxqmdGxtcX
	 yEbQv+seAroXnM+UPTbDZ7ckXh6g12PVLa9u2HURCzaF6vOvNrHG6a1OWChM+vJUl9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CnHcb3gm;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC50606A687
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC50606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CnHcb3gm
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso4080113a91.2
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:25:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565109; x=1799169909;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=ujzUxLHK9PnrDm88Eejrr9IbdRXckON+E1hcyB8P8AeGESpfNnDPipFEzk5CZKWXvU
         1KtD2wh7wWlwcGJ+oLTxTfF3WjnijhFYTrOz6cFt7PNhkpq1yv2exHp65ojljlhspcuN
         THZA+cS9xOKA+tDV7LF2KfaiWFid/bFfGkSCeyvFujg9vUQLHcml8hSCTUUbGJd63Gl/
         WWAAEm0s1eM21E8iqK/oAaSk0juOrXe3N5iDXNVNXl8qC2P2fP0L6u7wPD9a1KpgpUJq
         ms7QLpd+7HCulLzYrO7sqF0zaKdK+DPwAI6VoU5n5RlwP4k3Mh1axySlBgjJC1RlrmG3
         dZcQ==
X-Forwarded-Encrypted: i=1; AL+hErE9nvTBBIXFwv7zOzO9OPBB1NsSkNvaCdqckP+uBRwkJEJ5F1zn0hQPVQqiiJ/uP6VshtMdMxMBQtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeGIExYHhLEMarLS1EhX4oTA8BeoUGwG6BbEpXdx7CxkxS424g
	VE6YPGeN/A+ZeDil2opgNoEmITRZCsaptTtlmY0VscGxLIBcZwFIoKkHVU/8iTV56TMnepoj4YE
	gfSOBG37WfC/Jf4gpTbq7la5CHG44GL2nRByjHDcINst0yGPwP+VqV1qlshnMgvVJ00FHMxOszc
	8Evdab+UeQiYf4zX9Ys0J/HW1VY3nZoM/Hz3Bp+z1afuzFVe1otQhUx2ELUq06UCvpCkh5a01Li
	Z/07HmrIdPAAhiKQMFS
X-Gm-Gg: AZFdTZcanowXeFr02oOoGoZwxb9fxDZWAo1GTiLVZC8vXfHfRpMOG6eG5jX0TeEhzDw
	YcSEOoZ0pULN81wEzN330xl2KvFq+ffxHmVx+1sQbmSuKLmtbg9L8M5wPFTuIZgjbeqPr6Gi3Sj
	ETCaQ4/xsjo1ffvf8IYNbdvUbe6CJntKWZ7KSHhQHR0QekFpexRJnfAIc5c/qdDo3pnPbgeSgvG
	7eCHJtE35cdRP01BqGjUqXl+NEGT/Mv/tZrubXOjDLUtkaVV6ogBoR5ebAd1QPG/8FK/RiWXtlY
	+JHpCSy9kr1o31gxoLcwVcGthUMISoeyjwqkAa8HhcoFVuEnbF1BBjdGlCbCeh7ANF27Lc1JKu3
	sQm8l1e4D9knymxuq+nSW4k4fBVnOYpKR5PEfg57wCO/jUIzIf1w2oyiqR4GeTfJvKnL2zz+lVV
	8CzS2vlr7WjIysbI3YmNaRBu1ZYi//v1KZ6qBCzmhJguy61waNsKA=
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id 98e67ed59e1d1-3bbbb7b44c3mr17576628a91.37.1798565108777;
        Tue, 29 Dec 2026 09:25:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb6b9960absm20843103a91.5.2026.12.29.09.25.08
        for <linux-clk@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9171464eec.0
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 09:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565107; x=1799169907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=CnHcb3gmyb4en3FzexK47km+Ff2r8pBP+4qcTx1FBrnUxSDDtPoE0Z+RzFiLEwfBpw
         aX6h6j4bzX9I2c/i5UZ7cmCzAi6Yo2oNDUWWlycc+SyFTfNvmtNhEF+JRSF2ZqXqxMWm
         7MVQcO+AhN/14/0ZLE2rSYdgbvuSiSn1EUGTU=
X-Forwarded-Encrypted: i=1; AL+hErHa7vk/OMm2Xu7zyiVTYUtIyViWx3RWgohiZcFRVe0uz8Utzni5lvB2xZDlhSb0C2hr2cshAM5nRM4=@vger.kernel.org
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424194eec.0.1798565107091;
        Tue, 29 Dec 2026 09:25:07 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424125eec.0.1798565106245;
        Tue, 29 Dec 2026 09:25:06 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92978281c88.6.2026.12.29.09.25.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:05 -0800 (PST)
Message-ID: <fe714228-1686-446a-bc10-220665b1bfbe@broadcom.com>
Date: Tue, 29 Dec 2026 09:25:02 -0800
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
Subject: Re: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-3-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-3-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 keyhole interface to the Power Management
> Bus as the BCM6846.
> 
> Move the cells to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

