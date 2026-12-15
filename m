Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322496;
	b=N/TDCXGbULtZ4ulP8x9efEKgNir0hc7dTnqTmO6Ahw8oPC2sHsx/ul/+z5UxGXQ+He7N
	 +XiFOvg2cCJr5DgWjyd2jLYOmhzhhjVWGA0FjmRnuVY3IvczG3qEGVfigJVZgRXRCiyxo
	 MvchK+GV2h1+VEw4/HKUttQyqEsiOMNOeUSGQbvSgdxKncf7m6GM+8E/C84Sdfy73r8YJ
	 MN8qDn2uVzMLy4tzx05jFA6y4W9yrw0nv/RhCaWKahovYrzoB8k1CadOs5Cy9DpmBRE+t
	 TnM3yOFHjpL6ykSI3NY82UNcpSGfhvX/3Rr6b71tR5fonjSUfp7WbcPZsUFt2nKyv9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
	b=v8FTHC9ybzORfXgcB/K0SujL3JFf0hCOIzeI6LfbQmHmzU4ar/33Ff8cmEsRK0KsAkyO
	 DlkMNXnmfya2zB3c/nZ7WWPhnvhddP+Qk5vYhtOOVGoJi2mciX3WiPBJqYRmB2CmwEpMb
	 B8qrrWAcg6v8ZL+tWnTLH9XY/ck6vSPOgcVJNEjB8VIE8ZtvTbUDAuVIlXGWrNAz+TSam
	 zczs9G99LADylQpMcREcUzGQlXxdFGWM04742DYhfRo302CRlYegGh5y4bx8do0WSL639
	 Vyrq4yPSw+N9RgyaYnwb5gaxlCMvzqModBaxA7HQTpxVES1UQCLdO38O9H/TyFGiBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YnWh/2cv";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A46606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnWh/2cv
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so439520a12.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 00:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322495; x=1797927295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
        b=YnWh/2cv0USewe4o8WntsBQKMeozO0rXGc5g5Q5jOGWKPZ8lQ3Pm4Y41dCydxPV8Ep
         wV97YGLvxtpjr9Dj2UeTpSOS0WrtA++DNUTBmwL6OyccKhv6P2MI4AXURt9M7AI4VyH8
         cFyQTpu8I7ev1Y2JewBce4aJMrLfATRG8DQwgTX3ZATBYIDMbpl9f694njWL5im3OO5D
         jGsdmrqUTKOuG7uW7AHeNP/hubboKj+fRMeMnlKWnQlf4Ra/i8Dnp+CP/+5U7Pp+pV9t
         xQUNYYltJeFlnQmYkEefoiLe2gb+6gRkqTghldzEsQkhODMsDKmPAST21Aruxg1cuphO
         FNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322495; x=1797927295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
        b=LgyS0bTRc2UQBjO4KIGqKxHAFRKz//Dl8be3jGtih9QwOZI7vRZW8b7a+SeX1srMoW
         t3mUwYEH2n3DOGJDz8fRj6tu8mfOIHgHbZshm3Nf1BYysHP6Z47YqhIPKIKsA7fC2y0e
         MzcTKBVhNobAHuGjkJT77mfxGDLuMHlk34yRjzPjIG6ijNuncM1qHwPbOZASvfh6xCxz
         Q7zy0qX6j2SvMxtJjd42tsMpLSqQBtcK5oeVi6YLmGM7eX6EfwrpSL6GuWp6rg/+Ehad
         em4z3q+bweTdZuTg5M0PFHEWfAjrQdVuN/oiW4Odkn+3QzMXGu9RYTO9XY7cmpVsdx77
         eiFg==
X-Forwarded-Encrypted: i=1; AL+hErHztxGtxZ0JqgDUgcQaR55EEbBRlT0nsGgZ48fSZLdivvW+M896JoP8cI5sRnwwCrZYB8v0iPMmQOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFro267v54+Mp6koMIfvl4i99/EBLDGtlh7qCv9lxrj5YCLTqm6
	PZBdo5EzLtHJd2vIT8Eusmg1mB/2U4LHuZ9oao7ye6xI7EXsKOZsulsk
X-Gm-Gg: AZFdTZdPksyQdKqmi2rdOkV8O2hQxccAP61xF4mDbPDMKOp+Aeb2xXgCr8l0ZodMobh
	B0bt4PkuWSexeQ4y8h8atzUnp4pPnJn0gPSeGFlPrdyfBzO+C6RarF2vltvqQVlxDA8z+9ghfZ0
	Lx6hakdUer4tq5+NtOhPULGD7LE3peQXpKnvtxgS6WJwMyFcxtpROmpwwprbrWirbqFrxRYy3p+
	r4LZTFsQTe53OqaNQZOY0if34zpeaRDTIROFN9DkmkeRJShch0x1H5sjK7aUFq/bd4A2Jsy7HiZ
	qOI7r3PWOkIqDjg/SyFDuWlkagnAPyqukOvHEUnhhbBz1Kj0EQEPAULc6EZH5XqKfIlN+sQ8V6L
	bflUzz4i7mxHZSXvmRh6l7aW79DMc14W7zRMl+SVIB4AJa2rodFDINb4jBXNpHqeQyBQtsr2jw9
	VKLEH2mPAI260OegBggErmzVmG1ulS8XKZlM3kFTAnCSeD9NGH3CftB2YxkXq771kYQ2y7v6z6h
	iA7MrF2c7DO/PxcAtq4hras0VA0S0PwDaYZgbd34t9pVRbf5YRUAMlNX/34AAcCmJYq4v/k7WNm
	JrdOpHhVMTAVkd6bEZvF30tuMYxsSNgIl0+DPgJEM9mL3cOTjEZ+jzSkMS9xj7tHzU0cTaMYROl
	2f3AGZo/n/qip4Z42VCcfdIXlDkwwz7vMz3/XtAvFLYuX08n5kvDvhMhmAyXt3H1oKXSP60MaW2
	lgWeUR/5UTZYIppZ+F
X-Received: by 2002:a05:6402:ce49:20b0:6c7:18ee:18ad with SMTP id 4fb4d7f45d1cf-6c7fa4b858cmr480843a12.25.1797322494481;
        Tue, 15 Dec 2026 00:14:54 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29592asm2720951f8f.52.2026.12.15.00.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:14:54 -0800 (PST)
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
Date: Tue, 15 Dec 2026 08:14:50 +0000
Message-ID: <20261215081450.828949-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com> <20261214074654.1277033-1-ghahramani.navid@gmail.com> <nSura5MsSLGCgD7f9h5mUA@gmail.com>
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

I repeated the timer2 tests today with the same v7.4-rc1 console-only
RAM image and added bit 0.

Stefan Dösinger wrote:
> For clarity: What happens when you set bit 3 again? Does it stay at
> 0/0xffffffff, or does it show the 0x22 and 0x12345678 values again?

It stays at the cleared values. After bit 3 was set again, control
read 0 and load 0xffffffff. While bit 3 was low, all timer2 registers
read 0 and a write to load was dropped.

> I guess you mean when you set bit 4 it started counting down from
> 0xffffffff? Rather than revert to the pre-reset value?

Yes. While bit 4 was low the counter read 0xffffffff. About 16 ms
after bit 4 was set again it read 0xfff9f9da and kept counting down at
25 MHz. The last sample before the reset was 0xfe71d3d8, so it did not
go back to that value. Control, load and enable kept their values.

> What does bit 0 do?

It looks like the register clock. With bits 0 and 1 low, the timer2
registers read 0 and a write to load was dropped. After bit 0 was set
again, control and load still had their values from before (0x22 and
0x12345678), so bit 0 does not reset anything. With bit 1 low and bit
0 set, the registers can be read but the counter stops. The boot value
of the word is 0x218, so timer2 starts with both clocks off.

One warning. Clearing bit 0 while bit 1 was still set locked up the
board, twice: once with the timer running and once with it stopped.
The console on the same LSP bus stopped too, and only a power cycle
helped. Clearing bit 1 first and then bit 0 was fine. I do not know if
the zx297520v3 does the same, but a driver that can turn off the
register clock while the work clock is still on could run into it.

> In my reset bindings and driver I expose only one reset. The driver
> then clears / sets both bits when that reset is asserted / deasserted.

That makes sense to me, and it keeps the bindings in line with yours.
I will do the same for the zx279128s LSP blocks: one reset per device,
and the driver sets and clears both bits.

Best regards,
Navid
