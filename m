Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715116;
	b=qbgNHAlP7JifR+Z5v5FElGC65JvLzfRIamYnYWZczggtCmbVxECZjAvVF98AjXdClcIR
	 ho5ViKhrJ847LYpFld526gW6Y/SYUR5GTHmLvR7Erpu0RZTDf60aEHXWEjO3UMc/0YmCa
	 a9S3HhE45janaxAuqLMr1Nrj9uahSNbP9El6ezQJgEpaWiho7OS6dWJbicpizvtwTh0/R
	 rQkCb3GRL/F9rue1XL0ZFla2SK6S69h29eBTk3zZFeKUe0dbUt3jQcb/MUH5pmtvWgUB7
	 egUbCBgUDIm4rbGhcY8Ya/YDRVtFJWWmJm9CaWBl7NAreRQrRm1kjfPCjgROd8UGICA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
	b=XBO3n91ab4gwym2hvXDuuIiZYhw2bHLMsPA1FgfbBviOAFyc5+bdpKkos5eplTlsPcjr
	 W7RJqvPSI2LF1sk7AFh8u3/8C1XUIOuGBvL4/5T8cDfxhRpWKIeakCkKMQ2DPJ+oYoXYF
	 C39gj7/Z9SX9P0btfSO7XpbAkRZQjtSRg7TQ8Nk6QvaIiSRogWaAGqqdKcYvO3GA/X8OE
	 n3kzwxGZgTmpbSIkekmbhvIcMX5yMm2AhWI0QaWMEwKyMCINfFRYaSaQL8r/Na5cjZ6G8
	 ffj9CUJ2u43ruPuXcSLNxlUAU2ZP3cHIWN3mimM536mecJH9JVn09lamunR8C2bGbUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1mq3PK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7E8606A31D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 07:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1mq3PK
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-537548b811aso33168661cf.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 23:31:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715115; cv=none;
        d=google.com; s=arc-20260327;
        b=fMUS8Uh7GLX8tnP1qoBD2wyLvkOp7RsSKYzodi2KMlhTDANYFz0JusS5jOc5fXFb/T
         vbPzx+qpHZal2slGiBTdrRwL3aOlvKIzOGbJ98mmnHj2kQeS6PeKCufl1VjmDrjv+fm/
         5NG8s1I7EShRT7eis/AKFYHkQ+JxhV/Wxj0GmhkQcgGuu3yJYQuixVGmZ9zn0F1zRSXZ
         3YizNht7MMkTE051+tuAP+KT54QehHpsJLHKVZs3JqqcMqQMoxkp2/4AS31dxwl4GxWs
         oDxrsevQ05fUDZYjgf1hsEyciynfN4Kj03Qg1tG01GPdeyNsNvwu3Y44pYqJVp9BmsF5
         q+qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        fh=fuG5xCP2fxl5sKU4nuPhDcLF3cV2JdedESdJ2656Iyo=;
        b=PyndJc8cOmkNad6PhO4IEKNNKWipzU5XE9bmv+PFiFy9eBoZ/W1T/JVmaDXsOM3P5Z
         APTm/2JJWJ4GlNpOQw5DB21NobfhfHZg7xyu1LmKUKdFSiu1YGsqLad+qmniFaK0QIxu
         mYgZyVT7pmPfEOnK3LSj/70YzJkoIxwedLmEBeVTsJFWuW1JVimaLhYZnbZXk6Gppx4h
         RrTzs9Xk1E1bAphcKn4y8fgZ4GXsePdD7gYpzrkBmJOAVUfoPXfunUb7gtzn2/qtrDii
         f9enDkonFKYCkXnnuYkURPZP6lj/PJ251UbBU4W4eURS6GbYV6j3uLfOYinOhxwTuCLT
         OPlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715115; x=1797319915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=Nw1mq3PKT5hpg49C28+5t40ok8OV7yagf5lrL1oayBtLOn3U58+OnUb5ROgM5T/GoU
         WHo2Lt4rd8Z89BoLkJZ9PjFxASshpUWFklY3nguhvtos3LoqZ5zTOhBWT+Y1QZoRzPIf
         xe6i3u4Do0uH6GZSmsxfEYuhOaB1ecBPFiEQUwfdQNnGzx3Gk89obtxzwMLZ/iAE8SXG
         ckRBEFLvsYQfwV/tXCX58IuWxULB95tqISiRTSDdytEZjO9Rm0inIbntnYzE+Z3jkoil
         LdxRrrr8FQ2HgBR9C+2KKVvBAyasjxsuaNDUOPkshT2/kBunxZmcyuRA1cA+SUOQucL8
         8wew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715115; x=1797319915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=JsKEyD2qUhrZC7j9hUuoQOYudLDdiYen/jogH4uUAaCX0qKUslmRkQTMdFz2grPrEL
         IqfSzxx/912rO9LrxaIFGOT5rbQc4g0lDzyK8tgO0djkge9SgWkUrA1ussOBwBKdlkhE
         7Q8tm3G0XwzKkoQFC+Ra8Q8BEdDF+Z2fRpymDZAK7JUL/aYsQuRnDJQFMrs44KJTHHs+
         5Caewf/aiJq4oaFv+ojPJK8Q8U9+t7ACmS9SP1Fwq8KbTPVgJFFQpYsDJqpvhWY/gHX0
         T8w86TWx21LTjgQn9YdKPUWjhx5wlhnB7kdHwWj41QS9VXwldRVWkGSWZzfl5QUgUbuC
         IfuQ==
X-Forwarded-Encrypted: i=1; AL+hErGwoaH2tbaaO/dUmpkbiZR8KTviTkTtzm1dWDwHrYq84c7Lo7LELmJEfYDBVcxKFR5FTb5F97hNXNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/xJOGuHNm1TeeIHgB7NEFGcvzGKXHDDEhngSXu3I4812DSv9a
	GYCL4F8Rx6PVN6rkN4rbL9f2UQudHCQsmBTUhEG7gnQLOwoVtv9n2H8lBLyosL2wk6i/GYqRaWg
	wLsMc42v9fIu5udZmB5G4uMENp7gVyeI=
X-Gm-Gg: AZFdTZeRh88J7D0eyYPv8neFlXKTm+rJW1YJZmnqQ89MKI9zJ3XakvYUDWQ8hlh/qTx
	fIyq70GUCR7xprLXNC/0PM5fYgUUDqTI+3bCanXGDXDvYvnYAOo7gibPHFCgro38AzI9cNx7IVq
	DwVChpr4/0CEm1liL8osWylGJNo67O2oWsoS/KfqCErweeUGLClCJJuEIhqfGdjat72RPDEXRJn
	lVwa6rlSrtOaBBlPRTmJ6VWgFrnQENxR5kqKhCDGTBRoZo+6r/how06iviQIdSWbABkbXKbme8l
	dOPImJW0cBDKrEI3A6Q/EVd83xN41hyQeylwaua3xE4JXoMsDMU8cWMXkTaDya6UVdKwkrur2K3
	RlmVznjxChW1TBYxw2yCuAI5v9G/QCcrTxuUDd6Bw2jdMSMekZutRfCIHl7XfrQr/Z7nV0mA=
X-Received: by 2002:a05:622a:248b:b0:55c:37c1:aef7 with SMTP id
 d75a77b69052e-55e38f9e864mr168737171cf.77.1796715115472; Mon, 07 Dec 2026
 23:31:55 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com> <sashiko-outbox-254969@kernel.org>
In-Reply-To: <sashiko-outbox-254969@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:31:43 +0000
X-Gm-Features: Aa3M54rqFUKm_B34PB4Y3prvWrkQOZK360Q6YrRFZacWTwvJ587GQIlWAY1w8nY
Message-ID: <CADT+UeDne0oqAd-bii-wzMXfHM5nomx5iZJ3LsnhDAqvq_YMog@mail.gmail.com>
Subject: Re: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076 lacks optional 0 Hz sciextclk
>   fallback


> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Low] clk: renesas: r9a07g076_cpg_mssr_info missing __initconst
>   annotation
> --
>
> commit 8dd3473645aa760659e5b9da2a1041879739a699
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds the r9a07g076-cgc-clma clock driver and wires up the
> RZ/T2N MSTP and MRCR register layout in renesas-cpg-mssr for the Renesas
> RZ/T2N (R9A07G076) SoC.
>
> > clocks and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If
> > the board doesn't provide it, a 0 Hz fixed clock is registered so the
> > mux still has all its parents.
>
> [Severity: Medium]
> Does the driver actually register a 0 Hz fallback clock when sciextclk is
> omitted?


SoC dtsi by default adds 0HZ fallback. see patch#7.

>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..5ca732b199037
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
>
> [ ... ]
>
> > +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> > +static const char * const sel_sciasync[] =3D {
> > +     ".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> > +};
> > +
> > +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst =3D=
 {
> > +     /* External Clock Inputs */
> > +     DEF_INPUT("extal", CLK_EXTAL),
> > +     DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does .sci1async bypass the DT clock-names lookup for sciextclk?

Clock binding defines this clock and is ABI, moreover 0HZ fallback
clock defined in
SoC dtsi.

> [ ... ]
>
> > +const struct cpg_mssr_info r9a07g076_cpg_mssr_info =3D {
>
> [Severity: Low]
> Should r9a07g076_cpg_mssr_info be marked __initconst?

Will add  __initconst

Cheers,
Biju
