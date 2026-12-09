Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807016;
	b=tB6JLLGE/mAnosPuuO/lCYtFoW4tCqL6sbETeM0zQEqwyXXUaFO7TXE+Y0f4AiSYCbnm
	 +seLJMRiUnEdAIrH7i5i3Q071oyxKsDuRqXm7QS1HjnHz06LKwGhIO9FzhzqDG6On9gBn
	 Fdh5tTJPIxrLPTqI2g80Ooya/0SuHScBdTYIf7Jb8cSYryw3e6cmj2F10xUVksKPVrs0p
	 kU7Sw4lx31UKYEIYdEQmnWiMiicrmfWO0kyGIw/fNshIj2/ISyFTkLcYltW3ic8TnfyWn
	 P0FwSlDxAqJ4X0YZF0x9uPE5S+fhzruBJeSTva5fejjxb0kw689Aze6/P6lxSODngIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RNPnP4Fl/Vr8A+b7fxLitNHfg9xImfXD33Pzc01aTRQ=;
	b=T4pa33H5nlmb//FefSZdXqIOzOath98O2MrsqHVB2qfFvliyxK/OIBcGZ7ZOG5lFo6ga
	 DjbH24Zev1EqpN32X1jiYSbmGQV4LvZsrbkZtstWTR5OOxVmvCpml/AYS5HGZfj43scEM
	 UmnbpuKOKHPS/KcebXjkbBo7in+wtZLtc/aAXzcjmiVEgEvfJIBtRvIUNmnYuvueckQJd
	 RT03MgecTtgge7ahs9a+oqatlzD9X700sMy9584wYVFVjZAAa95KVckDq0DcHbBZiYTuP
	 exA44xY1TzQXOL40TmJOas3cDKNHZuv2sWD9sQMKpRFE5v7K4I0W9lblRf+frGdWDYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOzjOlUj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639FF606A330
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 09:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639FF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOzjOlUj
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso356443f8f.1
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 01:03:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796807015; cv=none;
        d=google.com; s=arc-20260327;
        b=Xe0hb74sy+DlOo9KpTIKbEObtW1wV1DJqclFG6dvXJEvWaLg4r57It4FINMrB0NJON
         qDXtcPp0zwJZQY0FdwgqOqH72NiblvXLG6O+5/m7mz9w8RkeicK2+g8IOAHmooUlaAPC
         0U8CMDu+elwuF4TI7GrITY/sRj8dXqt7QVHK8V+L1YjK+Qb0Gww7ESgXkG+vO5YGssAC
         tI+u+cGP8pppuHpVwOKFcJ4jVo6rOTMoa6t1SnkFShnCZR7KeLDPsnmSGcQLjXjU3/tH
         6iy+21SeLo4OYqKZmN+hAOtLx1wyqHluwTZZdw30drtL+zaekVttQLXaoTvZp0Yq4+uk
         0LmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RNPnP4Fl/Vr8A+b7fxLitNHfg9xImfXD33Pzc01aTRQ=;
        fh=hXpQUoaHBX2yhH6P+S3adk16bhwptqEECE8H8hfnilI=;
        b=l+R56RNLInUXPKvBvM6k1inDQG7KuOnxIjejZmnFUCCE/Bhgogko+bnR+a2hrnEpUm
         Gm8c1nCP0vI4r4rKHFh8PluBPThUUzLZGJq/sh/l6eSSc7Y57t479wj8An2D5ssptbZ/
         0aJycrbhw7hYxzSQssMtBfOc7H4cs86gIMA5g7k2CCyBkxVp/irqiCZiRPluDJgCdSYr
         0UmjZpI7tEQmeNHrWjIlEZyziDT0tF0P0ou8hRPBoA3cR80hXu3pBzwcudEvqgrhY/hh
         azKVcsisUReqqS1xmZk8wDjaai8jgrrn3uj8AZjzStwRrOjpf/CLSFTfCN3+i8wehKtN
         wYiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807015; x=1797411815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNPnP4Fl/Vr8A+b7fxLitNHfg9xImfXD33Pzc01aTRQ=;
        b=zOzjOlUjTKxTo8RING25AXx6+hvdrBbBHjQgo6GXOS5UVGDSnrV1HNdtRd0kILzIf6
         aghLD5H6LMAW7sHNZBoaodUlPffEbXbU1TAFOK+shFqTCdEReizeuFs26b+HN0HIXQbn
         RtCkPfSWodefZpOiwB3kEQlk9cnadtTQBFmxyqZP68PONgrWRQ9UXlsFIaNyblNRSKmS
         DRc6+tsF8MpqOft1sfse4x06dfTnJ6cLRYgIQA0DeopTpmsK0NGq9rb4fp6s3DlW1I/7
         rzENkvPMXR3qYdMOrhz1SzwHzW/steusp8pC7scsXaz8lDx0syo/FIfZ2e73fQlp7Ymj
         aLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807015; x=1797411815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNPnP4Fl/Vr8A+b7fxLitNHfg9xImfXD33Pzc01aTRQ=;
        b=WtxDKrI3glJtMVpQfzZNip6EG6m/3M4kroiTw0uu9JcWe8doKwRs0ygU1tI+DW3eGH
         /zDPhJ1BmvaTONkJKUk9kZKR24a+AqTUcQI/is9wLpRiM27m4VZRtQPaAeHGBQo4eTwN
         lmkUsnYxNnJDTl3BHYitNnXmi7oRolO+KVdoIr3hztzjUfZY3cbVCHaDWfx8PY5ozsYc
         Djf0eD8ltkydCZo56JQsX0YgVQYyXo5R0v8udU0cHlgX00QpPS5mUG7tY21AhKgKVVL3
         uCfaYQk8xgZPqxTLeO0jTol75YR3+6m5fw5OwRzAB5A/ZbXCkXApQbnc7qDudxulUp32
         /Xjw==
X-Gm-Message-State: AB4q+uHBdtIfe2v+qzTrA1AKu98uXWNAnskObtc6vtd1MzWrOTDrJHIv
	7c3wbuuq5FZJ6lK5pQjFFGPcrNxEkBvarpD56vZrbQ58vMWaTy9EWASqWwKqB8LSZgQfJ/k6dx3
	W8DHeydr6O8P9O7iMhUpuOKHP50hMedw=
X-Gm-Gg: AZFdTZf2S1gp3vcNn2q+89ekQcjPfIQs3vnHJ2U2ibsvf9y34CM7J+mFMftEGXwc7ep
	i/WqtRR3MT2OlZtczfFPjf0srETLr9XpKFotR+ELcLjiWFJHOT0vdRGS8dtsibtpGnpmYSZrxpW
	jLAwsr+i9q+WUs3m2qqKwJwCUNk9i+NpSmP5ZwaDo3lVYzWCgblT9mt/IflQR4Ucwepa4Kc9GR0
	diX5HKVa6irTnIYdOYRkg8cfLNsi50cU0H+aebYJF9QRkBvePDqZOdkmBYEmUO8WRV5aWOg7VYD
	7H8HmbSyWsUl4PWx9tT7HR43NGF/Z4CO2uBy3QKyUpUW/o1Vy8Tr5pCHF9BjStHFVyyC4p/AsBo
	SSuzeNebl1V1jy3Oc3wzvfTvVNfxucMo7v1y2oAm2Pm96gqHVF/pStSOySvQqs3Q6pA46NEJ/Wi
	UXSMd6JYxSB3VCI05lwhctvMO0XabytWv2lvd35FGRIVLEPseiI+qoRBG7KAqB
X-Received: by 2002:a05:6000:200f:b0:4ab:f0ca:853e with SMTP id
 ffacd0b85a97d-4e04b4a369bmr3399729f8f.10.1796807014351; Wed, 09 Dec 2026
 01:03:34 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org>
In-Reply-To: <20261209-b4-mali-c55-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Wed, 9 Dec 2026 09:03:07 +0000
X-Gm-Features: Aa3M54o9wwq-rQAsGDLscTm_vStWwwkIltz17f5PxS1RpkRTAItiqjGXvjYKsSU
Message-ID: <CA+V-a8sFYFGdRo-huRRH6UzCvNo0MwYAPOMtyKchT6wSRYDoew@mail.gmail.com>
Subject: Re: [PATCH] clk: renesas: rzv2h: Select generic PM domains
To: Linus Walleij <linusw@kernel.org>
Cc: linux-clk@vger.kernel.org, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:32=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> The RZ/V2H CPG probe unconditionally registers a generic power domain.
>
> With a board configuration that selects CLK_RZV2H but leaves
> PM_GENERIC_DOMAINS disabled, pm_genpd_init() returns -ENOSYS.
> On the RZ/V2H EVK this prevents the clock and reset providers from
> coming up, leaving the serial console and SD root device unavailable.
>
> Select PM and PM_GENERIC_DOMAINS with CLK_RZV2H so the driver can
> register its power domain independently of the other SoCs selected.
>
> Fixes: dd22e5621749 ("clk: renesas: Add family-specific clock driver for =
RZ/V2H(P)")
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> Helped by LLM.
> ---
>  drivers/clk/renesas/Kconfig | 2 ++
>  1 file changed, 2 insertions(+)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

But I wonder if the changes should go in drivers/soc/renesas/Kconfig
for consistency. Geert's call.

Cheers,
Prabhakar

> diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
> index a02ca6b096c0..1257beca7aad 100644
> --- a/drivers/clk/renesas/Kconfig
> +++ b/drivers/clk/renesas/Kconfig
> @@ -274,6 +274,8 @@ config CLK_RZG2L
>  config CLK_RZV2H
>         bool "RZ/{G3E,V2H(P)} family clock support" if COMPILE_TEST
>         select CLK_RZV2H_CPG_LIB
> +       select PM
> +       select PM_GENERIC_DOMAINS
>         select RESET_CONTROLLER
>
>  config CLK_RZV2H_CPG_LIB
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261209-b4-mali-c55-renesas-clk-deps-dff1b0ae6f8c
>
> Best regards,
> --
> Linus Walleij <linusw@kernel.org>
>
>
