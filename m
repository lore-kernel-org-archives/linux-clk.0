Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357225;
	b=qN8UWv4YtCGj2tsL/eAaYsjZopcvSlD3S6gHAQZQio0pjOrYegR4O2kwv+4vqHn1AZRB
	 xgOIfvvcTKag2nxDoqTs43U6/mNy0tzQkej88iRUF96Wm1gL9pzaWDOrwp/iivFNZ4FYK
	 uV0vJRMAJ5GM23pH5EMbj6MMjSniRF7OXMKBuYXR3p8ewhAUOX34jPyvoCyO56X/7YWxD
	 K9CiM5p8qbtl8ANLcJP5RA89Cgk/qW0w/YEsj8V0FeJpvI73Fv9/9AUp52RYg3EPxt9VL
	 TnLcbgSURuZjak+zq3smy4in37IvPGP4F2RJVsvQFQUZ1Y6vjVPtbs/YhnGGf6f4AoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357225;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TVm14bYK+HfrqRrbaq6TMkxhEbBkZImdEkzywbLF2Ps=;
	b=T3uCM+KIYTCvP83YMzLj6qRfinv2ZmtrhU4ynTRjK1Vf+Pmj3rqgLHj5A/aAGCEmp6ua
	 GA2jpcth6fUZ9uxTvjKgaRD66G8WbFYVMZwWqe/r+IVu1uhATcqSF2XrlmGCvWD8BcH8K
	 mCc/OcvkOY2ZyEFgiJ99JO66gcZoVPOd9LNTevxIIh9CGNN/oz0+Vn7chwCGYvSJKKKRp
	 93iemNqFZ6//vVbmRdu/+p2fqISvqSOUJdQ86FKV10VjtBoN7OU6H1CgBTT+8JQkrsgt7
	 tLDNUfgkxj+e8RcgJA8ApC4ut+iGHNNjHknkuu3glWfsujrX3A46wT7BpyhgEGwOSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67A4606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67A4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso528666e0c.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:53:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357224; x=1797962024;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TVm14bYK+HfrqRrbaq6TMkxhEbBkZImdEkzywbLF2Ps=;
        b=ojBmwarxujX27dJLiXBP07e06VdyRyKoVHaTaTRt0QhRKLQ4xJjA+bOSLaVM3YCtog
         jDouQGgYNah/+Bc+KgVoCjTlB6BqdEKs2NMXka3Vnbtpi1cgUZJkDcMB4QE1FGiLjd5i
         5NbkCJa0p6tVyMDVHK7LZJv5wDXuDS7C3ggrtfx/dwWSR2/3vR0W/9eQdbVtYL59dJjS
         nAEzt9qlPi33Lc3U0EGLFojd/AjQZq2ekUbL+kMiMm8s9puTxhb2NfXPuNhS7PXj/YLh
         RkziCW57zxnGbgkqNIM1cYbHMkNHv/N3bmD+FvmKzb+duZGLJobvQWb5JT4uu0AWtRPU
         iOTg==
X-Forwarded-Encrypted: i=1; AL+hErFQrdxx4GxjvLLJXTPRgAft1LGoLriz7fj0aBKteZ6YY06EdGkuNwH1q+gA6PqdLCxqLka3tpShmqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG48iG8iOwa+MjQr6fkNC/8ZM5xQym1CU9nk5vR77iQO1SlEyQO
	3hOaFcefz6z1yo/5cct09Fb6Kp4DI3wKxC1bOD7A0PDaF+cWOp9cZVVb7skvPExF
X-Gm-Gg: AZFdTZd8C41Mk5cqdNf3iWHdt2A0rteqLHtmA1oIa88rw4J6vVxbIAsdxy3zjIhxwrs
	b9gMs2L2H4CLYvOTeLFqP5pEDqrOd7A8zXP1JNPEz/7q3aIVDqI7RsfNPxNCp85wBjqXWTIlsUv
	0E4Ejm1FFI+qz04hj10G7MAogsBcphm3WdsHnZl7DCJf32nQ+DJJow6ACgcL/2cju6oq3uDMpEd
	MYR/F2yO6Iyx46LnbvluP7R9SDyDRjKYP+SUVMkZl6EsStUqAs83IJX1GYGBcngPVeSh4PfcNcT
	WzYyvwrO6n1Qc3byPxQOoP1WPnn1yI/7CyCrq4tVp9aAbtLKd4/RVLIU5PC+AjhRM+17cbcYh7/
	WQ6avTjJWbZjzwpW8iYSOKb7f3Fhjk1f5hwiP6T2o7JrDt/02t+Zfot3t+4ah42dDTtpdarJKTo
	wGjdFLaoRCKg/vZQLj30lNgOVLZClm36qNwofl9nw+dkS/lVc4s4JvGL8XAoQgAeNxkQQhEF1wV
	p37Bvrp4rNsNANvWz7tJbTivLd4HthqPSJRLmC+daf/M1NzG8rGlSqb44FE5ayBCgrgPXyDsAE2
	gkC7w5vVfgz6vZjVE7i1+GFA5JTN8tfHqfiCtGWKrR/i4iQia1p2NT0rhiBouKJseWxfUSE813T
	o/7P7/JaV9JJb
X-Received: by 2002:a05:6122:3c46:b0:5f0:fd1:c8db with SMTP id 71dfb90a1353d-5f1ab67fe99mr327560e0c.6.1797357223810;
        Tue, 15 Dec 2026 09:53:43 -0800 (PST)
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com. [209.85.217.48])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm839811e0c.0.2026.12.15.09.53.42
        for <linux-clk@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:53:42 -0800 (PST)
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso503188137.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:53:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHuplfwW7lOLAuLvdaSSqTgI3GW3sWnLgrJFRE/ENPdTyxvBKTSYP99HWeP3fo+/UFWrpTQfu57eCs=@vger.kernel.org
X-Received: by 2002:a05:6102:5490:b0:7d5:c1e0:2482 with SMTP id
 ada2fe7eead31-7dbd01a0f30mr175036137.11.1797357222525; Tue, 15 Dec 2026
 09:53:42 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209141839.1235590-1-elder@riscstar.com> <20261209141839.1235590-4-elder@riscstar.com>
In-Reply-To: <20261209141839.1235590-4-elder@riscstar.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 15 Dec 2026 18:53:31 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
X-Gm-Features: Aa3M54rgRmWjPYZY3hWKtKtDQT5XzAKLzTMlNfGxx4g3av--TcujzoLl7yQ7P9c
Message-ID: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
	daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
	alexandre.torgue@foss.st.com, marex@nabladev.com, 
	changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

On Wed, 9 Dec 2026 at 15:18, Alex Elder <elder@riscstar.com> wrote:
> Define a new platform driver that manages clocks implemented by the
> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
> and disabled, but currently only the clocks that are (or will soon be)
> used are defined to be controllable.  The I2C and PCIE clocks marked
> as CRITICAL to prevent their state from ever changing.
>
> Two registers in an MMIO region manage the state of the clocks.  The
> region is provided via a BAR on one of the PCI functions embedded in
> the TC9564 SoC.
>
> This driver creates an auxiliary device responsible for managing the
> reset controller implemented within the SoC.  Definitions found in
> <linux/soc/qcom/tc9563.h> specify the interface between this driver
> and the reset auxiliary driver.
>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Thanks for your patch!

> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>         help
>           This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>
> +config COMMON_CLK_TC9564
> +       tristate "Toshiba TC9564 clock support"
> +       select AUXILIARY_BUS
> +       imply RESET_TC9564
> +       help
> +         This enables support for the clock controller embedded in the
> +         Toshiba TC9564 SoC.  It is also required to support the embedded
> +         reset device, which is represented as an auxiliary device created
> +         by the clock controller driver.
> +
>  config COMMON_CLK_TPS68470
>         tristate "Clock Driver for TI TPS68470 PMIC"
>         depends on I2C

> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -574,6 +574,7 @@ config TC9564_PCI
>         tristate "Toshiba TC9564 PCI function support"
>         depends on PCI_DYNAMIC_OF_NODES
>         depends on PCI_QUIRKS
> +       imply COMMON_CLK_TC9564

This conflicts with commit 50116671ec4397e3 ("irqchip: Introduce
TC9564 SoC MSIGEN support") in irqchip/irq/drivers, which already added
"imply TC9564_MSIGEN".

>         default m
>         help
>           This enables support for two PCI functions implemented by the

Surely all these TC9564 Kconfig symbols (TC9564_MSIGEN, TC9564_PCI,
COMMON_CLK_TC9564, RESET_TC9564, ...) should depend on some common
gatekeeper symbol, so people who configure a kernel without TC9564
support aren't faced with a bunch of question about it?

Perhaps TC9564_PCI can be that gatekeeper?
As that symbol already implies the other symbols, perhaps the other
symbols can just be made visible depending on COMPILE_TEST?

Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
