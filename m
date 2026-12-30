Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659042;
	b=oDiDR5/cqlh3FlMYPk9dwaPkAREO2YaJLDmde2gABHTL+30s7KTFqdsQ/uBqB/08TUkB
	 mklhmisAUD67glSlGmYHtLAB1ScwKJ+stFJa3KA34FTK1/SowFSjqnvt/Aw34i6FIDlmK
	 lSRgJZPJUMdlTk2taH9SuWd6YgvHtBEjgwdsLjhA9JIoZOk61hdOf6NhAzzR8pk6E0XaO
	 l/vHfp2hawzOWSZCFzWsjTgoy2T+9ybFMJDIAFvuYLmVk80s2Tx0y8xmeTEaqxXgGQqxg
	 Y/DI9NeTD5cZUrUT/NfwT4Idhv6dXmMxBqbUC3Vm433SP4Gmr9kkcFu+GyOmYU+/VHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
	b=LtI6rXHf5LJvX+LYAkE0lDrQ4BJNfXWjQMvvNpVyAeyPobdChYU07QpPLvSt3mnqvqGY
	 6U6JC3CHnFwcPua/a+1/iaRSP7KaD9OneQi8QlomlNnaxO586RsuC/TyfiiAFMUuIP37e
	 LwSgyIsANJXwBmnpwICKqju8LA9G/5QXO2OUIcV9NpyHDRrnIgqh+h3SbmoPNZb1yLUr0
	 d9nS7R3DrIXDUNo28CHKJCh+VVEbuow1N3wh2xojhiEjFtd45EkG35//scjErmf0j0X0V
	 eKXiqoMizmibga4xvBMnCPtPIoD2W2Vbs5pe1ilvU1N0UdDEcHmuIo7Pxe4w4jxEg1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="iDlS/tNR";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05D2606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 19:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iDlS/tNR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so69150565e9.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659040; x=1799263840; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=iDlS/tNRFNftyxxHwLW/LH0jcXygIY/NoNGoRf9L+kMZZDZm89hCRYoioYukqwIcun
         Fb76ebwbw3rjOnROUPqiOCpTpS7DSsL1y2gQLRC5ToDeu5GV9aHSUvMAWfXsLlXm+b0/
         7hGTO3rokw9BT0f/4IuT4WnDgtMxWz9kxFlMPz1iqdiTce05xm9H/GDACRPR2foMOXg1
         BUCwBl4tuAN7WPie4vQBCF9b0p405YYLbHrqDFUfiRJ9IEODpMsXKD0oN3PRmxIDCRfQ
         yJkiOZrBmx2Pg5mWBScGS8HOpYBkVZkpiUVNICoc8arOvryboWpux5R/QgLZrUClc13T
         SxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659040; x=1799263840;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=iRF0sO67urzpPyQh/AA+wk5sDGe/p6xZG3SJHkqeVs8lwmBQZ/Wb+cjHJgMP+npITB
         XQOOcRotvrIqNWHq0MgCQO/2bh7iedn635DxAQhEVMo2n5XiHSxD4GGtPiVmBQGp0M5I
         UpGdWmm9ASblSoXOvxkwYNUfvRrgopYo9T9dXP2CeMU/zkTaArx60IrVm2ufe0by44RN
         i0zQaHGEdtMVICYXYxvr8a2Oxz8FXqNW6VVJD/b5XApCVmjFLctpHoRoBuEFMwlcp+E8
         ZuTMBaMtsm3DTcrs8lFVCc3nCBBD5S5lXpGoTyTxS52eEMmpO3+X/amRW25Jek9m59Pg
         +5sQ==
X-Forwarded-Encrypted: i=1; AL+hErF+4NpUXi+GnSK6aotvy/cY958Jkrv+GzCMsWt6kPLtePmihwN030V9h8zYNbJwc0SmrtdofpT07Do=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZEYVLhuGmtmytEVyTuxGQYzZ2zkoxwq4fo8mNeeHDRbXlPlKR
	US3uoYc1EtgzKeapARiYVxDI0gJ3fl0QMGmUwW+ddVEaC0yxom/EW1K2mj+F0TTgykc=
X-Gm-Gg: AZFdTZcJIDa/HdjiRIF9/Idgz3pUfYdEbiDBB+6YoiT+czXOXL9oTWmNLdbPuOHifPN
	AjQgJZMHKj5ZN9umnAbeoLOpxizgkEbE6z2uc+zMIl6FBbU0PhhTBT+CxwUaDXO45c8ZlLSz4CU
	R/7yNElqDrMzG/WYYpg5OCinWcqr5FARvuTCFQhmpUlz4Qpoza6k9L760keuyzb6mEm6yhfziQD
	n+2SwIz53jOAzgNIK764ADmUvb6obwDlnQXYgh26/JI4CMIKR8/At0e0Fau3yQ6UDkrI+ZivIUR
	gl95BiIFcuXlsBQVVq8p+isB21iyjMqpdaGrTy5gvauW0izxalgATJ4w9OUYpJ8kc+0nFE6gFqu
	BNB7lJ7iR/MuliPBpUqL3t6hPozGdDH4J3ii5NwQDb0yTzkWNEqufWpwuQ8PKDJUcDPK/4fGFhB
	jEnKmuK9wv7ix8ZcU/1Xi5xjleIDta9IemTsTCsBat/oTn92u+AXNyTa2mwBUhQWrdB9GptguDH
	GT+mBIBpio1KXaOTDS2SvWybO8R7ZiJQWFg46v9jT5Ua7Fb9xDNE+ta0vooLw6y9uUAq4I4BnN7
	TwvC7/Pahs5COqOak1MhgjCjrKQ5ZnaqdTr/LY5TUY9++e4m0dvRnWr5dtgPZcuPn5b69A==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr471661055e9.31.1798659040155;
        Wed, 30 Dec 2026 11:30:40 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm892950185e9.9.2026.12.30.11.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:30:39 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <87bj6a4vbc.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
 <87bj6a4vbc.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:30:39 +0100
Message-ID: <1j7bgqsh0g.fsf@starbuckisacylon.baylibre.com>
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

On Thu 24 Dec 2026 at 15:17, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
>> --- a/Documentation/driver-api/clk.rst
>> +++ b/Documentation/driver-api/clk.rst
>
> ...
>
>> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
>> +rate request made to it is passed unchanged to the parent if the clock
>> +has ``CLK_SET_RATE_PARENT``.
>
> Isn't this colliding with the existing definition (clk-provider.h) which
> recommends to initialize the clock rate to 0 if there is no
> .recalc_rate? Maybe this kdoc shall be updated as well.

Indeed, I think kdoc is wrong here. I'll fix it. Thanks.

>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome
