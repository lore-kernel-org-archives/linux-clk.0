Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827056;
	b=YFGblsnSmC4F/WLZLEYLdv7ypgmHZJ870yeCal6WzlQWIygHYVIh2m8jUEnBTpMDNism
	 JU4O/HqErS4c/623+Yf2kUyKwgP11uEgbvqp8TQP0Rq2ZW1v5aKqwUfzNjYJA+tkjy5UB
	 RSyhcxo2UPMRcPx0iqu1dk9UAvLJFsetlxHpibUY4ytjvHQfmLN8RRCQFCRBqCEhEGVu+
	 LEiV5kE6Vw/cDDqO9vSiiXTqaCi8Dmxc5jFa6bGMc8qkpS0zcgnWk+MdE6mC2CYZ0CzS8
	 6Rw2rg6/wqW1wIau5SX9cr64yMNXrbLzN+j25+/Hro22rm6iOljOSbxzAGHn35UphAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
	b=W72btqEluy3P0oOfyZEjURf1aV3LugAlPwFnTjvEaIw+lZsYN3zaYbBSLWDIit7L03fq
	 XtoC61StPpCcuE5JtdzxU0uE8vfKBDSYK1w1zZduhZfm+lhX2Y3Tdt1STxrbr9GbX2mEH
	 +9lsq5xEh6N6Nmge2uPw39m0gOZkBqgNWbllX5tSbmrAnl591D4IE5cnCpxBW3z3XcSak
	 KUO6GNluLDitUdcQU1AiWEu+uzuBaJLqKWLkTKF1WkElsfExqUw4Nl1dfpeh/7ta1qOLy
	 2gSsVp2EB5bXhAwjmMjM0FFCeUnKvXhn0p9FCSDz6/5V7I7K9Du1uB0DMQIftuoaviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkUXloJB;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E6A606A32F
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 14:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkUXloJB
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a358881793so691478f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796827054; x=1797431854; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
        b=lkUXloJBXXQ/6DhfHhJ0rh9vEXCKdWK5D87isOTyuEkv7jz17PXs08pYvSSxmGKtf6
         UDtq/TgrSK5FDtk2P74a9X3n/TT0u9CG0pI2WrQXIbQyQOW1jNn86wEu2w2ZXT2vTsmM
         jaPjZd+3af1QsxqFYNxnQUycFBp4i+BPvtSLAHPOXUczlfSLlCPZVIrivPgjuiSyxZBH
         nQxVWfg8Le76irLGgKdeKRU6EzD+zEdX5MkL4hAC08jrFyXkJd0mjvZn20qag+VSnF9M
         KBbgCekUxd5f7gasVbceVK/ALx19RjesKRQrj2p3lbhIpO7My9aI+Q705N0ufhCjpzmm
         xMCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827054; x=1797431854;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
        b=naQApOAnq+L7IFymBlu8YJrQXIZaXEQz5NgxMcltnF+8na9MTynyAFc9lb/Hfi8zEd
         66ekCWSrE1pfwNs4dBOgNAK6XGawVXu6WuGA9f5yecRG6kiVom9iWuKgPCIsVGGy7rHB
         pa7Nu4tX3VUOg2cQjHFf1Jg/t1AJd4PfwwkPjfR6BEG/1jGcgo8id99SOpEl/j0SlXQI
         YCMqD1B/Fm29z+e78OWrlEG1Sd0j0nREadWVZzKSeNZ1lYZMrv4gxCQBU8ZKPLi5tFIB
         Y5bmPOXTAWtplVWmzxi7F4bTVPQJONbxIira2/59u5sR89UkHIsqOC1MKGFUxPL+UhaX
         ru7Q==
X-Forwarded-Encrypted: i=1; AL+hErGaRmWAVIHYyWj64HOVe4MvwvHNCNQqnIhBfFvA9gvIQHPBgrzyklC1KHFht/cciPQ5KqUV3Lr8yIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGav0jdM0jZadUiHC8yWilvROSMthwWlLe+dGEAaYe04KALyggI
	7SfT6Q8YqXYUEoUEncATknhNQG3h2Rb45vsqaKdq410yWiIelNHVQQWs4P6eH2PiEr4=
X-Gm-Gg: AZFdTZdNoUUJt4YOheIp2+38oCaMouUH9cmMURM5GzWmioKQDN3QF18zg1xXv3NHk6o
	zJQbxs7g34/hBZKxlvlsStw5oThjnkNvsHMmMBSipaHTRLvEU7nJY7blsWTSyEPt7WzXWT0j2gr
	B/JsBgzRZg3GD/4RylQaLXY4ywh2N27DywQstt/4P4esMVVt7t/x8wt/jG41D7cvf1JVhX5UT0T
	R+xtxzmcIAqUmxAo+Eyrp+uTkjVOmSun/fXzpmxEz/6fbKioNPQyR6u5AstYh5mR6mpNgsqoalz
	l3VtaNRJWOLwY/VAb3FN+ueScObQb7zB3KSJ/CxUP3dnx+Lh5ptviH0+w3P8yF5zljodiatCQBe
	UGxpyqHo8zZmJccFxOtW3niaMjpUr1cvmwZoq8km5LfonIeFrDTgOkrpNAceTXrc0EkzZM5fPUr
	I3hQZ1G5PRWBjZpJTZf+kIoBnqqBjD4TqeVL23xCgztg/wrh1m2bSCKDH8kdlQsWKPdFm0e1KgY
	h8v4djypQFaQpR7+AO1QjelwEdb8gLb1SFs+l6N8oE3ZmNxcmeHdsmfWlzaO+0BlDetizveKh7Z
	hpkXm8WZuh1PK0uKf7lL1BPH/YhCMnyoXTN+FMs+jPxN6Aw6
X-Received: by 2002:a5d:5c84:0:b0:4a7:b8ab:df86 with SMTP id ffacd0b85a97d-4e04c9b4bcfmr5061938f8f.38.1796827053694;
        Wed, 09 Dec 2026 06:37:33 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm7080997f8f.58.2026.12.09.06.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:37:33 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 0/7] Clk improvements
From: Jerome Brunet <jbrunet@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
Date: Wed, 09 Dec 2026 15:37:32 +0100
Message-Id: <179682705202.3916230.191731446262150517.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1847; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=/uK84nH/wBunmLFWMTCL296BRpwQ3gLPJS0xc3Hg39I=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS6WsmMVx+orbztPjOpA3B1+81HzLZlLZr9ocmxlV6J
 3R/iwjd6ihlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBEzk9lZNgkelbwU1TX5IO2
 szabzIzxmLll6QG7iYZZX/fOD5+5WX8BI8NhyYhd1b85hE/NDuJvOLP8rcUtl4C1GxVu5v6apur
 T95UZAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 17:15 +0100, Danilo Krummrich wrote:
> On Tue Oct 13, 2026 at 7:07 PM CEST, Daniel Almeida wrote:
> > This series contains a few improvements that simplify clock handling for
> > drivers.
> >
> > Patch 1 converts clk.rs to the kernel-vertical style for imports.
> >
> > Patch 2 replaces OptionalClk with Clk::get_optional(). There is no struct
> > optional_clk in C, and Clk already allows a NULL pointer.
> >
> > Patch 3 implements the same typestate pattern that has been used
> > successfully for Regulators. This is needed because otherwise drivers
> > will be responsible for unpreparing and disabling clocks themselves and
> > ultimately handling the reference counts on their own. This is
> > undesirable. The patch automatically encodes this information using the
> > type system so that no misuse can occur.
> >
> > Patch 4 adds guards that prepare and/or enable a clock for the lifetime
> > of the guard without consuming the Clk, so that a driver can keep a
> > long-lived Clk<Prepared> and enable it for scoped sections.
> >
> > Patch 5 makes things more convenient by offering devres-managed APIs. This
> > lets drivers set clock parameters once and forget about lifetime
> > management.
> >
> > Patch 6 adds ExclusiveClk<T>, which holds rate exclusivity over a Clk<T>
> > in any state until it is dropped.
> >
> > Patch 7 uses it in pwm-th1520 to lock the clock rate for the lifetime of
> > the driver data.
> 
> Except for the devres one,
> 
> Acked-by: Danilo Krummrich <dakr@kernel.org>
> 
> Constraining the driver facing types with the Device<Bound> lifetime is fine for
> me to address in a follow up series.
> 

Daniel, would you mind resending without devres and pwm change please ?
I'd prefer to apply the series as whole, with its cover letter.
Thanks

-- 
Jerome

