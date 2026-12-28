Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498403;
	b=srwSJVXhrc5dZQfguz4VuzoJZOB53St3SjS2YriSKma6nmYbpQlh2IGh8GXQjiW5hy+C
	 ktH3gkDAuA6oQVogvYWzQ2xGhdXX6Q6j7pKbuDjv+hJiW7MxsvPaa2zhIcqswlzUmmiPJ
	 UqxzJAJQQadd1qHEfpC4Nix9sGacBYrlohqGE4n1APzP7INKEH10QZEG0lujFiTzCMpRb
	 uDvuHZgM7Dtu3pQZ2bksKxS6PAL9afVogUzKAojmiINZpLgXgQ/gY9dduK9G84Hvy8bI9
	 EIlNz0GMCAqRKildxTvjbRmR8tB4KPyH/7x8quB0dskNKmgxu3Y5JRJtRojBAyErMhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
	b=NNzsB0O99hmbrmPy2gLnl2UfAh+W1CSIw4S4fO2VJaAyHhcBP2MDcp/MlDlszd4Bj1JB
	 hRCQmp9A+s175lEpMKgyMEPXW7yDvA6ZVRMVi9C49RPSdclLp10+IJP3w6bpZ4Vh9cZMl
	 y6Rd2U+ZnDudWi4JEJaXrrfg3DUVrCZRJit/BjNs+KVKMYjcy2tb6YHiwzUiwYQr462Yv
	 fkjy0dbfpSo5Ql/qbkq5GDVtANTgmZeWJeIFYNtrspPZ7TtLZsYaa1LBJwEnpE6L/zTDl
	 apjzvVu+h0KZfzYMkNkuNy068ZxU2fVVNoW6ZDk1DZGu6/EdWvi6Qybx2GbzJbmtNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi6HDbKY;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66C7606A698
	for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 22:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66C7606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi6HDbKY
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so3906198c88.0
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 14:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498402; x=1799103202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=mi6HDbKYs2zGZ1BpaxYN2fzhgcjOOlYRihsNT7h3u+0Sku8LtN+V6PiofLBIOG5Ktx
         RqSV278ZAW8trn9DJMvysi2FpnwX1YY0/b8AwypmB9myH+r3yxzIrN0s/tCDtafNUBBJ
         LQCPthQkBWL/YkMs/K71rXwjP0aH2EF1kAQ/nigawnG7EDP1/Q062tHx+scX7Xr5nMcc
         x8FgJoBAjc8FotxmNIZVlsa7UfVq+HD6904JFpjwoUr1AA/9/feueCQtTb2MGC8x4DZB
         t0Jqjpsl4JYt7nHpWQEAYQpGPiu+iuzgh7xnvAEtyU8u+0LjRDDKcJdk7qhF8rwQRGjA
         Twrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498402; x=1799103202;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=Bgw28DB2iXXfB975OHk580dnuVonPThyKK0eAPnI7y5pHP7kuXw40TR3qIZZ13njdT
         apiIxrAAK15VLf1ktokVj6010zUbggPyjjXzuWHcM18WQ9bI0jr9eOciPxGLXTVHPDG3
         x525Da3CxvcSM7QaKiWmDjmw9+NQ6kMR5KpdFiRtuZjvmPTKbwyPIrEOAJBPnn+2mbNG
         +IlNwJOs2hjnntRLGMKi5WmWL8M2M1tGJWlqHQXHRLAn2tyg8OyWvCMh83HNkM0wM/xF
         NyZOL7KC+XzsUspCLqlZYx9aVPN4JfRXTVUaZkZxO2y+/khDtVUV1sWed3alpS1xSJfS
         /LGA==
X-Forwarded-Encrypted: i=1; AL+hErGK1reCXCqMVI2qHgukyqEIX2LF+DQGLPJvnlpYS6BeWjvQHuBClU1uwBG8p0FwgxLvKiG4Sbn1tgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGIThFZLVSA5x/r2ZiGD82FVlfE6SjX8IbdlBdnGGrG3hO4zpE
	rIRZTu3kD6lQ5FdpBXNw9V8UUJewqxb6I0qzUEA6TRg8KaECfToPPJ9I
X-Gm-Gg: AZFdTZcBle7p4Jqbm8ZbrADRlPkvhc0hm7RrDfwc9hQX8k40eb7DLYxTXVyallwBRxI
	FRnJ8NzjwvLasKJWCSWtR+oP2IFf5jvcpVs2e/v+TbX6q4Svy+1/YMwuLHfOmJhdpcikma6ALIl
	EE3DOMlTA1EnLrIbsbwzcy1bvFw/iHyp59K/b2U0AMY0ViO7YIoqZ0VDGPO8Z5yIeY22YVmmy/w
	UwFL1mJz3ad/w8CU5RrSRrve82guoFCkFIroQWEHCbfLAiTn2nBO/xbaYPNy/Ex8GQNMoBmRTr3
	sED2mEUtY3krR9Sg4WqMH1VmHoM9n/x5oqI08umVHspoY5Iv+ETBiPV8zDaa+879vADPBr9+wPr
	idTPjfXTJf9V8QB3OCNdFX+rr15KnC8pxKs1rwI5zCeWnaZj5y8q4MsZTANc98gUKqndbDz+9Bn
	fuQXUd9A0JTmG9CDdpkLX578StH1BivQsWzJaijyO07OsJ0jYPy/nf6wadSpXfZtKgpixAPpUSy
	gxE+qfylcaZvsrPfTeXQoP7zK8hZ2utdD4mzVD1NIqT1ymRVbp5Qmt304Ci7Z/I31HWFKM9FTIF
	DvgX0ZemwAgGSQws0MgrqR3ii7Z3CLGUn+jHO9v562TYibl2a+wIyjzB6g7MgiLCnR5KyqUe/Dg
	c+u/o3ffTN8tDKtEZvS9Z2TWzR7gnMK0MLjOY7WIvqVSAi/TNn+B0FHSEaplq/bPYp8THyObr7s
	+w
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr20033720c88.12.1798498401709;
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm85607251c88.7.2026.12.28.14.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Brian Masney <bmasney@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Artur =?utf-8?q?=C5=9Awigo=C5=84?= <a.swigon@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Alexandre Mergnat <amergnat@baylibre.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Xuyang Dong <dongxuyang@eswincomputing.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Date: Mon, 28 Dec 2026 19:53:08 -0300
Message-ID: <20261228225308.14967-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Brian,

On Sun, 06 Dec 2026 20:49:34 -0500, Brian Masney wrote:
> - The sync_state callback will be invoked for each clk provider once all
>   consumers have probed.

Thank you for this series. It fixes a boot hang that I can force on my
Radxa Cubie A7Z (Allwinner A733, sunxi-ng clock driver).

earlycon does not hold the clock of its UART. If the UART driver has not
probed when the unused clocks are disabled, that clock goes off while
earlycon is still printing, and the board hangs. To force this, I kept
8250_dw from probing with initcall_blacklist=dw8250_platform_driver_init
and booted with "earlycon keep_bootcon":

  without the series:                      hangs (1 boot)
  without the series, clk_ignore_unused:   boots (1 boot)
  with the series:                         boots (3 boots)

With the series, the clocks of the main clock controller are kept, as
the log shows:

  sun60i-a733-ccu 2002000.clock-controller: sync_state() pending due to 2500000.serial

In a normal boot, one clk_summary capture of each kernel shows the same
hardware state with and without the series, so I saw no unused clock
left on by it. The only differences are mmc0, bus-mmc0 and their parent
ahb-store, which go on and off at run time with the SD card.

The kernel is v7.4 plus Allwinner patches from the lists (the A733 clock
driver among them, now in mainline) and local ones, one of which adds
the CPU PLL clocks to the clock code. Both kernels have the same patches
and configuration, apart from this series. CONFIG_INTERCONNECT is off,
and I did not check the power domain part beyond booting.

The whole series was applied, but this tag is only for the clock path:
patch 1 here, and also patches 4 and 5 if you want to add it there.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7Z

Best regards,
Paulo
