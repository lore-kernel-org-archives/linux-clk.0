Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797687898;
	b=Bj4h0JSywwgqt286WX/bh3ZxFlpsjjW0wGbjNd2S9GZ1csdqTvopsIoqPlf0uLSnTAz0
	 8rkQbskvBeCP/5hkd5NmkeEo6twtynB12P8mWcVjEpqHRHWqc1axWI4tykjNuKyzCJLLH
	 8tjBpkNVhOeJaNMwI+vOTdZ+mAeVj9XWQ/d8GwCD4g+Oh51erN/eFd0y8TFC+W44Lctc0
	 IT4czC4BI4EMFiEuFmSkp5pCO9bs8f9ScF07LcwrAbdcIDl5GUbrk7fPE4kvEYkb+jhan
	 CF4bLHOtEh32/pgkOU7wECbPIlqvA1hbqfwcSgqLHG6MIPzHjT748U0W1Ty+YyFVgLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TqTf8KqQoRxg/JRZqrAHuUXdJNFuO7Skcl6Icpr4z9k=;
	b=J3WOZz3vgOxD2sPY0+dZ79EBtk3KCAf4HIMAr5u4gabFiMWdRNE4V7D+hTCgkNSy3c0I
	 j85VqbWxseNaKPGkt88CqzuhQVoYycuKAvFa6qyU1lmn9vAlRFK5r6hcU3AfiN+5mmPOs
	 7uI82OG+jI5Ut80B9Y1Xc6hWma2ZJwOoErHW1mq4ssqO6dlX9VC9I5u04ZsAJ5FJzlDa9
	 xcOBrPqfUE6PwDTV1/yQq9rIQ7CmQP1tRrgo2CPJQ5Yg2R0SLMv9B1oKu/mb5GmBooef6
	 PFBOhqsUWh18t3spsDmV1tq5atYOVRA0TKMi0Ta3hAuaym/M0t+n5UmfuLHpQzuDKBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cF6PkQqL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F616606A333
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 13:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F616606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cF6PkQqL
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a4e434818so1390406eec.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 05:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687897; cv=none;
        d=google.com; s=arc-20260327;
        b=kQt+BXJra07PMLUp5zLOdPi9jwWWsO1u0cBEbwglUofO0TLSZFiZod3FDjy09fCuFH
         I6c1zf+pPkM0GkHrou7SdsANx2o3Dk+LpS5vgV7/4A4Gsr75inpMVZ4HnLsRmN69ETDm
         oC7l3pGvwwOXRZyRtcAI1Re+EY+ybZPTSlbUD5Vfq4WkE6bIE4r5/qg27MUtiorgMoIY
         u0kQlDzyqeIDJFIo6J0x3DnpS16W3gpTm6/uFuORPEbr/TXmY5gMmdfJs49oLEK5HSCg
         eoJY0VrhS1LX2a6m8JjL5A+q+CExzUJLeuT7c+29IriKW5Qg5HFQI3XeDj+sE9eIKbtC
         /wRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TqTf8KqQoRxg/JRZqrAHuUXdJNFuO7Skcl6Icpr4z9k=;
        fh=gvBjV2tPfoPikfNuVODoZwWvq7w1If9cYL0XvxorJk8=;
        b=bTjjpN/MWxYbft9D92Fk2w8GbdmWshVaY5GcmPfDgXgOIvJ7Krp0LwZJEik19ULvqX
         GGJD99pMoM64nzRXuZYnfCG7bOCBIKC/SZwRKCwhAy6XKq/3XMr/JgRHgK+y6zRYXAoe
         TzgvoYAARgX5H+ikr4+aIAnGxn7++u3E6qXWBkx2NezVAiJb2Dd+7SSlT2U2wNOMAM5r
         jfrUFYcZsf7oQB2Qzq1repBv/W+jXxbnvv/gJYSqTUWu8MKzk33u+PYa/4NfuF2mQnHQ
         suhSnnmO49aDDxF0DAuj3XX+6qAbdYVeG+C54c27zJcHXH+2C+GDCp+VcNfMMaFFa8Qq
         56NA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687897; x=1798292697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TqTf8KqQoRxg/JRZqrAHuUXdJNFuO7Skcl6Icpr4z9k=;
        b=cF6PkQqLQipbqacJywsRWtydjy2h39ST2gKZlbISXR53fInq3QNnASxhl6XlgURjzz
         EXsKhSHRciDXFwNvcWlAHoOotUy6LHqz+cdgKtHPQ9q6N1wGR1PBFfF8x3SmUXTVoht8
         80LkK7jKFfdFkzOwOg1jsPMlTD09rn69+ZuqiWfT7yUECZv/GT9Ctm+8WuM6OCNqHpfF
         FZ+O/zRDzPSTeYqYvicGhFiq8NOt04/YxvhBq6HMKiYrjPh1DuCga1EtqWKU3iJ6fAOC
         NiZbg6o8fwOx5L7ZI5dJNi2kHsGz99lprN2qDhGKKFaV3yKv91wLOZFEjOwrrX08pzJX
         DvDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687897; x=1798292697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TqTf8KqQoRxg/JRZqrAHuUXdJNFuO7Skcl6Icpr4z9k=;
        b=Qh3IFboGb0TC/OeWxMjagKnkTkmQxYXn5j/cLd/C75UjuguTcbBLiq4wxHST+bxXGG
         jzZqFsNayD26/TBdtwRMwtTNOx7bWY8yxHo2NBK+VSyHMOLZXPxkUv7IqgBg97xY9LdV
         rkH5++iJHDSGBlfWe8kVAAooMYbhh97MyuFMb2mDPtf6rMbFGDxbUr4CasaC/En2uOvy
         fXIhj1ZLAIX/zcP2VRCpJp8xL3yN71nmohsVoxdqFhU5LzDkdq/trBcIZCPKH83gAAUp
         /94SeQ77UypPy6gN39qyt5/kmqqPBId7G/FmicLH70I9MbZb350krpxTTGKlHFiJRYTN
         cqIQ==
X-Forwarded-Encrypted: i=1; AL+hErEK+ZHTUIIqLpc1+/7WL5kxB2fHE7C1PKhm3U9jZJ5Y5JvTVc95NLFzU8ewZ7rMpK3zPjmSSRh+QGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvhbWuckfzqM9kyG6RgEQLCG12YBCtBfYgXdAKgpmwAeQO91HO
	DCRd6m1m1Dr8DinfbGlNxTLi55cOzsk5R2rshJDPvxxL7RBszkkqdc1xiGx4LMa58rmoj99I95J
	mI+B4qhpFEIO9vBsSF9uKgWwJqKKMzSY=
X-Gm-Gg: AZFdTZeZmd/AD90GCrgqxnZxwimXRaudIu2lEGTYXxrVvzNryzoAWQEQQkQR/r9XW+e
	AUX11Sho7TKTf+yT5uaM6pzSRpfz4cOlVg9qUr0NlpZ+gRIfgqxg/Hwy2LZ40ed9ApWC5HCfByd
	qWjafiqnFHmdIpMai1dQyqT8LFUfFl54NYytcZ+As+MGETI85H3s80dSpr7umHGnX7nDaEY4TFc
	/WkMqTFjgiupOA5TntWeNjxyTPbzE872Gl/iDfYbmUprkzOoUFVUe7rxgrGZgPmywodqFC48HOM
	JjBVlXZmx8eNuGPIjsPpzkSnIU4umJX+5Jy1o8f9ur0gtXzZkFU9LaGaLuImZDsdR3HeYqWFrQ+
	XfyPIwD30n+UdKRL96+1TG9fw9C3NsVyqLhheSUGMzfXen0anevpjg581EjR4eoYiZ0R6vaX2Zs
	S9T7qTwlswMqlgOEc5YYIZs6SdpMkXLPbMoEuWxYOlHZ3afKxY9aG9f5yQfFYc/D7LtGX7e02E
X-Received: by 2002:a05:7300:4794:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-38a921e394amr4476648eec.5.1797687897091; Sat, 19 Dec 2026
 05:44:57 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-tegra114-mipi-cal-parent-v1-1-de4abf356c2f@gmail.com>
In-Reply-To: <20261219-tegra114-mipi-cal-parent-v1-1-de4abf356c2f@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 19 Dec 2026 15:44:45 +0200
X-Gm-Features: Aa3M54rtC_vv33zsGNGEfAJfODnvgKJfYgxm-qVXEppmdsxHzB7U2pKi68y1KcM
Message-ID: <CAPVz0n3+5k8YUq3x83VC7W=LDm=Oe3bb2K9q9nQL_O-BB7Uqyg@mail.gmail.com>
Subject: Re: [PATCH] clk: tegra114: Parent mipi-cal to pll_p_out3
To: azkali.limited@gmail.com
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 13:5=
9 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The MIPI calibration logic on Tegra114 runs from PLL_P_OUT3. The
> downstream kernel enables it as "mipi-cal-fixed" next to the mipi-cal
> gate. Mainline has the gate under clk_m, so nothing turns PLL_P_OUT3 on
> and the DSI calibration times out unless the bootloader left it running:
>
>   tegra-dsi 54300000.dsi: MIPI calibration failed: -110
>
> Parent the gate to pll_p_out3, the way Tegra124 has it under clk72mhz.
> Drop CLK_SET_RATE_PARENT with it, the gate has no business changing the
> rate of a PLL output that other clocks share.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> Seen on the NVIDIA SHIELD Portable (roth), where the bootloader leaves
> PLL_P_OUT3 off. With this change the calibration passes at boot and on
> every panel power up, and PLL_P_OUT3 is on only while it runs.
>
> This uncovers a clock enable leak in the MIPI calibration driver that
> keeps PLL_P_OUT3 on after the first panel power down. The fix is at
>
>   https://lore.kernel.org/r/20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c=
2@gmail.com
>
> and has no dependency on this patch.
>
> Tested on top of v7.4-rc7, build tested on linux-next.
>
> I wrote the change. The Claude AI assistant found the second clock by
> comparing with the downstream kernel, drafted this commit message and ran
> the builds and the tests on the device.
> ---
>  drivers/clk/tegra/clk-tegra114.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-teg=
ra114.c
> index 392eacf91e35..53899f2b1772 100644
> --- a/drivers/clk/tegra/clk-tegra114.c
> +++ b/drivers/clk/tegra/clk-tegra114.c
> @@ -1061,8 +1061,8 @@ static __init void tegra114_periph_clk_init(void __=
iomem *clk_base,
>                                     &emc_lock);
>         clks[TEGRA114_CLK_MC] =3D clk;
>
> -       clk =3D tegra_clk_register_periph_gate("mipi-cal", "clk_m", 0, cl=
k_base,
> -                                            CLK_SET_RATE_PARENT, 56,
> +       clk =3D tegra_clk_register_periph_gate("mipi-cal", "pll_p_out3", =
0,
> +                                            clk_base, 0, 56,
>                                              periph_clk_enb_refcnt);
>         clks[TEGRA114_CLK_MIPI_CAL] =3D clk;
>
>
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-tegra114-mipi-cal-parent-e00669271c29
>
> Best regards,
> --
> Alexandre Hamamdjian <azkali.limited@gmail.com>
>
>

NAK

Existing patch sent 30th of Sep 2026:
https://lore.kernel.org/all/20260930-b4-dalmore-fixes-mipical-clk-v1-1-0518=
be6c7979@nvidia.com/

Yet again, maybe you should consider checking LKML beforehead?
