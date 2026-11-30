Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033448;
	b=Zy+25+9o6wEwP20Eduno3WoYObUrg+xQZnoynMBXtuPccM/tgotcl5d0nwr6uQnyXazs
	 KAonC+KEXK+jL2ANYH2eQMyxfMzwkX7Wj2notZDVzr1llRqtkvWXhh3GuJ313RZi9RR3k
	 h6d9hpBnaRxpl2lV5TiWMmTVum7ArjdmipmycBqCf/vf0uuAOTLascw2HtUgBKXzM/tG8
	 HaWHn4OC3CCufPqz9YyB90sCj6aKR9LfMW6jKuLT3AK+tFybF+4fJYu5UgBu1zvdZWtDP
	 q+9Yc5hgVDmAw/el1z0gmB1kqLvAZbyAZYeHstTvT3ZYSOYgkyZc7wtXx4nhttadxqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
	b=fPWpF0wPGsS6XRHnvgjE8kKMy/hKz7HmdIBr0wYpg9H1FxH2uNiRSb3RhHrIs2G4DCNU
	 +2s3SaSm8RfCxu0uFTsrAhjrOyDk367X7CHjEXv/2d15vHAp3AYzzuAnD2u2nBU5tqwey
	 DShF2mx15ErEhmrHI9nKbeFNMoSiOu9UCyGNNp6//s7WuoTF+z2m/yhn3qFz6MjQEc8B3
	 rBot1ixEdCLGrMRQS6tN/G8cgTGg2FMZ0DeIXQFVd47D3qiqhbx4cIvtEiUCyrYg8yqS5
	 Xnl6N6xntKnXWDrNeQFpKLijQ70fnRWzqidKRx6kydtImShOmSAI5JMrrZlr0QW4Tbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XkDytMZ7;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57476606A320
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57476606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XkDytMZ7
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so11657266a12.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 02:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796033446; x=1796638246; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
        b=XkDytMZ7sBZsvSc9mjlh3Z+pINjYoIGzEXXeBl1cUwO0aJbE194+DPEcDhvAhiLsJM
         VsT+EzHndAj84Rd3M0zfwtX3uN/+U/396jHBHBdyAAy3ZuYC56eCzhLIqzajpj4SWrAt
         taAMtOuagxE+JsW+6JT/BbK+MIJlOwC8ny6sOb3UcOs+56gz9zTcp7QiqMa586rrNJdS
         k68Kx70qt2diLvLxVSpYU+Nssd82gTZq2wMdUJ8g/aiUidFBMK/GiV8N3gJ/hUhYdqQ3
         XubBZT+9AtCjSfQTz1NBMGvZ9NtZ23pEsBd9aQgtdr7hhS6NAXwuc+rkY5IXGRztqNCW
         ozYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033446; x=1796638246;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
        b=hiHgNWE2rsLLMrElziNVDf7BGGpGqm46tLrmEvLJNenPuVBCAxNHJ2cZrJBib8jGSA
         8tplwJ22WeoPGneo9lgnF3QeQLS9UeMrhqUUoo1KFlC28t5KfSbyIg2cGZ5z9LO7cVjy
         y42o4fdTqd8ovXfAHT02+EqdgPgzS12+SFKLO2sPIJxItFG6x2/x8SWcXrFS7T9trwx9
         of1E+//9O3GU/mMtbtv37X+SyKAge7V/EJsjFNVDwtmcDP4Il0kSZGuuZuLGl1TGtw5f
         hB65G6SuujJ1c2kIZBjk44U+w+szupLjF006xeKqTN/OCf5xTDEV+PvkviSEobtS5Ep5
         03bw==
X-Forwarded-Encrypted: i=1; AL+hErHearEvoLM4y63q6yEDt/AbfWf3P0/O3ALQ2z4Bm1X+Sm2AvAuyZPYaEXhkXCrCApu1yU/jBgRldOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8o13k/TgOdrREA711ZGlFoLhXz9Wzk9IJOdTCNZ8aBkn0G/L6A
	YrxtxCDNUo7ULRV1dfi0nsvFMnY5trMcvZrxGSz5CEVJzUC665ZPyzO0BrzGOtnQ//0=
X-Gm-Gg: AZFdTZfyXLJyg/U5P1e4oQaade/pizdpgGEfe+KndC+TEqZM8U59iNZLg+LEVK4gvYr
	XusfNUbR95NDU/dmeP18Euq2euWcfhGd4CcFGWJj5qMfmm4tf2XfdE9z4dgrRc1IqtcAjHyDfqQ
	cFr77NECiwbez+5SIgUtBHbH0VDM0Nlx0x33G1hTgs2C4LB/C8Twai+B364iUvRgIaV08W62OsX
	i2LdQovRyNoOsNuNOzw1kcEJC/y/CXUvg3KAs/Qk4jHwP2B8orAqBwulkgQQmp8+KMya7aq4lNO
	rxZzkIJuymh38tiIslNPEMxXYVCvzscREIbp7YrQnHMEXeO3MGU0Wc3Hpl7/UJPwZ+y+dBQQBH8
	ogUwAonoyVDN4tF1m1ar3ETtWe2IXMDc/c5ltOrOAylpCpn7AaV6sK9LV7Ka6fud6a8s2jS8LJB
	iZ1b6SfATgnu4Dx6Qk7dzdqgeMyl2HATuCd8MGTBCO9US46WIVcbvOTlaIn+7rK39mNWSedz4ta
	COD3eaurin45gs6l2hTE2OGvZ1OABKwn14olv2mtgc/koDjnDV/p4KMO6WOFoglAWTsJg66MNlY
	YtYTJqUV/QzfPGS0OpjlbYsLAL4RsvrBohSmIlPkx2ppCiefKw==
X-Received: by 2002:aa7:c0d0:0:b0:6ba:144f:ae43 with SMTP id 4fb4d7f45d1cf-6ba37c7b138mr17720521a12.6.1796033445763;
        Mon, 30 Nov 2026 02:10:45 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc252f10f5sm425a12.24.2026.11.30.02.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:10:45 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
From: Jerome Brunet <jbrunet@baylibre.com>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Tomer Maimon <tmaimon77@gmail.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>, 
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130090802.714600-1-william@wkennington.com>
References: <20261130090802.714600-1-william@wkennington.com>
Date: Mon, 30 Nov 2026 11:10:44 +0100
Message-Id: <179603344431.3767986.8615044740354238245.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=799; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=W41nkT0FTcjCA0nVBKkI769hpB+FeOX7VazBJcp3gJ0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNm83kuW/eA89ll0wvwMmV+nXvZe1kg817HgHLueCbdmy
 Ny+yWdrOkpZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjARC05GhmexJ36fy/BoL1RY
 f6Ty/3fhYHWPSv5CrglOr+Mt9sjJ6zIy3Kh7Xvotr2y/j7b9JVlPLZM5AToyTJzFe6N3dNzkzXL
 gAQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-11-30 09:08 +0000, William A. Kennington III wrote:
> From: Tomer Maimon <tmaimon77@gmail.com>
> 
> The NPCM7xx clock dividers are programmed by the boot firmware. The
> driver registers them as ordinary dividers, so a consumer that calls
> clk_set_rate() reprograms them.
> 
> Register the dividers with CLK_DIVIDER_READ_ONLY, so that the kernel
> keeps what the firmware has set up. clk-npcm8xx already registers most
> of its dividers this way. The SPI3 divider stays writable.

You are explaining what you are doing, not really why you are doing it.
You've got a boot firmware that gives an initial state. This is fairly
usual and we don't lock all the clock controllers down based ont that.

Why should the kernel be unable to to touch these clocks now ?

-- 
Jerome

