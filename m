Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198590;
	b=kRe3fhak+iymrevY4vu8Msb05/nSIC6EEiSNkCpgBz81mywBeoEz09eosgow/GtBNPJk
	 4OyacltsW96Hm0C3E2jCXqiB22TQjKOeVyxoRnSWsOmK07hEFVOLnbjZTVZMs3Hovr9i/
	 lFwG+9mBC0xe2hdzMadOypUZ4h2rwBTity6cEtuse0ADIlok96pCuknedUJwrWP36aHVB
	 M+mLsD4o9cJYoOo7RsJQ4zWpPL8LBpGYEfUcPyGYWR4Bo6G2+lUyeeKLvbq1n8fzuv35a
	 rc8O/lfp1MENDaXt/BV2w0SQtzabMSWULJixcZWTLKcfLtkbpuRV77SuLz++xqlDy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198590;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
	b=Ca0IkAw88YaSnByzYLr4ZaxvUd2ciGNsKMI6YNg/FAwV3NMrciYujVeiv7VE7W2Hhl00
	 nQjOnSeaCXoQLKIFWtSFvTY/Qde6y6lvzYo+TO1JBzmtW2KDsbpUjnDSdKU1ZxCMi/pNL
	 HbwDv+D+Q251h4gx/ataMqqjiSYptF+nr5WqNFRC3/GvNEDtQKMg97yz3BZNCg1/3vqjy
	 UF9tr3m3jlXKF/RWxkke0BI87PvCioMeRqcTx1ufFo16lqFBQ6NQpKKZTo8TXnFIwXVzU
	 WjX5nEvCUG5uwx9g6+DN0cTF4lKS+847LhB9CuELzmE+rcmKNsVuG51IH/j0fPnIoIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6126E606A31A
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 08:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6126E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so109732756d6.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 00:03:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198589; x=1796803389;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
        b=LawHE8AAWvluGkb/BvLPiNsteQ9uCmkTYoZJXnIo/YUdh9fe84Rv4Qp+hA2NkhLYIw
         LuIF8VfBBgVUNOtosel8U6HTC/fbYwy22B3fAkQTP9/s6dvdyPykhDm+xbjHKDVZqjVB
         GZcHBBvncfbm5o+pNVOEnGLIKQMgruwojYyPwR8neimLqtCXxPcVpvnq/B06CwO+RkOZ
         kFG1MGu+VyZpWDpYaKUGxd5SNWXsWxpJvQU4KeLKiX0PtArE/892InXQaHVYdOC+pRnp
         5caMcy1a53ShhkwHPK45cxBxLGHyG7M2eNk9NkY5zoWoLMli9cCg+EbBVPdNt8RYCGhU
         gfKA==
X-Forwarded-Encrypted: i=1; AL+hErECuu8Nv7bfKtNuvXv9nImJkWhIV9xKcgJRKvr1EscglC6Kal1Llu3YoNqVFfbZgi7dXZVV03Mrldg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ygmEjuLg9Itnh8Vm0kzD7V5YoKfIH+fb6zUT21xsPuzYecLL9
	qxCy847BVF88NKqbrXpVF69cChlbXHlIvlk8uittBH2f2iMusu9RhM7pya691ewe
X-Gm-Gg: AZFdTZdonJxJrnOW8o8DXKgbaX3B3jvWtZrKfdWatLZecs5TCf2FPjbfSsa+uA0RAp/
	DJUEbA1PoYoqBFksqj+jhB9jvME42lgv8O9qOc/mJps40A4OrK+WcW/26KQ6ptFOXmEDn5CIIzF
	VlBohzPxwMmEBGVV41+XFGw9CSDlXXicV0QC78zAbjBGJyewIRZoGZT7KL+V88XF5i/G+DFQhZr
	Djn0sUd2U2rEhIVadxiWySaKIoPBOkY4OJbZOSNgEJPIW3DBasqrsjuEOSkcLq3OANJVEjSOb67
	A6pQswqAzkYoo7m7Teh8XQKwEdOjKYTxa6KMu8RdD7PO8gysGvez/2hgkEz8iqg8HLOiTIGJ5Y1
	rxpdnjju0oSSJrCjCCeiuWBA5/gleURGyG6Ipu35PLTyO1mCdSs2oKrdWxbANHI0LCOQ0XG1L83
	/ovYg64Q7/cjvs8ajBGMMjN8Mf0KFqqYNnr3iA+NCB8pu0hEgijZPO+H4+0FkX1OqEoWYURnCRi
	wQBVaG3II+pUUcTMD9jJ2q77RrX1B28ATwPtqzijxK0rScm73KqnyNQpJK5HugzXIYjTQt4BuYX
	e0uFwH7VwzKBTEI1W+oKk0mCa7MN4ygo4l+eW75NcHyfgp7B1Kxz3jVkRGETZvSjnQ==
X-Received: by 2002:a05:6214:4014:b0:91e:9cb2:d528 with SMTP id 6a1803df08f44-92134b88e30mr740483446d6.47.1796198589290;
        Wed, 02 Dec 2026 00:03:09 -0800 (PST)
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com. [209.85.219.50])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b3a0csm343485466d6.14.2026.12.02.00.03.09
        for <linux-clk@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:03:09 -0800 (PST)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92107df3f13so120191486d6.3
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 00:03:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH4uKBNVLwKF/ko1SG/jXeWkT9RFxyhJYT/fkssT1mWN0qF5ZVL293Ci1u0YkhwKBby9eiVK8SnLXo=@vger.kernel.org
X-Received: by 2002:a05:6102:374c:b0:7c1:75c5:c4c with SMTP id
 ada2fe7eead31-7d739570939mr23187905137.25.1796198115011; Tue, 01 Dec 2026
 23:55:15 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVeX=6DCLv5GZo1UFU2Nn1Y4zGxCMovxyQGefO+JpuZ8w@mail.gmail.com> <20261202022652.GA372687@killaraus.ideasonboard.com>
In-Reply-To: <20261202022652.GA372687@killaraus.ideasonboard.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 08:55:03 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
X-Gm-Features: Aa3M54pL7IFZRuvhqLJsMOP67ofSpFMM75sedAKRQJa5CoFs3Cv0mlTLf6YJLjY
Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
Subject: Re: [PATCH v4 00/13] media: rcar-fcp, vsp1: Enable on R-Car X5H
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Paul Elder <paul.elder+renesas@ideasonboard.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-media@vger.kernel.org, Phong Hoang <phong.hoang.wz@renesas.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Laurent,

On Wed, 2 Dec 2026 at 03:27, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
> On Thu, Nov 12, 2026 at 02:37:46PM +0100, Geert Uytterhoeven wrote:
> > On Mon, 9 Nov 2026 at 14:34, Paul Elder wrote:
> > > This series is based on Geert's
> > > "topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased" branch [0].
> > > A branch including this series is available here [1].
> > >
> > > This series enables the FCPV{B,I,D} and the VSP{B,I,D} blocks on the Renesas
> > > R-Car X5H SoC.
> > >
> > > This has been tested on an Ironhide with the vsp-tests test suite [2].
> > >
> > > Full summary:
> > > /dev/media0 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media1 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media10 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media11 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media12 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media13 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media14 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media15 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media16 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media17 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media18 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media2 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media3 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media4 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media5 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media6 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media7 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media8 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media9 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > >
> > > The last patch checks the device revision and prints it, which is useful
> > > for debugging but is unnecessary processing for driver operation so it
> > > is marked as DNI as well.
> > >
> > > In v3, most of the patches have become DNI because they depend on wip
> > > cpg and mdlc driver work. The non-DNI patches are targets for immediate
> > > upstreaming though.
> > >
> > > In v4, thanks to Geert's new rebased branch, all the clocks and power
> > > domains that were in DNI limbo have now graduated from DNI status.
> > >
> > > [0] https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git/log/?h=topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased
> > > [1] https://git.ideasonboard.com/epaul/linux/src/branch/epaul/v7.4-rc1/x5h/vsp/fcp
> > > [2] https://git.ideasonboard.com/renesas/vsp-tests/src/branch/epaul/fix
> > >
> > > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> >
> > Thanks for the update!
> >
> > > Changes in v4:
> > > - Change the clocks in the dt nodes to use SGD1 instead of SGD4. (see
> > >   patch 1 for details)
> > > - Removed "clk: renesas: r8a78000: Add clock for FCPV and VSP for SCP FW SDKv4.36"
> >
> > And it still works without providing these clocks because the fcpv
> > and vsp2 drivers do not manage clocks, right?
>
> That patch added the SGD4 clocks as fixed clocks.
>
> On X5H, the FCPV uses both the SGD1 and SGD4 clocks. The documentation
> doesn't tell what each clock is used for, but the FCPC documentation
> indicates that SGD1 is the AXI clock and SGD2 (FCPC uses SGD2 while FCPV
> uses SGD4) the APB clock. I assume SGD1 is the AXI clock for FCPV as
> well, and SGD4 the APB clock (for register acceess).
>
> On previous generations, we only listed the MSTP clock in DT, as
> documentation didn't mention any other clock. It may be that the
> functional clock was used for both AXI and APB, but it may also be that
> the APB interface used a different clock that can't be gated separately
> from the AXI clock.
>
> So for X5H, we decided to keep a single clock in DT, and list the SGD1
> (AXI) clock there. SGD1 and SGD4 can't be controlled separately, so
> listing both SGD1 and SGD4 would create complexity for no gain (as far
> as I can tell). It would also cause failures with current SCP firmware,
> which reference-counts those clocks separately. The SGD4 clock is
> therefore not used in DT any more.

How can it cause failures if no driver actually manages the
clock(s)? ;-)
This is now purely (unused) hardware description in DTS.

> The situation is similar for VSP.
>
> What's your opinion on this design ?

OK.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
