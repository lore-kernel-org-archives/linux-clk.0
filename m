Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860020;
	b=Vkfbhg5SHF/PjLTBzu1HXncf+Dvkq+UuklmgqY3sUQtXNeGPoxKn3yAijR+pZF+1iPI/
	 5AkfOeoZui0fc9TYtqD2Vz37bTKKU2mi74Uo+wdlrqnKNbA1kx67O8rxafZrVtMP04DxO
	 9BeKJnVsOYnf2PpvKUWhGEe0bkT+nhxNcJefiRLjyNHYLZ6z6oYJIT7naKliwjBrkYMRP
	 Ym70OgCAdLlfW+jJgx8KTkVkU4ZNtW/TP4N8dnLy9URe4GTmdEXAOha6L9kxH0TRHd6iG
	 TR8nBmoiqGNB3oI5NJS1b8KPhVJc1kBFG7VAh77FXJiiw5uTv7K3is+YfZcwaV6DxhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
	b=2imNGQVLriSlvdQnbmrjHTBNSyaQccUJOSEZOcAHI08rGg5IVeTRhWNofv9rqC0KvYXo
	 urAC2NKYpIt7Ux/WmAi2gXmy2bI0ko91+Eue6XwN56og1k4128jN8AaZvStPMhfCyJo/h
	 Q8YGO2abiFg56zde3LgwcghOYV8Mp4HK0zSO6llNnNCKikgDOiTKQ3+zGVT/j5d/Mkrhi
	 Zb4QWT/3CKeoaJXkXWsbaYMFbM0kFFVmws6mXJnI31KebhlLpUGF5mu0lJnwHfZ86atC0
	 gx+69RzljD49AQDLOKzkorhQ+bQGUKB3mJMLQTO517RdhclTmiUgXA4iW/itR+csW5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9091B606A33D
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9091B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so32394365e9.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860019; cv=none;
        d=google.com; s=arc-20260327;
        b=BgpZvBgst0tEGdU+adLWmRPvf2uS5EioQNABjDfguAx8QTAE0G6KqeZMBrTNtAuGWx
         kB8dN6+UDZ6sMmnPdBIDcjRamp1mwPDOB1tuqfltRdzz3nu82q7AJWTO0LdhkL8u2nEr
         ec77HWCxKVDVjrOCVEU2BSJYkSBRy5SZHbBKNZSw4UHdNpb61V/2DGMCrSarVm8avHQQ
         xL8I/bqAEubeiS8t69WMZ7F1WRjEkznuy+N6/LouCE5rSTNgrGnqULQcvfKbNtyhYpS7
         gxJgelvg1sp9kPWS1bZ3waMzocJp4OkLGQapDbHn7zYQ5QrBNr7svOKRvODfEVeCHIPc
         fD2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        fh=TE+wGhm+Ai3WRwbnazN3Zi/h8lSyQiO7PukylaY0Pik=;
        b=WQUUIgXVUZ+e1fIG+pIA6SdGKGHAYK46TrMPtCQI+vra5+Yoz/wKBVoiN1d74UQnD4
         uqFZ2NqJYLfNao2KNHHgraVfejkTYvSln5AsIBAI7pu3LSREcxpTBOJgVATr0omWu1tv
         58XKr+p1uGFV/jVHWVCw4CyR900vesiIoG8J8RCXbt/FsoL/0ieDvuxq9K4bD/nhvl6z
         BVISJCW/IeAmneuMGj5nngWzZxYBB/r47hID0I4FOXxXDk61dOhyQ73OFBXOLSSJL/+h
         iIWkc8ALD1gpLTmb1Qib8VEjMf+CQqVPsxqsv1fc/Iv5EWzuMgpGKlpYKU4/fC4l/9dF
         jAZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860019; x=1798464819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=pl3NzJwwKD6RuFPvqni8oVr3vSu6De67ws5HkkTqsnMQl+10bNEdfDitrGut8TG9Dk
         hjpSpquGNAmZZXexajFe7p0dIKwsrqtsOVNRR5cvTWGd4hrBO0nIkzZ7ZfrpIi/nIJVN
         RkcVutcFHQQdLcPcLn9M3Awwb4p66KmJwHH5n1hMRv7TQ2EzI5kWESmPAfQM0NpGvufo
         +Fs75sbABSlcBShEq5n/EDk9gNRpDHAp3lst5uRjFysQsyHEMNyTIADjtTlvfF+at/aA
         wY7GMgcsJQMmxdSl8DpiXq2VVrs/jG/CuMqZfErrtLDrZCaf+OjBLEyuEBHqGSG+J4ED
         NoLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860019; x=1798464819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=PZlQht1oDh/H+eVXntAqitNyQOjNoKZkk3n7ZgfPq5omRW8/XolPcSThZM/NjhKA4T
         T2VkTk6YMtKRIGZkwSO1VhbbGTSAQKJIn+abxge0EfREpLLColrs63d14TM4tc/OjatI
         qswHkpClAjCc/Z5jJjTvkSK4D9BmhU+m/FOrY4ijZwPQ6DS6qrpmiVCD2TK1RZApH4W+
         fL3oAwdQ+ceq+PKHxGP6NXl3r5ZKeQMIGSVe98KxDQ+0ZzUwP+M1oBKr+DYQZC7MXzxD
         44IR42I2eZ2d1RZzRAMB/JAu5zhYIOz2eBR4ezKo6PRBQ2m99oatKozmPV5VziVDxFUJ
         UrPQ==
X-Forwarded-Encrypted: i=1; AL+hErF4Gf4ylEyAXdF9wXhBgyAxIcu9lWeUOWhqvxOMy34rMmpGPo7GGgoHnnMpEcXEAxYZZy9MuY8Hczo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJNl6/q2mWOPxUrhAkippJj7aV4zvjB73RxORov/kg6NttwwN1
	n2t5Ml89UXQmEsvbQhVcvKMZQzhdmXZmR/tQYpbheunc7uxmBZUMjjzjfJj0KqvQBcPKvIQm/3k
	DVJ9JeRkmffx5u9uy0U+9W2xC3WljOsU=
X-Gm-Gg: AZFdTZcD2CPhOaS+tKjrXwoirEfk5HHuArDfYZ26WLrIMgdrYnjVbUGpC0Ja/IRMHQl
	b+1ziKsaAFPBLe5N2dWVSZBw+/mkrrrIaokHUHdBAfiMxE4xqlXu/PH1ONcoZCPSiHRNOe5/SP+
	wbc1DrLq6+RIAQS5nKUsD4C63XIo6rGbifS+jmaH2uW38VatXWU+gF2qyVeJPXNjPXPgvMNAAou
	Z+2jZ0w5NSGXYGTAaMM+aQtMfO+LEzkY5BnyKKlgLcKy19i09H5tZs06JIuyyLPF0e8+oOQdaAx
	Yw2fvSJE0Bn/OrqyQ1roQXMt/l2O4tBrABMkW/gkvUktO9bzPt68RH/KMRQtX2ziNvbwHXG40JV
	1YhEIgynUNpE54ph4xZiq4vjVTisL5LXdbDpfMjq2cCTMSr8wFH3c9zvlKt6fVWpFplj7A4y8ZI
	UPzMJTQ/+Lx5eFUXTzY8+3fLPycuiwf1yVLBQ/johV6ZlanpGQo6z/GG/unHq+bC2c/SCaYW16h
	NKhEUz++Dd/yasvlEHwpaSrwtp0bMw4ANco6KwJRbJoJjOEw4tdvTTpAyg8Kg==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id
 5b1f17b1804b1-4bdc3543c3amr44811005e9.2.1797860018735; Mon, 21 Dec 2026
 05:33:38 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com> <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
In-Reply-To: <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 21 Dec 2026 13:33:10 +0000
X-Gm-Features: Aa3M54rLZokdUY4LlKYrdlieiTkspIei_wCetymKoXtSbxNx_UhQMXaXELQsplM
Message-ID: <CA+V-a8vFhpyhpGf=Y7TVSau5_9c580d-5D3TBshpmetscmWvOA@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Guenter Roeck <linux@roeck-us.net>, Magnus Damm <magnus.damm@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Prabhakar,
>
> On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmai=
l.com> wrote:
> > On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> > located in the CPG/MSSR SYS block rather than the watchdog register spa=
ce.
> > This series exposes those registers through the CPG/MSSR syscon and upd=
ates
> > the watchdog driver and device trees to use that interface.
>
> That part LGTM.
>
> > Normal start and stop operations use the syscon regmap. Since the watch=
dog
> > restart handler runs in atomic context, the series also adds a lockless=
 CPG
> > helper for restarting the counter. Existing device trees using the sepa=
rate
> > WDTDCR register region remain supported.
>
> Probably it is unsurprising that I am not that thrilled about the
> helper.  Are you sure you need it? According to the comment at [1],
> you can set up your regmap for atomic use (flat or no cache and MMIO
> regmap)?
>
The SYSC regmap is already set up for atomic use (fast_io, no cache,
MMIO), so sleeping isn't the issue. The issue is panic restart:
smp_send_stop() can halt another CPU while it holds the regmap lock in
rzv2h_wdt_start()/rzv2h_wdt_stop(), and the restart handler would then
spin on that lock forever, whatever the lock type. The helper avoids
taking the lock for that single write; normal start and stop still go
through regmap.

A possible panic-restart deadlock looks like this:
1. CPU1 is starting or stopping the watchdog. rzv2h_wdt_start() or
rzv2h_wdt_stop() calls rzt2h_wdt_wdtdcr_count_start() or
_count_stop(). That calls regmap_clear_bits() or regmap_set_bits(),
which acquires the SYSC regmap lock for its read-modify-write.
2. CPU0 panics and begins restarting. On the arm64 machine_restart()
path, it disables interrupts and calls smp_send_stop().
3. CPU1 is stopped while holding the lock. Its execution halts before
it can release the regmap lock.
4. CPU0 runs the watchdog restart handler. If the handler accesses
WDTDCR through regmap, it tries to acquire that same lock and waits
forever. Changing the lock to a raw spinlock does not help: CPU1 still
cannot release it.

regmap_read_poll_timeout_atomic() has the same problem: it calls
regmap_read(), so it can hang on the first read before the polling
timeout is checked. The lockless CPG helper avoids the deadlock by
doing the WDTDCR read and write through direct MMIO callbacks, without
acquiring the regmap lock.

Please correct me if I am misunderstanding.

Cheers,
Prabhakar

> [1] https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/regmap=
.h#L157
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
