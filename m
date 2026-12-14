Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236734;
	b=Fh8SaUixcgYLfcwIwtJCGhP/4ovUAmGmGmPWAcxYieK044q8ffMZGNIrAPTWL/V9a8nP
	 RgzXB5ifmBZMkZj2ODQECCt27nK983xvqTRhgzHbvMCw7D4DLd5nXrtfFl/tteo1Cn8Py
	 yiKSahpp07wzktBGF0SlBP/gCinYLiehbB1NNIeayAyKJynvAWqnAUienMKmeT05Om8oS
	 FQmsqK6kf20k3nSR7tFg46zIOZNb91/FlV4EeY79iAYbmZ02yuXRkLOQVKRqmHLEVtU/N
	 Q89WobqiGOR9rGIxIffOhtw9nFmuQLhjvI77YYsnAtRIhlbO4WTKwWSb7IQz8HGa4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=;
	b=XzFJX01cnjiyqEp2CUmaLSuCqkV+5SKg0nmsVL7fHDda3n+zc+cVUmHivDMIEl+aSKls
	 Wpi8UkB51SBSJuyveVL+3ZyLi6BBm+sethLIFGOfH/6eKhEBKieOipgoYafXcYbMemIby
	 Mqlempyfy9t/KgYJJKkT84SuMnUuTfN+GQJOrWDip+7XYjY/QdQc0P0Ay9pgKps3kPxT/
	 inj/oeMqkBZdVGHTSg2O/pwjJCj6em9ZFS/DLWencfh/Bl+9K20G0LzUu1RaqxXAC1rqf
	 qs9qDdTTSO4csldKvAMAPbDKyt3FeUh9KKs8Y38lc5WJQttxyMRq9PGRvQMRtMf1Qwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVV8MRdn;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF4D606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 08:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVV8MRdn
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso3408678eec.0
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 00:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236733; x=1797841533; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=;
        b=IVV8MRdnXLQlsWR+IjoDKkmaxgw7zt5reITaZNTwqio5/7JwyT9cc4bAHBwpLvWSCB
         271+lU99DqqwekF+ePAJXvkjCfvqlRyESYFjjq/wLa4LtsRBjeR1ne4ctGNe2/dx+uSA
         B6ZuPKyf+SZRn3M5UFV/SHipQdHSFWx6sJlluR4aXeWu/uDG997c/61o4yrXy+oFCTVV
         V9hXHXt8eoYfdXiQwhXf1dX6j+9uuhMcZdmAYF6sjDzvj/q0ljliW3UqsDxVAIA0uSWz
         3j1ZZapqqpRH5VwTcDrHxnh7CIsI8lHCsvsPMRAP8HrWMjAiQzGrcpvxko5CxfL7/0cM
         iIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236733; x=1797841533;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=;
        b=i7vwI7/XJG96m1I0jpLqW+dx3AM0KCEFe7BvYJGOxa6aYG5i811DwP/83MhF42Y1Kv
         3xI2JvoytfE3JH4uJjXSZ96Hjjr/prGGPWfdIBZsE604HKMhV2Dnlr/+PLlFewLrmuyE
         zVWq6C1rlVVUahZ9OBac3vAanZ1K84WYlqtJ2ZJZJw78bubOVnk8Eo5g40kRsPhKr0wz
         Po0fNxhfWAqy5KIfnm4OpZBLkgfdrEpa7Mzndsx+1zwYeK6IiQtar1k5wA8jptGMr613
         3T2hXzxf0L0vgQS6dZITlsETx2dT2Duvzobw3UwIvv+TDU/ld2FW9Zd7kXKCod/SRidS
         06cQ==
X-Forwarded-Encrypted: i=1; AL+hErH7vw/0duUk1I5MTzJP675ElvcvNobMaG8zwyhJP2PO2hKWmOrh1b9FcQWrKnU3zX7iFI7/36nWg6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj2XjxJBM7cM/yr4Da800ZMQg2meix3cu9uYxMFKu3A4hR+61U
	p8UInHVHyAvA9UoV0DhuUZi6FMB+VcuvMxdvHIlmTHbDL8CSgLThsQvo
X-Gm-Gg: AZFdTZfMIkPOIvIwrFq1zcDKylPZRtvdusbzvk/1DuVFpebX8FRmd06Whq7oIn0QU2Q
	dzb8nrzBI4WWQt4zyGs8DoHw8HKgmWph+Dg1mZlx6nKf8zkoJuUy6bkXjFL1NnozhR/w0JT7naf
	EWyJKU1nzhcigABie4eSK40cyK1dX9jsmr1R6/wo40oS7rB1ql2G8aEhYoD/fwGn2kRrsK3jlKe
	hiOYRuc+wdxLyXqALuBtQXhoE/4HX11xWopzJ0ckRdRykzEXK2W7+Aup7fMgylmBk/QPCWiFOub
	klq9VAtN/j1Ea91TWkHhteCTdSdHzAkHTBtky0S/hZZm65vJbLWafxB09htIeFC2eN6R8FZV9n7
	/218ONT8WgpreWIWfY44533ye8gLx5vSeAatkrJg+x5u4PBpUCT9sGDhgS0zbS0kVYfTymspIwO
	UpMetlKwE63qGXSsnarBTAz2CdI0pkhcbITbtAv5DCyw2Ook8w5kXGn7PhEx/HyELLP9K0qlTu/
	4M6umNTxepRuFJ/dwVkCej9pv1x9PFJQVefTT0Xn1s4jIcwk/3cZ4tEuM4S5huaShPBB4i6En8J
	W2Jc7o4IRO9jxA7SMornj1O2M/jAEOeMcYucb3Md
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr7336090eec.10.1797236732794;
        Mon, 14 Dec 2026 00:25:32 -0800 (PST)
Received: from strix.localnet ([197.250.59.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm30014999eec.19.2026.12.14.00.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:25:32 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, arnd@arndb.de, krzk@kernel.org,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Mon, 14 Dec 2026 11:24:38 +0300
Message-ID: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
In-Reply-To: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
References:
 <20261014072109.1759502-1-ghahramani.navid@gmail.com>
 <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
 <20261214074654.1277033-1-ghahramani.navid@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart5BOR2kdqRNSGWFtnIS0dJQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPart5BOR2kdqRNSGWFtnIS0dJQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Date: Mon, 14 Dec 2026 11:24:38 +0300
Message-ID: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
In-Reply-To: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
MIME-Version: 1.0

Hi Navid,

Thanks for looking into this. The SoC support will be better in the end :-)

Am Montag, 14. Dezember 2026, 10:46:54 Ostafrikanische Zeit schrieb Navid 
Ghahremani:

> Clearing bit 3 at LSP0 offset 0x0c reset the register side: control
> went back to 0 and load to 0xffffffff.

For clarity: What happens when you set bit 3 again? Does it stay at 
0/0xffffffff, or does it show the 0x22 and 0x12345678 values again?

If it stays at the cleared values, you are dealing with a reset. If your 
loaded values show up again after setting the bit, you have a register access 
clock (called pclk in my bindings).

> Then I started the timer and
> cleared bit 4. Control, load and enable kept their values, but the
> counter went to 0xffffffff and stayed there until bit 4 was set again.

I guess you mean when you set bit 4 it started counting down from 0xffffffff? 
Rather than revert to the pre-reset value?

> For comparison, clearing the timer work-clock gate, bit 1, froze the
> current count and resumed from that count when re-enabled. It did not
> reset it to 0xffffffff.

What does bit 0 do?

> So bits 3 and 4 look like two resets, one for
> the registers and one for the counter, and not like two more clock
> gates. All changed words were restored after the experiment.

That matches the zx297520v3 hardware. It differs between peripherals, but as a 
rule of thumb there is one reset for each clock line. So one reset equivalent 
to wclk, which resets the working state - current counter in a timer for 
example. And one reset equivalent to pclk, which resets registers that control 
how the peripheral talks to the reset of the system - e.g. IRQ and DMA enable. 

In my reset bindings and driver I expose only one reset. The driver then 
clears / sets both bits when that reset is asserted / deasserted. That has two 
practical reasons:

1) The exact split between the two resets is fuzzy. In e.g. timers the two 
resets have a somewhat clear separation of responsibilities, but in other 
devices they don't. In some devices the pclk-linked reset merely acts as a bus 
isolation bit and doesn't reset anything (so it is functionally 
indistinguishable from pclk). In other devices, asserting one reset will reset 
the entire device. In some devices, both resets need to be asserted to reset 
the device and asserting just one will do nothing.

2) Existing bindings for most peripherals expect one reset for the entire 
device, e.g. dwc2, dwmac, dw-mshc.

Cheers,
Stefan
--nextPart5BOR2kdqRNSGWFtnIS0dJQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsfp8YbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiASoQAKktPFfKlh+mwbzwbti+
rwzumYykwaXj2JH+dCNyBFjQH10yCOGroOrY9C7YmQ0unfHliLcYFt1xFAhAAHx5
YzOxHr5zAJ4dru8hpbRAcH0mzWRTaZIL5W2zSkI3dyyIeEfnxDJPatnmuuqJcNxm
Fr2zgw3A3SJ0xNpfYgTcA7g9rdWTrH2N0L14h3WHQ8QOAkErjUH7TYADRq8+so1a
O05AU+chHWVUvXREMTog98QKmk3aYEWaHpYjC91eWUSPNbd/log3wYONRavgH5hU
EMgPvN2e5MzGrCOZOjwWfyVUdibpWcCQZb9T9OS9AWKk66ceQAK0vmAbQGcG+kXc
tlzFtS8rcfmYBi+iCQy64WGm4TL/YghTCkbe8+PFAnUmVdQh7U/JTnk2Xhd/ipSG
2mv/9bDqLoqgQD0LDt5La/5Cm+E26n9QcGf2yJ/R+zcsnpFMsk+4Akfi4R+LlY8K
jIa2A64fBPniDj2RB8vpPcRtEFJqqoajly36VhLuThO5dNnYTRyhurkHTMl/6e/d
wKvnvMQTB2+rdICDuqmVBk4HowFqPrT7Wbf36ImYxcB5E40Lb71Ki+Jnwl1L7DXS
t8OZ5JQXIv2EnVVBmrVAsVAe+DBzc3F7p8hswlA0d+hfWcKxa5BrMkxUB+CYA8Pj
ohl+JmWkkBRtEOiYbpJIGYSB
=c0r5
-----END PGP SIGNATURE-----

--nextPart5BOR2kdqRNSGWFtnIS0dJQ--



