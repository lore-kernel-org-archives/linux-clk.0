Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714973;
	b=CHU2MoynFW+cCu4V9M6vvStIQ9NnBgFcjaOVHfN4ywMprUXtFZ5fwPI1zgkbIVfyIPw3
	 KLicldXlCqeZAawNvdxgW8dKAiRoHNTSJvnnmXeadi46KjzJ2RloRxBnE1xTynVTXILYH
	 WiRVCAjRYY1P9yKpooEUmumHFNQRSaYJq81fi6jLVWhWxO2aHlVtqnQjP1Rdhrz5hy8o2
	 LaMJ7nMpdqmhszbIuazCwYX/u06PKlzwsLEeV0EIx1NFdbplTQ3BiFkTSRzef2o+Wve0/
	 O0NToMr05qiIzW8KdyRBztNC1anbvzPXaFLXjWZ9kFtGRz8T6Cd50p5B5eOLHMTsaFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
	b=rd68/xUE9qQM3r1MKonUgBu7QmO+rCnJW7VKbF+1Ah/e93TFxQYyN6Q06QJ5ceCmWJDS
	 2tzzBjceaVBeaoo1JTZy94gk9nmNI24H32ioLHTBAoHgErGplaLibwMkvXFE5Mr9nKShw
	 yDwviA0wUp1e6eWHHJQ5ECtO1NGkqI6WmTwQO8ic3qC6noru6xLK/5h8Snp/rTfaGAFAV
	 36rlapT0foVTwD6N2dhmIh3UntJ0fM9sEtYkOaZoryyZgi9lnjquYfG8YWRknjmh8FxsY
	 0N0s+91KjXdiJsiryNUACfTcgCKGTS5lUQw7LucOO1lP3BMcpB0b1BF6z6DJ+LXnPvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0TI16i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC35606A31D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 07:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0TI16i
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94a7badcc59so412128385a.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 23:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714972; cv=none;
        d=google.com; s=arc-20260327;
        b=lqRQcqNYXNzbvp+E4eclmzxCcHDnofnNga6o31TkquF2j0aWLKlwSAZIeNGtm3/eOK
         G9RRaH74uYD2ZgFkG4mM84RUGvts9wPobEiC7Mh4RAofPk2n8fikNygEj7e21lz1nxjP
         1hxhCEMrRyDIaNtPfqEN7LJkJBo+IkXPxKthXEZPRlzNREDlGBMUPtXl8q2DuTNxvYdF
         Fd+aXzsitFc/AmAdr5cYl8D1zF/FUkHjTVsk6uTt1fadmqVVS6tW/mKpqcwprrS+Bd98
         xpz2KlYri6xPZ0uLl8HEUVcjm/iF/dsAQuCvJHQLjjln3T5lEaI7bkcI6YeLjqbsHBBS
         s16w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        fh=AzNjG8yq2coqR6hEqOTaUAfYgdrmtIyEbxbRpGWs5g4=;
        b=FMj3pJ9V0OmspVqt3FkXMBJz1gXFQ2YzvHyUPdqKoVEiWnnW4+q1xLhYQOpI20p86I
         ffPr1O2Cob5+qHXuZRQcirdPUYi4Ti+SQWsoIoq0jkzKM8nG0RFjWgqpsUqx9Nq9t2xJ
         g9kryV9Kse5FYj4zjdVuYpggUuC11/LvR6Txb0xAF6tPceaRD9ZpwWPdbXwfIq2iCWDb
         iX7svGFTQVdU05BzgGTJ0f5ao26uIYu7+EizhPiUowgGjn29u6/zEJg6W4fN0xYgrNof
         dmx877hBZAQaz8RbD+qZmW5IZjeGk6LdEmdKxuo1Kfa3zPRS0zyVaHSQNKPDR8GQ54kH
         kUig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714972; x=1797319772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=vI0TI16iHi12Dw0cW8JJEAB1HtVEqVkmEEyCLrRyu9qQHwMDBeIsVfhN+SwxWYouLg
         jRGNi/ds5mWhYG/tv6g2GJhoRYwJsvKCTocX0uUTSaOcQLg/bNUtPycfuPaLxKBuh9AB
         rmQAYJy1WMojADueR3GPXlg745ej44C7KkiOYC5Ihbd3kFg2ePbFsSZKb9LK5S4UQR6W
         HqDn0MR1ALK/f91R8sBv4uVwtCvQBOgrGQUK9fWN6DYZfAPAVkz7ns7FJmoLELX4exE1
         FS8i7/JOvW4jTQnS6zxf6/fDrCKY6rmXu+2B4cHS5ZGEtqcj0jyMrMK1ZewSYakh3Lk/
         M3fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714972; x=1797319772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=A26Yq7Jh+DmBDKsqDrH00MBWwtgRj9YxSdkoQ4t8AL1Mgg2uPpso11FwDLISCxptIp
         KTvMk1xwNO/o7VkkW2iznlOKW/xMvF1mQrXMwn0Sg4Wg6Gdawo1cjaihDbWaj7MyAvcP
         nFrxUrKH86uXizDilOVFuKsgwj2LoJ/K+5PaZohk7ZoVHa7P8K/n9PLXIy4ET2eC4qFo
         XSqOGXtv7G5/kPKc2KAnZsReiHfL9vCVBbcvS8xgHwE4QYKjlKR9oc47NcOPyNQJ6bxc
         NnV7tvCTur1LQGNIvPXrRRh6Su6ybgojgKxNfED1sbMIAveR53q3ykgjWeec7i2evdw6
         Da/g==
X-Forwarded-Encrypted: i=1; AL+hErHCoOUjcvrDRaLQpcaSFTX3il0giWLw6QoBxDDQngRpDY9oNyAacS/SAMtBanDd3lDASqPxFC+Mg/w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OA1CvRw/nwLfORB7jS41RwJ5kcr9e2FUuM43It7/U8uBdK2UA
	fBLd3Zrf9rPHD+rYicQpvxlqITRz+PAL6yANYB4cvCfkcNsd6EqtLfo/jXrt5I8cbRMCrifrL4I
	pDGqrP3TpWz83Q+oPkCbpQBDoLctPaWU=
X-Gm-Gg: AZFdTZfBCfGiKg+nAeh50TFe3ZNquMZzKk7dE7WloF7n/qVx7Pkf8RRbixzBN6u7jgo
	IcbvyvM30vgci7o+YDsA6JUzaUVgcHHIQ49+tGd8IklcPFqbrtpdspMLZuTgah33VR3wWz5RNua
	4rJWfKuxWi0ltDZrUSNfGtQiUGh3VxR2Y/Bj0LoswYaqhXPqHsjlQ/6vGg4iZ5MU8H5r3yDQRPT
	K1TABfOcIhNqTGCLE8g6Gon3PlWqD0a7NVQvAPhZzK5Xx9g+TAHWaRNapAKczI501TPyzuRdUZ3
	Zb55diRjLa/5uvHdpZ84lM5n3bG6y7QPYzLAEZFgc7SMeeZsd5xpNyltoDWCvJPu3kzIeD8xQnx
	Dy5ebojdzXCcdP6dUUy4FT2JB547VANLtOgYFajI4e/bMa/J8hIAOy7zIZ2G1u58i1sfISeQ=
X-Received: by 2002:a05:622a:486:b0:55d:31e1:fe1c with SMTP id
 d75a77b69052e-55e38d7fc10mr188707531cf.63.1796714972540; Mon, 07 Dec 2026
 23:29:32 -0800 (PST)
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
 <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com> <sashiko-outbox-255013@kernel.org>
In-Reply-To: <sashiko-outbox-255013@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:29:21 +0000
X-Gm-Features: Aa3M54qJCB2Rjt_g-Wl9RjmgyH-nQHvZ2UudgkRAwD4MRStlj04ovPK4wtH72mY
Message-ID: <CADT+UeDSNM4mrfS0HcxGhXHsHz9jojhy1RPVJHVb=Ssn76Z9vg@mail.gmail.com>
Subject: Re: [PATCH 8/8] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:27=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: renesas: enabled sci1 console has no binding or
>   driver match


see [1],  you already reviewed the patch.
[1] https://lore.kernel.org/all/CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=3DttLaaM=
2+gPD2d-jw@mail.gmail.com/

Cheers,
Biju
