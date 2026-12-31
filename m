Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798698923;
	b=txpIH0v3WtnJ9X4BcfrRZm14eOj4wmgMWEO474HolBATPjJ/zoDSOL2gBfB6atxumZ6w
	 N2y2v4lUizuAi0hN3rWgpiPrgwypmytuqRV/QMgVtEDntibnfpsjqhXPepXofMZBkTBzm
	 LzSqcsmk7wkOl7fN+1tpzPSHlidYoSp3960olbekZK9okC+bgkOfZjiMSVgRp8X8HxBIW
	 pL4ymeiXQ+fBqObq7R8P82279Uo6jRskH+taFBnBGxhSYgSCW46J294ZP7Y/m4F0ZS60x
	 2G+aBceOJqUt/PNqoM6dFoWiaGGpWCs5EetKI/KuzUUhXYNysjuqXEG/T+EbhYFrFlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
	b=k6cGr7jTfdrE+KXJWz6AXQp4uTkscbAEDcv+AJKdP/MxSAzg3w5YFtd7vInGA1iC5t0/
	 nu+n+KoJiCZ8HNUvJCxc+GJvJunx4yahkOULYQY8nJM/cKMLarp6cnhZRpa8Va0sQdzsv
	 fz+2GECB5WVcqm4QWR2finTlHBEMaW0O/Nm5AxmOLtv987LfzuuOdehrMe1weNk6rUbIm
	 EXKD4F+AxQpIy7VckZ12NvYtswn1hyhdpFsHtDLOUpsyzvtDsL+HGMQJQbBD7IQi5fId4
	 iEB96BP+Lwp/vJEreHWDEed5SwuE6Slfeivh4+YgBZhJyUpRUYGXnwK/tWJh1H14aVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=summations.net;
	spf=pass smtp.mailfrom=summations.net;
	dkim=pass header.d=summations.net header.i=@summations.net header.a=rsa-sha256 header.s=google header.b=OBkAuckT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841FD606A684
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 06:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841FD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=summations.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=summations.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=summations.net header.i=@summations.net header.a=rsa-sha256 header.s=google header.b=OBkAuckT
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so2476178b3a.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798698922; cv=none;
        d=google.com; s=arc-20260327;
        b=NgNCQmpbIazZR2Yh3zAwrxNf04OxcmvHG23N9GMdEqwrjGeqPV1liEFxgPx1Qr9HA6
         b97cJf2uo2zukGoo03Cs1AdjqJua7muiXZ7ZvIEsEgII7uuwhlMoLTAJilvCegihlQmf
         Hdv3UUhcQyLP0KBsv7oRO27UkHRiIJQ72NZhXy2HH+W4DDmfKyFp5eaCBifPMa/IwXK2
         hmirzEGfi8qyHXDGRin2lcqqxWuW9Fwj8KXgSzH5M1AcTbqYD848jCL+rbtKPahY+vyx
         DBYjv6+EycE9vsLS1k+oldMdCw1TIA3a5MZQdXPUcJx0oDfCVyPvTStaAeXANHgToaef
         SKDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        fh=phcPUb5eXCyleeF8P0Cs6GZ++h7r+LIN6JIJgUS/f9I=;
        b=CU8211aiNY/zTO+eW8rwlXtWfIP93lADjW3OMarFUqqN22ntNgWuj3ikqqsCTCQ5/8
         6vv+ucwqspkWgQmqYQecZfcFO6ON7BCRpwIK1Il0RrNcH2MdOLcPNBXGwRmbPvwRgPbN
         xrCmOUIjI40trmOsD0G3CstOHG75B0cqEpNNrhgUunCvA0n7RHdM/ZjalSBOlgn9JZK7
         KRdrxKwyauL1rL/590S0GxPJCba3PgW2zlTOqy3v7FRJQlHw+P8XOji/gXwrn6l98dIv
         4OptmZaHDbHZlZ7EhYPATNlVjydV+kdu+s9EAC2ON60ilDeHrzLZu0QCwk9F3vfimsfH
         D6DA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=summations.net; s=google; t=1798698922; x=1799303722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        b=OBkAuckTwOrjvAKx6Ikuua+3W5ThNKEmhxoaosIHVLrvFM7/jPEUmOhIaPB3YSMI7W
         XhJZavvX6DLP2tM2W4Jgy2sCrgq+TzVZ6LRJLThWUCoGVlKC2jCaxuT1NJ6isr+SiNlF
         HnMoURa8bUDlFRXCfaT73okiHwGGyRqqfZlZ+PkUPFCKiiuoME7pgml/mjGGsEF1YY6f
         GZiKmW/pyL/Gg0RLdIZvRVrEJ/VYVcYE8dIfJraBfax3aeOrh9b5snVavkOpU/Fpx1Qy
         EK/XqzEFEL3Mxk4s7yWRe5AOpbe2n+CAQBvZGDFvR2I0SBqydJLZRJ3CcBSrJ+8BeQKU
         o6Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698922; x=1799303722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        b=PBLvuoyGDpSoxg6dbzGC7h7UE65dN0w2eS6Nq8Wn/3NrvIahyuk1o67SU7K+s//LSc
         Cp9SojPc61NBZayFQ13592sthF5fEpqT7rO77gEBvT5WDDNMbYVHnvBR5dowWslDtOLU
         4EW21Ou3K+DAZ7kbMbTleubEUPg60zAXbJb5RJcNptl+iyfOOVNkz8S3P9b11HyblA4W
         XnaDCpp28kaD2DLKEttuzsFdlPQv7p6tlhOYbNA6CE+jGERw6xaIX5jAk7Wu53xAL9im
         IVMmw+eO8EXxbXUd/ZO8rUQEVx7byX46P6rymE8KIBLIUYkDGKedJJsVt4XO5Zryxm05
         vrxQ==
X-Forwarded-Encrypted: i=1; AL+hErEzUI5izoerO3pmjcaBSLBtxD03J2rpbE3wcSFw3n1W7isJYHcPpN+zZ0ixQVQ4hHChNKe73CWC6XA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG523nuip0fcEZ5u/6NgoJzOlFH7EFb4lobpRR66gtJgit3VM6F
	qyPsT9SweGPbpJFHqkCEvn7EPLpLAVUvXNJd14mNnK7dwiSILOK8/VFewhZuJFiabIkhaE47QEz
	e/0w6m5b5c262CzZ0xjk8+X0wOd7v53IN8/z+cKZEsHg=
X-Gm-Gg: AZFdTZefoEGvbAGZ63ZkkZhkxDp/Iy8x5iIm8gN1cYFtn62AFDvw4DAEITORoVv+ENi
	CECQU0bJCD3d3JgtyrOAnAxxbWReXrgtOf6jNekj82LUZjrmx0ajHAJEhUQXN2RIZu/TaSxwe1m
	SBm+RMcoooCLLnEoDFm8lzC/T6zR2LcSuDsYzHZTnzDA+hBs7jWsH9/liIDHyYj5dEDCTxemouF
	kvaRSk3aLXb4W6f7VhqUivHJpnap7yz54j1aul3BH+lJzeR/2jSjkwKV73RUB3+IpUuLs0DjyWD
	jESBRpkz3+htZZ1AmaSo4fyKBWaLY7oVCFKtA1Tm+ba7HzfEsx5DS0vc0DMZoKn0k9G1cqCf+D+
	b7KcsJPoH2LCtm6eR4oD5ElPPnTXZkDV3G6wxWIJyBP5pfoEg++R3czxfcSB6KXxvXrSFE3vhn4
	djSwWIJI7R47Pd5rLWPv+BXQQ7yIuevDcfamSwTDdxTtEKYhA=
X-Received: by 2002:a05:6a00:84c:b0:8e4:4784:d8bd with SMTP id
 d2e1a72fcca58-8f274c6bd08mr24642209b3a.14.1798698921725; Wed, 30 Dec 2026
 22:35:21 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219111841.3283114-1-liuc63@xiaopeng.com>
In-Reply-To: <20261219111841.3283114-1-liuc63@xiaopeng.com>
From: Rahul Pathak <rahul@summations.net>
Date: Thu, 31 Dec 2026 12:05:10 +0530
X-Gm-Features: Aa3M54rabZn7KqwKL7ayfDQErt0J5Qc2GEZQUy3ewojfXmkC8BzxZGil-V2MNAc
Message-ID: <CABdD5xmXPuu7ppQXTJE+HWTZVCqdQ=CGQs9vUfTqT=8NBzC11A@mail.gmail.com>
Subject: Re: [PATCH] clk: rpmi: keep the number of discrete rates within the array
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Anup Patel <anup@brainfault.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lin Qiaojie <linqj@xiaopeng.com>, Paul Walmsley <pjw@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, linux-riscv@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:48=E2=80=AFPM Liu Chao <liuc63@xiaopeng.com> wrot=
e:
>
> The discrete rate list returned by the firmware is stored in the
> rpmi_clk_rates union, whose discrete array holds
> RPMI_CLK_DISCRETE_MAX_NUM_RATES entries, and both the first reply and
> the follow up replies are copied without comparing their counts with that
> size.  A firmware that reports more rates than the array holds makes the
> driver write past the end of it.
>
> Refuse rate lists that do not fit into the array.
>
> Fixes: 5ba9f520f41a ("clk: Add clock driver for the RISC-V RPMI clock ser=
vice group")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> ---
>  drivers/clk/clk-rpmi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/clk/clk-rpmi.c b/drivers/clk/clk-rpmi.c
> index 921296aafa68..a1bed834d927 100644
> --- a/drivers/clk/clk-rpmi.c
> +++ b/drivers/clk/clk-rpmi.c
> @@ -243,6 +243,9 @@ static int rpmi_clk_get_supported_rates(u32 clkid, st=
ruct rpmi_clk *rpmi_clk)
>         if (rpmi_clk->type =3D=3D RPMI_CLK_DISCRETE) {
>                 rate_discrete =3D (struct rpmi_clk_rate_discrete *)resp->=
rates;
>
> +               if (le32_to_cpu(resp->returned) > RPMI_CLK_DISCRETE_MAX_N=
UM_RATES)
> +                       return -EINVAL;
> +
>                 for (rateidx =3D 0; rateidx < le32_to_cpu(resp->returned)=
; rateidx++) {
>                         rpmi_clk->rates->discrete[rateidx] =3D
>                                 rpmi_clkrate_u64(le32_to_cpu(rate_discret=
e[rateidx].hi),
> @@ -275,6 +278,10 @@ static int rpmi_clk_get_supported_rates(u32 clkid, s=
truct rpmi_clk *rpmi_clk)
>                         if (!le32_to_cpu(resp->returned))
>                                 return -EINVAL;
>
> +                       if (clk_rate_idx + le32_to_cpu(resp->returned) >
> +                               RPMI_CLK_DISCRETE_MAX_NUM_RATES)
> +                               return -EINVAL;

You can rearrange this check like this -
le32_to_cpu(resp->returned) > RPMI_CLK_DISCRETE_MAX_NUM_RATES - clk_rate_id=
x
to avoid potential wrap around on RV32.

> +
>                         for (j =3D 0; j < le32_to_cpu(resp->returned); j+=
+) {
>                                 if (rateidx >=3D clk_rate_idx + le32_to_c=
pu(resp->returned))
>                                         break;
> --
> 2.50.1
>

With above minor comment -

Reviewed-by: Rahul Pathak <rahul@summations.net>
