Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319749;
	b=YR3DqvNvn3Y0L8j+Dd3uhxTu/wutMjo4pOHtORSFBzm1H7qGRruWM4PyMXF/uC2RdiwC
	 LS2JElm/ptXP2ZyzWOy8uKHOC+s9Tgsw9Rd/q+kfMz5UXBAKdheUMZ3PYt5Vd2TPPoKo8
	 p1zDk0tsXpHd2HZDuOG9GXSXChzpQO/JeKOk9kHB7yFFuVnHUK0PYV77qQt6jDyR4SAtm
	 UeF2+Htt6jDzs0PjBPl8mujJZrD35npaFZw7BXo52KK6HVF4b3l299coK2baE7mFanSVF
	 tYoywYlcdS62FHPwr7n85vx/BrqxI5zCv2DecGLQI9yzFK5wKif9C/j61nv9UlETkVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
	b=yuoGdquNT67Ef8oxbvJIIhDAgdbpiMUGte6fR1UGOIfk8kkm7pvLClYC++qAOWy9ao9P
	 EV80zMsefZen2ZfAlDEhvYWysu+NNSYwiWpRpgYoKMa7BzmcgHAE1NWg4ASVijWy17zZE
	 PLEkn8DXOshUOQEF4rlnDoLsZZQOIGevI7jahBnIWv3TIjClOSbhjaIpwgoeFfplIbmJF
	 LTFkumMRV4tv3UsP0msxUVlFU2ghj7NFg+pniwbwZvjkQy3PZjmLM8jPaAYFWXfcFswdT
	 zz+scwZlbHOtTCcGWW2P0r2ypCMVDGNQkeDIvPChjyz8SlyLFDYlEwcSCAqtwNxyC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgyY4eqg;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6396A606A32D
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 17:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6396A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgyY4eqg
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so75169f8f.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319748; x=1796924548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
        b=VgyY4eqgzXnohq0bxTXMXigHCjG5Q4QFgyCZySAqjWgaXn7IsyVeuC88WDNp79fFKY
         aEpTKhuMj8JZfT8CKIsPmQpPlF03hD7YCqQ/HoJWTkiY7QxtWh/zSuHnaE+K/LC3rx+2
         eI4jK5mLU9XnTUPch+3x4OHD1ibmGUeoLxzApbtKmpEGy6Du/Bq1OK2cMow32iITw4MS
         2UkP/4mbrFGOmcHu8m0Jid21DABY6RtECanRsKzAL1dsk+/V2g/oF9WzchotjaGPEHAv
         WwU9hq9vv4WgN4FDafYYVhHW6igaXzUaGbw70T66SfgMKY8jPbcemZLXqg0jT+a8Ty1x
         oXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319748; x=1796924548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
        b=nO9WGrtsUpIpAxJ+W8BZA4NLvcsxDtEXt4Zqv0KPdIcmoUUypFZT6SL5+C/mnrReWG
         vbRlMYBu9BCXFXJJZaTbg/BSvA+iO6dGmUzs23lgZRyOLAGzx12Cca/cg/cfqTc3LAxI
         eEHsI8L19y34JAvLh76HgZaINCRrScZY/CVmFtDRSY/Gb1eSpdg3rl+aSV208qG7xK5V
         f0LVQJUSTgdhPl5kL0owI3U8cOkgEi1g1iWLV7xTBxXQrszTogu38iGGJMJ4YCyuVH09
         +uU9DJ7TgJgoDo+gja61HOdgB10cC5neIXuuff3veQBUedFKRNNs1NZDAfoFD9PNM2LG
         2P6g==
X-Forwarded-Encrypted: i=1; AL+hErETQd3V1XP0+d9U7vbHjCYwOfVYpKTnUvVDLpRGeo5IkBRBG8ohhrMuB0Jpki0I8IVQWr49sylzFIs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DnKIOh8yff4DCtgR3RRbbXkDbqCc9ZS5vjXHYkjdni/NVKDzP
	W8xXrZkzBIpwQos/aexlX7AxM8L3OjAw9reR2p+7QiVq5NC+1AxywoZz
X-Gm-Gg: AZFdTZdHH/lGOvvXMA3A7NUKklg6/ZcwOLi3j4zVXhOdoZv1EQUdFwAQrcH2mmQrAxf
	hPuEa3LFQGQ+vCIvAp9EeyUkoipMIwIVaBVwd25XqXJeZDS1kYs70b/KET7jSAFzgygusUxSHip
	Ngp7f8v7Wpg7BZ/RTnOQeKS2mPIIYxhXFZL8R02kyLXFX1d05lovSkfjS2uef86dDX8qF9VlhlV
	6/EmDi4qrv/r5VIN4cRS3tubMHnS5AOAw1cH62FWlsq99JtZz9MczIPfOfAl8SCAPmo6TZgNBsz
	kTm9saAsWmzSpcfHyGRXD6SEBbF6LZGi9CmCk3LTq0wLSzsXaqLFKfu+GrhYKCwn+jWfppDXtkB
	wQsB89lVeGvgVACzBo9QzrjlOn+qrPjDeXIJF2etnoB8Klvte4TtSyWjcIBUwNGyJE55DkFRfIM
	Zq+53eLaedkYneF8st4SKur+xd7QxaKCk+KqcvKPhlLrAomuLAuqAaYPJV7xJt11TynI6qCqyPG
	T52i+H2yVTTYV7Ns8rBMeOyJK2F0HxsheZ7Q81PKNlt4P/5IYc9r3P9UJRAndCYnjGq3OlAKQp1
	Ef6H33SryyRksUJxtwwNKi4Sy3Hl3r1Q3zDRGg49Jzw/Da7p6FYR2v7srzXJOd5vVA26E7wI
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4abb5fa17f2mr92268682f8f.40.1796319747611;
        Thu, 03 Dec 2026 09:42:27 -0800 (PST)
Received: from localhost-live.home.vlan10 (053da82f.dynamic.tele-ag.de. [5.61.168.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm443976f8f.32.2026.12.03.09.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:42:27 -0800 (PST)
From: Joshua Covington <joshuacov@gmail.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joshua Covington <joshuacov@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <masneyb@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-clk@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again after unregistering it
Date: Thu,  3 Dec 2026 17:42:18 +0000
Message-ID: <20261203174218.142726-1-joshuacov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179631580115.3767986.8710364303949635390.b4-reply@b4>
References: <20261124231751.83938-1-joshuacov@gmail.com> <20261124231751.83938-2-joshuacov@gmail.com> <179629359981.3767986.8254684000680163977.b4-review@b4> <20261203151954.139565-1-joshuacov@gmail.com> <179631580115.3767986.8710364303949635390.b4-reply@b4>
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

On Thu, Dec 03, 2026 at 05:36:41PM +0100, Jerome Brunet wrote:
> I'm not too the sure the WARN() condition is needed though.
> It is very late for such a consistency check and what it is checking should
> be guaranteed by the registration code, no ? Can't we just skip the check ?

Right. I took the check over from Brian's proposal, and it never
triggered in my testing, neither in the KUnit runs nor on the CM5.

__clk_register() sets both pointers and clears them again if the
registration fails, so for the clk returned by the registration the
check always passes. The only case it would catch is if
clk_unregister() is being called with some other clk of the same clock,
e.g. one from clk_hw_get_clk(), which clk_unregister() has never checked
for either.

Brian, unless you had a specific case in mind for it, I will drop it in
v4 and clear hw->core and hw->clk unconditionally.

Thanks,
Joshua
