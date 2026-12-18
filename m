Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797553195;
	b=esi5lWvT7CzVSC2trSQWxzYMjo5VwClt0LS+YlI1vi4jS8QkjvpbLJXXrhLheEwlQMaT
	 l0+44WJZOakITG18AcZFs9gMLzz0KIUu4eUlkWoMJLpvJjvPjKSWmUUyYehFH6IUkPOrh
	 tCRownqzKTd3xTZabKvf0PovPcidm3fUe53uaFvxk6xxRihGttaSW+Hv6kG1fYDGFNUFb
	 XEuzQd/kaU295F1N1Y7JdEiTLBJZvlMao4kW24Lx+CZfnBzY5NffRCazsVZba+MYxqw7H
	 cq5ClHIO9hTYM7bb+S4q65zQfWKZHyomUQE5U2Yf633CjQlQGxuM747GHkuifKjKrBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
	b=cz/6qaTwQ9jKTC/vXISZ1eWXTqcez/dCn494SW5nDb6HJqpelMPZ847vtFOpQXCGb9D+
	 vwl+DygM4oui0FAcUCU6Z0rJU1cOcNe1I03bMzxW6K1ter5dgJTYlWETJNbQjJ52dw4mV
	 z+bfxjijv9e0mReLzMQ65A4T2MJw0A7wt2/4WyOh7SQwb0fOY9fryKj7kHWhqXvFLbPcR
	 hhlLOD/LFArHz8h8FAP0xnIOmKOE5NnjCHSBgmCpwIWQC4bQAADyt1bkOIZFlr4/ZmLoZ
	 AxpGI94kQIF0WBZUud/gn++By+EkaOGlPqMWNmael1ANRT5HYSLNg2S2SjSZwe9MmeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjBb7OeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70965606A323
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70965606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjBb7OeS
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so13870231fa.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 16:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797553193; cv=none;
        d=google.com; s=arc-20260327;
        b=Af/v51y6FlpLalkNV6P3CH/bxORkU+EkPFvPJqXJlCjNyVGycu/ZWXf+3qQNVEEG0b
         VrrBR2Js6QCBDdIqaArb019ZOwXEQz4iBHA8QIdW86F9DehO+58Cdp7VYQfCeyBBretw
         xYVovV2DLOed9ubvJJR58BES20uD97Zl0jE2TiiB+4ddwjYv4jSr7P28lksY3LYIPj/j
         NkXEEn/4ry4Ls1zHKlnK9G0y0fTBL2c1yznkyJRZ1qT79oa/wih/XHAElWxgcSrcGNoR
         7w6cuszRhSfOrBP63s3rs9BK6g/jdiAuEU1q2rZRNpG6t78h4t3TIXSnaBG8ljxX3TuU
         TaAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        fh=+1meIPrX0M1DB50VQdECT7f12rZ4OwF6auE6mR9EUhg=;
        b=riloo1sPFu9mEkq/bckJ2QMiXUINycMtq39hGAojdOGy5Oh6De0p44NNYmKapt72d9
         2DUQVuapVQnnITcxlBBLQHjpat1iJN04nM9cAmyEAWnRgnzx30yOtEztWStHDJhGRPNq
         h7TFjHBu9EEur/O2Ny+G9sBBuKGnU56KuVkEQfGrP1351AT3nG0tJ6EMEASUew4unn0D
         6YJw3xxArbLC/EWt8YhGlR3F5osjZAkgbtv3rZjO7mXe5olsAr/Hlh0JOonZBV4P3/Sj
         hI2dx4rA8NbSq4ztmDgczTuOgzbPSxUjcmJFLRwQbRe0JFROvtmPSijqbDyEAkPhXz53
         +Wag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553193; x=1798157993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=kjBb7OeSY0ONrgsRet6r9IAaj2UeKD4SckhHEWxIz7rNR/n0LYJk+ElElbeSYueb0A
         0lYNgQiIuQdFYiAhhBL25sr0KOJDIpmvYbIb//uZkKa+YcG20xz58QfFvkMu/Rrl89RG
         mdwjxgiMWSfmA+GmZwlev12gQHiS3ckQDnNbOq2c2BpxbOiHDJG4cyl9BD/fa0OkGp0a
         Ghl0WY2bQFg9eJYeHAxT2XQ/nnJWlCbLd+N180qnBhYJVvXZUvQ8k5QscrO5YBiJd6qn
         OyGei5Ua3qCAcUz5jdvHdOuglomhGinXNcSJQK44g5kKJy5+S3zzZHrnpHcX0Ezs3PHc
         Te3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553193; x=1798157993;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=w601+HpBcwzQhycclX9G6E+ZAkTJ4GkriSdnYPeVzAyxLnHj4TGZEOKq1onxgvH6He
         7QRrYY2tUSTwYrsvF8t1hHu1ZW84xmS+NHQ17bMzpPoMYZ5ITVTHi7BdkO4AYPET2TTC
         AxrLPMtzMy6o+GwUKXuhKURceZ3CgO2tV6/a32szZRrj8c+AS1g1F9q2pcflie5U2pcp
         epT79mTTO4hgO1arxMUQ4oaRhJuzi6PFjh2UORk1obtdANgFlxoxPsHUzF2+Wxx7hQuq
         sbUfu/+kx2Nvxe3H3sbSwAP41d41Zi23zK44jGOg4+4bvuoCaA0j1449V2R8MhaLbaPU
         sxVQ==
X-Forwarded-Encrypted: i=1; AL+hErEWvTUOEtybHRGkUrjN46kTNaifHBwPW9VDkjiUop5FrabaWBDViaky3gSsSRtwiKXWTjDGgX9ZHBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1bKzLZgyw1A9Bg2I4lzBAjf6CDEniiV25iSPgpE09Cx+BFc16
	+6GG4+TbmD6TbGs13KQdERstJ7BMI5lV/fiPyQv/XgC08tBQDwExINETxvJYuoNX/tp1Tdr2Nil
	2MwiqfgC7KRVJ/jKG14UqlFVAkiLbYoI=
X-Gm-Gg: AZFdTZet8IU7MvK7EaY1Z71GuDNBgRlcF/Uz5z9B00ykeFGMZld0MV/nxURfbiVtpc7
	byyk9RElSDVPfejSjzVgdh47s4letIaisnmGmIQb8lxU/ZJ72jR/a0abRqP9Njes6u4KQPODOPW
	5JV6OBIrmo5iFJ7vdzBs0Je7AsGquyJIoadf/4xU9b6IwKgkjiMyUTm1iaD69uJvSPo501YlOt5
	HMZlAXFJPxJCvu9DplRhvryYyrNWwKOPmYSW2grVxUL9w4xJOrhB5Le9sCusEalyryL58ArYxTZ
	o3bdIETyHO4AgYYBE4JMZuddSgE39C4AVumr6DxN+98BYpj5XEfrC3mmIs5kNZTvqBUM6Niy4Hz
	wbvFQYkzy3XsQREhyhmkTe/onuYbBlcLfbuFFms+zhqGqeNt/ems+c97Aj1M7aq6kQcST3y6kUp
	EljJhTAAi7n9crjrqfRU0Ou3PDCU051rIJpLzeI4D9/fcu/CA=
X-Received: by 2002:a05:6512:252a:b0:5c0:13f:9b6 with SMTP id
 2adb3069b0e04-5c55af1e6dfmr951616e87.54.1797553192409; Thu, 17 Dec 2026
 16:19:52 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260901193720.1066686-1-Frank.Li@oss.nxp.com>
 <20260902-wonderful-tangible-warthog-d927f3@quoll> <apmmRsFTqSIxvfi3@SMW015318>
In-Reply-To: <apmmRsFTqSIxvfi3@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 21:19:39 -0300
X-Gm-Features: Aa3M54rr0d2V78Fidp90di-6MQGhRmTyuoKyOY-xG_fwDZnS8xoSH8u3xeeuhkc
Message-ID: <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Subject: Re: [PATCH 1/1] dt-bindings: clock: imx5: add assigned-clock* properties
To: Frank Li <Frank.li@oss.nxp.com>, Marek Vasut <marek.vasut@mailbox.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	"open list:NXP i.MX CLOCK DRIVERS" <linux-clk@vger.kernel.org>, 
	"open list:NXP i.MX CLOCK DRIVERS" <imx@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <linux-arm-kernel@lists.infradead.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frank,

[Resurrecting this old thread, as the dtbs_check warning is still present]

On Thu, Sep 3, 2026 at 1:54=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:

> > > Without explicit declarations this triggers a dtbs_check error:
> > >   arch/arm/boot/dts/nxp/imx/imx53-m53menlo.dtb: ccm@53fd4000 (fsl,imx=
53-ccm): 'assigned-clock-parents', 'assigned-clock-rates', 'assigned-clocks=
' do not match any of the regexes: '^pinctrl-[0-9]+$'
> > >
> > > Assisted-by: Claude:claude-sonnet-4.6
> > > Signed-off-by: Frank Li <Frank.Li@nxp.com>
> >
> > Then the DTS is wrong. If this device does not have a parent clock
> > input, then assigning clock parents is wrong because it is either
> > contradictory (you said no parents) or misplaced (clock consumer should
> > set it).
>
> Make sense, CLKO may just use for debug to measure one of internal clock.
>
> The boards is too old, not sure if it is really used for some periphal.

I'm adding Marek, who has access to this board and knows the hardware detai=
ls.
