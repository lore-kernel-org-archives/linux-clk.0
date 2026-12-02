Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251228;
	b=kYmAUkhN6xrc79cngY73ys+mlqxjwq/GHURqMMxklCcmSb9uukrvsBb9Yc9fSzehqwJW
	 e62nKqXdgLQosG0b4vgtg/I4pyUk9qtWGbOF17qygVHqdRZwrE6cGDHsBJ2qkJNXoO69o
	 R+53Zjm+Otky8y3i7izjaQ1DSYaghkyZou+YaRyiuvdUi+29xhNKw1DWeYNpSjXluqFUg
	 IS7BprJ6JUG+zyVpHyb2jJXn8UrQvZ6tikNwe31zBpJMFAvI/lhUzc5gAIo6fZ/gsic3M
	 AsEwelf4k1o82zMGVPkwEBPkO2to+pzmTUFdXfX7Shn2qBwQg8+nLZsAR1wToH/MDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
	b=A6MXqNgj4ltsrWq0hg/6qtiALhGNfxH3aKVk7/c/b7YPTg48QNSDul+3jUeYcqtA+LKj
	 N791OvleHaJg58B54M/VPz0JoUDbcnHIj35AD0GjwRxc65ss9RRis5nB/XrFcejbjgg9C
	 RBUBPtTDyUqDfxxJYSjbOtuLgci1n2eqnO6ZQwbmj2FmEc6MD+FvtGvshxjIlVEQwF/AQ
	 fwoJTA34IXKzNusN/ymInooUQiuInjU6U4FEDZh5NwW3Nj0dEsYZtydC+ZHrNuksUdPaJ
	 WKkZZ3JOCPXmIIBeWR7xRZLaOXFQo5llzmT8b57FNe2EvdXXKakHwjHx7lSsSB5IopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXswzSS9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4251D606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 22:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4251D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXswzSS9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso10569599f8f.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 14:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251227; x=1796856027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=sXswzSS9DN2CjxKM/UvARkUJVbOdIDWs3g8UsXopzaAVbe0AfocYdXpSy9U8JNmlL5
         8JgpGEUBo2u36Dcu3b+KLII2Uqm/knYnxM139UKLAPOmlPY1xvFAITNZlcStboVvidRJ
         O7pwDvxZjUHENobT92/SaHfbYqgdNHFHUlDxbjYDzuAC5wTdt9luQEB1SwxaZMtQ86Nj
         aOPxFqWB2CnKOb9eSR6nlEPNYrxvvsVx/ndV+JyrDxEihgaN3Z6932OpXyU8614hQmNe
         HDAY6v8v22WsaRMFbkCaTJcR5jV/MhI0OM6XyxESFjejQHtNRJ0wuFYLY9Q5FDqyv9Ds
         u8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251227; x=1796856027;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=y5LLeCbl27jqdBaySgQjhyDrYxwIe7oy90IkANIlJpek6l3/XBSt1EvurSWWboKsIn
         72fRsEJ26u8DNFfmogWl3bNeuVLMCPwmMCHE0yoF6hSAO/g8tQ3B256Y+3fSSJ2b8tet
         BZ6LJk/B4OtGptB/UEhUFl+/2iv60KB1DEvB6h5H1EIzSuE9wJLZ1epj+3+4yqjB/9mC
         RQArVH3xBAsVTWFRdy8rqhH+rSLVB07QwOttQRstEp8ZLbfm8AjIVrPPzj67N1lQQxK8
         GJvw2f65+BdgSguFEOc0F46n7KaBEgl4nXkkuXjG4hdMueZxzfiKH5sJkT1u2Urr6u2N
         ZbWQ==
X-Forwarded-Encrypted: i=1; AL+hErHA9VA4bKmKdDoADFOFEC4vW/fUMHRNJLByPqvOnWK/q6DqbAJkm7WcOONV7cBhURN9xb7l10y4ZYg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jYNtBqPhQDJROyajPPFREJ9CFNqUsWDvUrEbxAX3D7oDQ/nBV
	r+cMvpRugISeyZLuQxik/7yFvtlBp6nK2AeIVMeaQqPDr9xGYMQGWdzB
X-Gm-Gg: AZFdTZfhwnEs28JBHReb4ReW+Mz4bj4FdFjwfA4xKIyGYdoNgT00FyBcpKDpYpZ6nat
	7TIsfNIxvMBO4BJmIpPwaNhewwu7m7q+GzX5Sqp0aTBMaM0o1gpmsuBMV+vW0abiRAd8hIM9a9q
	GkghJiW1QZOKoVJVkXc5BeT9MSHF8p0ddG4PqguQX5YYGDX2OM7Zri7nmGbxJ0avKn64DARDz2x
	P3e4m3w6KUmJAQp72gROT+TUATmxl/1fhJ9YatcnTXU7DuyATxHVsVlDHhTXoGq9murNJyDPT+q
	BdurQGmRAU73sESGgjS+cEU827wexBY5mF+MTgx5D5N+wfRFoQABSJfWbDPRNWF3rWn4uHwN+Zb
	9Zg8HLxFbshGrG6JE4+Up48t+KO8dYlyP3wFz0Jg2sLwbQYqM+XG+sypXgRqcHgCveV3Cj6wxGk
	1uPkT3c4Se3OFXfAtndX7mLEeZ75+WP6H9Bkknp54nGbqN+ycXA2dwO/NpRk4LXAAMxHx+rw83x
	q4e0K6kLhyqpUeGWsYwbG+6daKpptzZB0odvCrzUH2GyINfmto7Kkf/4FJjxXiYok99ypmEkA0r
	2RcvuKX1Ri0fbd2XKBkAXMXx+mZc5f/dE3/Qp3qFlydxIUDXVZpZJwkzq2h5esP9
X-Received: by 2002:a05:600c:3509:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bb88814d16mr852652075e9.21.1796251226530;
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm23486525e9.0.2026.12.02.14.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Date: Wed, 2 Dec 2026 22:40:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, Maxime Ripard <mripard@kernel.org>,
 Frank Oltmanns <frank@oltmanns.dev>, linux-clk@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate
 divisions
Message-ID: <20261202224025.07df2dd1@pumpkin>
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 18 Nov 2026 17:22:37 +0100
Romain TISSERAND <romain.tisserand@gmail.com> wrote:

> ccu_nkm_calc_rate() and ccu_nkm_calc_parent_rate() divide their 64-bit
> products by an unsigned long (m, n * k) with do_div(), whose divisor is
> 32 bits: on 64-bit it would be truncated. The N, K and M factors keep
> it far below 2^32, so the results do not change, but use div64_ul(),
> which takes an unsigned long divisor, as coccinelle suggests. On 32-bit
> it is the same do_div() as before.

Exactly when does the truncation happen?
That is what actual values cause a truncation?
And if there is one, why does it only happen on 64bit.

David

> 
> Fixes: e9d9dae0d248 ("clk: sunxi-ng: nkm: avoid 32-bit overflow in rate calculations")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202611151822.QXTOs54d-lkp@intel.com/
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
> Notes:
> - Follow-up to e9d9dae0d248 in sunxi/clk-for-7.5, for the coccinelle
>   report of the kernel test robot (do_div() with an unsigned long
>   divisor); squash it into that commit if you prefer.
> - No functional change: m and n * k stay far below 2^32 for every NKM
>   clock, so do_div() never saw a truncated divisor.
> - Testing: built with W=1 for arm (multi_v7_defconfig with the A31 and
>   A33 CCUs) and arm64 (defconfig), no warnings; on arm the divisions
>   still go through __do_div64 (no __aeabi_uldivmod). Not run on
>   hardware: the generated code for the rates the hardware uses is the
>   same division as before.
> - Tool disclosure: prepared with Claude Opus 5.5 (Anthropic) as a coding
>   assistant, from the robot report; I reviewed and understand the change.
> 
>  drivers/clk/sunxi-ng/ccu_nkm.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/clk/sunxi-ng/ccu_nkm.c b/drivers/clk/sunxi-ng/ccu_nkm.c
> index e5a8f22d50f5..a11d51dd0f2a 100644
> --- a/drivers/clk/sunxi-ng/ccu_nkm.c
> +++ b/drivers/clk/sunxi-ng/ccu_nkm.c
> @@ -35,9 +35,8 @@ static unsigned long ccu_nkm_calc_rate(unsigned long parent,
>  				       unsigned long n, unsigned long k,
>  				       unsigned long m)
>  {
> -	u64 rate = (u64)parent * n * k;
> +	u64 rate = div64_ul((u64)parent * n * k, m);
>  
> -	do_div(rate, m);
>  	return min_t(u64, rate, ULONG_MAX);
>  }
>  
> @@ -45,9 +44,8 @@ static unsigned long ccu_nkm_calc_parent_rate(unsigned long rate,
>  					      unsigned long n, unsigned long k,
>  					      unsigned long m)
>  {
> -	u64 parent = (u64)rate * m;
> +	u64 parent = div64_ul((u64)rate * m, n * k);
>  
> -	do_div(parent, n * k);
>  	return min_t(u64, parent, ULONG_MAX);
>  }
>  
> 
> base-commit: 3f8438336a3b340ffbda9e89480630436423782d

