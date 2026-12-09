Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839431;
	b=wbVRVVicua8uMahVxQ18llEXkYsBCYSg4I8rgbOwlG8u2uuCprqlcJG5kqd8vv+Ns0kg
	 tHhhltrilkzKxeEMDn92mg3UH1vwSG8XszwuHjSXPkynIQmKMiFAT9xAwi30FX3la9sMr
	 487l/7v6EdvfHhSOGZhZ8ayVC3SFevz97T6mC0wf7bOx4zroXcYR9f4PrCdmO+9SmeZm0
	 VJwUOlkWsXnvpqbZhvGAVa04ARkW2Xy9cYv5uglSZNCEqhIWogEWF+lcKcghvqKYF1C+5
	 3QmH30DdSjogLIWacn8HCMdZUuPld3eV7Uyij7wBzjNpFQPCKwroJgSMGsw7Qdwm7zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
	b=Pu5jmSQCulCb+ZqpkahUTGe5zAzV2NfvtE1VgUXhuDuUQQ04R8c0M1f3bQ5fL09joe6o
	 Byl8rU9Jxc9RIF9muB2Kvc3ksyIr5/WL6CEyWmVR4N0LJW/FrpSMua117O1zpufFsl626
	 5h+E57TAKOUOccLY0j2u1Ms0edj0buip4WYrpZHU8wwVcPPKSc3qnaTAmGCZJZ9vSssfP
	 xZoEFO7EfQPz5dmN8oKJlQBDnm+E+kbGa9miecuqwwnDAsaYWBFpf4KiBTOB1r3zxHm+D
	 QzYLP7SrXYjYSXYM5AJwJd3q1dS2gCJb1+UKR6tttsTGAuSR/SvvLw0cbhMQhBMl6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8lBesX;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0F2606A334
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0F2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8lBesX
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so866704f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839429; x=1797444229; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=bg8lBesX/UzyUKIfTZ4CHfT9tigvGUfpMs25doF5/6Kz0oUSQcaRwviXp+8U4STtHI
         vWg/f+eHxm8naNp71bb/wJUS8bZyi7nbhRGj2iHYvtxih6RG7mhV1UP7c1Af9/l33kQZ
         3M1dpO5qkJu0u5kn0y9RgjgAsHM5bMJghIPxKqTND04jCZO5Ad6ju8sF9BVTSNkNeVVa
         Bp4E4MzKGiUWn7yUQGhOxORSBS3ikYi64TBpBtlZKdnMVvtKR46uoMsxBdeKFByAY4IB
         UwA/O8krokPc8vtJ2m/HaAvjs/a5MydNwQgzojbBsWcOK0nTmweMpH9VrFZitnsZjp/m
         QZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839429; x=1797444229;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=skoRKm0gwiweZz4jcV4K5PMByukX8Vu+/yNObPlsAv0fst6VErK4MU2nmqx12HfvLL
         kRjScfuNRkk6prHJa7UYG/7jztW03XgjVgCilLr2GM6EgDU6LxcY48ezVaSl6O1w7oXs
         DFjXf+GomTBfiQKkLt04FrwVubBXWN6APp68tuWYLgJFmLtP1lcWgm67O+8Zq2oVhQrD
         3ZhLztnyr81nf8Ez8O12rjqcmSHOzu8bWBkH2bvOZszE8l92JmAtOYxcvIshlBHG/kHy
         1tjJps7kYzEE4alpRVsz6iaMo8gN67zMeP2HbhhyE5yAIyDeQmvKn4MXYgJteG9wzd/r
         PWWw==
X-Forwarded-Encrypted: i=1; AL+hErFDGX7P92ERODzboM7mfKvdzxfgKy39lU/VpPEcxWn/n2KZSNobhvdL1qJ9cj557B/PCt5vQk2d0Po=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeZBqkRWNKV7tJgzLgzvPPEP5X4ZdNPClleDwh/98ro7uGIVjY
	TRqKjZrfZUUf+ENpY6Lrjpd/6yPQr2dGTP+1PuwMdPdvo9trwvxQTRX0
X-Gm-Gg: AZFdTZevZXNDtg4V63aULsp8YPkUsF17DnhDJi5dqD+S3JUG94k7NoQzNHFd2TpWH9E
	EPgfYH6AvHfFSNErMRnVg/6KA4gtdeR4s9nSzgb3laqGgeHbzJKF8o1Y1n1f289hkqypp42zvPv
	X66umVqaQWhl2/u8BN3rSz2WOEjOgJNN+GdDVXELxDcUTSMfFfSbvhV6C/VuyW61B1gY66OOylp
	p4rQYKJgAfvtAAfxlk0x+UXdaXrmWn7vWPe8AJ5+q9nJDyfb5+5Ol8X9u4HB9xSXoXVTE/IpvxE
	w7TiUV678xHQOcK70o5F1quozU9VYmaPh9+p0CbVhCsp61apn9QXioZcIJH9S89c58fVrIEW7Od
	dCa1sEjzz+jGEPZOVn070u/0QtWqtp46JrR5UKlFU2AFuos/CW3B6pGKcxv9vXrXivaRXejJrco
	lTFkYrC7yhh0qZrQ/SiE6a8UfVoUzqsIPHfabJcWN0QrhS6DC1cShUUOr9jmNoqIV/i3WzqcMLq
	JjGfOQt4hUJdtodiCf36kmKATx9eUxCGd6o/u4mw1AEwxhz8brtRlwO8N3BSmXTTWvBuqWmHOQP
	hOdUfZJq1bns4SYi/PGCJEGM60KvtP+5smUTFZIoVGGvXWftEOC8YzVv
X-Received: by 2002:a05:6000:4718:b0:48e:6264:c373 with SMTP id ffacd0b85a97d-4e048b6ec66mr6863310f8f.14.1796839428860;
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
Received: from localhost ([188.66.38.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm7783885f8f.4.2026.12.09.10.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 21:03:43 +0300
Message-Id: <DNGEEZNYTZ5P.3C3PUCBS9BGZW@gmail.com>
Cc: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Matthias Brugger"
 <matthias.bgg@gmail.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <linux-clk@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
To: "Roman Vivchar" <rva333@protonmail.com>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
 <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
In-Reply-To: <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>

Hi Roman,

On Wed Dec 9, 2026, Roman wrote:
> Is tck_26m_mx9_ck a true clock or downstream leftover which can be
> replaced with clk26m?

It's a leftover, the vendor driver just defines it as clk26m with a 1:1
factor. I removed the other aliases like that but missed this one. Will
switch to clk26m in v2 and drop the ID.

> Where is ulposc provided?

Only in the SoC dtsi as a fixed-clock, and that isn't part of this
series. It's an internal oscillator, so I'll register it in topckgen
like MT8192 does and remove it from the dts.

> These look identical. Rename array to something like seninf_parents and
> simply use it for seninf1 and seninf2 (and other clocks too, where
> applicable).

Sure, will merge these and the other duplicates (camtg*, apll_i2s* and
so on).

Best regards,
Alexander
