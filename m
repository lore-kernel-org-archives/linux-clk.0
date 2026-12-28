Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.243.71.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434383;
	b=a2+1Iznx1vSRTIC9o/qsLLClnixrRltaoxCPFi9HinsIMHG4K1Z8pdYohXqU0WX9Rlyb
	 oRR5TXj++LSe9t+U+hcqbpUJlLtIJZk2fj4lXmntDX3CaIgLCz0vtbLC6F8qLOUTX8TQd
	 ldvJn0Fl9+DiDpE91Rf84B/xae+VoGEXK2WUXejwzhVScQIX8KiR8KXwv/tf7wZoehebQ
	 9mgJddydC6ILaSL1DQPPijGGqmgSI7rL+kJoFBAiU6M43Oe32xKT8qolTCk9VVFUnnX99
	 QiVOqL3fJoaB4DRiCDlhIPjfD2MrOAMjvQyALnWUeld42j4Lq8XoUIUJOB9YylL8ifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434383;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v9QR9cLvPBntbtdwtS8O4MhjHPMcC6/WG2gVfEECYog=;
	b=S12UF2ETpSqwVbQwZFdgmemECXHs48oHhWe8tcuTVDkEGuCwlganiyPGP9qHVvbOziND
	 gfAKjYbyQ8fo9VDgT78gAJ9D/RJcNNcBZ+Fx9f8r+RWU41SJbI/Wj+YTIkXripjTWzQXK
	 bCYKOs8PoHNTnwakKmsZghT4dfd2RA6sBG3etS4UzweNUOTcFLJf2T9mZGJnkcWliWxWt
	 C5BsfPEt9uiD4cDlTZl+1lJFIW0gzZrh19QNOlyijrE6kRbpDYK0nIGa2kV9UGrF/Vylq
	 2iIJ9YpaYVwDfjIxFWrxJ7kb5VzywWtn2PAlCEmw465cPYFyvVGq2yydx6YcESbxdPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dominikbrodowski.net;
	spf=pass smtp.mailfrom=dominikbrodowski.net;
	dkim=pass header.d=dominikbrodowski.net header.i=@dominikbrodowski.net header.a=rsa-sha256 header.s=k36.isilmar-4 header.b=l5nhsW76;
	arc=none smtp.remote-ip=136.243.71.142
Received: from isilmar-4.linta.de (isilmar-4.linta.de [136.243.71.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A55B606A31F;
	Mon, 28 Dec 2026 05:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A55B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dominikbrodowski.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dominikbrodowski.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dominikbrodowski.net header.i=@dominikbrodowski.net header.a=rsa-sha256 header.s=k36.isilmar-4 header.b=l5nhsW76
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dominikbrodowski.net;
	s=k36.isilmar-4; t=1798434373;
	bh=vWANxDHxmXYdrM5Tz1fh4HrDOcBp7pXwxNvhCaLMjPI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=l5nhsW76/6nvlVqNKdhTJ4IZMGEegY40sBiFjatRZ97tVzNd63ZrYCYHjXuCb8tUN
	 SpaRfO5CuZQENplMh3k3x9URqTAIa1iAHE6ft09UxoThZ5Els02H5kPdc6h3P9TAt8
	 L2MlxQ8EHXzC7kPMq90MpcFW918wu/7129XDWOpeofQvrmKINCC8pkCCuAbp+JC/wU
	 CQAUykAaGYVRGfx6z0qm+wZn41yaZE8fQkD+Ssi3QgNbThc4lVpg8yHZrVo+T8jIy9
	 buMRU13BcQhLI3s87zXnhsU5Ehb/VVA+N/xZ+tFcqW16v/XxHfr/Jp5rsjbcN3Xt42
	 mOKBDj5ftXILQ==
Received: from scops.dominikbrodowski.net (scops.brodo.linta [10.2.0.113])
	by isilmar-4.linta.de (Postfix) with ESMTPSA id F3A8D200ABC;
	Mon, 28 Dec 2026 05:06:12 +0000 (UTC)
Received: by scops.dominikbrodowski.net (Postfix, from userid 1000)
	id CC02996001; Mon, 28 Dec 2026 06:05:50 +0100 (CET)
Date: Mon, 28 Dec 2026 06:05:50 +0100
From: Dominik Brodowski <linux@dominikbrodowski.net>
To: xingjian.du97@gmail.com
Cc: Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Russell King <linux@armlinux.org.uk>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@kernel.org>, soc@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every CPU
 frequency change
Message-ID: <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>

Am Sun, Dec 27, 2026 at 11:38:43PM -0500 schrieb Xingjian Du via B4 Relay:
> From: Xingjian Du <xingjian.du97@gmail.com>
> 
> pxa2xx_pcmcia_frequency_change() currently updates socket timings on
> CPUFREQ_PRECHANGE when speeding up and on CPUFREQ_POSTCHANGE when
> slowing down.
> 
> However, pxa2xx_pcmcia_set_timing() obtains the bus clock by calling
> clk_get_rate(skt->clk). During CPUFREQ_PRECHANGE, the clock transition
> has not happened yet, so clk_get_rate() still returns the old, slower
> frequency. That leaves the socket programmed with wait states calculated
> for the old clock, making the strobes too short once the faster clock
> takes effect.
> 
> Update the socket timings on CPUFREQ_POSTCHANGE for all frequency
> transitions so clk_get_rate() always reports the actual post-change
> memory clock rate.

Shouldn't pxa2xx_pcmcia_set_timing() be updated to make use of freqs->new
instead?

Best,
	Dominik
