Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931633;
	b=iUGs4BinzIqGlT3ss1/glnjmi+LWuF/FbQ8OTG2mg2RPpqfrmg9zBcJLYVwB3h7PQF9z
	 Tox9umYiwgjwvIKbfLf0vG88eN5WNYiA3RN8fjZFZGNYcx2ntQpDCE4TXUwRsAxEvz6q1
	 FlVUCDLfcJxlcSUXSTPS2P4TCRqERQIAkADE14kmdXjJ1FB7EcSi9kHCf2sq5Tq+EfM3d
	 KDHV3DAahboXHKxwv0sorcOHm6F4OOBAQlBWIIex3npQMYYtJjOBVM/2EW1fC8wpUYAdu
	 YtISOcCx44AZElmG0Ari0jIXb9WEFbhJD6MIO2OVd+ZDAlSxhvJCcXw2zpo7kVdcjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
	b=T8+IU1wnz9YgdUU+PTy9nsTDbKSIaNIm+7MQy6SE0nbtxm9Bsgfy9A+jU2Gc9I781Z4/
	 YODqKeJlVyUNd7IMzX6TOqYoyI/tuD2swK7U+nezZUGQaurXrb8Tnd0RS8nIyiGS9CZeA
	 ioILFF0oCz4ieUD/k6r6Pg5rwgbWavBbjAfAtubQiRlxhzdiWkxPGWMdG3p1l1hdrDTqR
	 sj8ONA4MpO/B5+Uk1xtNPr3ymffbNkEqlINcw+2752IL1aVp7TYyhMoEws1+mQQLkgI5O
	 ofLCswRVvkGOOjeU6xZH4r3a6KY8o8MjPfjnLQgPcevzl0H/1MRasQr7x00Z+/BxeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BFE606A329
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 19:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BFE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso80789f8f.2
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 11:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931631; x=1797536431; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=ciYPxFhX1uUEBRBuAqQdEQNPIiU0e40Fsuz6yCKKG8z3tO9/wuo4QyD8nI+pu+vhoJ
         z3E+slZJBVwKJixamu3B+Xx3G+RMtvywnfBJblEB9SXlh9yCotSb39O/5XFugG5vRCzD
         fsi27cRe8pX7qEUajvW5CWufMAPWaDqA+DT4y+Jjauurpjqkj0wsAB2wJssTgdUhOr/1
         VFGbBxyg4oYvdoxSm4FPfikRMWlnXvq7Td+PPUom+cZCRi0lmo+RMEqDj8u+JxOMUVfL
         3sNdQSjJEMbkTHm021Ze+EHvhpvARmGzqmmrVAMJ3CbNL3ZVWNGWF0rhlZY9nTwqPm+f
         vvdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931631; x=1797536431;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=cjykpJhMFyWTU/IaPxd+fEMh3lD3hn6RKqhurM1Gy2NM2hXKg3ZoXYcCc757FD1XOL
         /7+byv9LHOzEqnkR7rLoSkh/plaQ74MI05j2ok0mmvxKKc7WrAZzx9+7TRKAPG3hBjSS
         D+F+BL3RX4uR/srjiCQ4FLD/w7Om60AhhC7xRmAGejsgVDENQH6a54UE6fFRBt0SK9Xj
         n8TF+4s76MRpiJodm4xdFYsL4pA0x+XEfjIRGSia5YGduUcfc4yv46dB0XhSM4nCkfJW
         qNDUPjBoX1w5tYKcDHgV1UPZcV4oUcSn9lDIo8nAowls9J/F8bXgFh/YQX0WbGxpcLqg
         bJlQ==
X-Forwarded-Encrypted: i=1; AL+hErFpb/Ls6Y4usNqZhQ9PenZlgM54d6Z0+I3cJ5GeI1cV5D5xz1jS8hILfXpLb2T71MkJ/jVHGtt3r8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYso1/5GL0LgJAB4hs0a9Y/E10lVQYaYgpQa9jr0VvSXSUTJXB
	6r/9KYbGzb3hwANSYGqj2haZV5bZgycjO1UExrzv/BWi+vkBFgMISPtW
X-Gm-Gg: AZFdTZfJtoK1h6pfutSyGxMylKemWVjQEDOs3JYK2jffCuP92+rFveKhuSdyPwT9EAe
	8TS2LPa0ByLhCaLtL3UOm0+HGdNVKVejB116oUgMwjPt8+cEG5pHX+FOjwJOPWGtrMzfenn3z1v
	rACOMEbDubBBBebgLUGgnantj5hZPKDCXQIzgfqi+MHGSD8b5jLj9pI02gLdeaF1GqPfaeBgczE
	U87zYVTJnGq+Als1ToEkRLySu9smL1S5EyLdTo520PfvF6Z3VLfmAMWjcmIwmYXESFRZK1sDyBR
	pSvjcj0mk0IyAAI8DV/GNc0/8TuoDg/wmNKrJ1FK8R8rux3tfbZAxgPnmEGEevaiPxEZtg3BKrX
	BJU0QURRFHmuNe4OEK7SEBaV4PKuzCoGegfKRRL6mdagUO/CalTOvdBSkBDIwSMqwm75x+mBDfK
	QmC1zQzs3695LZy7lm1+39ue9pXiAR47RVydvof2qXBLZFuTme9P2fSIMwwi83Umc4vstZLV97p
	q+6wcKU+fzNSFpKXgXQ4XuTn+eUgpIG+6ZLGHQmgrmt8gU4qZ1ThXG1ypkV3SMEqah8WolO7n4R
	q1cToQ+gj19CVgkH6DpeULpWb+z0Atc3qKNNsq0kM2cTMJL/513wgE9olIQkBP08gw9BfubN/ma
	C6+yaBmDiBqv9Y8YdB98iIrgPsBdxofbQZKXbkNXtcBS1cbGMA+lq0At+PaWOtlacrai1YdfcDj
	/vc4BOrJ87SKtVB+uyKxBcX44A+DCUjLmI6Ojqpp1iA4dArCk6C6XyrFWNb1nIwWTndco25j3tm
	vlc4kB2nouPpPIJrTF0OtYeHuZgwbBz6GOWpP0HAiFqbH9v2obHTmV/
X-Received: by 2002:a5d:5d01:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e33afbd9d0mr582623f8f.6.1796931631066;
        Thu, 10 Dec 2026 11:40:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm376864f8f.48.2026.12.10.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:40:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject:
 Re: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when changing the
 rate
Date: Thu, 10 Dec 2026 20:40:28 +0100
Message-ID: <ciz2BJlESMKw51dH9QHMMw@gmail.com>
In-Reply-To: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 7. december 2026 ob 17:09:47 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
> needs the update bit set for new divider values to take effect. Set it
> in ccu_mp_set_rate() as well.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
> index 7cdb0eedc69b..e1407e439889 100644
> --- a/drivers/clk/sunxi-ng/ccu_mp.c
> +++ b/drivers/clk/sunxi-ng/ccu_mp.c
> @@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigne=
d long rate,
>  		reg |=3D ilog2(p) << cmp->p.shift;
>  	else
>  		reg |=3D (p - cmp->p.offset) << cmp->p.shift;
> +	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
> +		reg |=3D CCU_SUNXI_UPDATE_BIT;
> =20
>  	writel(reg, cmp->common.base + cmp->common.reg);
> =20
>=20
>=20




