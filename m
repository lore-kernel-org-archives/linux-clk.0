Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015978;
	b=4JZDQEuj193eIqz/8JbXi9lDJ3wWiy1j18ygl45OFeLRfj2zujl1UZsJx7ekbep8JDX5
	 sVRPZf2iEkX7f408vvppZeSAKM25l5LcXqGfPJ/Qsb42mo1H0ZNcHMUwio5sQEkvI9BsQ
	 5NOsi2li89h7o4rnzpSy5RTTaPXhe/ffKQ3UGoOorS7i66HmsIkgZI0vpWMelStXvTdYL
	 D78+tVTgvNL5hycQXZf6MGbM09EgX8hl3WkCCZX9Y6R/3meXXP9IL3BbUeMIeG8iVSHvG
	 DPopoHt28JMOX2I+OjE07FXReJUc625iN+jBo7vrcF1Oi98aJOF1YpAUJM+XmazuxUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015978;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O0HBc2gUlSG0sBT3q5egIPgUKzG4s9nvFtit6dJH6wg=;
	b=xn4PAc7/U1nLoiX3aUqpPW2BmVVO5fXPePykAdfiPz/wrDhMIPaB6xBqINVxkeQu1AXn
	 L47GxuWVsD5B6J6Jm1c3a1OJalClv2tDev2wkjl+W5xTfbp2hf8uQFnWKh9hw01xakjpH
	 weybcirQi7U0Ovg79BRrncogsppziUrFUQyR70GANSnwj9JFX+VCNqEeR81geYUiNNcI+
	 a0U1jYO2is5eZVuvoaigRGQ6JaXG9beuz8Po6tk0HkY38S3B5UtHljZmXrChBLdY9h0e6
	 xrZQfJnmvhXAh73pHd1GaKaK0vD+AtkQU8tnEaiqV/cR9C3jqND2Vh1PqimNRanU+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEk6gfZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E95606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 19:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEk6gfZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8931F01565
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 19:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015978;
	bh=O0HBc2gUlSG0sBT3q5egIPgUKzG4s9nvFtit6dJH6wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aEk6gfZ78BI/JMF85KeICeaT88MvUBojRPSMzoiDzoeFKHEWMsA+ukEsgs+VFV5O9
	 SlJy8eon1TVq7reubFAVZon/vV1QiOhdp3eVfv8GjMkmjBe6xqdDoPGOmi3oxYwVxg
	 sDGa2ailVPiu/W7bF+4USwawIfnvDI3ZxaXVMuBaU8pSjTYS9DAl/6PNJT0jloagn1
	 H8zVFwBh9JMBfBYQRoQXy2R0bGWDGy6HFONnaf3CVEnoD8hRmTGNxVr1MFubcdSKZz
	 nBu2HEfhdm+bHY6LR1SH6jZV8cqsAxZdBx6BQtekF+oDvByHPw830B8XjzoFmdiusn
	 /D0PGz8248iZw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so1019099e87.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 11:06:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHycw3xw84Qci0G2DYUNtmHWOh9htHND+Am2GbnhMYnm4ILlR8subqpBVowDu7DtaeC1zLVKm+8BA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH01pQjujkEsCF8csGMtGHAo8AavTAOIA2vTbl7qbUGctCQOx26
	aXkTU8RkTCcNdNi3riEyIahvOdGrDx6GMhcV8lNIFmPvblUvPzZjz/9SGQLmNuaqDQDW+ndaDNf
	UmFz7a5o1zmLS8z86Z7J4w7XvcMujpzc=
X-Received: by 2002:a05:6512:6d3:b0:5c1:5c55:2d2d with SMTP id
 2adb3069b0e04-5c5055342acmr877281e87.26.1797015976530; Fri, 11 Dec 2026
 11:06:16 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
In-Reply-To: <20261211122620.106367-1-paul.cercueil@bootlin.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:06:03 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
X-Gm-Features: Aa3M54o2-K-Kpnw90tkabR_K-BP0Ae_e-55UKoQvTcX9bYeW81gwAC_CW12Y5iI
Message-ID: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
Subject: Re: [PATCH v11 0/4] ACPI: Add ACPI 6.5 fixed clock support
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Russell King <linux@armlinux.org.uk>, 
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, 
	Pawel Chmielewski <pawel.chmielewski@intel.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	acpica-devel@lists.linux.dev, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, 
	thomas.richard@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:26=E2=80=AFPM Paul Cercueil <paul.cercueil@bootli=
n.com> wrote:
>
> Hi,
>
> Here's the v11 of my patchset that adds partial support for ACPI 6.5
> clock resources.
>
> It addresses comments from the never-happy Sashiko.

That still complains about a possible NULL pointer deref in patch 3:

https://sashiko.dev/#/patchset/20261211122620.106367-1-paul.cercueil%40boot=
lin.com

Is this real?

> The two parts (clk and ACPI) are needed for client code to just
> clk_get() the ACPI clocks, but there is no dependency between the two,
> which means that they can go through different trees if you think it's
> better this way.

Well, I guess it's better to route them together, but then I'd like to
get a tag on the clk part from someone.

Anyway, I think that this has just missed the mark for 7.5 because
I'll be sending pull requests for it next week and I want stuff to get
some linux-next coverage before I request it to be pulled.  Sorry
about that.

So please take your time, make Sashiko happy and target 7.6.

> Changelog in v11:
>
> [2/4]:
>   Instead of adding a new helper clk_find_hw_dev(), reuse
>   clk_find_hw() and pass it a new parameter.
>
> [4/4]:
>   Reword commit message
>
> Cheers,
> -Paul
>
> Paul Cercueil (4):
>   ACPI: Add basic support for ACPI 6.5 fixed clock resources
>   clk: Pass struct device to clk_find_hw()
>   clk: Update clk_find() to support an alt device name
>   clk: Search clocks of ACPI device with its companion device
>
>  drivers/acpi/internal.h |   3 +
>  drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
>  drivers/acpi/scan.c     |   6 ++
>  drivers/clk/clk.c       |   2 +-
>  drivers/clk/clk.h       |   3 +-
>  drivers/clk/clkdev.c    |  48 ++++++++----
>  include/acpi/acpi_bus.h |   1 +
>  7 files changed, 205 insertions(+), 15 deletions(-)
>
> --
> 2.47.3
>
