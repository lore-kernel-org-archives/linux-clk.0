Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335203;
	b=tf4QxnLxOcHf4BYPzQGBEdCd/fX3SNiLk3enq6OMXutniNW3U74UtR2NRbt3qf80uQQY
	 vHFURgV7nc+Dn/ZFP254P2DmPCGcY/OsXm98OFs+T1or/2JELEIcfSnrSMaoE/e5fNFxk
	 dHoK6L92tC6+l9ePZJMMPSUMxHw02tPp8p0Vpe9QKTfVSIjQczGQe1PZTG44GeyT0UYtD
	 yKNOtsPoxclqD7m+Pgk0rNccORry5RleHeVdn05D3QxjQ69I/OhCp+ZWLhLdd8RRdbUGC
	 dfhwCCYEkWjzdQ+rX4ju3Mr97y3lKGgwtwJaS+nEkUtLcqA6PjB12RzPZ1dySYYMUtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
	b=1uANYxVpm8gzs3bcILuxbGldm9OZWjzrJGj8SZoRPrvU9VVrPjAAYBBvwYgA8Mx/PBxE
	 eRBIfXr4MHv9aHW3D1NmUeG+W4OkkXz8P5EhVoeRg0Px7j9imvQtoLNQEUvKLMLtzeMM9
	 Zbj/m6AREzfu//kFQE3IdEevNLBKLInuhW8wQpouQb/jTXPuntREXyWGJE73/dzfupzT0
	 zQnW9j/rDZwObt2J3oqlMJ75zEUlz7s7nvL08K2IHUZlQspwbvmj8iWCn5oXg4M/NKjR7
	 bHsvNKwmjqs+J2kJgBrHqhob2oOzE6YVh5ABDE9tXHCFal3yPJd2Ml256hd1rxzbkeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SO+XC/wo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDDA606A336
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 22:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDDA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO+XC/wo
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so220479f8f.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 14:00:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335201; cv=none;
        d=google.com; s=arc-20260327;
        b=lUeQulieP2dQ/yiPjCfUmg34JvqLyjLE3VGTayw/nvlhxfO4sBJVEOpG7s1uAQ7kxH
         rPW0mHYLxOkIJVWyYrFVq8/dhIcMVJqkfKOpnjEwtJJczwDKn2Bu4TT/Y0xeRbMXu5p/
         BUAStvANd/LUcnU8p5UaLq5KTgGYRPvHbBpHr0owAscC6o8+ceCwMusYY595eXHZumYF
         ClgM9xc2TJ2Uj6lnt9xofQgP6cWfzoztuZr/ehGM71Yhl6HPdkHvP2k6zQUmEvS7XiRk
         gSXM3GqlXyI5/kHiblhDh0chz8kom+oGctfNuTtrnDLJtNqrXHOwgZYIrt/pPYm5zMGK
         UhNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        fh=BUsbJo7m3pwwELYtRNN1OMywPUyTSXzz8lItkQNUHMg=;
        b=BXKAV74428ieShU7CXx5OIoCzCq1QkqBWAp5j4cvxxivLtZ3iHmdUQBIArd9YT/L4m
         AyKuRZPgtDZP6mPPedYN19MqkfJ0vMzEQmsPrTtvbFRDHGeZQSfSyM/xO/ssI+LVydpO
         thCeiybOJsRaFh/MsxHX+gkV6wxgznSma/4fwCJn0mYS2x2dyEjjmgOavh1wlFOEq0aA
         5NbzchCiEMrDEAcnc6CVrVP+82d9rWYyaj2tgLjEkxsDnzpLRAg55NGFcQiJyHB53LHn
         0yz2eGOAcYEN4hxe/p7aXkI7HyfmsMLp27togLdsPQcoUNipSQuEDGBlkCy0Va351tl7
         T8DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335201; x=1796940001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=SO+XC/woz6FPWwQr7o0Rt5US5UU5EePawR9dViqJ7UQVyZiGIzn1NPRCK/ovK7/axa
         yueDpEu6lmbxr2AsAxPRKPrOt08J/bRe+LAFjSJWIUW0m24u9TmeH0HyXWZ7GwXP5Hkh
         oAn/OGHEvyKoDPW9LpF3fmFGzKKR61qDWgmt7hvKUNL7pksM4akxaQLIKgPXzcomzT+W
         u3nQwkE0F48QvhBpcfHFnTSCr9kZM9hf6Qsvyv3z1aQ+Y/wbWFBMrFsachC66b61sRIf
         2coM74c9dc03uu5+ecB5AKAW+reHpDAiEKR71egiCyTaaDl/l/NQfz5xatcD0xPbmeGp
         zlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335201; x=1796940001;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=waEmGfkdzjw69+KIIXOUx6U9gkK8xppITgqaP0akgy7YdJgV/8KGcJnz+0Zl/PRl5u
         6mtr6LviLeIgPvO7GUfkKP71arK2LKCMQBl5MlmWHRCVSvJhdPy9Goz0iU9pu4pftzYv
         20XyRFnlcKBXyk91r5phUDgprrjR7RpVrMMH7EQYg5Hri8+t5BV1+WEN5g0UprB4v9da
         2X07TmjQQR2grTcO/z6QqlOf9Yhtld/akRpkN1dXDlcwHomwbf3klDFyVdsogVtJIH+4
         GMK6AFqEqRG6cCNK2T9L9Yqd+5GrYNoi07oKbXoxw27JoFiUkX+0ZwTlDULxc7WlS01w
         rBEQ==
X-Forwarded-Encrypted: i=1; AL+hErHQ48UM0lXWv2bzAZs3rxxE/ksr1klJSTf11/paMAYc5W4Wn9iguvPGNLHIHsHn8UVeivEViqrcMJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FIo0TedZzRV447XB+uvLVOZWbw5qg/QJkbdTy3Gwubnsv1BV1
	cbvmbl9Iijccp62xlanxLPBR8GxUyXqrDvL64/jGxG10wIjB9iyl05iYKG+Xf8I3FEsyd4LM1wq
	k7k3FpQ/KAGR2XHJqQdKwJAMGp10Xn24=
X-Gm-Gg: AZFdTZfJ9tpDddS00c7e7tfronvKzSDaSLamVvtpcWx8lq/PDup4dteOBxkPWmri7bx
	i6hl6FiES+M5YMpJaIbFoObego3vfa9ruFxZhf7TKL/AXwUXSjPqiejQojJ8zrP4moIhJoOhxOs
	9N8g17QA5l8VEmaxXKvnHTE/25Ay8khIaJJQ7C07GHTJEGhNQbSOZwshGcRpb3FKjNgGPVA0WuZ
	XufzP/pucEUsqYPT0aeYkgCFDq8IzttO4VzaJPu2YAewtPc5XelImkKp/rol/MmccSP94pRfQ0X
	rONuvXoTesliU1Vs1TReOPGToMB9mVP6Q2VF18YUfhy3SOyYU1dumDNz2jJRXXqC1ioyHieXtuo
	YYC80vA4YRZH8kMNWXFGGPUvN7BOkBkZJQM1nD+utCjow6N3kI6I8/LXc3vk4ulmzcVPTePvTr2
	HAP4kbTUwdbVOwkOUhRuZZttq3capc3BNtDcCOvhn1l++SeUAvFe2O0gecvzLc
X-Received: by 2002:a05:6000:4710:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4d1eb7d82d2mr321856f8f.51.1796335200934; Thu, 03 Dec 2026
 14:00:00 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 21:59:34 +0000
X-Gm-Features: Aa3M54qD_CxVvmw0AHoZdqUxi5ZLdWdL4ForZva-rvLBDRdNEIXYJknUSofH740
Message-ID: <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>, Guenter Roeck <linux@roeck-us.net>, 
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmail.=
com> wrote:
>
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Hi all,
>
> On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> located in the CPG/MSSR SYS block rather than the watchdog register space=
.
> This series exposes those registers through the CPG/MSSR syscon and updat=
es
> the watchdog driver and device trees to use that interface.
>
> Normal start and stop operations use the syscon regmap. Since the watchdo=
g
> restart handler runs in atomic context, the series also adds a lockless C=
PG
> helper for restarting the counter. Existing device trees using the separa=
te
> WDTDCR register region remain supported.
>
> The device trees for R9A09G077 and R9A09G087 are updated to identify each
> watchdog's WDTDCR through a `renesas,sysc` phandle.
>
Gentle ping.

Cheers,
Prabhakar

> v8->v9:
> - Rebased on -next due to devm_kzalloc_obj change
> - Added RB tag from Guenter for patch #2
> - Dropped WDT driver patches as they are now queued in WDT branch
>
> v7->v8:
> - Dropped patch "watchdog: rzv2h: Drop enabling clocks in the
>   restart handler" addressing Sashiko's comments
>
> v6->v7:
> - Added a new patch to introduce rzt2h_cpg_wdtdcr_count_start() function
> - Added new patch to drop pm_runtime_resume_and_get() &
>   pm_runtime_put_sync() calls while accessing the WDTDCR register.
> - Dropped propagating WDTDCR access errors.
> - Dropped converting WDTDCR handling to regmap as this would require
>   resource address comparison to get WDT index to call
>   rzt2h_cpg_wdtdcr_count_start().
> - Made use of rzt2h_cpg_wdtdcr_count_start() in restart handler
> - Added if regmap is available, use it for WDTDCR access
> - Updated commit message
>
> v5->v6:
> - Used pm_runtime_put_sync() in rzv2h_wdt_stop() function.
> - rebased on top of next-20260922
>
> v4->v5:
> - patch #1 is new addressing Sashiko's comments to avoid potential deadlo=
ck
> - patch #4 is new addressing Sashiko's comments
> - Dropped checking rzt2h_wdt_wdtdcr_count_start() return value in
>   restart path.
> - Handled the regmap locking in the driver and introduced nolock
>   version to be used in the restart path.
> - Added review-by tag.
>
> [0] https://lore.kernel.org/all/20260817192540.423994-1-prabhakar.mahadev=
-lad.rj@bp.renesas.com/
> [1] https://lore.kernel.org/all/20260814191415.2110732-1-prabhakar.mahade=
v-lad.rj@bp.renesas.com/
>
> Cheers,
> Prabhakar
>
> Lad Prabhakar (4):
>   clk: renesas: r9a09g077: Add helper to start WDTDCR counter
>   watchdog: rzv2h_wdt: Add syscon based WDTDCR access
>   arm64: dts: renesas: r9a09g077: Use CPG/MSSR syscon for WDTDCR access
>   arm64: dts: renesas: r9a09g087: Use CPG/MSSR syscon for WDTDCR access
>
>  arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 24 +++----
>  arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 24 +++----
>  drivers/clk/renesas/r9a09g077-cpg.c        | 35 ++++++++--
>  drivers/watchdog/rzv2h_wdt.c               | 77 ++++++++++++++++++++--
>  include/linux/clk/renesas.h                |  6 ++
>  5 files changed, 130 insertions(+), 36 deletions(-)
>
> --
> 2.56.1
>
