Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293446;
	b=0A42Ox9fwDdOFLpJLuNlpYKOK/btkfsmXEWnSt+47jcbHTe4aNLtbpSMCOuxaAVTsS/8
	 jlEucaH4i9Ws1n43aMAIRui2pDzWSNiENhevM5Ri708wVCl9eVtFly2sHQ9Iy7ZG1IWlU
	 Ca1Famf5wXzLMemP7lIPRlaxj8dd41SQZInluYRRCy6/wJ2xRwaglMu0lEU4I99333omM
	 2uaMjSLclrASZU5jwY0bU3/WnnwpydpT43ZA9NfusRXOzYTLNm//4PAfTt0sqQKPmoOyA
	 H07GHAHvEPUllJY4E5SkgerNWufGp7ta8gDiD77my55UP9Fv7TSPvVcqGhqsBCeKnDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293446;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
	b=Xu8p+XVOS9mU8TkYZW1CS1thHINU89Lkurecawyp7tz6uCyCaImcMshw/+8hkBQUfgOX
	 Ez5cFwiys1TFrQPdaotz8Pr4tuHfrhqNE/R//f7Ilmxpc7/TnfmQPL4HXbSbz7SFkdAiQ
	 jqJ5k6stYfGO/cgmW+42+UQPbFLwc2d7DId3JfznwuuRogATXhXslLajWxBpYPEWeLI95
	 Qo6H1PSkf0ZEJsjR8M8ykhjnCDNfkCieHvLGvIP8cE2vubNz96NCXNMkjyoC446fdLtf5
	 OkiG2bRaR4V3uaGa/JYKoStykK4v8bXR0WCj4Ty4FjytiXZETohsdCB263dBx/StLkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB3B606A33E
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB3B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f0111935d4so164034e0c.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 02:24:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293445; x=1796898245;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
        b=aTNn1Np6/7NKTz57rk7qFjT0Q+4II+/pzUM7WFwMITerRqfqR8GL65mymR64WHMlqt
         6FEsHLyk6n6XcKh/nrThqbV9J65Lhl97fduf30wZAQxolJvYICyLisCJaw1UYtN3NckR
         yARByBknH+YWZLgBLHGtlo3PwmzaEk3Rk7h62QfgYG7WVi7CKaWvxH7oYy6GYKbmuW3Y
         wqTWg3vR4vdcxtqy+1BlvxgereC/sneJkNJuSIPzNqdTKHawpaBHexeGYynU6QSOYMNu
         fP/Ae3G7zl31E1JKUMVgLg/lxafmFXXaZrJi/0b1P1nYwr0FqprfTRRXfJHevKdHbhka
         gxew==
X-Forwarded-Encrypted: i=1; AL+hErE6PiClRdGwDz+YKMSCtntUA9x3kMi2w79+uhtx/VQ3R13JsWONcfOpjep50fH3Xv1o7tkd9wnwDCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/g8J/nw7+SibvaaLVm0aBBZ0FV9/VTWW+L/2AmHworyqUNQ//e
	HnNw+JX1JStLH/VnYlLdLv0TxcfBIi3nbCOfG9/grGfaq+TrAOa5JpVDWveAXV41
X-Gm-Gg: AZFdTZcxvxT8uo9eqADfE5M9xZEvd3JrP44RgD0frqYK9Lu6FeMibbZ72Y7NrWEp/Y1
	Tc6pzmjF5LE3n6G1aUJNXycFIDAaXp1nSJOtMV3mm0PX6po1DfaVFWewf4bK6+h4nVTSZ/lkwyA
	4Jmh+dFFtjCQPeLFOxbhkUStv6TgbqEBt2Gi+iYVPDp6cRrEHbQjcN2HJAQs9sJ73coxBvwIDZq
	IleDviv6fE7VF5+RessTb7xxI8w7m/kbXUjDbI9ymNTHDOXd4o5IVlqjywkiMF2ZbblV7kq+MMp
	1qvMQbto/wbyB+8S7nX1HWRbJ+zlMW0rO/b3hvMvvFKowBe/PoDI3CePmHXnWX2n9QBS0jHqRy1
	QB/TG8yokepU4uPQlx+I/5IqmDqiJqoSmNUem1Aum8ORzb1xcGmfZkWwdsn7n/06cX9FiOofUw0
	/qCsj/nQSI3PFfbkVvWqFatN2/iNEpW8yoSuulwnqjkYFHqII1GFacS0Dz6F5iOfnguX7AJ7vin
	HoKBe8QGbyx18uYXYQgYeWtp27f9E0Sd2zGTih31JZ1LR08UtL9m/mswzUk7Lr7kUDd7dtKfymh
	hZydEAZBq+KgfkCpnlD14wA9FRv84fxU2Ufyq2WHG9XQko8/ZViJMpsyKpFxo8asVQ==
X-Received: by 2002:a05:6122:1902:b0:5f0:ff6:683 with SMTP id 71dfb90a1353d-5f00ff60812mr822228e0c.20.1796293445186;
        Thu, 03 Dec 2026 02:24:05 -0800 (PST)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com. [209.85.217.44])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b635d0fsm41633453e0c.15.2026.12.03.02.24.03
        for <linux-clk@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:24:03 -0800 (PST)
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7cc53938a8fso9951495137.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 02:24:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEQHJkyDIh80ASAPNBDL0ovQkd9GnRBj1UWmneIVKSOgaQWvc+LVIHCL0BPGcIdzQ+hPZuaXm1371k=@vger.kernel.org
X-Received: by 2002:a05:6102:508f:b0:7cc:174b:f7c3 with SMTP id
 ada2fe7eead31-7d739674d2fmr28027763137.30.1796293443435; Thu, 03 Dec 2026
 02:24:03 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:23:52 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
X-Gm-Features: Aa3M54qT18zfl4eQLR7zy5Phf2tR0JCfsL5YIQMWsxliGAxVsUR5ej5HuY0rFkY
Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Linus Walleij <linusw@kernel.org>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 26 Oct 2026 at 12:37, Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
