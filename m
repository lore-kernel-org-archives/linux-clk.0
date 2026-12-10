Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906878;
	b=wYeOMIE6wiTrinHPtGb+PTv6H7/GyoDch6SfpuSCmEVI9n2h3L9TVpgWF6FC68CH33Wg
	 WLhsszrTXly9O2A4yULeaj3v2Tca9WTZncdk7pDquOumDgK7dEDWf8BVpIUn3AhguC4aL
	 7ddmUogpvO7Sm61yJx/9ujir62UN80jYIipOhosQS8Zdsbehlt67cDijiemVlmcyctgEE
	 icr829IXZalQISL8bFj4uB7I5gMSNEAIbfT+qaKb55ISFXs/1ssKanV76w9lP9YME846B
	 E3ptzvVocsWQ5BKa4G2ASuBe2kfDEGLkcEzI48kwm3f1eYFD+Szx2BvV1fstj4WBz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	b=q0LNj+d+cGRG7vBhpeVPeAg+Qqz0tLF0wO7SdqTrJffcqVE+XtbmCap6xt2SLXBiTvdi
	 Uv35Rv5sVGZkyWfYOVG2URDqAUttADXQzWMz4pZz8tIWf8cp/Pcu7/MKgC9sz3/vgt+iU
	 nsIzjL9JtZ2R83oAoT7GW7IYZPMR2wAXvEDni48lAcXeUJgEHWzQwsgonNRa9DimdMbD8
	 g9PRAZm0NSZvlrvx/pOleRAL1ju+8KbmwafWz+ARZvfy2mqzJxCqHPhpOg9IxdgBfVjLn
	 UWPCZGi7SiwmnhZtr3OWkd1JZ/mZ2Ae7C9odEYlwt/YaVwtACqWxvZSuI3/IoszAUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIA8pOT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99527606A33A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIA8pOT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88851F00A13
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906877;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mIA8pOT4eLkLEV/IOLLjsmVyi0pm7gugRlAtkAl0Iy6rR0DsTjafKlw/h6R0SFS5u
	 fIC+z991zddbeRju6DTh8l01KesUjUw5+45KcmYFoQxjUFsp2tNGs/ozqOoAhr1sQX
	 gpyibORetuywMO6a4Lk13T1fMlPhy2OEF/NTJYUo8FD9Fi9scz9zWNQhOMoUWdeu3f
	 3b9poMBkMCx6Ri4mhAr1FB0HWeyZVftmSqMnWlCE1A9tELJqxvIn5+JI0VQkuNl4Vk
	 iMjmMYmVgmoECjHN9v8PrjjXXG8la4dgGCYY66xfebXUeivlPq4oG2Bvpk9bZmD/E8
	 k3SXJsFwtejiA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2431839e87.1
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 04:47:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCCitufZfcBsphRPqw8vcR65dlY/avcwXXZZrwhDKYRAnAhUkmF6KEpdFPAz/LSB1BuCYzMMKjXSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxJt4oq0n2165NlxR9Y3ziuBiLKfacD/lyzXh1ge3KlElu2CF/
	d7RkWsShSNZX4kQU7g0n3KnaJa3U8E92Zdg5ra7tdCCr1aQEMTwGA8mWLxbulaVj9au29HwqBqx
	NFKVnN248nCAkxowdQu46mrL3R834LWY=
X-Received: by 2002:a05:6512:31cf:b0:5c3:9936:bab2 with SMTP id
 2adb3069b0e04-5c3b4ca7eabmr1345612e87.62.1796906876708; Thu, 10 Dec 2026
 04:47:56 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-3-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-3-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:47:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
X-Gm-Features: Aa3M54q0NZJtIHDXPkOvyFaJgS4zjwKgxPxev42xsR5PmjktEqIQQLIe3Zn9HGU
Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
Subject: Re: [PATCH v4 02/13] pinctrl: berlin: use u16 instead of u8 for the offset
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> The u8 may not be enough for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Patch applied to the pinctrl tree.

Yours,
Linus Walleij
