Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027790;
	b=JXm62L4USi916KOHHJWUp8wfR/Roh3uAjwjtB4CrjojQHZJ6QCgrQ89QVP2W7gSMxOyU
	 3AIUEuD+FJt4pe6hdiy2RpTjdP4XfLpZnQ5beDCARD3eRav6vRDP0f9b+XEO8dscDlaDo
	 v7o66E1QHuxL37iWOjdkmuBz2A37+T/mDR0vAt4r8opZqxFMsu7ytHI6tdmHi9FgDmnIC
	 CtNjTeksT7vwxwHVeAwUhCYHEjU18Hrmu2EZAx21glJZxY4Ev+cGRHHJoOETE2IeQmBMu
	 oA6BOEaNuAJ+H0xpuRa2Z9QgWxiilMZUf3Cj0Q1Tt/rWK/WYPj7jVfpJzTXESoQzv2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027790;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
	b=o7PGcMpLrIjChH6iHi2/4Bl3GfYz5I8JeWhJjHeijdMtMNGhDXTT3e2ikih6njVM1xdO
	 4b7/xSl9DOZ43S0rjfJ0W9ydAvCXv1aTtn5H3gA9c3W0uDOUMWE/QIVY+40QxS8GmvjqP
	 /faHlJ2qHQj5FnFk6OmNF+iOCAGVPjb1yOZMg8CSNIYhqTJCkvjxuAtwbctrPCv961f/2
	 5bmNLhNX51BuI/rlR0DE8gtu8v5iETlSRFfOCMZmoYziydD46ZOqDqwogaRPyS/FxIjur
	 HFw6NmQZZRNyn8jUWB8JfLNzGaAbCFLUTL8OzCCIqJmXp4HIDlVrBo0BGBOHC02TE+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D2E606A31C
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 08:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D2E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5eadadf23e5so7139374e0c.2
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 00:36:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027789; x=1796632589;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
        b=A2MQO2mh2muVQ0BXP9bQ1Mm02UJRIQYnDkOxZrhKZGy23RLPnb6NH/V048pEKYGeUG
         utHi4Tq0ivs41cCA3hXDYbJZ5IXGEA+kutXWUnlR/saswaiDXPFsHxWsokqlQ08vjkNq
         uepmZWL7IDlXuFyoZpMcrYzG0nguVGaaPUf8acXLH+tVaQc86LYTd3GuKNyDBih+R2wD
         Cna1eh0WWFmMi8/NXQOKXBzPjbbIutVcJI4tscUjAhV6r8CFyhC5lHTpTdFSoikcbrFS
         dT5nwEnOMwaO4m0RGT5BFY0EF1XyKloFtmclchcQxWDOkQORXzTcxgKOPjEpHHEbEIJw
         FtYg==
X-Forwarded-Encrypted: i=1; AL+hErEBKbXdF/2M0E2itgnSz5w0idaxnXp/ZZHOrzfCY+/lo9PqpDlIkwz7mnzvsycIyYI17etRtDR7WYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0F3u2k8IG30CuLGNM8+IwsB+AyY91UU2WTN2DCv/Y+oq1UX2X
	Snb1Sdyrb9ufym/SxQI0O/ml0MuyOVbgY5rvEVLQ/9Z2CV8/h1oFLDblwzSVjjsO
X-Gm-Gg: AZFdTZdWiZ9vmY8L6cLO81ICfBmL3zv+4733Fuevn4Q+9Bzc+gZm0wEs7tyy9hMFRKI
	3CVOZhU9EF9JQCF7am9znG6tUSvMMd2HQj0KpYChgnQKnGD84wVLhrSnIRtj3Z/9Lx3mNZw43yc
	l9PAOpcnvlFdHGOiL9unJ9xkEfQnUapjfaQu4sVRlQyGkfqVo40Eq2+GM22BOFiBKnJpE8+eZKU
	K9j8htge4ldahvzxpncLTAzNSry1vKYatnPqDAej8MO6Vl8Sm4riJhoUNS8d89OAsqwZ2v8Rcyl
	QAI3vC62cdg552tL0lhxdxWUIO7bpECwKQ+4dDmKluL/aGhhZ8h4sz9vXHwfn7Aqf3VCISUQb+c
	ylijIv5+0MSLyfoIx70yVAoAwcmTu9nAcvhskzaxn7174u/uOd2LhYinNDL+Z8KRCrfAEfSGdYh
	D/6Ef/oFnptiIGescngzZTw8eZvYRXv/s+dvG/KCWd3nCscucWOMw+OFN/pUHCTq1GmUcIaxAkl
	nmjxvraS8WrFg+UBT5wZLc+qRZvm6i8z9MkMv5+fAbfTZCibmkPgNphJQ7m7wUhHy3J12TzTMgO
	ynFhY82FHuej5lkPeOgJrVj18PK8toEqH5VnogisuEIbSVoxZSeMfsUDFXaCkGD4w0Lx3Ak=
X-Received: by 2002:a05:6122:d03:b0:5ec:b8f0:774a with SMTP id 71dfb90a1353d-5ee8adf6c85mr19816472e0c.3.1796027789268;
        Mon, 30 Nov 2026 00:36:29 -0800 (PST)
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com. [209.85.221.169])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b42f564sm32308731e0c.2.2026.11.30.00.36.28
        for <linux-clk@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:36:28 -0800 (PST)
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5ee3a3d281fso6469379e0c.3
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 00:36:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXxwUX3bB+qCXLvVBn2+lAzwm156dddvadV+BBxCwjqg8fZs88/eltMSx70JVdIUVgA9sQK+wKZE0=@vger.kernel.org
X-Received: by 2002:a05:6122:4f9a:b0:5ec:b6d7:9c86 with SMTP id
 71dfb90a1353d-5ee8af4a6a9mr20982604e0c.18.1796027788396; Mon, 30 Nov 2026
 00:36:28 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795094688.git.geert+renesas@glider.be> <awyaZluUxJKkStsG@x1g10>
In-Reply-To: <awyaZluUxJKkStsG@x1g10>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 09:36:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
X-Gm-Features: Aa3M54ppsbAw07rxi7d6jCOCNz-g8XEpE29N79D0meWC2wdxWntNl2AIVEscFPY
Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
Subject: Re: [PATCH 0/6] clk: Improve consumer field in debugfs clk_summary
To: Brian Masney <masneyb@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>, Paul Walmsley <paul@pwsan.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-clk@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Brian,

On Sun, 29 Nov 2026 at 22:35, Brian Masney <masneyb@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 02:40:33PM +0100, Geert Uytterhoeven wrote:
> > When a driver uses of_clk_get_from_provider() to obtain clocks, the
> > latter show up as "deviceless" in the consumer column of the clk_summary
> > file in debugfs.
> >
> > This patch series aims to improve that, by introducing a new variant
> > dev_clk_get_from_provider() that also takes a consumer device.
> > When callers provide it, the consumer's name will be shown in the
> > clk_summary output.
> >
> > Sample clk_summary change snippet on R-Car H1 Marzen:
> >     - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
> >     + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata dev_clk_get_from_provider
> >
> > Overview:
> >   - The first patch removes the unused "dev" member from struct clk and
> >     the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
> >     yet another user of clk_hw_create_clk() passing a useless device
> >     pointer,
> >   - The second patch introduces the new dev_clk_get_from_provider()
> >     function,
> >   - Patches 3-6 convert users to the new helper:
> >       - The Renesas clock patch was tested on R-Car H1 and H3, and
> >       should work fine on other Renesas SoCs,
> >       - The Rockchip HDMI patch was only compile-tested, but is probably
> >       fine, too,
> >       - The OMAP2+ patch definitely needs testing,
> >       - The Renesas pmdomain patch depends on work in progress.
> >
> > This series has been tested on R-Car H1, H3, and X5H.
>
> Jerome and I reviewed the core changes on patches 1 and 2. Feel free
> to add those to the Renesas clk tree if you'd like.

I had planned to send a v2 with an "of_"-prefix added to
dev_clk_get_from_provider(), and the OMAP2+ patch dropped.
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
