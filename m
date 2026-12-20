Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797774297;
	b=En3uR2+bJ1RGseMQ3rDRT8htrhkCqGJZGJGuxetSodbiYz3AIt7ExgYe4ke8Two+Z6t9
	 RVMr7T2Lut+PK1wxNsC4qCS5jXanqi9ruQy9Fc7Cs+984wJvKt96j/r/vT9NqPP5echZl
	 e32NwYXvi7MZyJoFfBnxDj5/D5+98urb6lE6cxZUE7dgSJcU62m6KVcAKgQ8hgcEJ+h5v
	 MQ9CKgWQGrfG5BxigqLQgkhyuHSLhR/rHbBYqDt07FYholKSUnqFMm7xZA4zEUofJ10Cy
	 vn1Ixy9VrDF3d/gXvbmqwUIbVwks7frZLkNUWLIMe9A8Tnv65SQBEXSjeY5WysdsmBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
	b=qciaK6Zvhuaqxvd7bP4OMRke30BtZGh726NHx9SSSEczlqawQNNgp7wzss5QwFHMyjYG
	 ySB5zFsn0Ny28rOjc3Bf8ZgNpeHt2LyAC6R9ujH2RD4YXckZMygVV71P6Y/bxk18B7M6N
	 YhrWOJZSexkLHhZ7PfJawZVuUxuPEpEmpJ+nv2QfE8c959YKio4tIC3BgXN12KzsSnkuF
	 8EEzS1x31VONA6vNtBHYm+ghpIAIVwIrP3CWFeKqgm4Vaa7x1chRVjaC4S+6H5uZgwnK6
	 IJ6c+iH8qoKcDYbgRBd+bbg00BLdRSRiDnO51HOsmv69JsKiBbD+rPPLv9ud2/EoLug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bHZvQt//";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B71606A333
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 13:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B71606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHZvQt//
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-560211b9935so35079711cf.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 05:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797774296; cv=none;
        d=google.com; s=arc-20260327;
        b=BE42zT5RG146XK5sXa3Jq8rZVSLyU305A1HaLPYvdA0u03oggkL783gd6XSoR5a1LV
         q13fjno7O2tUjatNz+fbZBy8LQwXyee15HmDvsvpIlINJalFmwUiN99CW2p45mKPasI8
         PKd7qEZ99oHL+3fU4jYAB/eBzA1ursNnhdg49J9rdsBG6KKFmW6ZvblEJ/hOlDuv3qWU
         +PkWiIXu6ka08EaoJgmpju1DJxWKR2uDLStRlXLMLq3+Q2t3MIlNfHAGN6X+R9ICjPRK
         JuXlut0n5DJE0BEQZWpuBmXpAbiO57zefCdLY1o+JSP9QvfkkOXVTR5Nj2u1Z7CQT9mf
         XzMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        fh=hS+HiWsvSuYaBnRZ06t7SzNK69RGc6NGLQUw/J4rA6I=;
        b=RVEDLKGhteRwYWvelr/Dy6omlSrjWMlTgnVEtCLriROg8CFyTCkN1ejSBO6F7Z+Ji2
         x8GWNGxnpvQ9MdgVkWQs1BRH9Jgb1uWId65RVlmdfLdS4GsNPssVCRvSUVBAeNSJRHK8
         G6rObrgPzLiuAmAsM+QWkQWTsYInbkGvaydgI6E7Sh3HzRgFOtxpTpJcsGohrHZ/QS+V
         7/7ZhBFhYXjlz6Dxb3UgXafHybePFcbU/NzDCP4/jbbYoGYdYiDL1oTYhQC290PWLf7I
         LPKrLVAXrdtq70SrHjuzVazu0wTOR4eWlnWinU6bPLtaPD6QriYG130mF6nu8hCu3BF2
         I+6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774296; x=1798379096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=bHZvQt//l3fA+1kYPM7ySp9I0oyv4CMnWC7caFVuzp4Pr/fdMFFvapLs/EaPWeMp6V
         h7XY5Dn0M1EEOUORnaXjzRoBkkdKpCmSlNIyROrag0N3EO960BesIy0W/U0Vujfvz7jr
         GO5r2AwIN49Q8GKCk9cKnbzoaYCvHJoGxrMEGwcVcfte4HD1oGwsXvSTR+K5G/1JDrFl
         jioPrVIHBrJh1hNQiammf4/DMp4ll1vCezkg9FUZ3/WpZ/OI9N1skx79Dcz7tD48lYq1
         u4XFm0utd8ls+9rMo91TULBafTnoqUsxzEVrvzVQ9CZScOYIhlDQHkx1DrfOMWh10EWO
         CLaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774296; x=1798379096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=0oOOSVZ1qGj0ROY6zts7xONo9wT9oQLSg6TK5TesxE+6Gm/gdJU+mR1j1dIZ2OeYtl
         BjEFbtSEywFjJV2tgZQNuasA8kwZgjpz0vVYLS8vIDjP7neWRUQ92WStcipmoZIEFLx+
         3YBZKW8VfLiv5x73rrmkpjjRND1+DJlv+d5cL1MbvhB49mhG2eUHXk1DmMqYrhdsbwSM
         t/DSF9vdeMkaGKUHLembg57P3fjNu2emJdg+OHe93+1n2N1onpBIaR4obHRNGGw+bH2P
         XIpvxhVek4dSRAtrfL5uJAJ+Rjg/YYClQABIMwzSRgX2gh+ovUPV40XSfPuZA76inJaW
         t1eg==
X-Forwarded-Encrypted: i=1; AL+hErEMW9bI/Qbh/ggFL6KCnEUX4Es706b/Lzi+m8x7yLtLPywqoYNk2MTUfqVvCayI5qpeRXVpWRkl278=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCitN/fBis84SQT/TcFN5WGaUfJmV/0eS/KntT4sMpftlkjfKX
	pmhR9OTqyGike36MiFthK2BJJhPBJb47gnOk/p7A0iwfTegnqJpUq2VdWtHufOXDOO7BR/LZUUo
	DS1AfeK+r+Hxb/Da7KttFAYmSqOXgLm0=
X-Gm-Gg: AZFdTZdMRLXw9iFsRNPNrAjpDo5CT9n/rcEYxwbmno0RKX7gcZpLEgtQvOABBbk5m58
	23JUXCNn9Hr61vupEtZIE5bAeGz146TEngmcamzRqPX1+OdTskC+BZ4hlQt8JEFSzek4xSvtfrA
	58li4iq/E4J/s5UGSMQafbk3rNMQgExQl80zvfUpkisObR8bijqbvjxPRNRwMJVDa3XZob3Oqpl
	0U32q+oYiOvIWcBipIHlllddEDrpo0UkNoQWvdgx/56Ejqs2jtxvLNTUzvo8OqIz//2TJ4rewwi
	6wj6o3LuWlX/8cCBOwdV9uXd6y09BSOC83ohgegpSOuDnUDkQvF6ZmHqGcpMXYeu7enJSsTiIvF
	eaT4iHBKdoQ1r/XdTHrIVd8aPAQA2szZ8YJog+XRGUysjhE2StwHYkyT2JYV6JBsuGJYy9pYiaz
	mD6+d4HE5KXydK4M9fdAinzjRMWCh4xXIx/BGd
X-Received: by 2002:ac8:5fc4:0:b0:560:7791:8ead with SMTP id
 d75a77b69052e-56077919368mr33905301cf.20.1797774296336; Sun, 20 Dec 2026
 05:44:56 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278630@kernel.org>
In-Reply-To: <sashiko-outbox-278630@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 13:44:44 +0000
X-Gm-Features: Aa3M54qT-aun_GKCKF2wCsT2KGPbaiFSoZTvIZxnVk9qddVQ40w6fCChagPb1R8
Message-ID: <CADT+UeDn4=5LC8qcROcLTe8PqPgHwswe4GjJCJUML9gYFhjh7w@mail.gmail.com>
Subject: Re: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config symbol
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] soc: renesas: missing Fixes trailers for omitted PM and
>   PM_GENERIC_DOMAINS
> --
>
> commit cfe21b4b28c7e6b7735acab3f0ca01388db26747
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> > soc: renesas: Introduce ARCH_RZT2H helper config symbol
> >
> > The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
> > but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
> > PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
> > selected.
> >
> > Introduce a hidden ARCH_RZT2H symbol that collects the options common
> > to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
> > select it from the SoC entries. This fixes the missing PM selects and
> > avoids repeating the same list for each SoC, so that other SoCs sharing
> > this IP (such as RZ/T2N) can reuse it.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>
> [Severity: Low]
> This fixes the missing PM and PM_GENERIC_DOMAINS selects for RZ/T2H and
> RZ/N2H (without PM_GENERIC_DOMAINS, cpg_mssr_probe() fails with -ENOSYS
> in pm_genpd_init()).  Should this include:
>
>   Fixes: b19376dee3da ("soc: renesas: Add RZ/T2H (R9A09G077) config optio=
n")
>   Fixes: c7968f5e7c7c ("soc: renesas: Add RZ/N2H (R9A09G087) config optio=
n")

Ok will add fixes tag

Cheers,
Biju
