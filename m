Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796868720;
	b=e/bVL/o12uV6Hzu4tpOmnTtHscDb9bfr6JI+zrrAxCXYXLvDgEZEiuISBNfn4myggAh3
	 +bEza0gBPHYoAwMSQiYqqgeywwfYbtda404ngu3wOm5N0X06WsEXLOr5LE89HGdK49E20
	 4NuMXEL/WocYkDgyhk7nSO3jq0ypKLpslXAt7YZU2NVU0uDcCrArQWM1wC3eMzE0nlSn7
	 T3kEEfa1NS5L83TUCeCUQqPbOr3VEfBQYjtEYP+wzSApup4z1vFVPULMVgXfqN9WG4Rrm
	 l7TJs/epjAmN/NBy/YGQGu9ZxdoSZR2heTDa4i5gY7KI4P5b9O2sPX1mAeg6n7s9vgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
	b=Y0O5stOtlpi7VK0sK0pKj+UvBHPUkl6DFJB9f1HmBWkH355CL+LoLqKKRHRvCt6z5cbe
	 pCb+6yspFxHLwhFMR/U7vEruPz35Ze7TJkgQCS1LgXPEjWMoVd5T8aWMhCeTogkiMumaC
	 mr8rwukeSGt8ENhH6P5CkcPl8IwFeEgWi6SRarzO3BtVxO93zfB1bIQs17EnYjOJE152t
	 dO6fufayGeFEbqdjlH02v2BVVjX4VDfYV+DWUwjAPEBCW1R1rSTPiye7T5M0rIJ+Q3fG9
	 aqy8hYfaDGZW1ptU5ZVAx79xodu7LbHx+XjztV+fjUVyje4YIDLbVkQjD+GylPhF92w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avnJ6N4K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925FC606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 02:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avnJ6N4K
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so2596177a12.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 18:11:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796868717; cv=none;
        d=google.com; s=arc-20260327;
        b=EV/EphD8dcL+px8nxap7G1Tlr94ONI+LlVOGWlcORRbgIfCMx4aV2eQaEzKUwbdHVX
         +s8O+EIML9ELxt+7vL3nw1VZx7nQ3fDIPeQgvlXxRTMMBzRvIXXSMBnCy6scSeFLmp8R
         WybyLHq1yLmZh2MVteSUqq8+PV7AuIbkHiU3TIwCfI+5TY0zNphzoy2q9X3STNRVeLx/
         2lZGFbcLJ+DEdlcY2o9htVOGkQK9vCKo5mE7zet3eW/Kn12zL1FxOuvbjFSuYsqKTVoW
         sCkGkUyNws0XVetw6c4ewl7HA3MyI8RHIgUfG3Mu0tS4SE2nYnCi3Np4gteIsvXv+pk8
         jC9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        fh=hFpNAOOb4REkHrLiG57jkez6z8SRR4XytFylYnaDJEc=;
        b=pvs3kyeLFYDT+02X2+koK3eRGlYS4geZwXv3HuRUfLFvsaglkPwhx4Af6gih3UK5Lt
         XBipabWdBXfdHFdPBno28USOkuVx/AJxar8uEtCkCq8kQGthpUznWDIQF2jNq7IObdh0
         HqsWnFK+YNx9jxOY1Qe1yZ9fX1A4Zsiin5+CcGfh8cn3j+EPYXoO45zkJ/qGTGSs9HxV
         Ri0ZnUr+sBgn6or+8nWF5odV388BkYFAmfOnAMoyImg6b3B0TvvkJ8cQUI+L8RzcF/ki
         Rx7zLpuQmcpH4Nz46b+9TDg4Cr0n8PUjX5kMUCt8TmIQ8JiURuub7lTrRDfRpsAPypyq
         0jfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796868717; x=1797473517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        b=avnJ6N4KDYsZF6ZAZumt2JTlXIc6lq5cTb+o7JEp+xTQZN+qAQEcZZCNctHAT5CUUq
         bytbK47vhcvGJkE14j6gh86PmCxgYpq+DS9YcSLnUyNyyMqj1BNPDr5/R+1rPWOitc8d
         ekedxVSj9Ubks1e6OaZ68lYMG7Zmms91gXtwg4A07YPIxmhztIeOTSG4toUjjm/ryHlU
         WJu96F3ghA46DgImdBI9smV414vJ53HuHRIfPtlPJ+ga/e7rT+Po+saLqeeWLgLDO0zZ
         qESkq3A2EyjYSDhnfsRU/+Rjufmya/HmgxiGRLT5NVnAWE8NLJsGsvP63S+JkrJpb/H1
         bz9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868717; x=1797473517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        b=jijuIjDLCmjc3wdru77lVJJnqMce0YBfgiVrK9J55OSvAfELh0uov1SkJpbsIf+njz
         /GYpKwVQAXJgCo7PvHY1lJ1BKLZE3q3nCF1mpFDLaqdlqsWfdDFp6g9zU0I8ESaGAPLY
         IyHC5sleQaKilR9d7gVa+Lza4XcyAynqoU/R8jNVPWp788PDvRBe1HKgi75/+reQgqvC
         yzbtNnNgWPlnOZAzBy7I22KnsOkQxodOE5S+5BK8FUxTsXGd5CIm0MBU68ZZN2+6+PPe
         I50O2mGNvU3VmJ+D8vLM3gLRu+cyo5leMk+0Nd0zq/4Hm5/DBXqogTIwlj8xd2/y2n53
         oQEg==
X-Forwarded-Encrypted: i=1; AL+hErH9kp0oUwAkA1bqOf9mBr1YrachqXt64gb5CwhyrUErpVj3O/IhCZyD1we3DA9B6KhKDK5Feuz3QiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK/82QOC+G89Evz4LWetoLiIVxWSc0FQFM3xJWK9Z+Jb/CeXlm
	O8N6vDbKOpysIV7pUCNG/nGXFgfuSwdOVcb8jX85RnRei3jOOjg8XlWI0ywJ3Uz1Q2ArM3Sx3Ow
	fLb+wLraAuWfL3njYTzLDAW5nENN6PEs=
X-Gm-Gg: AZFdTZeDrXOUJibs9AhLBaW++Mdi4WMUIs+XaHlvRYoYJv0lHnu2v700xiWFDJqUHzs
	3RlNq5+ZIdXbO14AUeKcNAHwqVSqCxkIlGj0Ob5TjOxnysORq1pc1saDuxvPQzPIJwuTkwxh6bf
	c96WVGZTnZFE6l1okYaa+kuGOHf3XMX7Tah+8iIpWRaQn2IuP1rjGMTOL+hBplLHbztvIqwWnOe
	T4bakKMlRmyHPl+yXj9VoPBZKVJ3CartlKJsZIETlQmZ0xZODc4I8fvp9DT1uGz3MrR5D9SXpfj
	yXmZYD4h5TpZf0YcRyr/JV+MECDZxx8FQIOxv4nmZO+7DTYmFNec9g/W2hJtG9m8P8UkClwQtny
	hN/NE+B2EbV6GeY0TcIk2GYVBKFOVj4DXTWkvCfQZ3XOyf/dR5SJFs4QKdcES7glCBQdZuJ46nO
	rP9V1/A8y+ciZDFzzA48EQ4maJeBDG5TwRz9tOKZkUH/woFZ4WOeyKwBRHqDXPtTLE9G/gqA5kB
	/g/i4FKxHOtX9IcBpJkh/Akn/lwjzsO7L6wWrFansjNAzCVOR6C7AoRdjT35TqHuVF1+Rw=
X-Received: by 2002:a05:6402:2788:b0:6bb:db98:d973 with SMTP id
 4fb4d7f45d1cf-6be65e16e77mr3003354a12.22.1796868717326; Wed, 09 Dec 2026
 18:11:57 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208232309.156415-1-rosenp@gmail.com> <axoGL6B8q5x8Teko@x1g10>
In-Reply-To: <axoGL6B8q5x8Teko@x1g10>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 18:11:46 -0800
X-Gm-Features: Aa3M54rJeLm72w_cjfg0jAfQWsZP08PgofIFt9dmPN-RFl2cp91444JmTQw0e2Y
Message-ID: <CAKxU2N_t+w_R2oCh0bZrd-evK7UYrC9LSuSeKXP1KDedMrNsJg@mail.gmail.com>
Subject: Re: [PATCH v6 0/7] clk: add a driver for the ath79 PLL controller
To: Brian Masney <masneyb@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Alban Bedel <albeu@free.fr>, Antony Pavlov <antonynpavlov@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, Nicolas Thibert <nithibert@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:53=E2=80=AFPM Brian Masney <masneyb@kernel.org> wr=
ote:
>
> Hi Rosen,
>
> On Tue, Dec 08, 2026 at 03:23:02PM -0800, Rosen Penev wrote:
> > The clocks of the Atheros/Qualcomm ath79 MIPS SoCs are set up by
> > arch/mips/ath79/clock.c, a CLK_OF_DECLARE driver that registers every
> > clock before the driver core is up. This series replaces it with a new
> > driver in drivers/clk.
> >
> > Only the reference and CPU clocks are registered early, with
> > CLK_OF_DECLARE_DRIVER(), because the MIPS timer needs the CPU rate from
> > plat_time_init(). A platform driver bound to the same node registers th=
e
> > DDR, AHB, MDIO, UART1 and PCIe clocks. Until it does, the early provide=
r
> > returns -EPROBE_DEFER for them. clk-mt7621 uses the same scheme.
> >
> > Patches 1 and 2 move the two remaining non-clock duties out of the arch
> > clock code, so that it only uses its own registers and the clk API: the
> > QCA956x timer interrupt workaround, and the reference clock that is
> > read from the bootstrap pins when the device tree has no rate. Patches =
3
> > and 4 drop ATH79_CLK_END, which is not ABI, from the binding header, an=
d
> > patch 5 adds the UART1 and PCIe PLL clock IDs. Patch 6 adds the new
> > driver, and patch 7 removes the old code.
> >
> > Tested on a TP-Link Archer C7 v2 (QCA9558) with an LLVM build. The CPU,
> > DDR, AHB and reference rates (960, 800, 266.67 and 40 MHz) match those
> > of the old code. The serial console, both GMACs, the PCIe PLL with a
> > QCA9880 behind it, and the WMAC all work, and no devices are left
> > deferred. The debugfs clk_summary, consumers included, is the same as
> > with v2, and stays the same when the clock-frequency of the reference
> > clock node is removed. These results are from v3; v4 only changes the
> > QCA956x rate calculation and v5 the QCA953x one, which the C7 doesn't
> > use. v6 was booted on the C7 again: same rates and clk_summary, no
> > deferred devices, and the PLL and watchdog drivers bound. The other SoC=
s are
> > not tested on hardware. For each SoC the rate calculation was compiled
> > in userspace together with the old code and fed 2 million random
> > register sets. The results are identical, except where the old code
> > overflowed 32 bits with register values that no real setup uses, and on
> > QCA956x, where v4 fixes the upper fractional part of the PLLs.
> >
> > The series is based on next-20261207, which has commit ee9a78f4e103
> > ("MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering")
> > from the MIPS tree. That fix is to arch/mips/ath79/clock.c, which patch
> > 7 removes, so patch 6 carries it over to the new driver.
> >
> > Changes in v6:
> > - Make COMMON_CLK_ATH79 impossible to disable on ATH79, so that
> >   COMPILE_TEST can't build an ath79 kernel without a PLL driver, and
> >   make it depend on HAS_IOMEM (review feedback).
> > - Take the early provider down while the platform driver fills in its
> >   clocks, and register it again, so that no lookup races with the
> >   update and orphans of the new clocks are reparented (review feedback)=
.
> > - Register the platform driver at arch_initcall, so that the DDR and
> >   AHB clocks are there before the drivers that use them probe (review
> >   feedback). The ath79 watchdog, which got stuck at -EBUSY after a
> >   deferred probe, is fixed in a separate patch to the watchdog tree.
> > - Register the reference clock from the bootstrap pins only for an
> >   available fixed-clock node without a rate, and skip disabled PLL node=
s
> >   (review feedback). A PLL node without the clocks property, which the
> >   binding has always required, is reported and not handled; the commit
> >   message of patch 2 now says so.
> >
> > v5: https://lore.kernel.org/linux-clk/20261207204207.55818-1-rosenp@gma=
il.com
> >
> > Changes in v5:
> > - Rebase on next-20261207.
> > - Use the mean of the dithered QCA953x CPU PLL fraction in the new
> >   driver, as commit ee9a78f4e103 now does in the arch code. Not tested
> >   on QCA953x hardware.
> >
> > v4: https://lore.kernel.org/all/20261114234222.88337-1-rosenp@gmail.com=
/
> >
> > Changes in v4:
> > - Fix the upper fractional part of the QCA956x PLLs, which the old
> >   code computed as (hfrac >> 13), always 0, and follow the formula in
> >   the QCA9563 datasheet. NFRAC[17:5] is not zero at reset, so rates now
> >   differ from the old code on QCA956x (review feedback). This part test=
ed on
> >   Archer C7 v4.
> >
> > v3: https://lore.kernel.org/linux-clk/20261111215729.10683-1-rosenp@gma=
il.com/
> >
> > Changes in v3:
> > - Register the reference clock read from the bootstrap pins as the
> >   provider of the reference clock node instead of with clkdev, so that
> >   its other consumers, such as the AR933x UART, find it and fw_devlink
> >   doesn't hold the platform driver back when the device tree has no
> >   rate. Drop the clk_get_sys() fallbacks (review feedback).
> > - Wait for the PCIe PLL update to finish after each write in unprepare
> >   too (review feedback).
> > - Add the UART1 and PCIe PLL clock IDs in one patch (review feedback).
> > - Drop ATH79_CLK_END from the binding header instead of growing it, as
> >   the number of clocks is not ABI, after moving the old clock code off
> >   it (review feedback).
> >
> > v2: https://lore.kernel.org/linux-clk/20261110013646.1582970-1-rosenp@g=
mail.com/
> >
> > Changes in v2:
> > - Post the new driver as one patch, instead of moving
> >   arch/mips/ath79/clock.c to drivers/clk and cleaning it up over six
> >   patches (review feedback).
> > - Register only the reference and CPU clocks with CLK_OF_DECLARE, and
> >   the others from a platform driver (review feedback).
> > - Describe the SoCs with match data, and read the CPU, DDR and AHB
> >   selection of AR934x and later with one function.
> > - Keep mapping the AR934x SRIF block from its fixed address. It lies
> >   inside the wireless MAC registers, which ath9k claims, so it can't be
> >   a reg entry of the PLL node.
> > - Drop the clkdev registrations, which have no users.
> >
> > Claude Code (Claude Opus 5.5) was used while preparing this series. It
> > wrote most of the new driver from the old one, together with the
> > userspace test of the rate calculation. I reviewed and tested every
> > change and take responsibility for it.
> >
> > Rosen Penev (7):
> >   MIPS: ath79: apply the QCA956x timer workaround in setup
> >   MIPS: ath79: move the bootstrap reference clock to setup
> >   MIPS: ath79: stop using ATH79_CLK_END
> >   dt-bindings: clock: ath79: drop ATH79_CLK_END
> >   dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
> >   clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
> >   MIPS: ath79: remove the old clock code
> >
> >  MAINTAINERS                           |   8 +
> >  arch/mips/ath79/Makefile              |   2 +-
> >  arch/mips/ath79/clock.c               | 688 ---------------------
> >  arch/mips/ath79/setup.c               | 119 ++++
> >  drivers/clk/Kconfig                   |  12 +
> >  drivers/clk/Makefile                  |   1 +
> >  drivers/clk/clk-ath79.c               | 823 ++++++++++++++++++++++++++
> >  include/dt-bindings/clock/ath79-clk.h |   4 +-
> >  8 files changed, 966 insertions(+), 691 deletions(-)
> >  delete mode 100644 arch/mips/ath79/clock.c
> >  create mode 100644 drivers/clk/clk-ath79.c
> >
> >
> > base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
>
> This series doesn't apply to my tree, and I don't know which tree the
> commit 065bc586f60ad077f3887e9d1ebf3b8b9600aecf is from.
linux-next
Turns out, it doesn't apply to clk-next since it's missing a commit
from arch/mips . I'll just include it in the new driver.
>
> I have a clk.md file that you can use with your LLM to help with some of
> the rules of the subsystem. Once this is merged, Sashiko will start to
> use this. I suggest using this on your new clk driver and see if it
> identifies anything.
>
> https://github.com/masoncl/review-prompts/pull/123/
>
> Brian
