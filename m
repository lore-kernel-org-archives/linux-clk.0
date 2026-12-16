Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451705;
	b=osEU6daqJANHJ0Jf6Sx+WRg4s20Cq1Bgy29Dcma9NUcSWJ6QYx+DcD/wrneFBxeHg/qO
	 FAQLQfBv+Qq5B6s00RZ9/tDBaFYKa7QU7S25Q3n1QAl/asQgOYOxuA1jCYhHa/4p/2I2A
	 uPDHkHy5W4sA0jIHCQytOwRfOGN2a4lr2Xjz1KHBGrUsj6RzC9dCm4pfCbaXqXOO3qE6g
	 kZwKXd3soOkV+qQuTEmvAXP0PzOCjBqFZ7qqhGQpLwUu6QrBx96TiYWXT4ZUl73V3fodP
	 tUCg09+0FGz68n8YQHJbn0m0tcHhVGqhAy3wEFhIICbS6nT8CZTH4g7hKCHEGaQFYZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=;
	b=p4Btw5GSGOzIc74+zFYIc2n+adkR6AjxYq1wzK5jVLIp8IwUZ08H7cCH4i61404QJ/rK
	 q3rkk7shWo9gSt+JqN+NpOIVVFT7bDi0/PAkXCiZPThp9QP7b5RCM+qvIL18TlzfmKpU3
	 o51IV8gKCNByQt3N2i0sTF4/3LdnLVXlY/oTNNnGXZ6Zdo2tl9gFy/NQTryZFKeVJbquV
	 Hd7S0tD4n7n2EIBS/JgItCFSlnXpUvISzf9EiPRU4VVy/2ioUCVVgX+zn4F5id6daf9zo
	 LnzY90LJRJC931GnG72Id7bfmrR4+J50Ol2qbCDOuYAWYbW/dhdSBb019RazN0PqPSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzOvaA6o;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F19606A6A2
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 20:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F19606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzOvaA6o
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5272b99fabso3974766b.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 12:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451704; x=1798056504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=;
        b=vzOvaA6olHxZAeXnPOe0ZuND8MqBdnK6LVeUo4Uvaqlzleb57HsNQBjMRLMHnYwoGd
         hou7gskYbxImN3EKWykou2lWPbp/VfyFlBLwOLlJXz5MXWuqPsMnb0yyzcALqggtEOIg
         691y0l4BL7ivI9GFYLqSkkg4xcPCC0FG1fIt8h7ErbFY9NePch1bHv+9tVCdkH+oXEAA
         kXP3PpcUBWbE6rMRRponSGJ0u/ypyBsRHTqVAHzD9YqFu2Zt5/jhfMQFhuDzimnJ4Kp3
         9wvw1tsodEl5rw9+XlJjzTQUZYReFgQXxdFy1znU/uUZpkw+XPJdMkxwYzWaww/jV9cU
         5msw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451704; x=1798056504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=;
        b=rSBIEp00opq/CWu2eVVci/hj+LhtABbdPvqbpBWV8Da47OVG0rYezUpQrmpY8uaEoQ
         I9JOso9hAEhQr+nRQq51TDzV4hFZ8nejMevK/Txis+IOjt4+C3HrHJ0jUT7xWWkat9xg
         V/VC78sVSIxaxAkw0vy9HGQiBhP3u9GOywhgglj/qghIJ1HY0JrzyP682C+Iyvl5BbVC
         ePrQG/FtpJ8OuS+BSKejk4LgceFxp7BIOKitEhDm0U84+Gd5gOxMoEX9HKy4c0kG2xv9
         mFp1wZLrAnNnvMh03Rp/K2PMVlBfnb0F8YMLkNAvI0p8P4SxZuAy299jN0HtnRYUChEC
         UMPw==
X-Forwarded-Encrypted: i=1; AL+hErG6PLkQyzE0+MH+H7iqppg4xLNw5gYDr8/6Ba8EMrlk5XiTqWqHO2+u569thlGVts+cRUnZGrX38Kk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyWxijWMPjat+SqXlycW35YHecu6YfbTFZAfDMiJV8kBuGbIGu
	UMjCrdspUeXsbxOhrhsTFFSxZfXVva8eip1zneC2u6AcwvMp1+6j6Wg9
X-Gm-Gg: AZFdTZdiEal6Fu9zquOjVl1rIM+byc/d5M3yQQaB+l9hHOkPEPpouszLek4zjVpHfTf
	c+D/6llEqHmkTKJJQuOzft/TuouewIx009P/4IF6ijxzJxC3AGepOIA2a3sGTJmbNlvnLVLj4AC
	2jNrN96D9WvUEoGPnJS23qo/L9tVGbVGyDWBXXfaVPZlsDuTAkCZYjGZkSJtSBy1rUeu68mSfmB
	RVYdUw8Zolxye69fv44J924nJ5lfUdxBpTD53dFBtcNzwO4NyetVx8mBh3KMY9F7R06OCCFubVb
	w4xSfIB174qkmTIOzQw59oNfsemM0tR0AcE1OUtbGdzn39E0PHN28IvVHHXVihb8tzkxOg/5cEh
	/5aezYS/lIxR/p2YPi3E1F+uROJ/AyAV5a8nIx9N1Rcs+r4QNOTdEkaCwJMtamR+Mf39UrnKAwi
	ddDdit7r3TKSReHv1N6+evzCo5d1ScLpjF/BDh1Cc/wsx9ALTKtXWaQxIKvKG6Xw9VNhtSYCLVX
	+q01umHZNwO8vQ9bS7YVUInCL1aGXXy7H85ViZ4Yze3EmHH2MLg+xL6kbpWMvDdCj04OCCr631V
	TI7x6y8mS4RKwWcOn7uO3mwxOTPgSNFg6IbLOlfs9U5bIw3mZwnFCZ6SSZKVNr3vYU3prg==
X-Received: by 2002:a17:907:3d4e:b0:c55:53d9:bd53 with SMTP id a640c23a62f3a-c566e482d43mr343647566b.31.1797451703706;
        Wed, 16 Dec 2026 12:08:23 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm109986066b.54.2026.12.16.12.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:08:23 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Alexey Klimov <alexey.klimov@linaro.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sam Protsenko <joe.skb7@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
Date: Wed, 16 Dec 2026 23:08:21 +0300
Message-ID: <20261216200820.3705962-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com> <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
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

Hi Alexey,

On Tue, 15 Dec 2026 10:35:54 +0000, Alexey Klimov wrote:
> Well, I don't see any data that confirms that APM is Cortex-M based.
> It looks like Cortex-M though.

Agreed -- I don't have a documentary source for the core type either, just
the look of the firmware. I'll drop the specific claim and call it "the APM
microcontroller" in v2 so the comment doesn't assert something I can't back
up.

> How to reproduce this?
> Or did you manage to pull ACPM logs somehow?

It's deterministic on the XCover5 (SM-G525F):

  - Leave gout_rtc_pclk gated (the stock state once rtc-s3c has probed and
    disabled its unused pclk). Then power up any of the APM's coprocessor
    peers -- WLBT (easiest: bring up the Wi-Fi stack), GNSS, CP or CHUB --
    and the whole SoC warm-resets about a second later, every time.
  - With gout_rtc_pclk marked CLK_IS_CRITICAL (this patch) it's gone: the
    coprocessors power up and stay up, and the 1 s reset never happens.

I couldn't get the APM to emit a log over any channel, so for the "why" I
traced it statically in the ACPM firmware image instead. The routine the APM
runs for a coprocessor MIF/power-grant request does an APB read of the RTC
CURTICCNT register before it issues the PMU grant. With gout_rtc_pclk gated
that APB access has no clock and never completes; the APM spins there with no
fault reported and its watchdog warm-resets the SoC ~1 s later -- which lines
up exactly with the behaviour above. (That 1 s reset is in fact what I'd
first misread as a coprocessor-side fault.)

I'm happy to share the exact image offset / the register access off-list if
that's useful for confirmation, or to fold a trimmed version of the above
into the commit message for v2.

Thanks for taking a look.

Adil
