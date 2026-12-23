Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009948;
	b=RyvVgavAbkGxkS6KBUssw7T6EnO+JF9FXHUwcgPiXSZU3Q/WUwLX2nwYNUOuiqzun2WU
	 QoXdvnJzTPIzrZPusXiSrS4mVKEKP7EpEXcGTHc9okQJMi3I0Z1MkNSySH++/5VKt66Vp
	 dvPCMux6arFIshwCqBCqGUXP3+U8mh8VxQn1Hg72LzNr9B02tHWUWNjHDuVZGFQT+7W7v
	 ekQlPneAYDDNauHom78rzJ0YqhqTaTzR2L+ypU1+dl7OKdj8nIRGiIEQl5AU3X6sk7VAy
	 ZA4Ub5/iJXXVkLNhWM+aAavVw9Thbxju5uAv7BUZZoeTwYBEeBNUhO6E/sPTzDLKE9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hQ4mqLaABNetpyW0I5LITkqIuEjjo9V8RbYDhYtBgmo=;
	b=Zf5SPGHDTBZAD9lMZ5RvWfRjlzvJo2/wbMMktRhw8+47tnMzaxbXcPWC2j3E9E4Z0OgA
	 9cbGMhm/B9pOPP3RjD+k9qE3/yQ72WM8Ppd/Fr5kfCV5NCd8+FK6u3QoPbq4TIybrK2F1
	 6hSZKEeWDKt+HGseVSXHOZxe7XXJiyExJWfs83ChdsrhjVM4W4f0CHO/e8O7pIYs6DXrF
	 AZyoqrnUqenQGTUyq1fV1jP15zng4qtCoM8EHlRwuIoafscEzRGkvwN25Ie6+OXh99dDq
	 BT8OprggV0ZXYPyz62gCFtz/8TLlYYp7iHOypVu5MepTo5qhZYILkivNOpKJ1lEmrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=PCA0Hcaf;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A6D606A333
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 07:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A6D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=PCA0Hcaf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so11401095e9.2
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 23:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798009946; x=1798614746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQ4mqLaABNetpyW0I5LITkqIuEjjo9V8RbYDhYtBgmo=;
        b=PCA0HcafMl1tGqs9nE5zqAJ/rDW/i6QtgrI5/82FgUl2Jl8Zbawu9HYw+GcqxGUsRg
         jYL/XKPIwYRvzCSp8PVE2N+WDI9IPy5rbZiNsixHsItZnhLBOKYE459BzcD4aaVGAxfG
         IL6WiVzNnSZrcEdrmECFWX0xiaDtIWL4+gMY+14dSDBp51kxDFRLskonVJNqHIdpOjcS
         Ek73d9mrxAFT8qe2os0dBjjwYu6el8bt6MIPrRDf/O/G2HtnS3N6zV3e8i/VfYUXY7KN
         EiDIKtY6IeDJL4uyu/RWSGkNt/qqddFzswAUItimDPXB+DpsfZD6xzYpHheivYYK4KzV
         XOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009946; x=1798614746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQ4mqLaABNetpyW0I5LITkqIuEjjo9V8RbYDhYtBgmo=;
        b=nZzsCjIZMGCo65580gB8pBDud3X5SeFTRv3ewjNWjcg6C8BwxBnuFLS8fU1Je3yEsH
         UVf5/cP6z1bweuZVT8e9LoUunQ3U+0MLQ5Zty1jUr9+3IYdvvmgBWJY6THc5STe58PiT
         Y3W5SKbyy8C9aV8XJPnNyVIFOONhZKE2OCy5RKZpx37knFerzFnlQeaaliP+uiWJU2fD
         WR2pUnWPF7T41fJvlaIO/3YYBhb6KCAp6KxX9rEnipTQwKwT6dH4fv//bV4UDtQ8i8XA
         UAv/YKQA9jy49c91hxc1p6EfUoHqIgh5H3EYWYIRXa0qd3TOZq7YO/VtbOZKkTeXaHLk
         7O0Q==
X-Forwarded-Encrypted: i=1; AL+hErHZl6+7p2gfzEldKzgvtpuhFavV7khQDp3rG2kHSYERnm5o+bWCVdrNJQFqjok0NMrLGz3gZesG29E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgpkLZpRgS+QG50KcquKWmi1dcw1uD0Z7xICqPme3Je1omftBR
	Dk8z05BUhMGO0xESdSZ7yFYCKsEn8nf5B+1iy4VGDbYqjzP8PnvnLAjc6ay7MODw9lk=
X-Gm-Gg: AZFdTZf48Bv5DWNsOdk77Q2Wq4qWJiU2E+HgsJCaUmDl+lMY5odm4kFWJ4/NZD1GnL+
	YukZZ2bcYR3YIjo1pEfMTLV5O3ZJ1361TmqtjX0BPZcrutjL6pmKdVr+0OEW27HSVvaZxQ+hU8D
	Wz6Vq5YS9urCMFz8t8LuqfExDWdTsB9vS+yLwgt7ydQ3aqZsBeKe0UCTepGHZozZtfienIV9XKv
	LCYvDOKyCrtQX7LUf8Dwz+DrHmVkkm59pYC+VTPVKvKPGGGxETOB5sOPIiS9p8hG0aqCj4SkQsN
	a6gMrKwfSkGBbFvaA1JCzOHm9s4xjpMFvhufK3lGtvVCE1IFcuLMALp5JExK7htk1KSJOKh0bG7
	O9OxK3jqQdfbVZy9fXE27It8P5BbnzjHrqymi1OpStYW5NM9SMcihVecsn+A63w2rrANtfALbI/
	yo8KA2Ul3MKE2jZzrnVYkg+aRjoOcVEtj7SN1nyshhIzFLYMlQAZc6mto23npMQzFfIelqEkvly
	yna4vBVQ/ipDaTTw+hBUg2o/nsLU7ny4PygD9/mhOtfLYDltB6WaKKoT2Jm1fgXJy8qndXhZP/p
	o/xPd7H9BlwrZR6Hg70ZjWKBLeiRSz7ezGt/EN7k629bveLbEtVBdpwXvw==
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr77753375e9.9.1798009946172;
        Tue, 22 Dec 2026 23:12:26 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm290003725e9.15.2026.12.22.23.12.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 23:12:25 -0800 (PST)
Message-ID: <d32245ba-c83d-4bf1-9c9a-b126cec301c9@tuxon.dev>
Date: Wed, 23 Dec 2026 09:12:24 +0200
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
Subject: Re: [PATCH v2 0/2] clk: renesas: rzg2l-cpg: MSTOP adjustments
To: Claudiu Beznea <claudiu.beznea@kernel.org>, geert+renesas@glider.be,
 sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
References: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

Gentle ping.

A PCIe fix [1] also depends on patch 1/2 from this series now.

Thank you,
Claudiu

[1] https://lore.kernel.org/all/sashiko-outbox-257430@kernel.org


On 12/4/26 11:45, Claudiu Beznea wrote:
> From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> 
> Hi,
> 
> This series adds two patches for the RZ/G2L CPG driver:
> - patch 1/2 fixes the MSTOP state restore when resuming
> - patch 2/2 skips restoring the MSTOP and reset settings when resuming
>    from a suspend that did not go through the firmware (e.g. s2idle),
>    as the CPG state is preserved in that case
> 
> Please let me know your feedback.
> 
> Thank you,
> Claudiu
> 
> Changes in v2:
> - added patch "clk: renesas: rzg2l-cpg: Do not set MSTOP to standby on
>    resume if in use"
> - adjusted the description for patch 2/2
> 
> Claudiu Beznea (2):
>    clk: renesas: rzg2l-cpg: Do not set MSTOP to standby on resume if in
>      use
>    clk: renesas: rzg2l-cpg: Skip resets and MSTOP restore on s2idle
>      resume
> 
>   drivers/clk/renesas/rzg2l-cpg.c | 12 +++++++++---
>   1 file changed, 9 insertions(+), 3 deletions(-)
> 

