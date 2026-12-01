Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132053;
	b=E1QFUKKCOWzjYTp/+0OFPAsADpa/se+8tZw/v2U9zjOYmXANBGvfsygZDmdX7xLAHvCA
	 Wmi5ql8QUWVnIkrZgWTb+fWH7I4pd7supmyirBr6PyNL6KidC/NIeQqc6vG8lAR+w8Nvz
	 cbu+bHJJlIHsVX1CddoUny9X8OJHYoyIqEAgvaYiZ+mTadEYG/LYrU/jjGCDPU/XzR31S
	 F0bgiWW6APKQLVZx3w7eOCffzSe3Ry71vlkwG/8u2hl130XU+YnKk0CM1uYQ1yQ9NmP0O
	 yZELvOlsiIeU6QJCezYMWoC7KW7qNXF7NXAMHZjjB70U+JR8jof/JF9UOWOV//xRgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132053;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	b=Tpbd+IN8PXZ3uOc186I8tnmyynNntaHXv2QiBytEXe19V1nWWfp3Ig/hMHTzAMZzXl0H
	 jwXjnKODkz/MB24KbWCmwp3JcvnH73agKcs6zAdiPJ9tehzI6iS8FFcwQKMik1f/WBoaV
	 NxFxEyyfTp6Wsy1KWPHrvrsd1vlZVTdl//DYnTyoN+RZvrx0H8dr2Lsb4csl20BMG64Qq
	 SwnTwvdC1mp1Xo+8jO9FdKxLxBQYPeoEeHRZEkdeSSa39jU43K/lE7S+K+CEIHRQ65TSd
	 7AXxfJ41CDET5vWDbftY7xsqYCh6uIK3tG9k2qnCuth63Xwi84vuzQQlicjqBLMmhsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1C4606A327
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0E371F0089B
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132052;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lEfThlpYD6hz/QKIoTqQTzyxF1r0mfqN+i8PqlETvRfq7Y3Aw0GD+f8FY6Cn/0GJ0
	 ulBsXuhlMOwoJhywSN309b0Kg+vdpoRHQFDj54k/n57RBEO0EMpURS7RLozZuUh9mA
	 72Qur7sEGEKqhrkAReO7SVlskf3pn6RC8ghMIg5QwJ7TZqasjNL9pmlmgFwjJ6iIbA
	 NerxuAeAdybAyRirLzlZhswIAuYJ3RlM1ghXvNclN/Q3Qk8g1sjPgX0/TWetiiQ6zM
	 JQrD8L2MZzQWYUxCPL0egLPPAE1X68PiAsz8ZwaN7XbsTBCE6CVCofmPemgD8htcJ7
	 N8WKAb6xt483w==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso8012966e87.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:34:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLKxWUkG0kJHZHWGPovt6lAeJ8NSqUmykLuh8icQpX8LF4oaRNc695tcnsawkMa4affy1D6uJrz+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9I/1ZbyH9ylhzo/fVdnCUqssbG5nTJlIxZfx88anRNcNy9LQVc
	8gfLAXqzAzD8Fe/J/kS2qzs0w6lmxTisNLIqecR9orkD2dsSSoYOjkIVEU/Yuscu/N4ZAc0qai5
	w7lBDRkEAvAl7/jLZ4h7hlEfNkGFlwvw=
X-Received: by 2002:a05:6512:1042:b0:5c1:4bd4:9913 with SMTP id
 2adb3069b0e04-5c1bc662a16mr12949274e87.5.1796132051618; Tue, 01 Dec 2026
 05:34:11 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-cs7542-syscon-v4-0-3337bb0d3b48@gmail.com> <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
In-Reply-To: <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:33:59 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
X-Gm-Features: Aa3M54qSNaO0Tw65i8fEKiKC3wlWZmwtBldDWPHBeQJ_3bdPtdGK94FCzVxeIhY
Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
Subject: Re: [PATCH v4 5/6] pinctrl: Add Cortina Systems CS7542 pin multiplexer
To: filipp.dunsky@gmail.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

On Wed, Nov 25, 2026 at 11:34=E2=80=AFAM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> Use the global syscon regmap for the five GPIO mux registers. Each
> bit selects GPIO when set and a peripheral signal when clear. Support
> GPIO on all 160 lines and the six UART pins exercised by the OpenWrt
> port. Do not guess mux settings for the other peripherals.
>
> Use masked regmap updates so independent pins and users of the shared
> block retain their settings. No register changes are made merely by
> probing; only a selected state or a GPIO request changes a pin.
> Register and initialize the controller before enabling its own hogs.
>
> AI assistance: Codex prepared this change from the existing OpenWrt port
> and GPL vendor sources.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

This looks good. I'm just waiting for DT bindings review
before queuing the two pinctrl patches.

If nothing happens for a week or two, poke me about
it and I might apply it as-is.

Yours,
Linus Walleij
