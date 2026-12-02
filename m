Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247625;
	b=UplfwGHvexm0UgdZwf/TUsgAWVg525TZGYMm0v8ZHNPjdr2giKkHwHO8MMz1nKCTsCkQ
	 HgzsNmS37XrDzJlHk/m3XNAJLS9XOp0xJJr+mwpyvMRZFsJ0F/TmfGVo+K85WP47IAAvA
	 5SkVNw93VipZRn8mJbTxecYSzbrD1MnSvaZnxNeNeXqRoNQwwU+m3LPQnLxZEyT0flmXM
	 FSpIj823rEPOU0e6pdYM7NrWQOIiKi+DzUcQ2LiiXrCTT7i8j5UF+Vv1ZBohfusLeroYM
	 Qhc+GVrlN9NudMztrugsf62Q2b7I+TRjfg0AU/R1Hv/3tF/Z7a45e4RAoXDriF6JkLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
	b=wR+bXfu2cUXWEfq0QJL/End/MMmq4K/sncdPz7eb0ExySbw9xc0g2pg8dXqb3knaA0hr
	 +6eENzX7JVO1tMAsMdb5GXQdyUNQEqdlfYL+f2SOTNXTHdWPXKmgQUzTZN5jw1GaaeB1o
	 gfvLtfF2WgCCPCC3OmvKY6MXrn7jj0J2p7DVRiR9GoIpUbWYi3WT0gmncRDYtzTXPZftD
	 8vtUDqJxeSbHBwLy0TOkRIKQITCgiVSIIiFf1j9R5IZpopjKL9LzmkfN+4CucRlICneLK
	 Bc5QFkmCYo54xRMzYvskI0ib4lNnr+FY0ze/8K28lRW4wNpVvs4xx+61PVcx2xK411Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfCLUwaU;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DAF606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 21:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DAF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfCLUwaU
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2942712f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 13:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796247623; x=1796852423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
        b=YfCLUwaU+lEgskh4lCJP3L24tNedAa+MaWyQxs/LnmbtWkmTO6lXiwliXx2TquLoiS
         HVE47mQdY55MjFW9NF+kJZORizmMuJjMJtoqFirT+m4brLWRuANAm7fWMVARAV7ofp0O
         6C1kW6/Vk0qS94EPCj+/3a2BEorwc6qKHy/a86/8TCefpMWXAb1hIm7LNIRqqV1aa2CW
         MZNqC34d1HIqdnOjzM7ZPWsXwy3BM1xDL0CGvHHssvcewAM3SO1nursogsLJOqDK8+eF
         4rgPRSqKpH0XlVIRaAsO9GgUOP1ZCW+8F2p+q7oRqYuOLbd7jmU6J8wqLCaOXbhUeGRt
         UDeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247623; x=1796852423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
        b=Ij3c2OtA6YfYcsCMgzvbfIzI08CGgpefmziGOQ+2Pcm41lhfj9eGkhCIEECBM8mZLm
         nXHMWYzSKcGYvzeFq8pPjSHyiyMDTTtbw681BNXCsnVdClF3uVJiXSd5dWxz7oQVJS2j
         hQqxeFy46tBUx90cPIKEmPo2iLi+d68XAktxLF39oGlINAFCu+xmuwtt1aBT3y8m/qzv
         05Qmk3/xO10xG6j6qNeVQQLItb2/8ISulzaQUF9n6S3Qcmu6IJNuX1KlqXiAvTerEFEd
         xkt/ak0kK6l9Lf9b8y6KtRpJqqj86tJt7I/lWsFtzTevsN9wZ/ubSQV2e1CxPLhaUGis
         h7vA==
X-Forwarded-Encrypted: i=1; AL+hErFItik+YoTJrddcIFaHZS2ZKmDx18aJ/HSF0mf7Q1TIQjuT6OaCjU0RdGmYNZa42uVPoiWGxVD1SeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tvVH6B1PTbqGW6z4DkwXHpP8WQQKkiqb0NIUbbrITuQL90r/u
	Si1gIO24DAJYvjy+Xg9a4ufyqsfmd3fTJEd5Vau4jLHS/BXISYRP9Zp0
X-Gm-Gg: AZFdTZcQpq4kq3yBg2DiZ8JixRQYDbBojY8mxA+sDh8F4TraW+EjY+qTshhiT+57HT0
	Mmxe/KudLAsb6G3X/ITZtQuen74bsQGzGoS+r+q16LRuQYXxJkxZ5UbCJ5BR7fqS+2K8WyAfL/y
	5zOxYn/RG4nuyS4N1D1TpC9VdTb97pilpp8EPHLa4s/aVuiXFTYiGgwbrOAjlD241gAfky2q5nq
	Uv33rvYTj/Pl/TwOCnqQtTH61V4MOvy+ETlBwJSzurA3QgPCCyGTuBWQAUMPMabpKjqKSoF8rn/
	zygVg+6halRDjvB96tDZmDHUL9T55zTIUPQg3b3Whx5xlnkGpfEMMxwUwsqjRXVTLjEuETzIeHw
	xn7JgeTRDCcN02jRYDWM5qbatHAafJ37wzIrJ9znDdrF0pmUyoztCi9FIvlBLoMnNtG9XLwwDAd
	OVcsjmyEQR/NZ47rvBlNqLqnPbFbzE8q1aHm8xy73wfnDcomMQxWPBa7OV/9lTa0ZTjwyy3n0gF
	pOPt30o6stGAqQuhvRLZyYlPatn/4UWUyI+2Po9AqnWFPp8WsBKWMkfgggHZTN35t9bDtIoRbnk
	Fkq5jsqAfn0aAI2iSemQtHyVWsgajFDh/eq+BBRR0uX0B8UNrS9hwKN8sSLnozq5MFd68ufyNdY
	Vydqrqeaom21Hunln3xHDrbtpD96NIhiECjvKCcw0hRzko9M0PeCcs0e7wQ9AGrRwB/liIgwzsB
	9TkUA/Py+1Roxs
X-Received: by 2002:a05:6000:4b1e:b0:493:2eb8:e7fb with SMTP id ffacd0b85a97d-4abb6930039mr73770325f8f.41.1796247623128;
        Wed, 02 Dec 2026 13:40:23 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm82276990f8f.31.2026.12.02.13.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:40:22 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Ripard <mripard@kernel.org>,
	Frank Oltmanns <frank@oltmanns.dev>,
	linux-clk@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate divisions
Date: Wed,  2 Dec 2026 22:40:20 +0100
Message-ID: <20261202214021.3034412-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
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

Hi,

Gentle ping on this follow-up to e9d9dae0d248 ("clk: sunxi-ng: nkm:
avoid 32-bit overflow in rate calculations"), now in sunxi clk-for-7.5.
It still applies as is on sunxi/for-next.

Thanks,
Romain
