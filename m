Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081100;
	b=UitEjALzkFOBI4Zr7K0rhvdkjeJTa0UPTWiUx31u3ORZP8/1u1/6CTbvBKBBDp3sRy7B
	 ritobt9gWBuQ0Vy4J50dAgfA/par8R0iWKs97LFhXrEgKgU8eicbZyXgfkyZtV4yz1tEI
	 +uUaFuVCXHNrhtdB9rs7ksimx7b7nXZvvVOAX23cs9gP0qOWiPCY5qYBtzJNUlIwZ3mBi
	 bdOiuvbYv5VVagOfabtYQqiP3au/UNfmv/jmrfwDvkEFWuyuqU5mF8XzJuLzW+f8zUoxP
	 NwaPTOkD9nXxjp8ooFN98LyccuWEO65j8FJPL1Nz40FtG1Mxai9HPzzxQAgHUzGjYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i4zVi2iWVkwYof1omWLsuinMSbl3Fsl+WnvTemiOpZ8=;
	b=XImnuEka6dOTK9YJEmE32JogoqJCGuD04cLy+/d1xtGG6ht4NXwib8JW+YD+jq9Sg+j5
	 W5z0uhHHt2yNf0PvHp8vybxEXucGWXKDXDEWhbF02/NU3DCjC9boM9mHJk0fHdyxqlkYM
	 3C3QifsiEZJ9s13be8uRziK5Lhnj8s95ilru98y/9DNGT35zOfUuyvIugVe8liXVUnhnj
	 QQR/6Sj+8aT7osbj9YcJQhHrkuoBVaK/epLd5QZv2SVlIaBN7ZyyzNDZFqVyHETm/S/F9
	 eEGln35NqYzgvODXQjCfUlMKAQTz+IIcTaVznZgJ+pK1zVFQbkhH+TSsPeJZrZSxg7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Un+oCtBF;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D19606A31F
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 02:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Un+oCtBF
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aa3so341004466b.3
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 18:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798081097; x=1798685897; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4zVi2iWVkwYof1omWLsuinMSbl3Fsl+WnvTemiOpZ8=;
        b=Un+oCtBFTRwfTtnraPHJCB3/Ti1LsOvFcVYwKO+uSqyUAaR7lTJNy2rqHBWm5Zo/uj
         S6Qz/EYmfLxmlFSChv+nKISWPqcL4Hz0tlofLuraTQPci+T1/8Xr9kpq32ExfeOerIcc
         JjBIhvkJAovN3OhtNBHi/Fl8842+XRPD1UHCo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081097; x=1798685897;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i4zVi2iWVkwYof1omWLsuinMSbl3Fsl+WnvTemiOpZ8=;
        b=0uklxrsgjYysPm0+shOxkQaeoICInD5x7s++trIp7pbHVAEdvMTBM29nMXqsCJDJZA
         ZaNKWwyO818TlJwRD2AH8NPgItI0i9A498RAxfxy6SDrUgTDmktlJDKVgHybJWA1qzwr
         ee1XKrQ+lx2NDK6VryTTL1LFpHqOGspnBiYmEckdoHwVSPTelPNc5tGoyVgbRMApasPI
         cVc/jW7rfgHM1QD0GahSfCg+VaVh6+if7rHzEA2eCkpZLlE29Sf2QhzkQE7GlicZxJ1f
         XBxERZAOuYeTfjW3yJczqlxLyyj6tGaAKgjeMKP77VuHdpsW9ofZ+ID0IFb9Z9i+Ig0G
         NmbQ==
X-Forwarded-Encrypted: i=1; AL+hErEm6mXCwAbx3jUJKPmRSA6yGUygORHz/Rf5Dec/2qg57jZrQEmPrZP16XIfsH8Stkn+6C1oXES9aBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDoqhIEZ4SURks1xOyC6WS2EcufXXRLyHZgFM7UY+xECCBiF0Z
	zKrvr2E+pLdRc3jcfycCTuP3U7I4dTpCXLLJjCcmqtfwIR6nL0bjI6zv4mDvyJ9lSxeMJDhrO0G
	u/7ZxwY0=
X-Gm-Gg: AZFdTZeIrUINysfhRgAnKM55souk3fPvtsd6kldIfyrQt3N1T0zNB9VK1Lke6zsU+MD
	IGCiyR9HljMLXV0FCWog2VsLnqjwXRcAQwFE7v0MTY3ViVcwH8dvSAHCrXb9o1yWH2QQRiIxjOc
	ZzFVLGl29v+3gLGdhRn0wfi4rs7Zvf+GfqtlxCh9S40PKamiwYDjTutsGBp/WbUIUQHjzLxlIYo
	QSRNvIbmHsX1k5H4VwXt91SwGNSE5wav4o0AChDqfVFL6vI4moX3xi6/SWSWVEzYyD4VhWLCXAN
	7D1GkkoKCksyA4Ghj1C4+YqzZBa3dRA7JqFDgSZRazvJtzQ6kfzpEtqnhUu3sMetuMYaTCnwIcL
	5ZoDjG8QU4njnGUNyL5fPOjymtjj/JyP5TryHU6qIuTsvZ4/I0S34BAv57lQHpBAyK428Bp5U6M
	VxQkj21o1MDWgLgmZ77wMWYcoctBhu6xqWcWKyvQuwxt37Vc//J0/E+LC0THvl/nJECiJxruUmf
	QC4woySHc3mKQ/4bqSj6M3mdQhZb4NTpyesbjm4u0pBEobwGmFqaHNP3LiD1wdiF/5G7Co/JQQR
	K4V2JtxKDXxNEFTP1zPQreUoun+XvGrv32fq0u0oMUyKsayDA/ZJvo03Scmi6FuvkAMaKp3Tfw/
	w0NO4gfrOSJnSYhddMa5lKJhS
X-Received: by 2002:a17:907:9614:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c59eaa5bd63mr547983166b.49.1798081097353;
        Wed, 23 Dec 2026 18:58:17 -0800 (PST)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com. [209.85.208.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec36sm383754766b.75.2026.12.23.18.58.16
        for <linux-clk@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 18:58:16 -0800 (PST)
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so3020176a12.2
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 18:58:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGaAcA3dpQrjXH0YxwsjdvcrWPMZ3VK+CThEGxsTDx1e8rsv3PqOYFv1ZS2xI1eeRNk69Xc3U2Pjic=@vger.kernel.org
X-Received: by 2002:a05:6402:5517:b0:6d6:17eb:9b11 with SMTP id
 4fb4d7f45d1cf-6d617eb9e6cmr390508a12.8.1798081096539; Wed, 23 Dec 2026
 18:58:16 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayPFFdcwOgrNBjrV@x1g10>
In-Reply-To: <ayPFFdcwOgrNBjrV@x1g10>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 18:58:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgfwy8aQkYnffQV6U2TeYxwQ=L36Y-BJXO_omUjP2igyg@mail.gmail.com>
X-Gm-Features: Aa3M54qr9ZcpXYsImB3koR6j44tb6ggzZbmZ75Ldp09CPbbjZJhcWwmjzfc3s3E
Message-ID: <CAHk-=wgfwy8aQkYnffQV6U2TeYxwQ=L36Y-BJXO_omUjP2igyg@mail.gmail.com>
Subject: Re: [GIT PULL] clk changes for the v7.5 merge window
To: Brian Masney <masneyb@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 03:19, Brian Masney <masneyb@kernel.org> wrote:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git tags/clk-for-linux-v7.5-rc1
>
> for you to fetch changes up to b16947c0b2ff451ae8071dba0707be23cb2427c7:

So this has been merged, but it hasn't gotten a pr-tracker-bot reply
because that tag was changed without notifying me and updating the
pull request. The commit you claim was the "up to" is not the commit
the tag contains.

Don't do that.

I checked, and the tag that I merged did *mostly* match what I pulled.
I say "mostly", because there was an extra merge in there of yours and
some minor commits that came in that way.

So the changes weren't substantive, but they were *annoying*. You made
me do extra work just to check.

In other words - when you change a tag, LET ME KNOW. Don't just
silently change the tag to update it.

It annoys me, and it breaks the pr-tracker bot.

Don't do this again. Next time I'll just start ignoring the pull
requests from you entirely as being something I can't rely on and that
I simply won't bother with.

              Linus
