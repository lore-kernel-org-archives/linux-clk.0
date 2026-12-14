Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280138;
	b=LjNZfZi+FjlZIOreXPrGr9AVxyqZ3sJBagiDXtQTRDWqrXX71mKC4RqQLECttCQsunbI
	 dejwjqDjAGOhND6K6GnQA9OHo6yD0A8sg91xXdnGH+Q/EtoUACOCFgon0S2PsVqUqEV1j
	 fJMqFonU0J8abnPwXDKzGveHW2N3tlqENfj9j7drPr3Ywb7xzQccSOmfSRb6zQIRBRRo5
	 f4SOe3N2KCuYfAiujHS/JIv37Zap9On8c2UwKZ80XDRxTcQewKGBUEH22ey2nqa0eL3kK
	 4gCT+JcRv+KaqJ0GaMPZDQrIJm2hZs2HySm2Fhjl+oEGb+AT5+WkP/qN6gVaiP0vuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=;
	b=z3XsodPvCAffbKvbt4Jj6+M08xZJJcrHAQs3eWD5ILKSWxmwSjcipZQdvvBJCDqfwTzf
	 plsnp2GNPwl0fr9S+0Rsu7/q0ZRPRm/O0b3Prf9R7xeodMA7+l56HOiJi3UTFH4PnlTDM
	 6um/sNTH5KWuZR4YO6wsYrRuSTFaEDezdRPff3QUUNsG/YUbT4kW3sYG/72cF7tNrAZ9Y
	 Kht23crFEq/vLsWbA839TYm/kD4I/h/chlNaoabPOek+ElV1OmjfZwtaNiAqiAQGG3jgX
	 +A8HY/AAcm4FyozDugDczXecbxkH+qakZ1Zz5ylm2YKLdEqUjOnrSIxz0+nOYQeUQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=R8s7gn+3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60382606A329
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 20:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60382606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=R8s7gn+3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2944096f8f.2
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 12:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280136; x=1797884936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=;
        b=R8s7gn+3p8yB+f3uYLl5aRDxsT6/Sl44TjFkLKq4s0BPJNQDBvYvFqd0qhu+qBk0sT
         zgpK+0gHZUHRBNX+3qFVj8nSK5nWn+fj1GXQuiTiPXPBtBezHUsUtw8fbqjhCEUtb5C+
         3PSRMTDRXYlLSuswNQYDjsNo2qc7zMz4CxjHVGvE+5XbjEWsFSIeLTcTnggt50iUIyiD
         ocJbi0UvdKAyoTasFvdW7tIYhkTJ26SqQbvVKOceHkvEgiYxTkkraawj7mkuFiEWobev
         fqoRFwAD6S6tqhLEP6NRfH8+y0rJHWnxTAkSyAjcm41si74zVGm8WqNQNOgsO5cXwQvO
         5zow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280136; x=1797884936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=;
        b=pqF6FBv6NBcDXaGq8ysQJhsvIMiyYgZXnHPJgwjKUXGz8Qu/VawsPvWYuxm5tD1WjR
         OhYTtWxq6HmsSkPyydA77lChhh5MrVqSRnBXNeInpNX7QAeI/1u4//cpK4YPkdbSgISM
         z5FubBkTy57k2KSxDx8tIY5/aXvaVnvrsHzJQyoF5Phx2lLqdKPsymGzU7i/ygwOj95n
         gym38qgtW0bhzepSzmRvaI7LeDI3sK3gk/bkANP69uaHH+Epu4sgIssC+6N9pf9Ao56/
         vSognkf8FHsRWJZNLS2UJjhW06vV6DCWyXL9P4tFOpQf/Sk6wBUcyk6k+J52qBq5yIOe
         o0Hg==
X-Forwarded-Encrypted: i=1; AL+hErERsWo2kFwp9hvGoNF9+HJ5G2AafuhY6wQM26Zm5GBJW9Y4ne+f1/+S8fl0rJP2BWCqXlMZIFXVI3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdxQOjhCcrW/6L9+N8SiGqIuvw5saKU86WfplLRTMa1Puq/m35
	gsFbnEaXAcYeBvMFgkw6YL2c9+e3F7Fn2PxwuyK83D+f6zt7Ig1E+yl21qa2YM/GuOM=
X-Gm-Gg: AZFdTZesha0fPnp4gYM5pSeSwZ43fxQNPxg+Wq8xSYLHU5llLxigAxaCnTpRx53jkCD
	a4m4RYSHQVjxUP1cibDHNMCUIAVt2bMiYCuuQbcNjkSGJ5A+70gAKAhrd5tmfmgdAQSVTiAUSGM
	g94913RF6s7HzOCC9reWQFEaon32t6Nk+4fjVNqx5lbz3wY+0mY24+MHb2CEY2DacB2kIcS+/XY
	RaUvLxz/YVAQiot9hd6kbHYjKsbuqOL0wC5nGYcFzRHbrVcbKGFbllWRNgWVlCsMeyGDRMhBYFW
	I/4keSgDBPX31MbkNqgGSh9aujSw/RExpay66pcx5e52J5kl63lUsijgOaEueJb84RFKz0uUyHg
	lz9AndjXUdQxzsOZCmW4xZom+JXZ8QjwXQgTIqGc+tUP0DP3CFxydqFtag9vv1hqx0l8GliCCao
	nhnPB1OUAL1kVebWI2mwJtE+6wlE3ksz5JYaFXAVsOgpjwMyEh3zEDTXb7R0lHK/rA+VSGolNew
	jBwMCQ9LWtd0CssxJTAzwmOI3yomJQkcRVIq85TH/d18GMK1knt305BBrmxIh55psi+q1Sty0w/
	ew9MRMgeIWEb+OoE2WWAoyJoyFqzIANgoNWQ4Lo=
X-Received: by 2002:a05:6000:2f81:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e558334788mr13095857f8f.15.1797280136553;
        Mon, 14 Dec 2026 12:28:56 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e904788581sm181566f8f.46.2026.12.14.12.28.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:28:55 -0800 (PST)
Message-ID: <66bc1709-57ce-4347-8e02-4e8d25add850@tuxon.dev>
Date: Mon, 14 Dec 2026 22:28:53 +0200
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
Subject: Re: [PATCH v5 05/16] clk: at91: Allow enabling main_rc_osc through DT
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Mihai Sain <mihai.sain@microchip.com>,
 Manikandan Muralidharan <manikandan.m@microchip.com>,
 Durai Manickam KR <durai.manickamkr@microchip.com>,
 "open list:COMMON CLK FRAMEWORK" <linux-clk@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-6-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-6-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 11:15, Alexander Dahl wrote:
> SAM9X60 Datasheet (DS60001579G) Section "23.4 Product Dependencies"
> states:
> 
>      "The OTPC is clocked through the Power Management Controller (PMC).
>      The user must power on the main RC oscillator and enable the
>      peripheral clock of the OTPC prior to reading or writing the OTP
>      memory."
> 
> The code for enabling/disabling the main rc oscillator clock is already
> present, however, after the at91 clock device tree binding rework in
> 2018 (kernel v4.19), it was no longer possible to hook it up via DT.
> 
> Export the main RC oscillator for all SoCs featuring an OTPC controller
> where the main RC oscillator is required for proper operation.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
