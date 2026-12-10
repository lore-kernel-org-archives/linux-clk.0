Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861637;
	b=ZiQEF9X/HeI6lFKc+Wac2Hewy64ypm7gMkqEnIeKNVB2UDZKiRM91Fee7Zw+dgoHWjVa
	 HCwd8FUcii85V49nyQlSSSZcaxChJTbofDjQZIIVhxcyewcu8wag+OvRWYjyjhZEJXMwW
	 xaBYi1WkX8PtC8Be+wloGXKR/R8zkXLqIR5XM2Dln93NWyBl2kTjZVYZ5UgdrkNk3PRQq
	 QhupgvfnjPlVCKsBLXqTJH9mxSSlxNJ51pTi5MNaFAP16Nlfl9/yagrIHOzhz1amhEKFQ
	 pggjP+UCY/5E5wCtUJiyyUJWd9cviTT2L3fNEFImT8d2pTP7ADTxi2UF7ccxS/cBAug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861637;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oQFzjWHfl0yWflQKrxFkg0rb+bW82cVJugPH8kSaCAU=;
	b=eCUGGcsrnKTpUFOr/BPPj5GMN/bb+iGg/Wt6kvVsUYTW7vktGsLlgzWdBPf3rNOb0783
	 XZJFYWd3dNVHuaap07B71EwrWJp+MaP5ZZKRwBa8BufQ/NY3r7zu6T6991IlC7iPbMV0N
	 na3tvGKgYkvu7ptK6L6fdNhFB3mpWqGBGqPCK3esE3MeIXujlJswftdvVq2rthZXk3hB9
	 BJiW7S5HqSK4o1iKGzbVNER4CbPjTSrotVlW36SkXc83dfZFDqNJTcSfIq1FteHfj5v8h
	 Mzn00F+93ajqYkN3Aow9w+07cD/2EQ4C6crgl8xK0HXT351tMn/+VYr2pHraTng/B5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwzG4Wj9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294CD606A323
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 00:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwzG4Wj9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5ED1F00A04
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 00:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861636;
	bh=oQFzjWHfl0yWflQKrxFkg0rb+bW82cVJugPH8kSaCAU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WwzG4Wj97YIQwcLJHni7cXCJMRyXMeyJ/arAp0QAafZ5RVkOGF6Pod9iojR43c/G+
	 NJRkjcYWPqdNbZxlwBdrfAuCdXrQWoMdquMv8K2xcYk2TEflvsyNE3uX+yWvKFJ/7s
	 8bn2hQR+/KkCz0pJAw0StZifHEeao67LLHYfeQgRgT1REt7xFlm4fOGeLw277Nvybs
	 JK0OPx8rniRljgpgcV2DsSyZAl8BVbSHCD9aOwnU0ocoMj2oze4JyBytjL7mw1QrRa
	 gXk1LgGr7gf6xBIu7TClFiyOfSu+sG4wuG8iy3/x/ORS4Kbaw3gR/yUUzFfXaPMQYP
	 ZHsjeXQ5o9PwQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a4128725so1217683e87.3
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 16:13:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+rW15U6trbJFCWlDEVcTz0AexVHoXfIjjSmSds3XvIuzIvOGab7M9frkX2b2S9i8t7ngy3TBCmGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxylBWtEK+f0GKEcI4DM6xc7BeYkwL4meBs8hECRIS5CoyRNrM
	SbQoAX7a0vTtKpu/70aDIX8L/VLXvwvyHDS4MB5TxqmpcxNu/FiMRRhGy4B3W0xFs37a2ckFtwv
	VW358X7+ER8Orzh1kIwGkf1HAFi9mybQ=
X-Received: by 2002:a05:6512:3441:b0:5c3:bbf6:48bd with SMTP id
 2adb3069b0e04-5c3bbf64908mr455935e87.67.1796861635559; Wed, 09 Dec 2026
 16:13:55 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org> <20261209163241.GR12361@kernel.org>
In-Reply-To: <20261209163241.GR12361@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 01:13:43 +0100
X-Gmail-Original-Message-ID: <CAD++jL=KH-iaM47cW2s3qC3KZFbMF7i74d3qGDJTMOc87rKj1g@mail.gmail.com>
X-Gm-Features: Aa3M54oisYRTbqxtxuT8dQVtI6Pc-4flm_3r-Fmbiy3GmNW8AjoymCM5oiEh-So
Message-ID: <CAD++jL=KH-iaM47cW2s3qC3KZFbMF7i74d3qGDJTMOc87rKj1g@mail.gmail.com>
Subject: Re: [PATCH 0/6] Move DB8500 PRCMU clock policy into the clock subsystem
To: Lee Jones <lee@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:32=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> MFD patches look okay to me.
>
> I guess you'll need clk Acks before it can be taken?

Yes, Brian has comments and it will need revising so I think it will be v7.=
6
material at this point.

Yours,
Linus Walleij
