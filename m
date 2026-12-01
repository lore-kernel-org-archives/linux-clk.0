Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163880;
	b=5AcOlAOtyESlg+/RF7a0zTKX80vylsLGlQc6EDPK9ZWrtPC/oO/NcxvinlBHSNKxeY7i
	 Mede0f0QNa8jqJUCOHLapsNrOIGBIWjQn0AgtHM8Aa2mNzi5tzY8lYc+GTFsFs4KiG/8m
	 AFHnPZIFsCQGtFxLNQYcInajPRvOeiG2j7U4yd410Rd5s0o5hxCiuWx7dvBS8Hwqgh0bF
	 1Wa3IBBWaHOC9m6CEA1tgpjM5eulnP+wlOd6tTfmjSzJQm7hkAvg78j4Qi+LPx9BaXw1A
	 9VASCGt/QHKuDtr2XDoWz956/yQHgv3EtObGMpInLYU7SCoYgXcgFYkZ4PhBTdauYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163880;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	b=JkVECkMBkoLHsXt0LYqSxax5oS6HxnrbWS/GxO772OFiZPfuB0OLfhptld0z4tO8PEMr
	 /xWDnSeW258NyS5NbIB4CHjkh/AzMVLxES/AeAV8UTR6El9UQxHH9IKiTYPKcJi0XFIHj
	 x9nFUpt7cnJUuLLy0B9XSMbTznFDu2jbjzv7T3IXtPkjONErlxwIfNt65rxo65Ft+2cmC
	 Vn7qphmz9Jw3d8A0Ni9KY5HR85QGfC0aeIl6Lo0oUSBUqn6BjQwo5KfLQ+mQQyPnztIHZ
	 PxwMmIh0uwUxgcTbV1awPrsjDaqQ1C/rhg4laGzDapVYuHqDJ55UB47E/lZPLTO0n/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzxWbDaF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB90606A330
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 22:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzxWbDaF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263C01F000C1
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 22:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163880;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzxWbDaFsgFQW/FHuoYR8AJzNRO43Niny3W8Yt1BbstrBphE3jBPubHuSdE+HWF2h
	 3VkAclGEvc+Ic+WaGBhzEfhjg3Xb9dMKRLigwdP+EpOdlOqyoTFAxFTf9l1sGyFxOC
	 TPDX2864JvkXuWu/k1hyptzFvQEOxe7DjytVifWY+Xm3wYxFWM/cAeBNMB+Qv6av5I
	 my/AhPYdfxOVTr7QD2ZZcEBYuowMnb232fSR1npLQNtxZ3i/1ePKBDfcPSQMk9NiGe
	 uba8Flr+FMCw/m9ZQh7fjDbZEGdG+OFwgyCkx61JX6ZnzqRdCEQ2OZRg/8dp78osBT
	 fA5tVtwWdMaXw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae85e3685cso87882521fa.2
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 14:24:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEanyAeR/IuUrIQyH1YXx5yOVN9uyI/V7z7dHsW09i1WwCs4mZ/1axkGyD8Da08MHjU7Vr7V5Hg3UQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UgBa7YHHPNSNl2JuSx7ePf2V8EOlINR+Jz7OzUqxiyEh0GKYT
	M9rIOsHsdgB+V1LlOfBHZAE4h1VHHBJKSaqXQRpOSHUyIDahK6w8TWaKl8+eyzHGNB/k97lTmK2
	7vALT9CpHqis9nFr0Ac6cVKTWx/xhvpU=
X-Received: by 2002:a05:6512:1322:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c1bc800ae5mr12099697e87.28.1796163878531; Tue, 01 Dec 2026
 14:24:38 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
In-Reply-To: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:24:25 +0100
X-Gmail-Original-Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
X-Gm-Features: Aa3M54qBpoL6n1tgnpNQoH87XU3HOQUmV_8zUJoSWiyu7QuCz1qADuypEyraWpw
Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
	Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Sun, Nov 22, 2026 at 9:32=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:


> MERGE STRATEGY:
>
> Through an MFD immutable branch once everyone ACKs the subdrivers,
> it will take time I guess. Queue the bindings and drivers in MFD.

I think we have ACKs on all patches with Ulfs coming in, and
just a non-issue Sashiko rambling on patch 1, so I think this
is good to go, if you agree.

Yours,
Linus Walleij
