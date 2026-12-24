Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120747;
	b=vzv5NL5ZMQ0pKG466WJrWifXeQNb6FUHmuerU7hzXY0Np9j3AGgVCfmSlC04yBfiwB3O
	 hrnUcizW8mBEERHUwpWPxxxbucGLkt2ENuCuf+y1TWvFDnuQ/81ruBTzpJpRKpfOgj+HC
	 wLW25sUghq/7Ca7pm76aj1D7aw//el/Vis0W9/0vturDybQPla7frkDZuWQmNQPViUnyU
	 6ldKuaNlx06nGrHCv5jfC9r197CAQTgQod8tfXgcUfAwNpn1ETsuTrzl0/NXWVu91SO/n
	 Xw0idicF6Nq5S3+Hy+FQU3hh7kSitz6PIjCznPqHNbFfW8JIzldiRynMzhAYUdwUf7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120747;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=eDERO0+plM97Ru/EvscMrfFpJVq/8J7zPbbty4xXhKA=;
	b=ijiMipeErv0yM9EmAzczQiDJKJeVWEevjKJD5fc+npO3dLt6E1LQX+eGHkYnUowbbPSh
	 qFGc9+ffSDwBu9NTEQLNr6R+HsqHaP9SnEc0Nc+Dzb62Pyv4UQX6wWBcCO0LyiyIREnCk
	 kXS9jwsjhM6r5kUXXnkueeYAXuuGnJfwKG1c7dDPacvzokTJyu7MzqliqNPfp61o55DUW
	 qksbPeOi4gy9bnrMQW/9PTwcM6IaX7XIhlWLJ9j50CuQknpQ69tZroM9KyCQLgPGKQYWj
	 IgEeM6pGd2R/WdaFgVQINJoff0DmtjbJqTE2+18kuHH63q5j28O4hmYzzviKjZJGSqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zpohAON6;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E849606A31F
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 13:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E849606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zpohAON6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 287F4C0D61A;
	Thu, 24 Dec 2026 13:59:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B626D604ED;
	Thu, 24 Dec 2026 13:59:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3204B103C12BD;
	Thu, 24 Dec 2026 14:58:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798120741; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=eDERO0+plM97Ru/EvscMrfFpJVq/8J7zPbbty4xXhKA=;
	b=zpohAON6vTm1C1yBxA3OgueTy9eV6iXlZ5O1s2YaTuV+uxYrnc+n1Rdx7YvCklazqqIVXB
	VEvN6nQEFOyuAFUe0I8/4T2YklGHEO+o9/u94QxjBv6Iuxujb1yfXWM2zb2PMeccFWsK6O
	n5/SyBu8MBKa57Fju7tS9/eKqimP7Ncpp2VQyrboMMp9+vATo/qaKK7T8zsGmwBnVHScq8
	PVhZb9pTwRPgZo3yUA0gHBQgTLJpxuo4NfgcecaVpgQi9/CQUzLxjzY/PXWPfafEZgTbC1
	deihlZuqOLlnBmh6J/nsuZdD6meRd6t82P3lLGMrcSMzjyTdn5KuohuWaAHuAA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 4/9] clk: report a refused parent switch from
 clk_set_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:10 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 14:58:53 +0100
Message-ID: <87mrpu4w6a.fsf@bootlin.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 18/12/2026 at 20:05:10 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> The hardware can refuse a parent switch during a rate change. In this
> case, clk_change_rate() continues as if the clock has the new parent,
> and clk_set_rate() returns 0. A failure of clk_pm_runtime_get() is also
> silent. In the two cases, the notifiers that got PRE_RATE_CHANGE get
> POST_RATE_CHANGE for a change that did not occur, or get no other event.
>
> Return the first error from clk_change_rate(). The clock that cannot
> change and the clocks below it get ABORT_RATE_CHANGE. The remaining part
> of the plan is still applied, and the rates are then recalculated.
>
> The parent that CLK_OPS_PARENT_ENABLE enables is now released before the
> clock is gated again. This has no effect on the hardware, because an
> enabled clock keeps its parent enabled.
>
> Fixes: 71472c0c06cf ("clk: add support for clock reparent on set_rate")
> Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
