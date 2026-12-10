Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937286;
	b=w9HV+Sbiyx5FkIa/YeSI1gDko5RGzTLCt1Cl5njTMAp7Z2HIKl89ogGvoMuphWXoaOVU
	 tbQornikYEpvCjgmjmvoWCqPfYQZIoHRHrgW6EtpZisz6YfCXkmsWk/HhePRsYWWGx63L
	 tAlliQ0r9yTAel8ya3EZwGU0hOah2d4T+oxMLJsHj9SThRKqb9Oq/Pm59dK5YzUih0x6K
	 C+vEiCkYnZRiLk/HW6Wx4eWgBc88Du+oVl/kYmawRkLR5QYEgN7lewGAlF5m3Rbw3A8WH
	 X1L9+G4oYvsCGDZOEIjIG8dVlXb0cUZwAe3RhnHhGqK8t8zWzrlXN0SF2G5p2hvMKEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937286;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K1Govr0e/gsJxmXml7XjKJpf/ZDBiMD2ZJO1/d+MSiw=;
	b=e1TMN0nOM9/HsbtZcqkk8okw3f0e2UgeVOtwOhL86V+oKmPO3jcAEzrWAl6C8rWVWTdh
	 2aaFOBoVIuvBNq1auaTnUy/KIKekWzcjvQ9+837NViPttxYrIJuRRLQx92Ua85bbHUd/w
	 bNQC9drkB1fQ/x85BqLcDPIQlti/9GaSWIlJOKVUMeflYkmpWxN1qYUF6oYqAEGvQSQHN
	 q5kWS7Jdvt+wvjtyt+tHkHGYGXi0hGcAs91R4g6e6C9sr/5kU0dzi7cyH/Vut9O7c70Di
	 4wEIzhDfPFpVI7iDJKWVAsVH4alfS794pXgB4nE63h2ZStuIuDZV6mgxloSqx1Oq6aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5E7qEZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C4C606A33C
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 21:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5E7qEZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86DAA1F00936
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 21:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937286;
	bh=K1Govr0e/gsJxmXml7XjKJpf/ZDBiMD2ZJO1/d+MSiw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=E5E7qEZOmtErzi9ESmRT+8BMcJV/OM1venfaAH9Qo2ia2xex5NLcErixtRrmeBr/U
	 epxESYqHbWG6J0ur6Z7poPXPTWhXj9bak+cr70lX4o32NguO0ZQWQiDbmSzelkXuKg
	 0fZL2ymnKkdClxwRPuuyw59y5dr1bzqSjTRxTEYUS2taT/SGxYKyt0ZwKOOl3odEWe
	 sDCqM7nyleXm55WGpbV43F4ayUaKpWmTDYGd6c85qBAJT/s+D+YydwLsvrZJLuGHFH
	 OT+1nMhXtMYhiLe/xIIN6Wg+six3NceVwh1xVk5m7az8HOtX6bk4F4QVA69LYlZAQJ
	 LvL4PSmvogc5A==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso2510901fa.0
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:14:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHFHs7HcFME20lu6yf8rVvYY2zSJZmZNS4fIZKKJn+aBVUEpBg4KTEC+VkG9TNq/DBngiQ989o74TM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcYFYYjQ3UZVbmdL2QtB9YhcUBrN6aGn5fWX9zJqo7sujp8Xv2
	/kxcwKGSuOzAsdlB91rioW2KqV+TVb5gsI+Eoj1clU3f4mXywXXvHcCAXiE4etYIMZ6okhgAcc8
	bCEGh9YmkrVQ1MznHjPNutUU4RfxW+GQ=
X-Received: by 2002:a05:6512:138f:b0:5c3:a764:15e8 with SMTP id
 2adb3069b0e04-5c50551af2amr104419e87.40.1796937284452; Thu, 10 Dec 2026
 13:14:44 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:14:31 +0100
X-Gmail-Original-Message-ID: <CAD++jLmyFMq+2Y+dWqe8ArOP=UVTGLDFkq2EMaJPuqGOtrGWUA@mail.gmail.com>
X-Gm-Features: Aa3M54pwEluI035EztL5eV2cx03L0ORbzJjnXDo5mAMTZLGOKgDn5v5vLfpNON8
Message-ID: <CAD++jLmyFMq+2Y+dWqe8ArOP=UVTGLDFkq2EMaJPuqGOtrGWUA@mail.gmail.com>
Subject: Re: [PATCH RFT 04/19] clk: gemini: Pass struct device * in clock registration
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Taichi Sugaya <sugaya.taichi@socionext.com>, 
	Takao Orito <orito.takao@socionext.com>, =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
	Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Abel Vesa <abelvesa@kernel.org>, 
	Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Martin Tuma <martin.tuma@digiteqautomotive.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Mengyuan Lou <mengyuanlou@net-swift.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-media@vger.kernel.org, mfd@lists.linux.dev, netdev@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:42=E2=80=AFPM Konrad Dybcio <konradybcio@kernel.or=
g> wrote:

> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
