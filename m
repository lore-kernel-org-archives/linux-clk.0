Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122018;
	b=f1Ogchkt19l93qyNEgcZauMA2k/MQRApZ7mFMZnpqu+ZuJ40sGbq33OXBcS7YNCWfCHQ
	 2auX0fbTFdxTrzm1tzHGhUJVBDbTZAH2j6YFyi+uw6vU4c67u2Bo+RE+qzBptxn1zt6Hu
	 dJJiDbOTAv7tVix8zx+Eey9FitHHMdG9c/4myB8xvluCJliNptR0zxhgusKQ53JKbkthr
	 TjMwXtmv+1DkXEJJkIYEGjSj4uj7oS8E4kv+ZmiPnn2CLGk0CzmG0nkJWXA6KJQ0GjGBm
	 wsKxHqc3lSp5QZfbTCViw5KkIZMZOz3vImA4I9rhh9hlRMx7nrb4RFp+OLiAkzsL/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122018;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=NDWX1PKKY4Vz07QPLPhZKdYozyVoGpwSY0vMC6Uzmz8=;
	b=wJirqIdt9mNVsfCtFV+8XoiIT2FYAGeClakbMcc5J06kdrTd6wkB/7hTZUgAZB/fb2Jf
	 OvJoupi2069b2jOH6piB7WmGkqhHmL09LVzIodXMuy0D1ymNXL3ju2AyoM2sOlwrqhBXz
	 mV0qvk2Md52aDVyaUODmTnI7W+VY6u/9o9qD87TK6tfxNN6Nzn7VKc1baMwtDTNYjWdOc
	 h6domG+U6uu2XBaX5gWANm/V8AsqgdeVaXLPNejNmtysxNG56YRR9iOnA5fPzTzlvYWAz
	 zv5NzOgYhSi94WRMAFz5HrMH+/jpKa8hlNPIzAs8LwxwQSLPIuKd54+rcGUy2bSBk1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lWQ28jsg;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8DD606A31A;
	Thu, 24 Dec 2026 14:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lWQ28jsg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 268394E41A84;
	Thu, 24 Dec 2026 14:20:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CCE91604ED;
	Thu, 24 Dec 2026 14:20:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B5052102F1ED1;
	Thu, 24 Dec 2026 15:20:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798122014; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NDWX1PKKY4Vz07QPLPhZKdYozyVoGpwSY0vMC6Uzmz8=;
	b=lWQ28jsg7NrZYOtyGblI8UzDnJhcR9FWSi4wonWRCI8sKeqJXOk368zVYzFexdak14uXGn
	KCF8eEsJIjoLC+YNBFCb7CbihC13MVBim4j1DskRfPh21gTpfpYnhwqjA6caeH3lgVGd4X
	WoSGkVi46LloZHuVmACuWBwKruCehaD46OOdGCl/1iGuSHpdLWZ8xWK2vQphmhtHPzTZeT
	EQ/mfYimCHMsKTd36Q8DJtkmoDvyg59EJEUqr+FOX/5rjTzNV82dS3r+rf5gKT+Anlczbp
	eVoYciiM1XuNJiM07Kpn0fmVW5SNWRVCuBhvyOo8aK1V4AbXOM7ytK0dvY9RLQ==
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
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:09 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:20:10 +0100
Message-ID: <875wwi4v6t.fsf@bootlin.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 18/12/2026 at 20:05:09 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> clk_change_rate() has its own copy of the parent switch sequence of
> __clk_set_parent(). This copy has no error handling. If the hardware
> refuses the switch, the framework continues as if the clock has the new
> parent.
>
> Use __clk_set_parent() in clk_change_rate(). When the clock has
> set_rate_and_parent(), __clk_set_parent() can now program the rate
> together with the parent.
>
> If the hardware refuses the switch, the clock tree now keeps the old
> parent, as the hardware does. clk_change_rate() still does not report
> the error.
>
> Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

I don't know if you intend to prevent these fixes to be backported or
not? If that's the case I would recommend to explicitly tell it with a
 Cc: stable-no-autosel tag (I don't remember the exact line for
 that). If you however do intend to see them backported, an explicit tag
 might be relevant.

Cheers,
Miqu=C3=A8l
