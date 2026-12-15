Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350997;
	b=qWwmHmLE6baC5SXPuwX04ou3fYDuQW4Od3gtlnhOTaSyCG+WXc2S8X82Qres2TwmmwIh
	 Z7djbe6lG5asDJGSmRYQwL1Edo3b2gSaYESUAhNv9brEmzK2nrasefZjZhUivB+ondcHr
	 SKK8Atul9vFYqX1i6yoUeEkll9NiHDCKphVR79yf72uEjR+o/dj2ta/CyWiBpgMLEbnVi
	 VIokUZ7cdrOakFfacczVM9CO5H6GA9CZWXR1lFmtqe0p7WFNge+WY6O4kwSq0q0qsFWcg
	 3+s8jc05YLCczX+l+t3Uvcwsi3lDsPKi5GC5XqKtKHXCvIZocp/NZYr0/FKe1FrDAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
	b=y3Lw/0fWG06CEfbHsCLPWHq86vTFvOD3OlECBbvrT0DPns5VSjtrAXvIJ34yLO15aPRi
	 S1Koliy4LESINldlUkPd+cd5qHZAD3eMEhzo2Y9qFnNd8bTLvFPuDIuySCvgk46txt/yt
	 7woY5Vxirhe6pKGBv8xVq3iZCjNp4igSRIjWii/N85fi1I4ewkQ8GNhHfmReNLLatI8Tu
	 StetESF2X+zBmkGyW/KaJU6TH5PEzlLMTPhMbr2fCK4T+zin2gkfAeukmNgNJGB3Tayeg
	 CxnVfHEHhDIcLmHnEbBUvlYSnqyWI0SucowLL0thiLyItxigOl3zx7WuwWVJs96l3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/oWQZCg";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0714F606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 16:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0714F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/oWQZCg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so631177f8f.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350995; x=1797955795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
        b=y/oWQZCgDtGfNl3iMRWkWGb2ZmZf5RxFpNzb6ygf0d5o99KVtvdXU7RLrMgKvPsKGe
         gfCgg1I+bIVCzKebWCOHTP+EK8GvUtfFJe9+En2z4niqeQok4k0J/hVAms1kUj6aZDQs
         tZZtyY6CYsfuCSUOsu10k0hR99E3rFGGyJSLVCXpYl+SQmtuefVzkpNGh0Tu/SEkI48K
         HPQQSjaSm3RUzFKW6eKHpZ0wsM8y4m0dxu3ypxCkm+oGEVnD3/3dQx901hNpjy+tKdbE
         Sdkyxwz2Jun68f3h/5czb+kxfV137kjF23KeNW4RxvrWzk5EZg3k32nQ931LZuajTygT
         8xqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350995; x=1797955795;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
        b=BOhqKPcN6+X4VgNsNVtT0p+qFH2TdZv5SdZdnO7nm9e5xPremJ8koxvgU6R9T0+0NC
         m9I54mZ8DqkUd4xPYMgmpsFP9QMX0rSoSNDQbBzJMgrjU5qcOD1KTO16/+bYD7TWjy0K
         eiiyah83nBc5UMOgyCwIx3nWKmYXVoC+7qjn/ZAUh066vesmCK4S017vCS7adNNGCIy1
         08ZgSsS0Jh+RoP8eU5Ht08/oRMNa6ddP1Uhe24zxBEWnvb+JtZRxAJ1xJtEc/5fFK6VX
         h2S245L/Kjj312uYtRf+BsnBcVsBPl23pCaGbKi98dLKlxt3QoInSBDNRZfzPODyW+yP
         3uPQ==
X-Forwarded-Encrypted: i=1; AL+hErEVW32IiL0Rll7ss/G6UhxTkJd82Pp3hkiKYCUmmoI7MxguITe7FOae2JGzml/HJNjQF2xHwERKl4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX3GumsBKWQ8GdI9AFEbo+szv6s+boAAz6LiFR5uInlVYxq9TK
	WfmKHWkKCpKR1riNew5N0xo4mP2rtEunL0xRrhaYF9zReOcaI+mpIx4t
X-Gm-Gg: AZFdTZdL5b3zoQJltffUVD2eIhzRZwYUCzSllyEiGtgqnde++Ql3hrOkgp8ADCIjE8F
	0w2QyfVzPQDQhaOCDQZullPnYRWKf5Bu5i0IB5hJAgASHkgTOGvNmH2jeQ/teMj6WSko57LMFRS
	27ALB0KQ4Gz51R6jb1+z8UGrruuG9PvexydvsDi48VDm/mp80cT1Cyetx2XOJpt8mjEr5PfU6p9
	kYRIWOP7st2p+HJg7MQ24o0WqKIgAnakWMzmAQWzvkXDAN6GSyiyh4X18E15R/MATjY6nCYlIPe
	Xktw110txpsxO5z5xsBfNQxxrlQI168ZpwL47i4i42RniVJb/PtQuFchS/jgI5uhMC7eEpTF2CQ
	Elv1udd3gnbOGjRH+QUTPqq3GxzrdnnzO/oeFKtVGzD9s0W46Sk4qSurYywxSM//ZMI6JvFCMc/
	2RXW5yt/gO6LsSnLAoDKt1uzc6K5SFHhcCfco43+K+qnSA8Tn4Vn9SAobZBQfuoRxwfbJsdd6gy
	HRx+ZQjZDkv/8RhM4eVb49sGnYG0K1LqSFy5QZDkhlXd7MwSzikyQs6TO+2rqisCmQdjrGkDuQX
	uh0axQ5eIfhhCCL+pSZxcwKmUU4abn6k9OdOLGe2PfWKPiJxIqt7Alh7k6guLAmA7nlp8dJb4x7
	4uun2W1rTSRqBTw7dhCMtbOL2oeNyXp3ZQP8/LZgxPW1GCuCF1M1q4PAfxxXP1mpzXA+2+HQXOP
	rYidRv+LuG1oxI0BIO
X-Received: by 2002:a5d:6f15:0:b0:495:5c83:51b9 with SMTP id ffacd0b85a97d-4e925da2584mr5216404f8f.50.1797350995186;
        Tue, 15 Dec 2026 08:09:55 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9e96d4347sm1598211f8f.9.2026.12.15.08.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:09:54 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 16:09:49 +0000
Message-ID: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215081450.828949-1-ghahramani.navid@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com> <20261214074654.1277033-1-ghahramani.navid@gmail.com> <nSura5MsSLGCgD7f9h5mUA@gmail.com> <20261215081450.828949-1-ghahramani.navid@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Stefan,

One correction to my mail from this morning, and a heads-up about v3.

I wrote:
> The boot value of the word is 0x218, so timer2 starts with both clocks
> off.

That was wrong. 0x218 is what is left after Linux has switched off the
unused clocks. I have now read the words in U-Boot, and there timer2 has
0x21b, so it starts with both clocks on. It is the same for all the
other LSP devices that have both clock gates.

So clk_disable_unused() switches these clocks off on every boot, and
nothing guarantees that it does the work clock first. Today it does,
but only because of the order in which the clocks are registered.

For v3 I have a small patch for the shared code in drivers/clk/zte. It
adds a gate type for work clocks that names the register clock gate of
the same device. The register clock stays on while the work clock is
used, and when neither has a user any more, both bits are cleared in
one write. I tested it on timer2: turning off the register clock first,
which locked up the board before, worked 200 times in a row. Your
zx297520v3 tables do not use it and their gates behave as before.

As it is your code, please tell me if you would rather have this solved
in another way. And do you know if the zx297520v3 locks up too when bit
0 is cleared while bit 1 is set? If it is like the zx279128s, the router
freezes and you need to power cycle it to make it alive again.

I plan to send v3 when 7.5-rc1 is out.

Best regards,
Navid
