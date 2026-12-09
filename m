Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821398;
	b=G/Q3qLWzXj7a1JQ7hzCQdt9xRlG/DfDaqSg3betfxWkxrsilE52VMrLimfgowCukARLF
	 252CMesZ3Tv7aHCFUJx7Nxm8nZ9PumD+DQCdw15XXVUztP8DhTOICKXvKOQ9MEBnB5Sdi
	 gtEHQRMePV8MUUTzcw0ZVs4wlQmXUPEDhbf69QWjRlB94sQeak6CaY3fKD7eoFCXM6gcD
	 nZB8hE6l47GPG8Rne5EZn+LgguVQ5C5JhbObNpSW2sEsOSOhUEmio4icNOvI66iL0lbHp
	 rFGO3UQFR/H2qzb70x/MU2pybKr+XLbyDOK9eQAIvwE8Ekb49gZXyE7sLKWBpOB9BoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821398;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
	b=wHX8IqwrWgb4xNsE8xpyqY+eLoOI5tSHTMaVAbW3VH4EaA+xNWaS6DrNIY0MZGI4okDC
	 hzE8L/E5Cg/sWfV75Ez91qHQMOY1yJmo96CA2fhKswtRUp3xn8bEOTR54WvU2+ABp/n9E
	 gk/hfCvRjUSuRwcXE30Tqxp3RKHaKMY0E9ORZOqWWJSxfDaxPOXkZpPdi+bFsD9unl6ge
	 IgjsUixBU5pwubI2TIgq7GGTUvoucVxUaEXd7g1S7w8jXSCDf5tEadNkuD8Y+86fk2xXi
	 0J6W7bTeaP90x/nSAF9PK5LBe/7+fTBJ9bAwfQGSltvivRW8WT7iNh/YC3b88D/K/tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363A9606A31D
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 13:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99075306daaso446659241.3
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 05:03:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821397; x=1797426197;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
        b=UC8MGSUXs/AWuRUslsTfkW3o0CXEJcYv0O+QqHbXvXNyeiKFq9vawxqliY9OCqsF8k
         mTQJSkpYAVPyJCAWGPxmAvpgGkr6zzch3VNObaG5XCuxs1LInC2WBabREC1qz7Xzv2Nl
         VcD4Y4s9KBbDYFEa/lOcZARV2nnjcvku++zyIQXVVAVZy3llZJ7Grjqyw5zNx6qQLS1F
         u08n26lOUvwWTLf9FATVakzHZuFmlafQHW8nQBSPu2erP3grkalRx+hO8KtmQoy4GvgB
         99Ir8QeOXbqF8mEQVIH+bt3n3psFYoiWfKW5lVTbsqBX/kuIUneTjPecsOGOo8rw0Niu
         Iuqw==
X-Forwarded-Encrypted: i=1; AL+hErHAzPwWc5feAFy3ZWxw0Qgk++CyKhflK9oxQMkCErTmeFGneyLjZBZxLdHvqwYKjEslpkemAjZ1Vy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuj4HnRJ7pSO/9VCF0bz7AHT2Cj20KBqwiJgKsOx2yUTSQsfik
	TuccyKXj6exuyV+syWBTE0ajwlV4Rza/1ykdC2v/4Y1AdOsGVDgiXhm58IyQihQ9
X-Gm-Gg: AZFdTZcE56cylVEqsXaswwn4OitT+n1fc65vbBs9vjXtnQwhKLERD4SyXJx+N8qDKJc
	xWp2sX1ayOH6qPfHzRnEqo6ZDANN4zRT0tarcIC8kigvVEnrpk6Ez0ZnvLNrLr9r2ypvB4oFqX1
	FaqUX2rRijRhtCdFKgfjeqEDiwftxwgL6WIuy4GQlLzIDSa7Qki4SYWRUTe4b6PV0sDT833f1n2
	qUZ0dT6So+xJKpUep7Gp/h9MQq+0+xQlHX0xV4jvXZbkj7r8C/80PgLqzUXqIQNrXNhJjVGzl/T
	7allfRGqKeIYVei2ds3QEagCbkacjx0omBsGqOPfDkWBNMeZ94M5RASCyBfDsg9WrPslpeRzfuv
	yPMcIC6UQY6LaexiGreLF7vCc6Q1RsNUD96EqrSRKCLFS6au5cVxMhGbjufO4rI9bM9hIviNxyw
	x+tKyO0l0ZEne6axYEtrdEy5LxURrbCJmVAxSupYMUIkYetXAwo+i17pNiqkyCQ768nXu3EQVyA
	K3byVBCn2b6e/Pd9uB+9epAIpa0u1cJDh0RsF3I5hvHx+S1Y2LkacjDzR3HvqWwCYNX3hx622Ld
	FMFNpQgrLOdED4jb4vRBzkY9mZt7Y6sstNutewt7Tjuedw9g0t7sh2s38T+pVKXGaL0QuwpE/ig
	VCSNcRrlZ+8Y=
X-Received: by 2002:a05:6102:4187:b0:7d2:b199:6710 with SMTP id ada2fe7eead31-7db48ec29ecmr1002672137.15.1796821397047;
        Wed, 09 Dec 2026 05:03:17 -0800 (PST)
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com. [209.85.219.46])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c319ff58sm17243316d6.43.2026.12.09.05.03.16
        for <linux-clk@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:03:16 -0800 (PST)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d253bb28so8269226d6.1
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 05:03:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGjOVqJ8kHTwXoldN02WhnlbA/6Uqmo0YPzLV3mfgSsEzVpzVfu1tpxiUD82bOBI2/gl1RtCW61/lA=@vger.kernel.org
X-Received: by 2002:a05:6102:3f45:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7db48ef7712mr975112137.21.1796820993160; Wed, 09 Dec 2026
 04:56:33 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com> <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 13:56:20 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qlwGMJjKlpCYmrEHPeh4yGyZSmjW_rYIJafgrsKMH1BaZDdHc4eJKJFrU
Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in of_parse_phandle_with_args_map()
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li <Frank.li@oss.nxp.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Herve Codina <herve.codina@bootlin.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Leonardo Costa <leonardo.costa@toradex.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 at 11:24, Ernest Van Hoecke
<ernestvanhoecke@gmail.com> wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through =
a nexus node")
> Suggested-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

--=20
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k=
.org

In personal conversations with technical people, I call myself a hacker. Bu=
t
when I'm talking to journalists I just say "programmer" or something like t=
hat.
                                -- Linus Torvalds
