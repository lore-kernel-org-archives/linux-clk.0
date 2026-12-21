Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861310;
	b=Fz3kPvqj4n+CfYL0HCYHvHYN79zk/zLeJlf+k5GRodbED2hU1lIu5BC/4+/THKLW2YKN
	 ahXA7aBtgfi6Wl5LqQoG0taL5O43D5YScj1SrSo+p35i7VzWuS936df9+g/2KcilgxxOt
	 Md26db9Aq3uUeaB42tQ0PaZaaDNOVakJAoZidZZneB45+gavV8rmYDEpcGekLdZ1XCF2J
	 3HG3ARMHkYAlzvS1CiW0CZ9Anrujsb76oqboAu/jcGUI2VYl5hfqdUQVQ7YgqcX3ov+Dg
	 EYB3gvrNct+MEwdUXvutRDcbgAvAAGn3EnGY3Juz8d0vs/DAYQNAN5x6ZDC6p7UJuFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WUyp7Eyb5Q0qYjIWN/CKwph5vXfsDrOKG1uzPobAJhU=;
	b=xZUFMyxR5V+7FWdq4iMeciFfkOdz1prQeOmp2epG61orBiDQP4y7Wuz4Vh7j+bENtowK
	 ugiAFFmvtUj1hlwqbuuZtte6nJw9aT6j5cJ82B/05vSbTzE5fVG+zwpmnd97MgvB/Nwvi
	 P/OxMCGEXQxZ2nfVp1SXUYG4IxwPqPVWi7qjpFJpZC29e8OlXNSQO2iQjQS5jYvaGsSyd
	 9Tj57976c9IwfiNdtgu6JE2GPhuslhdtj1VtMLhb7vJkBBa1LTpKM1knq6mJomQpP5pI+
	 qFHwIRZcEPMcHniBrCEvoxR8NFEfcTxYsUU9gDBK97yAu3JktAmg27ae1UOaUs9E88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvQprvLB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E32606A333;
	Mon, 21 Dec 2026 13:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvQprvLB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68C01F000D9;
	Mon, 21 Dec 2026 13:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861310;
	bh=WUyp7Eyb5Q0qYjIWN/CKwph5vXfsDrOKG1uzPobAJhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JvQprvLBEsbFn97gua/Nb/SUyX5l69zbQz7PiBf9PxYZoQFkrTv/Agr8+gv3cWxUC
	 wXB8vKHRTfdqKzbSLfwsl2hY/1kGeSh3tOm8w0PCng1bBznHiMiIupP+A0FW5gWS5H
	 wnjVmhCSSCNjoWDtNR/iV+PPev+Ha6Zc5G4UaednXrVKJElvMebdhD+JWI/bKyhhav
	 1QqbW3Kcw4LXJJ3P6nwAE+0qDVHwpFuHM2Adv8tmjuA2gb2CsJJssbDTqxaQGE02a0
	 Di5W4eN7EOrwllwNgIHDtf/TkqYFK5HgfegKpwfD4RQYODh+07d+CyQwM6J80Nd+l9
	 bpG0O7nXhqviQ==
Message-ID: <sashiko-outbox-281752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/18] clk: mediatek: Fix MT2701 onecell IDs after
 common probe migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akari Tsuyukusa" <akkun11.open@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok1FRElBVEVLIENMT0NLIERSSVZFUlM=?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221134402.3672780-14-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-14-akkun11.open@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:55:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mediatek: Fixes trailer cites non-ancestor commit
  ecc3a07f599f
--

commit 0114044c651b81a3b15cf775c2c2fb0b0ae97c03
Author: Akari Tsuyukusa <akkun11.open@gmail.com>

> clk: mediatek: Fix MT2701 onecell IDs after common probe migration
>
> Migrating the MT2701 topckgen, infracfg, pericfg and apmixedsys clock
> drivers to the common probe/remove helpers stopped using CLK_*_NR for
> onecell data allocation, causing out-of-bounds registrations due to
> missing dummy slots for ID 0.
>
> Add the missing dummy slots so all clock IDs stay within bounds.
>
> Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remov=
e helpers")
> Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>

[Severity: Low]
Is ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove
helpers") a pre-rebase commit?  It is not an ancestor in this branch's
history, so automated Fixes: tracking and stable-backport tools will
not match it.  The merged commit is:

  Fixes: b4083ef799f5 ("clk: mediatek: mt2701: Switch to common probe/remov=
e helpers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221134402.3672=
780-1-akkun11.open@gmail.com?part=3D13
