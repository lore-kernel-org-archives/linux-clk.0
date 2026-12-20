Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783355;
	b=rOyO/Pakdy3BQ015MWLcIrVnV+d3KMMMBOX6H5Ra6vxwqQ0yTW8R/IuMzVn14gHxe4gz
	 sgFqxv+r9/3osPwmYtF5hDHXjOqcL5TpbagBJln6raCMVDX+znCWJOnsnKVOHoLKWzqFa
	 lBrYAw952xwCfDW1GRIr0cTw9zHk7ZLjEDAP0E/yIEsk1daQkkQvvKo242yRiYGBn3x8+
	 LcSQigrfXElXi/HE+uE0Q/nct1WBxv45Z5i1dgu5pAyBRpDO34Fzp/QOIK9QYctxtcUP9
	 mo8kgXqKQ+m6qSlmlpRasfjrwa35R7X9LFvcAKd/WfwPSChVzp2aOM/Dr7QyLpkiFiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
	b=EzgeKpvkR6jCePjOb56XVLBV00+nuA93C9479CTtQ6aGDdl/xgiQbpvvwPdtUqZc1j+D
	 S5crPgt4bLpDSsy8Daulp60ai5Ss6f7SF6qXwiy9iMal3BcxCQcJG+hcfj9lH5szfBD6B
	 GzRLvnceDZUICe19FcNd2r3mfsNWclyZEB6LAMNZek8VwGrpbzgglOk/ZkGC1Cb/I7S05
	 IRDtQQ/woE4fprYaoFU4WJVZ29xQVm1ohBy0NRhadWNLGqYrvVXxO9kqj7Z9a2V3uffsC
	 mTS4MRoB/y6E1aLZxHAxhhwMCXp9GHPmXTN7vJ+dyG0tE9WAGfZaDmB+dkqkHZOPcaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+w+hZ8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2AD606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC2AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+w+hZ8B
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56073d44e65so5619701cf.3
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 08:15:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797783354; cv=none;
        d=google.com; s=arc-20260327;
        b=sZyS4KEk1M6Zz1EcBN4uztdX7Ya2pSAkb8oPRO/FcfX0dJ4TTD9NkTCWhtU8LlkqAE
         +/0bRJtX8pcIPvMMWEjxZJjEgKAx0yGM3bN2l8B66Ha12RjqoCQvpD/mVAHCWwTpZ2U/
         RfZpiOuXeQq3ZgDayvkP5MCZGSvM9CQ78LDqaIbvpg7EnkIvbjlABPPt6+gP42fVxEqV
         nCVUNEuJu6Fxd/rM6TmeLr1bVGmG/7MTXKxkrYB+AGWcN8I4jqN0lg9xPAPqoQ4CsQlA
         9DbMK2asChnAIZDRMR2bqbgsxhm9JURaYblb/drm5C9V0DkuY8H9Kpbp0ggdOcG3oSbT
         5PHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        fh=nXEqMY62Y8VyebW1AECuw1v74qBaT9DtU/qBiPc5Q5I=;
        b=YcB1rB49ndivnje7ViQoD3AQ/A19ig/quQQsXpANYARVzMkhv4AOcEFTgDnkNHD9Ir
         Muh0wjYo23NWwerYtLR1hDDN8kyimV4IXknGYAGmKmRnS8azZ0OqBUNUkjkhIwWYbpOG
         A2deexvzNpZhgCcTyjo9UuCw4ys9zwkqYppbXQ/qRe4w6bW8R7SLlkz2eORDY7VYXyks
         MNHh3u4X0NRD5fM2JJstiEcG6M5eKuNEymH/xKXH1MC6PQsY+cQ1S0bprAjAXjPxGJng
         gXI0L0Moqr1LCsuGxLpwR9rLdPqYGItVo7NzCcVAo27mbGokWBETrdNAVRiq4Cm6SZod
         9gYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783354; x=1798388154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        b=n+w+hZ8BcQjwsBi1Db6aLUJmrNxMVlZREI8YC1Npwa32J+mTbYRc2gloDmrlKED37B
         hiCUk2CJuGlBfSq//e+YqG+7zqZkxHips3YuhuXJrvbwBVByDTNs5Bh3JEsw+/fAFc0U
         EZsJm3LIE9pQTqM9cKFdALftPFcw45znQBgqfrXO0ZdL8jEP8zinysRdcrZ+GZPklTP4
         am/a0+6j3Y9D71lQ8xka06JQ1EuNGEnxkb8zp7dja+532IcTvuFXqw1tx3OhUOpWy+Cm
         yZNAXidlqH6L6hWXUZNOA7QOUkwRLkAHHF8crrC5uMG2/O5bCpDClK75AYiyL6iEqHEj
         kLZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783354; x=1798388154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        b=r7mQoKzLsIFW2SgDALBie/h/eKt3hFMCtT4KdvR+PAv85XHq2sfCb6aG75T2bm8QF4
         VpMLmsFORUKCV/mn8VlqhKQ34Y3iNJBoQ0hKYSJl3EbCFw+E/KC7GZms9yU00shXTLbW
         67eaPbHZDeBVQNLyMRjDhIArz5tNAgYyaWGa7127rX2WSZNB0KIzuDHSWPt7PWFe9j/F
         HuzSZk2wHfyxyBOtLSf1y0tKweKgJJFh/LFd2MvtxrkmXiyCVTUwBD/1P9alGXw/nzMC
         kIvtOCHZ9We9vtKJOCBPllMJyV+PWD1xiFnNcZnT8EsuGoZmZu7xa4QfuSxnZ/Nqq6OX
         1kQg==
X-Forwarded-Encrypted: i=1; AL+hErGuFktI41XhLAi33StLGQ6wXyXbJyKDDYYSv5nEtkxaILOIgFsesSrArQaO7md7aD11ur5M9k1kclw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgNNfHZZrT77NMGPwdaq0UcmAbEaALV1VTYKJ+tpp3RP18pXt8
	pTP//eOC9TtuX7UAT8eXSvXIdYJQwQbycL/eu5R6oTPIcg8By90E3P21+Exf1SYoS2SRf6Q9Quh
	GO6ScqaV6VZ194pDyomgUT4RtEEkhtWU=
X-Gm-Gg: AZFdTZfVrmBa/jhbrI1vDpPOTPbIZyIrTtQmW06uZkQ1yuhL2v1TAC4eVt+FYliZeMO
	KUwBHu8kXI7c6Ic1nOGm93UBs4lCt4PLvRLAdo2bGpcmmEVCUzSJj4kKB6Flov/jZl0T5jM5KE+
	dP51nChxq41tx9Y4M0V7q2jWIDzSymYTLFZPfZw9fjQ3IGwTPT2cjdva+kFKZk+Tg40I1+Drfw+
	nY714qp3nMiyskYxZZQcbc9ZaOJlRLw7lsXTfcYwSiyOyPl7VmyZDFMox0WWMHHUZv+H+gm1l2b
	QBGeur2rzD9nC7tpRfnFrIV/28/FN9n5pJUzrbCCaOeT+NamP98ysvPr0/1eIApcKE/cK0eJcFE
	UyGiNem8VQuuzVHaTTnW/ho6Q88p46L1LvBGPEuMQXmtEdjIsr6jQkX2043Jpx8G+pU+rEyuR9B
	E4dCtkqCjZVKsZpt0=
X-Received: by 2002:ac8:5987:0:b0:560:8014:5167 with SMTP id
 d75a77b69052e-56080145361mr9323701cf.59.1797783353837; Sun, 20 Dec 2026
 08:15:53 -0800 (PST)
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
 <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278629@kernel.org>
In-Reply-To: <sashiko-outbox-278629@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:15:41 +0000
X-Gm-Features: Aa3M54pWLyk52HRV54593fVCUuiLDwV_e0iXiGGLx6EpQvtSTgRc2-uTby7fUwk
Message-ID: <CADT+UeCf-50UjG+QyEOgSp+sYRNN2uWfxonynEQvC18BBjvJPA@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: renesas: zero mrcr_for_rzt2h entries alias SCKCR in MRCR
>   reset ops
> --
>
> commit 5738b54c66bd7f28e16a180940a7aeb997d97b98
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
>
> This commit adds cpg_rzt2h_reg_addr() to select the register bank from th=
e
> RZT2H_MSTPCR() encoding, updates mrcr_for_rzt2h[] to encode the bank for
> each MRCR register, and adds cpg_mrcr_status() so MRCR reset operations
> access the right bank.
>
> > diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renes=
as/renesas-cpg-mssr.c
> > index 42236917a830e..ea593507ad3a7 100644
> > --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> > +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> > @@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] =3D {
> >  };
> >
> >  static const u16 mrcr_for_rzt2h[] =3D {
> > -     0x240,  /* MRCTLA */
> > -     0x244,  /* Reserved */
> > -     0x248,  /* Reserved */
> > -     0x24C,  /* Reserved */
> > -     0x250,  /* MRCTLE */
> > -     0x254,  /* Reserved */
> > -     0x258,  /* Reserved */
> > -     0x25C,  /* Reserved */
> > -     0x260,  /* MRCTLI */
> > -     0x264,  /* Reserved */
> > -     0x268,  /* Reserved */
> > -     0x26C,  /* Reserved */
> > -     0x270,  /* MRCTLM */
> > +     RZT2H_MSTPCR(0, 0x240), /* MRCTLA */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(0, 0x250), /* MRCTLE */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(1, 0x260), /* MRCTLI */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(0, 0x270), /* MRCTLM */
> >  };
>
> [Severity: Medium]
> Can the zero entries in mrcr_for_rzt2h[] cause reserved reset indices to
> corrupt SCKCR?
>
> cpg_mssr_reset_xlate() checks the bit range and rcdev->nr_resets, but doe=
s
> not reject zero entries in priv->reset_regs[].  For a reserved reset grou=
p
> such as 100..331, cpg_rzt2h_reg_addr() decodes 0 as priv->pub.base0 + 0x0=
0,
> which is SCKCR on RZ/T2H.
>
> Asserting or deasserting such a reset then performs a read-modify-write o=
n
> SCKCR and corrupts system clock configuration, while cpg_mrcr_status() re=
ads
> SCKCR instead of returning an error.  Rejecting !priv->reset_regs[idx / 3=
2]
> in cpg_mssr_reset_xlate() would prevent reserved indices from aliasing it=
.

ok, will add below check.

@@ -886,6 +886,12 @@ static int cpg_mssr_reset_xlate(struct
reset_controller_dev *rcdev,
  return -EINVAL;
  }

+ /* Zero entries are reserved groups, which would alias SCKCR at offset 0 =
*/
+ if (priv->reg_layout =3D=3D CLK_REG_LAYOUT_RZ_T2H &&
!priv->reset_regs[idx / 32]) {
+ dev_err(priv->dev, "Reserved reset index %u\n", unpacked);
+ return -EINVAL;
+ }

Cheers,
Biju
