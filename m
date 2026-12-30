Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633612;
	b=PCZhIYjxuapdSVXiZ+1fIVStIdM0qIXxa8gmG+NpqzN3eC7NXa5tup+LyoDM3AOAyvWN
	 +0BZ/MSAgBPewwenD1Vv208aLEvUZPvnfrlrGqyRWyE55+N/xUd1Oa2EqW4OqeQhr9nxq
	 aIWAJEtSlmEWXeh80YtUztND8WPuRhxQGpLeUSKEREmzWmncy536fio3XPSp9AxDoCDBM
	 XGutlul13hqTXzRLj8nlmB4RBQwbj6RypNrnoiivIvf/fEBnJjQ+nunif06WdF/ZJsWZt
	 UXixuE/uuOWj7FDJF2qU23V55Qv/CeKuupCocElMSeqY7durC4a4/+yZn9WkdYPKbag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fD/gBoLoixtOfOn3Q6gdAsPa7S4c7ccNv2j9jSyRdkg=;
	b=QZunyAJZNPX8QGCC3EsOhvYHugILyL0GA9Bz50ftT+LcgeQmIjsRGUPlccWKwZ3OCW3a
	 Iq6SYdEslR/qvvHK7PtYpPOSvGSgwAfAO6oET2m0pgrzZoGKJ1KydGP9W0e8ITTsz79KB
	 +ioO3xnuIZKPk54qXBhHrsnq1OEJ6//2wiJgUFxa8DpoWHKbJHlH5PhuwU6V934yC5Rga
	 M3s3shPqw5OZ8VUAI/izXa6WAgmJj5PqqFtuEtlIlJ5g7nEXXiwtcX4cAL6hpfVlqedQA
	 yBBQhNUlG27ncxedAY7u2VLeKlvTqWTC4hPGf/aJpFvmJTQwTdpiyRpdudYN6MprY3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKZRYlLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C19606A31F;
	Wed, 30 Dec 2026 12:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKZRYlLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F771F000D9;
	Wed, 30 Dec 2026 12:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633612;
	bh=fD/gBoLoixtOfOn3Q6gdAsPa7S4c7ccNv2j9jSyRdkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XKZRYlLIVHel8NCcIgm0jU2/B46WQA2rRSovlE5hrdcMM5LVPraNVei4H6b6CqBI2
	 R+oHbhCo8NcnxT7p+S9LwrC4uRypGk3iUQClDWvNKZ3nzeinyC8okDiXRQDxI5hYSo
	 jeG3UZh+MXYLk2M5NR0SiTm1ViemBIqcLW0MfWqslY8no0KgkyF7dDFMcda+ef3oJe
	 xvG2/KZvX/NKz3TzYQ5VE6G0qXWs5mp56vZhqQlQVRXc7lbTU5BuZ6WsGu81oFvsMS
	 QGaZoEWyz7YxXKLunrw/G99nV8Tsq0fkw2toeEzzSbPnwQ7iJqdoKapa7uIXsgcS3j
	 Q+TZk9Hm9YuIA==
Message-ID: <sashiko-outbox-292788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 08/16] clk: meson: a1: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-8-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-8-d2400c9284d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 12:26:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: meson: a1: commit message omits a1_hifi_prediv restriction
  to div=3D1
--

commit 7c4f7742fcbf6e6374adb2a78e8352499a508b64
Author: Jian Hu <jian.hu@amlogic.com>

> clk: meson: a1: Model the PLL pre-divider as a divider clock
>
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
>
> Model it as a regular divider clock and make it the parent of the DCO.
>
> Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>

[Severity: Low]
Should the commit message mention that a1_hifi_prediv is also restricted to
a divider of 1?

Previously a1_hifi_pll allowed n =3D 1..31, so a 24 MHz input could produce
exact integer rates such as 1000 MHz (n =3D 3, m =3D 125).  Forcing div =3D=
 1 in
a1_hifi_pll_prediv_div_table shifts non-24 MHz multiples onto the 19-bit
fractional divider (999999985 Hz for 1000 MHz) to minimize PLL jitter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D8
