Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775520;
	b=PrpQV7d5+ekSxq7tFryJVLOur6hPn/OV79iHrTgGfR5X1QpALKNyv5WU8Lvagka/Z02z
	 M/Ox5B/5NP6BS7fayFUnsl7FJ1vFZEh3z6Gp8oWBVcH4w6LWuLCNnwfRbRxnrp8NSBBSw
	 j4lz/Q/u0qbCTBn3skwVmfEdMqE10MbHputgbwiChYMQQ/WLtx887y3v+u4LkYk7Dw7ui
	 PEsOdvtgqeik//ZBe8AuO9OFJbKgPiWBSAE/30rlEyinsgjuF8AHanNY+kBYOHyRs8eEg
	 Ynq8lrRSWYXWJP6VjxcglYDo0ipG+dL4ChO3IhZ14LUdNR5pnN97RKP3JyRGAM22VNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
	b=3ePgJ8kowEavLrLi68GCo+N1qslGFidQhrmYFLfXCGa1zGRA6u0gE6361rc3PwAo7pZY
	 ub3JlLOyZ5+tlvmYarazn1cxcy69t06OFuzuLu3yp+nHBJsmiVKHTLNgA86YC+26xc/KX
	 JlfV6THMZkTwCUhbPbiGpq9i0BKjA8kil9YWYzhABBobQQdQnZ4F5VvYNiNTO7o5JQHYA
	 iNXh3nzRsnzN+9HHM3dhuE80zq5aS8JN5NX/+erQ7QhaqG1Gg1sGhIWnwyM9MoRmBCx2x
	 cGJBdQ52Mshpvvlemf26Hx65vFyKNrxXiRbfUnY9oxUS6BwwrJgqPOrwGvJAkrDOGew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jGk/cABt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84951606A32F
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84951606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGk/cABt
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56073bddeb9so8514101cf.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 06:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775519; cv=none;
        d=google.com; s=arc-20260327;
        b=Pt/cqfaTdOk0t2WqRJkc68kuWgcnm5am3ASRuinaQZR2teaZvLV8vVsiY6MFMUT1it
         mpcMR+CxL/XgNagZIsmCiZmlJPw7UCLsmVGYJPAau5PGDdgEnf1knoQRlPl5WAa2E6UO
         8uKKYkNvscNyKN3xxdSxYwDxGxWS63p+vmq3+A5FY16KbVPBL0MIiIZIofslDN+nco9/
         pJFNHkIBVbmLSXEnXtC48YKT7H0S8ZUuRIbQjUQqs4yMk+kC1SAsd2y0Sy/UP2RlJDRP
         TZykn+p4ergrZLR0QwdQ53G2G6JEw0KTfeHdYfwEZHugWaESRFsxJ0Asl5p480u+Yzbf
         ItdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        fh=E1doGJOICRfzmlLtlo7bcdC23Kghx017fFoPbVVqv2k=;
        b=U9EGO+IWENdELEcB8MngeIm6wUDgnaUDt66TYLjXSu1EVrMan4Z4kih94TZ8qMS8DD
         J+GI0GWX1FuTCJdZ4YAXktkz8QmpGQK3zphIFdhb+eMwfPeWIslAiqmgrL7/bNl2sfGG
         eagfAitq7KC7y5FZq6ketCl2uiSu2FKApdXWkorY7y4o03+VKkZjBZUPpOk9GDqt5HDZ
         hkqb9sunShJ956S5yDeDKU4degcm7Hllk5vpmujIyZ8z36BOrkyyOuDoRhqYkQD7XpMD
         J2iDUDNv/FdH8EAFaNO/G/RZ7yVZKB4owZYvQqNrYpKKBdU0035Ts+9GenIdl0Pje+vE
         UCHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775519; x=1798380319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        b=jGk/cABt007jMuubHSBR4hGwLlVVz3BemMmnWnFbWE3NnlMgrHI8IHOsre9OeawbG3
         KDGBPgu1d6wUpj4Bj91OZPxYtZTzsb2Jk5SAqintje9LxoxsaN+3Pw9j3T0d6PUOuy4d
         GgQD3bSTz5oB+VjoUMx52ftEUlvBFFgm9TiPtTPoXK71CRMneW0oOQLLyBE9aMcwuSmj
         shAZP1arviRUwBHa+ruHi7avue6RJ0AGUHR8qxdSk4mIQCYF2fQB1W6gaSD6U2OvQ3nH
         MTC8CoiRa4nYsiuANLDzUpuhS99VpLHnZDQDTzCCJExcc7DV/MuCHNo0d7g/4bqmNSzg
         ENpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775519; x=1798380319;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        b=mTYItGGiVEVqnACaxyqB+g7699EGMVa4xkZamEWY5rdhmhdfg9iH0HjQmuuXf+D2pc
         DOE1ilIbzvAb8NKo2a8jYSQuyyymiLji+3hItDeMb1oiVGWMtKj76idd5BGUdRDjcC3q
         9sts9EuL59fBHBQBQqQPqb4C9JO3lhcf7j7U3ZcB5SKmMnUZgdFM3EMhvbqC6HxpSlx0
         Qg9X8SQ1kcQpbouZOfO/vrue/rya8A3uNCTTeTgW7nqDe6SSRf/w2SzvzbonQlHxZhg0
         8LsbH1BejF0rvopUP1y07Hh/cnD9Tae8vhruNI+ixvrAbSGHjX4irpbKd5X5/L4HFiNw
         y8IQ==
X-Forwarded-Encrypted: i=1; AL+hErHhIIhrKvebJFlFH5nGme4ipyntm/pSueFtn2Vx4MJPaBnkMU4LuOD1nwr5gKY578dghOYvbDyiQCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdbj+fqR5UPWz+yQgTEUIMN7ppAtkvqaRx1pzUE+4yhRcaKBsB
	6XlP+4achVzg0EzVMmeIc7EdON1Z8S3w/hWpu17kweRDr7gaa8iXKBDAkm0D70U2oaEuvwJTHmE
	tQ/Ngh9f+td+HN0LNJwuwnAq7t1ikgOw=
X-Gm-Gg: AZFdTZeK4j1sWDDHtcnSTO0gC9KuFDH2eYoVskJ62BE81a5h8vW0bYE8yJlsQGtO+MT
	Em0yxVxDpca6bCeE3DhI45BCB674wm34HUGhO8sYeWmAglls+ak99CW2xc/uyoIAzgHk/pb4jKB
	q7xYUsne8/UaWaJ/iVEq44ZaXiOr+ftmKtdtIsgyk40Jd1/1JYI120EFm2pyDmDawXZ5WWqUFjf
	zz5muE5sxqJyFgLUk3fOmIOp7kR2aPp28fifuB4Aml6vBN0Z/trrPEbg6OeKCSFNJ93ZHiWx/NI
	7n0AsHQQ0Qvs0u38Ekou3bxLAmHnpvzxTrzkhAJptfiNHKCF+toxVXkXI/uCQ+SheiCb0bf5E5V
	tzTtknlzKCUhJtU8lLO3H4AZK+A/Qoh2EFIbej1OBqhGh//RqKfG6D7D0pCceT7HEJwGTpzD7y5
	aAdhCMEgyb8fhpnVI=
X-Received: by 2002:a05:622a:4105:b0:560:1f4d:d469 with SMTP id
 d75a77b69052e-56066a01addmr87287091cf.38.1797775519466; Sun, 20 Dec 2026
 06:05:19 -0800 (PST)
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
 <20261218-t2n_bringup-v2-7-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278631@kernel.org>
In-Reply-To: <sashiko-outbox-278631@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:05:08 +0000
X-Gm-Features: Aa3M54phBK4I13tuXFeoRPUxiKEzeLRYON8y4euEOC9PXQjdmCrRpv2cCDIuLmA
Message-ID: <CADT+UeCv4Han0AqkSqBbzQ-N+4PmvzDWZK5zOkjv5N=kuvzQAQ@mail.gmail.com>
Subject: Re: [PATCH v2 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:19=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Medium] clk: renesas: cpg-mssr: unvalidated mrcr_for_rzt2h[] slots
>   alias SCKCR
> --
>
> commit 60b214c7b15de4b99d59fb55c0f869736ed0028c
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds clock and module reset support for the Renesas RZ/T2N
> (R9A07G076) SoC, reusing the RZ/T2H register layout and adding the extra
> MSTPCR and MRCTL registers to renesas-cpg-mssr.c.
>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..ec2d8a11404b0
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
> > @@ -0,0 +1,153 @@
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
> > +     DEF_INPUT("tck", CLK_TCK),
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does the .sci1async mux bypass DT clock-names resolution for sciextclk?
>
> DEF_INPUT("sciextclk", CLK_SCIEXTCLK) resolves the DT input into
> pub->clks[CLK_SCIEXTCLK], but CLK_SCIEXTCLK is never used.  Instead,
> sel_sciasync[] hardcodes the literal string "sciextclk" and
> rzt2h_mux_clk_register() registers the mux with legacy parent_names via
> devm_clk_hw_register_mux(), which leaves parent_data and parent_hws NULL
> and falls back to global clk_core_lookup("sciextclk").
>
> If a board DT supplies sciextclk from a clock provider whose global CCF
> name is not literally "sciextclk", parent 3 fails to resolve and leaves
> .sci1async and pclksci1 orphaned at 0 Hz (or silently binds to a 0 Hz
> placeholder node).  Resolving the parent from pub->clks[CLK_SCIEXTCLK] or
> registering the mux with clk_parent_data (.fw_name =3D "sciextclk") would
> honor DT clock-names.
>
> [ ... ]
>
sciext_clk: sciextclk  is a fixed-clock  node in  r9a07g076*.dtsi .
Boards only override  clock-frequency .
So this is not an issue in practice.

Cheers,
Biju
