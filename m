Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845604;
	b=VWia3ya8+n00rw3Xt2SmEC/8ZRycrT2mq/WXY59GVKF+qkJGUSvW3//fSrBUwdQJf9W0
	 vme/mZXHvgNdRQYfjFuwHCVU4C1lpzMzHaUdtduoKLygDt7rDLzLWOko4UFU54CSeegr0
	 A0G7ypoOm8OitY99kS1pC53YBMSv/GwnJjR6UQZYoR4km7NQgPSxvsgks6Eaq4xidOzi9
	 hKZXbYKMhpUrNqGMsbmvXvXirDaMIyO3sCKmlYVD3E8//wNZGwXwjoufAK5MxmJhnez6T
	 iCwbvjBQp0oXYAok/RpNdJXlhbADngo62g53LOueoNP5+xlJuG3DIiO3qwGpMm7pt0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
	b=qdAc3Rx33zViJKE2qf+AK4UKz1dEeWDHsAioEwEz+AvnabU1uH+lC8wXP8JJNA8Af6NQ
	 qS8qoZWBeMoA66BiZigMUie7Ii3NLhV5uRKUKpt4WEB7ilkKX5EVlan+azfo+iBN6SPeH
	 1tjjx8x7u954PYc6r08J7r0qFIuOEdnFuAtbVjqCaScnLaMrNqY1I9syKEJz3seaEJkfN
	 Y865pQd/vYkWQPJI7BUthNPXiy6gZcITSsFX4MO0uM4yfsQa5hnIR+ZshKp8JmV9a7pLZ
	 S1mOJRuHD1YfIHxNr5bpRHu+GOBnvb+6y/eIbLOQHdm98t6PYdiFU+ZAq19qshzE8WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iLgNVbV/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187E4606A339
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187E4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLgNVbV/
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9247fef930aso1804776d6.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 01:33:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845603; cv=none;
        d=google.com; s=arc-20260327;
        b=SbnDLwi31z+oO+ycO956dK++b6rhHIjOYoAGRqX49Ib/ExPJv7GgcuzEREiXZkRZkf
         m3qaRKB2YS5BYXQGYy+4uns/7bpkXLpTgxsT0UGB98fOudVAwugkftfqwnmJaIjTwa9s
         dFjwam1xj+XL1Yw5/myqj2H2RcSqyBrVsm/en2muk+iZzNMLlsjrbPcIVuTXFLXA2mfD
         hAmeV2NWIv7qenMbiIYJyqibXXiH7Ess8KbgkVMUpjYU2A9pz52HXwd04k4aRBRLyLY5
         28wuAPPflYIsuCLmub5xcqz4naCmdy7/jK8z+5HeUQnsxASY9XH3dg4xabVGC+jy9UBD
         Cojg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        fh=YbbA8hTb2d8fikgYE/LHgIGCmqohcn5q4zs2DUZtwaY=;
        b=peUbVxNNGvg29oIfVuZ3yY9G0rk9gUg1BlV//7rAddZi/dBIcZMdSbsCaN+M/+Bzwk
         32BzGoSMhzXTC2uKL7/Su4NCfpDbz/Pw/rOTOaEi+FsQltDFbiqjhJ62vj2rGDkD9n4X
         S84aIg5F6Ihc2hI+EpM+g9RDOXb1alyCsTLGlHX20pjVvoIMjporJqmyK1f23jrN7+KG
         8Hz45uEaTK9bsvcxaGMFy1mV6XT0OtbPoD800s/yVVb4dB52Ysmgec/WEEmzro5woLKd
         xKdbhNurmCHzbfTxfOaHiDgCfSYjtvXo8WvLG/mhpKNhK9HZR2xslQv/+BrPCqfSzxrj
         id3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845603; x=1798450403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=iLgNVbV/8w80QxyJTd5EiKnDf+lcEhG1qhsdUoLwY5mD4TkfhaLoJ2mD9FBXGgIjIR
         F5vEnUqWEimn1zC4p4UQXtbYuPG2a5YW604P44hi4VjR5TA+APAJ52uArqQTSjCZN1mq
         eEIJVVi38cJ4V3DCWdaIgRvQOFdiZcQXBA06Hjf4O103nYmDRK+eLUm2du3c4R6e/mcA
         hoJJs5lEgTcz4k9WCZj3cDcxtM2Dh4FQLyxZRyM2qX7mpAK94uAXT2xO4EE0pBLfv865
         JmYjrXgO86jn4rdXNeEzxoROAs/FHhL2T910bQJFgGZjcjNemLfNdD8uevJLbfrbx9bj
         TXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845603; x=1798450403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=T2hM2zPJ/aeuxzBAw24hXPVYOm0GLaeCX1j+2bSzs75HsBxzjAOrcMyVBwlqxL9pGE
         oWtverbTk21iXS9NHxwteZXUOV2SpfqrG7sA8wYW1PF5WG4cXlFz2PYQtj0Rm+ueufFT
         KijfAyd0aW+s7al/Xon7vWItp8G6Px0ll5roquClICZYTFNorJb//whMoXkQ1dhaMy1w
         S03WBBFki0k5I9X3T+WyzQWk0QQMXm+J333YGmaXs0GLulSg/yKuqLyh8ESejpyXAkJe
         kCSViabRBCXblAsh1wcawtorXWtLL7ATWP9JQtdQPiDvFtAUiLN1potaSjCKMFLlazUW
         EmXA==
X-Forwarded-Encrypted: i=1; AL+hErGjYHCHWznvYTP0gF1Ax+LjIMfbc68FVsKLjRVG5zcLI+eN0Q2Vq82oBjLqBJWGB9gyvyeEh96ALAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSq5vcwdLIJQpOQoK4hk7oAN9zOtIPVDFS6RKTHJo29AN+OjNF
	q/AXE+tCMRd0ZQFLgfMmzKVML0qXVsDPtiiwhNO9xCg05Mo1ZzP4iOscSv2YgudUJTiI1svGWF+
	UVZFMKqc/n7f26ZJboevrPVzbuC6Dhbg=
X-Gm-Gg: AZFdTZd9AAuqWzUJ7gfT5enr48dlcP+Ux7OnbotgzLBCy+upQvoGzunLUDirSbrKyFV
	UPuPkZt9wbm5oIFGMp6CsC6ndkfGWX3HIjO+9LH9LgstZ/PcfC9ZQRJGh7/XEEGFKtG/5jVYEK+
	SQbX/qAR+5jXV5nNiW9lN4sQTC77gO89ZbXa1K1ooabgMx8KZR6MbWYtfN5wFRTntByJctY8WJC
	pEZj8xTO5W1NL4r2iyu8vqGbsBXEWc3urLx+aVVaoJSpNm+Ke9u0MVB+2AW0QqXJUvVKPEorC1U
	UV6+L94zWpo3xJb/jQRMYSVB2kVKh0yO4bKA4DK1mq+RkmCuT9qtKOxwSs5PjXpBCVHDx9kxRrh
	//oveOTsmLjy34tx0O7F0fO2Uc84wyFuAr5ekMotNLkMH/j3Q3ldORqGMfQ==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr168967026d6.3.1797845602871; Mon, 21 Dec 2026
 01:33:22 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
In-Reply-To: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 15:03:11 +0530
X-Gm-Features: Aa3M54pQEfijeNaUlKu3dLP4VCwb_CktQPRfnufTFpvTrMftnKgQbWO7ODa2lKY
Message-ID: <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jerome,

> Being that close I suspect the ip are actually the same ip, just not
> documented or implemented in the AML SDK. If it is not necessary, I'd
> prefer to not add another match for this.

Thanks for pointing this out. I overstated the hardware difference
in v1. Amlogic's 5.4 SC2 clock header [1] omits CLKCTRL_DEMOD_CLK_CTRL,
which the S4 header [2] defines at 0x200. That doesn't establish that
the register is absent in silicon.

My concern was that the S4 demodulator core and external ADC clocks
both access that offset. I tested SC2 with those clocks omitted, so
the boot test doesn't tell us whether the full S4 table is safe to use.

The PLL already uses the S4 data, so I can drop the extra driver match
and use an S4 fallback there. For the peripheral controller I'll wait
for Jian's input before posting a revision.

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/38269=
44a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.h
[2] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/38269=
44a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/s4.h#91

Thanks,
Mayank

On Sun, Dec 20, 2026 at 8:10=E2=80=AFPM Jerome Brunet <jbrunet@baylibre.com=
> wrote:
>
> On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127=
.gmail.com@kernel.org> wrote:
>
> > The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> > Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> > (0x200). Both the demodulator core and the external ADC clock use
> > this register on S4.
> >
> > Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> > clock table omits both clock paths and the demodulator bus gate while
> > preserving the IDs of the remaining clocks.
> >
> > These two patches apply independently of the other SC2 series.
> >
> > Testing: Booted next-20261217 with the combined SC2 and thermal patches
> > on a Jio JMSC200A (S905X4) into Debian 13.
> > eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> > list contained neither demodulator nor ADC external clocks.
> >
> > Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> > builds, hardware tests and drafting these notes.
>
> Being that close I suspect the ip are actually the same ip, just not
> documented or implemented in the AML SDK. If it is not necessary, I'd
> prefer to not add another match for this.
>
> Jian, could you comment on this please ?
>
> >
> > ---
> > Mayank Raut (2):
> >       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock co=
ntrollers
> >       clk: meson: s4: Add SC2 support
> >
> >  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
> >  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
> >  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++=
++++++++
> >  drivers/clk/meson/s4-pll.c                         |   4 +
> >  4 files changed, 253 insertions(+), 2 deletions(-)
> > ---
> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> > change-id: 20261219-sc2-clk-c3c16df667f7
> >
> > Best regards,
> > --
> > Mayank Raut <msingh2127@gmail.com>
> >
> >
> >
> > _______________________________________________
> > linux-amlogic mailing list
> > linux-amlogic@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-amlogic
>
> --
> Jerome
