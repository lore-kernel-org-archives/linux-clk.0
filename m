Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775761;
	b=iFWrup5hONxiYTYJFGO5VRh+CskMGzpsGBlDotlIaO1xfmvBwGD7nqAd+8PAP2/QGC2y
	 HxmaLuy6osnddcljdV3YF/hTUT/ICDQOzTXPyHC144DN2Ks3ol3YxHLPc3lC2ulNTPgE9
	 XZt1WjkzdG3WwDu+GsZS5KbWjsVMynY0YnYV85viAtSkjtsqqiICCQMaolB1nyYPm+eCz
	 Ae9qTxKEnaLyFl6Xq3jFYYJKTnilIEk891XxHYhfygTyjD7tr5LcF7lbAVO80+uwQIdmB
	 ScIse64zU7md3MK2HBPGosYUBJ4yPaiPdrNmxvWPrTud15U/WSmKPmVuGbpmkfeH9VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
	b=eAdhLwVLOAuD1k8PMDku63Cwxg1Hb2b1uTOnWSw0vNP+xT/UrPpWe45M7kiq5uN/eK2p
	 /nBHnONDhssB8fwGQnHeZ4x2eGNTns5FaSnMtrzK3kr2qT26O4i/X5oVzjEPUf9nkC7cG
	 HlhmpozE8tiv30zKDAZdjShutJ58gLyFaZR8InUN1/R8uAUTK30NEAT+CYZjc0x6EQ5Qg
	 lJfCD69I90lqqSkHHIxcmFN9LIwNY917QBjXqUaZ67YSkDpGgPBoGA7T9O+yn/QmunMDz
	 iN+p7SGoA4D18Jt0fbZwAppF0fKZ00GtQkNo9tDWa9pivCtAyEzhKPNbfcnHRF9rKNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvzV4cAS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD1D606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvzV4cAS
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560203069c7so45312901cf.1
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 06:09:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775760; cv=none;
        d=google.com; s=arc-20260327;
        b=ske4aBCJ7n3SLvVaheRyU+z+v40hxdZ7geULmNTYAdltigJyxd6nHsVQoMb0Mrz/GA
         8gR922Qg9fzqWJFf7Gc98/PPdgu+Uxycx1PKRGfNmjtzYiFuCl1RE8nMdUxZl/avlP1c
         EgRag1Bno6GtU2sKC+8bETXHUJVMw6imaNN626W4B7GU7ClLvgVG4z9HYGIGNVVhsRI2
         XdbWF7EXUmBvKoiFbJSMXDVuGFXcv0YXI70OEwEn+1j+dnl3uMJvvVaLIaP39NYVTL3p
         qXN1vlDtEeCr/Zuck9IuYSE3nRiEgnCoYKq9wpT5L5rZSpUZy1AT4DeC4zigZgaNNzKi
         i37g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        fh=1NgKLjXwv23rx6oRQgIiATY1YMLIKydfyBTdKkf1fNg=;
        b=m5Rl9lwHNyxUbWogRNwkL6OkSdWoLLN7YbWU1VZfm/giLaReN1KJ4KiHBzuLxTGT4Y
         9YK9MlBAUd8csOC0SLcEx2KIWLlk7+9K4noV3L5vR1BvWr3bF2lUzEs7EwucxQ7S3PvB
         dux9MHFH9L/A0XiwGZRUnsvEc3nFy64wOGG4OQlQp0LpccGt6/DEBsO6aibnQwYcDEF5
         xa2ZzHwDx89F5vz6n7bSJGxYIoxr0JEIReF/g8EDcV+mKRkBFz0qjh8sNSdvbgipvnCD
         +b5qfJ0Ajc5GtmDU1DNhTGr2ueq9TnHdzhSOE/FR9YeqlJn964SWqbJfQxy4GjM0wTTy
         cqOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775760; x=1798380560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        b=MvzV4cASuM15YAFSPkoz4w588WlKV0cERBEd23cRSH79LD3LeTfqySeMa4BYKXGmfg
         mTDRuh58Mj/tEXaZy0rNMRSC3p3L5jTZuC1AGjdcPGcKfTdwNi7zkicNizBlXLkzaVkX
         A9aCEZ+VwwW4wnilNkgtodYZqoYd10ZxMLh4v1NI3cetMpkYC0kpykGwlCuPsphqS1Vj
         Z2dvmYxKTVZTE1/ImyNpIi8n/dmf4RY5K9nuF+Tv/MlLD4fis8icOilrnd8qDNQwpV1h
         ysB4RQytBC0xlw21e/UPtlt0pWTTGXJSiHm0UsJcmt92TO4a3/dhc3/vD3tVpBYc2hW1
         DKpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775760; x=1798380560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        b=cryk4iwLk7GvTHEWjFEEoqk221G97TOfQS94vync54KfgjmyTorsgWn0gVU1lnxu8r
         BGT2Z+2UhcerW9ZIegxGs/P8owjSA7wGEVxptcGcNCf2E/jf4w25SzXDZd1lYawDoRY6
         O5bLmW+lFPlfLo03DNU3DtCeitCv5lU5kbSrWvMwn6UfN0psAuvUNR0GBm6RQrwX9XiD
         3E9K1hSCa7ZOLNiF/wwhZ+TZz6AsI1Arw9gKc52OgvenKAxvE6Sm70UtHD18YzsYwk6n
         PbmsAvgbf/xHh/QSbA8PvAngT7Vj+A13yza3ohvtnyJYv+JTEeGpuwoZn60uyEzh1J2K
         UCwg==
X-Forwarded-Encrypted: i=1; AL+hErFfeSfz+5Fs7Q+Nh/jW2ssikv2vWPfG9kBWGerJ6k8OUiiarqB3f2sVcIhaFlQesiGVXH7pgiJ5zr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjWV7xhmpPcVn3/uZ1i4Sf/G073XGS8wM5y/T5i3MZoexKgCeZ
	2e4hm8ZE6yJ66Rg6RFMZV/kxaB0LUUj2fpNywYoN75SGTv9qTseF8Sr8P+PphVPziQk33kq37Bq
	QpfMzb91LAqRO88iYyP6clfG6VMvhCCY=
X-Gm-Gg: AZFdTZftWegjMw2KeBtAf7VjLMwaPFJiQZrh80R7vbHgT9i7TlJ0oNZaIJUzn71dyzX
	2EJKgYl7mhFhI9Ox8T2mrMD4rUxFkbmlfjg2jARCtqnj4JC5UM8qPXdouJUKFyH9ZH7myB0VfF4
	8K0Al1mSgLo66mrY81ei1Huv/XbsLjrXCKfaX8rB7MD38UkjY06qAL76vC58sTZDSTm78N/+4ZR
	9J8z77tu5bAS2wCDDPkGsy2f/eHzDxKi5dzECfReDlXgijJKIIN3Alncz377fXBGD0B582sF07r
	M8ypznnD9dA22JKqJtENcDKxYK+vRujeI1rIlZ4uaIQYFMEqpdPrFLnBAVnGqpywFhEMCYCSXGm
	q9UMSJ+o973I6FhSdGENRHvy0ARtPqnx2Li0S+/OdnC3uOnxaKzOK1z1C2ReavtHVi8/eCpy/uT
	uVhHGZQoZjtLBDDJw=
X-Received: by 2002:a05:622a:4110:b0:55e:ad68:7a65 with SMTP id
 d75a77b69052e-5606a64e6d7mr76106071cf.26.1797775759771; Sun, 20 Dec 2026
 06:09:19 -0800 (PST)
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
 <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278634@kernel.org>
In-Reply-To: <sashiko-outbox-278634@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:09:07 +0000
X-Gm-Features: Aa3M54oeGL2KPp-QOvZYolfEf4T7kmqzfU5_kUz6djH7VEdflgU_FTNUrqdbrLc
Message-ID: <CADT+UeCQ5YmyRcJps41M-3jrgCGQMBZ_+xk4QJs6uJQr4xHjtQ@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:22=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:

>
> commit 25da070a1abc57ed3b1bfea8be3c67e686876e5f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
>
> This commit adds the initial Devicetree source include file for the Renes=
as
> RZ/T2N (R9A07G076) SoC, defining the CPUs, external clocks, RSCI serial
> port, CPG, GICv3, PSCI, and ARMv8 timer nodes.
>
> > diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/bo=
ot/dts/renesas/r9a07g076.dtsi
> > new file mode 100644
> > index 0000000000000..5d09526e1ac47
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
> > @@ -0,0 +1,124 @@
>
> [ ... ]
>
> > +/ {
> > +     compatible =3D "renesas,r9a07g076";
>
> [Severity: Low]
> Should "renesas,r9a07g076" be documented in
> Documentation/devicetree/bindings/soc/renesas/renesas.yaml?  Without a
> binding entry, make dtbs_check fails root-node validation for boards
> including this DTSI.

It is already queued.

>
> [ ... ]
>
> > +             sci1: serial@80005400 {
> > +                     compatible =3D "renesas,r9a07g076-rsci", "renesas=
,r9a09g077-rsci";
>
> [Severity: Low]
> Is "renesas,r9a07g076-rsci" missing from
> Documentation/devicetree/bindings/serial/renesas,rsci.yaml?  That schema
> currently pairs only "renesas,r9a09g087-rsci" with the
> "renesas,r9a09g077-rsci" fallback, so make dtbs_check fails on this node.

It is under review.

>
> [ ... ]
>
> > +     };
> > +
> > +     sciext_clk: sciextclk {
> > +             compatible =3D "fixed-clock";
> > +             #clock-cells =3D <0>;
> > +             /* This value must be overridden by the board */
> > +             clock-frequency =3D <0>;
> > +     };
> > +
> > +     tck_clk: tck {
> > +             compatible =3D "fixed-clock";
> > +             #clock-cells =3D <0>;
> > +             /* This value must be overridden by the board */
> > +             clock-frequency =3D <0>;
> > +     };
>
> [Severity: Low]

>
> Also, sciextclk is placed after soc rather than in alphabetical order
> among the root child nodes without unit addresses.

Will sort the name.

Cheers,
Biju
