Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002426;
	b=XOIIaRw/A04lipe25cU9nhJkPgQMtiv3igo1Z5C96OpVbEhZxK5tfXV8N/u7qb4KcPjV
	 yo++IuJkQHaXEDJZMSGmS2oFI0d1R+iTWbI9dtdDKnb2RKh4ao4iiku3snkxbd7Uf6LrA
	 Yt2v4K2tepLKQW4lG6gMNcZHz+lJPjmqrleWTfpXlecZM4AC1CjjaadKUmPdBHA1wvy1f
	 /g0odidz/FNajgpoT5LcWVfG6xs8kx+tWQ9QQN6lCKZ87FXnEATgo6dCnrhxILBOOUZvE
	 zBPhN3PFw8u4ISos4N0yGqyPRhu01zLZKogUMJA2YEEgpBO6zAiCYClEPdYa0NvOd2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gfcN8fGArD3DY3A4qE0PNcdWDve5sb8AmsH4mCmbkaI=;
	b=zU5Y8bF9PQrEY7vaFj73U+c245AQXKlHLkQr873ozLZUcNcIz1xjbnZeKAxDJEq1BinJ
	 LujXIMhuH/fWGk/11C3r9D5Itgz1v+s4Ho2UMGelW5Xr5aksZg7KXJeRQIYzTJSIOt+Hx
	 6Z5Fbez+5aDYzyL3J5FCY6bFHaRVmWlkVq6FXr/Bm1v1/tj3FC6Vm042HMiEueXZgikXP
	 yziaTVtDfRjh/N/AsFyh+gf4Q/QtlOFjzyypT4Dr1MdeNhSpwYSGAGfUyZJ+JVZ1Td6O3
	 pw6GVYiQacu4OJhaV+vjV4AA+pDzrmaj/F0bVWNj0WgqvqW3Pa6VJl6aDYU31aHt7yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OY/56gRD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC04606A31D;
	Fri, 11 Dec 2026 15:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY/56gRD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8C91F01562;
	Fri, 11 Dec 2026 15:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002426;
	bh=gfcN8fGArD3DY3A4qE0PNcdWDve5sb8AmsH4mCmbkaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OY/56gRDkZ4lL8/LjvdCCilqBbQoGtzLUoZr5n8ZQfLOlXZ0H1KsbGRjlKY8tYgxg
	 kQZPas9lSoKBuawpSJXdq8GJD/+ePNhVS9Eyko0gAove4hsr3ueYmqn+IVRVVn29Ip
	 VX7dryZop7Fs41M5F7ryaKXh15iYWFFd47Q6tg7/0dybvc3PeYzDHyF0NkiStaEVF7
	 6RoLtlLzl5zfHrsPl2DG7yqvTS8pf1teRKIEus9NRvXMiWOTNVN80ajZIc40jHvmoU
	 WoJsO1PKt0+KNytz3zl7XfFx4d/EULZ3DuZoahx+3lPtyJPcS3VwsABaSq1ZTnMN6i
	 fAt03HrKedR3w==
Message-ID: <sashiko-outbox-263808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/6] clk: stm32: Add STM32MP25 SYSCFG clock driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriel Fernandez" <gabriel.fernandez@foss.st.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-ups_mp25_clk_syscfg-v7-2-f7b709d9eb76@foss.st.com>
References: <20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com>
 <20261211-ups_mp25_clk_syscfg-v7-2-f7b709d9eb76@foss.st.com>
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
Date: Fri, 11 Dec 2026 15:20:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: stm32: missing suspend/resume restore of
  SYSCFG_DISPLAYCLKCR mux
--

commit 4be0bf920663469851dc9ab22100062b73d435b0
Author: Gabriel Fernandez <gabriel.fernandez@foss.st.com>

clk: stm32: Add STM32MP25 SYSCFG clock driver

This commit adds an auxiliary clock driver for the STM32MP25 SYSCFG
DISPLAYCLKCR mux, registering clk_pix_ltdc via the SYSCFG syscon regmap.

> diff --git a/drivers/clk/stm32/clk-stm32mp25-syscfg.c b/drivers/clk/stm32=
/clk-stm32mp25-syscfg.c
> new file mode 100644
> index 0000000000000..c7e840fb2d951
> --- /dev/null
> +++ b/drivers/clk/stm32/clk-stm32mp25-syscfg.c

[ ... ]

> +static struct auxiliary_driver stm32mp25_syscfg_clk_driver =3D {
> +	.probe =3D stm32mp25_syscfg_clk_probe,
> +	.id_table =3D stm32mp25_syscfg_clk_ids,
> +};

[Severity: Medium]
Does stm32mp25_syscfg_clk_driver need system suspend/resume callbacks to
save and restore SYSCFG_DISPLAYCLKCR?

When a board using the LTDC RGB (DPI) or DSI output enters a power-loss
suspend state, SYSCFG_DISPLAYCLKCR resets to the LVDS PHY pixel clock.  On
resume, ltdc_resume() only re-enables clocks and the clock core still caches
the old parent, leaving LTDC without its pixel clock until reboot.

Other STM32MP25 drivers sharing st,stm32mp25-syscfg restore their SYSCFG
registers on resume (such as stm32_omm_resume() and stm32_dwmac_resume()).
Since STM32 does not call clk_save_context()/clk_restore_context(), driver
PM sleep callbacks are needed to restore the mux before LTDC resumes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-ups_mp25_c=
lk_syscfg-v7-0-f7b709d9eb76@foss.st.com?part=3D2
