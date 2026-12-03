Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283410;
	b=4NXdQ/qGKmWkwOWwHIcsqTOhS27iH8+OBKGTaE3W6EQKtsyUrfM8dX1bUuVLAvOkvePh
	 dxW6HJodhZE61cJWeo7+VyvoTPC1q1KxHwiaJTPf+NLfFfmXVJRrEKZT58xq2bRqdf8x2
	 jqBkctPL90dbvx+IecFnkDkcb06mPsPtgaOcuvbXEPjkOZIaaPyWVHsuWL/6GPmdwijfC
	 bdRmvQB27KnCHlWgFJZha+I02H6DXREHCMBBV+hqWqlR3Anuy8qBxjxKoG1ispHMBRU4y
	 HKZjNCbHpMQcXlUCTIoE3h29CwbqcGbpqRXy3D+LgqgQn6sYnbpBycKVLNnAeJ1TZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=;
	b=FsaVj+AqSLZ31BpiTWld0F6qAW0kDB7O/A4P7Ai4OM6djYVVxQxF/oApTh9BeUV4BFZL
	 bf5CJU0ZM3YVflhbEu78ei2kvaTV9TJE4BkAF+MR2NXxVeOvSN4BVXAWWgEZ55807RYhn
	 +sVrir8pQf0wfH8OVlE00lm8g7wyTZcJY2mHjOoOyqEBrLA/sSyc4P8s1rVJcg8VJRbOw
	 793yq74gGQGqRbotHaj4SGW1mbq7k1hXexuTgKX2AK5h6ty6JP/9CcFL/t+zAi9v7VWDI
	 SNW6RVSmiZqWIDsBLRqlg/IyV7Yct8jC5EAAFjRlK3r63vrFxnLXwDPgy5yjFd5eJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8u9DPsB;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A089606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 07:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A089606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8u9DPsB
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so10122736f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 23:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283409; x=1796888209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=;
        b=a8u9DPsBewVoANiLk5U0n7D4ovIY3DkzVrGevsJSofD0z7fpMWZcyNRkFYSm4+aBIT
         TqiPPJHQ+GbI1OkNETT+nx12JvaMyjaPZn9C7Avph6iM6C3uo/PnPFWko6bnCYzITJ2m
         MdTwTbYbMmn1nbQR8WENtRK6Yuz6rsVTBrd75/+WuD9baWOMeK6Dx9rUkUwz1NvEeeqD
         AZsd1EhlkMxIv6wsxzH2DByAKXbOlL17Ib/J+NE+w2P6OEB8du0QV13YegN2jHTLBOSj
         CU9VqoEQGxR+puuzxdOxmdfsNcEzTQg3UYEdZhMG0DJvoiND6qMT0gz9g7uDhuD8tIhG
         yDeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283409; x=1796888209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=;
        b=SfPov0GiriIw1C5MraS/DZg9PBNBvAE2G57/zDqiTuPLcnGZMfIEV5s5NSSez13Igo
         naZ4eJgcI6f/qssUIqG22eTKYwOp82yTK8Xs6h436+5mmeXzxs44ZpVo39bc7SJodx5R
         GkwzKra9JBswNUG977lgTQU2Koldj7O5atMQvAC4pi4o7opPnRlkx7RPpJ5dNBIqLTrB
         XBwKZg/E5ycLyppJWE4mVEZmSkC28Eq5j7o+TEomDoT7W6XR7mQ8/K9xu027Inr7UHvn
         LOBaQwlG1HRItSwAxSb8F+z8X1cXesqgCJV3GJVpCcaTnQBPC1rt99XXLoowewFnd3fk
         ymGg==
X-Forwarded-Encrypted: i=1; AL+hErFvvf69KH+gz/BUl6bBhepceHvY4P/AMxrZdNDTmAeJkF+HcgMWkerSDOCu/q+a+5WHywpu0N0Cwmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/t85PfenZsbQ3Xi4zqE5KHnWlqRe9DSiJS7junei0v4SELoWfI
	mcR2BhODWFKKyjinnjimiEjlfZxQYqq9V1aA64cYQck+U13G4HQIgkrd
X-Gm-Gg: AZFdTZe5NmMD0yLvraMK6lANz5MTsxFCKTj3TCEpqhrOiWHu0g6EjuSGywkb7tEiliD
	f6CZyzbut5NwPutvOYmWJpLyi4U/oES++kq+gjpzCZ+8d6mzOCyeAWRWa3KpjqC/Jtf6zFWJkQ+
	YHjjKsNNL5OTaeQ4kzTK2Ck5aG/XRBzS9OHMjki7NwTj0Qv5JQCUKNiIo31L/TFKgRxOBESrXga
	yC/Cq3nej4p0bv0Z2yV0btRMenYYCbcyTX0k17oYBa3coyom8criT2c6MMdDrAFwTiBRapBndwi
	EhSZjvQDzSpOr3D35kMZHzQTWfvU/1gakXKUweRsUJOwVBK/sNDc0Uc6aB5aDqEQaZA3K/RNk/y
	SXARSiatMu/TZkwL8lvsJuIHuzfcbGgfo81EidZ7RElsth8cfYjK3vO3IEdY/J5ep47f4+GDXI7
	se9Nab+oyaVeAPEVdlcjOfD8dLDSHRXkSounscZUK0jax9E7/ZRTMI5qJkLaVSpNackBnjzd2Ym
	iHyit6ZtGWrkm1apD4l5hKnuEdjKRhLUWoqzh5r1tvtiVjeuPmpluCJKuRCGyb59H1y9Q3CdfNk
	dF51h4OYQ1hazyjRqwNHjxI/0yHm6bJ1R+1mdoiXkEnDt07fz+QLSKDmDIaaF7MyITxiVKYWEbv
	9d2Lsl8gJv4SZocy4RAvJnbrhr0T+Zw==
X-Received: by 2002:a5d:6f07:0:b0:48f:fcac:a5e2 with SMTP id ffacd0b85a97d-4abb47b243dmr78359489f8f.38.1796283408695;
        Wed, 02 Dec 2026 23:36:48 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.home ([2a01:cb11:543:b100:337d:192a:5086:8974])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm87716493f8f.39.2026.12.02.23.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:36:48 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Ripard <mripard@kernel.org>,
	Frank Oltmanns <frank@oltmanns.dev>,
	linux-clk@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate divisions
Date: Thu,  3 Dec 2026 08:36:45 +0100
Message-ID: <20261203073646.3099665-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202224025.07df2dd1@pumpkin>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com> <20261202224025.07df2dd1@pumpkin>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi David,

On Wed, 2 Dec 2026 22:40:25 +0000, David Laight wrote:
> Exactly when does the truncation happen?
> That is what actual values cause a truncation?

None. Every NKM clock in sunxi-ng has N <= 32, K <= 4 and M <= 16, so
n * k <= 128 and m <= 16: the divisor always fits in 32 bits and
do_div() gives the exact result today.

> And if there is one, why does it only happen on 64bit.

Only in the sense that the divisor is an unsigned long: on 64-bit it is
64 bits wide and do_div() takes a u32, so the conversion could in
theory drop high bits; on 32-bit unsigned long is already 32 bits, so
there is nothing to drop. With the real factor ranges it never happens
on either.

So "on 64-bit it would be truncated" overstates it, sorry for the
misleading wording and for the Fixes: tag: there is no bug to fix. The
patch only quiets the coccinelle do_div() check the robot reported,
with no functional change. If the maintainers want it, I will send a v2
whose commit message says just that, without the Fixes: tag; otherwise
it can simply be dropped.

Thanks,
Romain
