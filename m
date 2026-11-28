Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795873134;
	b=f6awUCd0FLIbM8du3yltXJkygNyayWyxAY9OFSzr2y/uaKxQhHmcjOy8Dnth4p0EQ0QF
	 4XOqRglgVPSAKgatgFuxJT0UWQTuxmFE8O878i07gbBQfUgSQ1DDmKtf17I5RtfCZ7jK7
	 Vtj6T1j24jCbRwT58Tr2PYs2qLrB1Zq7XMiL54srBI6BWKrwtDjGu/D1BLyYCTScUf/8B
	 8m1EB7Ki9kIMXZb8gamikT3h/0xu7dllOpg1XRpUG6znFxH9hnZA8CsEEU04x07HBJLvT
	 u/5LavpGCcV8nGoz9b9Xhh7QeplRt1VssKVdjESFDtcHCnJFjQC+MJEyKa8vtd/hJvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795873134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dCmAGX2Omd/g9y7jDZCpeWTJ9I+W1z7gL0oCYL7gw10=;
	b=WiW/e34T2uFceTcfLfYTLUnvBxBTFfhZ9ddRb51P1azsO45OZ/8WY6ts192g5JXya8y3
	 Qtz8kbNY94dPzs1A2Qbq0bQvoCDw4F30MYxPowcOlAmulIDGNJ+97PHDpud/3OqXIsXw+
	 uN+ixF13Ml1JzPt9BcnyCqP1NR43504Hi7jNFHLmJUFD6Ujcy4h7xwwPnEfKAk3OxNzfC
	 E5MqoOOV4hWdY0aC32xwh9SJ1V8tQwc9bx6VkSr+anxwjVq2Pct3Iyo/4bY9q0qn1GCfa
	 Ue/hvz7GSt4U9UCq4e4f2ANV9f7ve9c8DSe5Cpg958gSktHF6u9dA5TFKrghPVsSpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTyeE1UY;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016A4606A31C
	for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 13:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016A4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTyeE1UY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14a204305so6013277e87.3
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 05:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795873132; x=1796477932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCmAGX2Omd/g9y7jDZCpeWTJ9I+W1z7gL0oCYL7gw10=;
        b=wTyeE1UYXKFFlRlLAUJLkr9C9/Brmuh5IhKjiX+lPzzs+/9twKhj5S3a4LKPpGRO1R
         Z2KoeptxVlTXvErSql4Wy15JF/SLVpFMKE3Tj9EUe6EQhCTaBdAZKXYuA6NVcvs/TPa0
         Qonbh/BnIA+78Piovo5I7+tHAke7nbjedz8z0p8bN8hdosjDNMQR9HylVUq+qa6g9rxE
         hp2CX8u+SswX1VCZhDsVuBkYmC5Sh4ktO4nsAWbzXUuBQKmjxmqnJHPn5cEQB9AlR/ZP
         vDK9sEvN9TUdDS84TIyfSlMdsXwGKBS2IG8Jh7QSnZPqoFUCIk77zqz4WPa+L0yWaCgr
         0XBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795873132; x=1796477932;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dCmAGX2Omd/g9y7jDZCpeWTJ9I+W1z7gL0oCYL7gw10=;
        b=CcQDc1/VW6ta5sLuq/MOppfuzGScqwdCVwG83eBrtSRXS4kDkFqZUiNpaRcMH4wdbF
         y2W5KOdoYxKIfq8TvD+kjMQ37CIJ9g7U4/Uz6uhm4qEZIDf8KeZMcJZPuptV0bap61S+
         GxSGqqVKbo9aLSLrB2wPqVGKck40iAnFiCI/O7Apdi8W2llWzoqsd0tEItuX8F0xlV6t
         00kfnxjU/XCAXYLYt6QTws3aS28ZnLzfNijmJ03huCp2nIL3h2CpI3F9TdO+hQqEbDkM
         V17GSRCCVaZNxnE1+1OJ/kuKot/cAo3+vbWRYJHdQQLRIZKQpczQW7z/WyoRZRetRVgA
         OVEg==
X-Forwarded-Encrypted: i=1; AL+hErFlkpLIMAYA+nHw7Li3keCpnZjh4J/WMpIy1a3MSHh9K25sKCEdMmSqIW77f2PguWXjYCDHLB0vIJc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+mQt2z6dS5KZgxVl2cUB+ktbWlUsFYq152HLat9NlcMBa0g6F
	iMzgBAJdF0aeAYH3888+cQobDTj2b1JXK3J03JZzZ0Hh3bNDK1qK+W+Y
X-Gm-Gg: AZFdTZdzIzikIE1F9mId0atOlGMHHZiy4or38foH90PEXjnNPyxeB3PCdip4QW2lk3Y
	4RlrcdMjVpNT643wrp3qrjE76Cf1dHDk2OawbaBSfbI3CmIWeXruvnq/Kvg3NVUJZ0lihfbMKSJ
	Iin4xdisIvJEdzBEuo4YaNu08cR/uKoGuKqbJMHmV4wDdyQWlGD1O9FfxDMmWb10dbF9zzfnDbR
	SoVEflDN9DgrnK71MKRKWY1uQaVWPDhSUiOivSDPYfK9brjVCbgCLHJySDnOEGrYGyIYUW6VppF
	QMh7yEtpQXgbaAeBEFokr4pyRDQjQTCnCZQvoRz3SDx1RrJrlAjRc+RuKnb1yUUphqI9enZmMxb
	B+VQhoJF2D9qpAW/xBKFqINxIRf96oadKXoxFXya6yXqvJjrfdzCom+TSJ5nNixfptLZeN27KkF
	YDyCCIw+5m8b2UQVz0H34Wgj2N01tLBeZFQTLX8/CkOU+mlNKYSnpy/VUJ6Ymr6tr803RZGN46R
	6OpJTS+ZYtpIUKRgzsvthZTmI4SiYtMnIDVDBgqfnD5pskwmJ+nGIMu5DRW/W594qlvp5K1wZP4
	aRH2km1rqxmTPl/uzdc0EJz6DKr4E5HtheGyrGdZKZks
X-Received: by 2002:a05:6512:3b89:b0:5c3:3dfd:c4e8 with SMTP id 2adb3069b0e04-5c33dfdc807mr1617419e87.2.1795873131953;
        Sat, 28 Nov 2026 05:38:51 -0800 (PST)
Received: from [10.127.127.83] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8b82sm6968991e87.16.2026.11.28.05.38.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 05:38:50 -0800 (PST)
Message-ID: <2528005e-67b5-4e23-a357-fbf853c2ff38@gmail.com>
Date: Sat, 28 Nov 2026 17:38:44 +0400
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
Subject: Re: [PATCH 10/12] clk: samsung: exynos8895: Terminate PLL rate tables
 with sentinels
To: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Takashi Sakamoto <o-takashi@sakamocchi.jp>,
 Danilo Krummrich <dakr@kernel.org>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261127180416.3277544-1-lee@kernel.org>
 <20261127180416.3277544-11-lee@kernel.org>
Content-Language: en-US
From: ivaylo ivanov <ivo.ivanov.ivanov1@gmail.com>
In-Reply-To: <20261127180416.3277544-11-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 22:03, Lee Jones wrote:
> _samsung_clk_register_pll() sizes each PLL rate table by scanning until
> it encounters an entry with .rate == 0, then copies the counted entries
> into pll->rate_table.  However, pll_shared0_rate_table,
> pll_shared1_rate_table, pll_shared2_rate_table, pll_shared3_rate_table,
> and pll_shared4_rate_table all omit a terminating zero sentinel, causing
> out-of-bounds reads into adjacent read-only data and populating
> pll->rate_table with bogus entries.
>
> Append a sentinel entry to each of the 5 PLL rate tables.
>
> Fixes: 9174fac3b302 ("clk: samsung: Introduce Exynos8895 clock driver")

Looks good to me. Thanks, nice catch!

Reviewed-by: Ivaylo Ivanov <ivo.ivanov.ivanov1@gmail.com>

> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>   drivers/clk/samsung/clk-exynos8895.c | 5 +++++
>   1 file changed, 5 insertions(+)
>
> diff --git a/drivers/clk/samsung/clk-exynos8895.c b/drivers/clk/samsung/clk-exynos8895.c
> index 259481c4276e..daf337f47e4f 100644
> --- a/drivers/clk/samsung/clk-exynos8895.c
> +++ b/drivers/clk/samsung/clk-exynos8895.c
> @@ -478,22 +478,27 @@ static const unsigned long top_clk_regs[] __initconst = {
>   
>   static const struct samsung_pll_rate_table pll_shared0_rate_table[] __initconst = {
>   	PLL_35XX_RATE(26 * MHZ, 2132000000U, 328, 4, 0),
> +	{ /* sentinel */ }
>   };
>   

...

Best regards,
Ivaylo
