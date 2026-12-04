Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394638;
	b=TehJ898thRW754D3rQvR9gmxT4rnqMhw6YNacKvL7cq4HSkbS9FEWhWJnxI7A3qQ9Ml/
	 fEn7aHSkM/EHRCa2S6DJzkXeyFTpCIsnonkeltkfrm46YT/JDHW1Rw58q41KCLmvl+KGB
	 /d7S3osB/bb0yN6KD7i1KtU7NMLRt20FRJ4kEiEUCLOAr3CCVbNfDYhN6GOl5P6R4Ub0a
	 //FCCwLzchBauq8NQxZseRnQpqBgpZXZxrsG7Lixq6v4Au/wjT70P0lbLFrN6QZFckINO
	 +undUGiz2D1CQR3QblI3QHZSvDmjrMDkMtZczhQ7csKREFEAzRA+Ms70YzA7o01Ez1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
	b=gnLC1cEVxG+dGlCpXY1BnOqirGkS10PJ61doSi0L+w6baVIU+zch/dcj3LAzsZB7Qe/4
	 hADYX9LPy38sAq9qloh89j1ChfGoKtWSUVxPMYUQT15QfzSy6/Hs3KOZImtWHY0N1ZdVV
	 oayhbsr6CEyITtcDHzZJvYJO910CRe3Mqd3VmSNz/BjRLrGrNkb5evJ1fQjDgJ+7HlLbs
	 MlLVudaI3OK3xeBvvBEUL9x+dHpB+gUYz74mtm+w7duktAXc+1w6qMGCw9XWk+s2fb3K1
	 b6K5tM5+SwQHMbn+f+sP1dv2HmYLcTjxngrcoOO2Obz2NGVrAeIBy1DHr6WVZ82rkUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cYFZmq9w;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE568606A32F
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 14:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE568606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cYFZmq9w
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so16031865e9.1
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 06:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796394636; x=1796999436; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
        b=cYFZmq9w1INQCwdMvkeTeqXADxw2wGiITsv98ck9oBLcfFCs/c6UwseUlSFrQWSStj
         UvNtNhysoIsMy8lYeZEvQe6KV5DqDx2i1+T/hjBi2rmo92Yclcs4pbjUkwTlmXHZs3mN
         Se0fgx3uMEuA3AtyTTsu88JZwiY85oHb9eH85Zh9v9SVSlTYMYeguAS+RXlq+dGtj2bh
         iqdLrkaitMZfatLUq5jDa00vuQ80FtyXPN7cuBhKpkTel92oxTZixZls2q+0Me1a52ED
         7aai73xqtWxVNYdMzNfqC0klGI/LU5T6msZIlpsAwNiikNLnfUWJFKr+LvoYy/iixKzt
         rhOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394636; x=1796999436;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
        b=kQe2IfTMitYTcU44BxtUm8YO6ejNDJcSd3ITob0SQewvVGzyIolB2LMmgvS2nJzGzo
         3nISnikuX1m9uUUmWLKWCkxJS6C+07shPGg6XOozM+SQ31ZdZ9yurYqZSPR0cp2Xqucc
         7Rtd4SwxaarBNszqfsI9juxMOIqmFb8eyxCwhovHrOfKtEG6sNWHFysrdL0//hZhHEr7
         91fpDGmJm9M9C5eFnO/83KwdXmJD2k8h5RYTWS7xfnygZYr0CHXFOdIB48w0nrM8k/8x
         2v10/Jq71urIg/4tivWRQuy9xhQe84Zt3asa2uBDauz4oFVZn5ykc0CVuQFpsAuWr5w0
         GnlA==
X-Forwarded-Encrypted: i=1; AL+hErHDr9+/jBQ8fQDuVGKNGzxyo62r//c3qe52Srf47rZ5yk7NoH3qHtuRQh6rG52MM8IEuDvwODnhMbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8g2h2F26iNh5mYJG2wpgkoKypY/oUop0nfcLzGmp4fVaTKtDW
	WifezJxsJuL+Mep7Qn0sxMm01QExIih1N2wdQG+cheGel8ooftaDWiMtqphCkTUVz90=
X-Gm-Gg: AZFdTZdKXvjUodRidSJgP18uEJvIcmRiiC2IrOrnWCtwvFK1UIxyfMqQU5gYqp7CLBC
	xD4MqJNouTEudQkNLhF2DMMbUDAaGfh9WZxL7aOQ364qydYwQ418JaM49mzgFnRpKyCp4ZGSq+/
	83dx5fI6Pyh9QmuGtppNioDkKfHyOgN24zmiwhSEE9SWD7URbPx5fDNgghKkt7Fkl2XbvHSNXnZ
	nh7AdjFAcOO3zSL/eUoFXWrRGupd/FGtbgpTh6jSoLWiid8KPIsPkx8sBiETeY13j0WNbO3YXnd
	pLSFJSuY44GF+fIrTvvOgJfZqZxnH9u9k3dseClPeDt9Kr89vu4wkkuUTzdjHxcYzMGQ2ubD+c7
	f/w3Rvgq2EzdfuM+/eninwJeFXoZButfA6Lp4ac9mH+uTeVQYb89W8adRRrDb1EpjhKj6BHQs/W
	24VM2KAsLsScs24uPHXCfle07p9qzGjKwdgvbcSY06ms1Q+/O7sNGHVYLdnaHuQd429TD+33pkS
	x2EVRHgn3Cbf+1Qbr7OApm69JfhBUqu4eI68vE5CuS16aZy4AuFeDruLSByIvZwGiNVODk8eRrI
	DESxrDqCs0lNpD0S7d7GgX+zySD/9Hl/ZwYiFF4UABqjx9roQw==
X-Received: by 2002:a05:600c:c4a8:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbeb897287mr47963035e9.10.1796394636158;
        Fri, 04 Dec 2026 06:30:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm152800635e9.15.2026.12.04.06.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:30:35 -0800 (PST)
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
Subject: Re: [PATCH 02/10] clk: tegra: bpmp: Drop manual clock unregister
 on provider failure
From: Jerome Brunet <jbrunet@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Rosen Penev <rosenp@gmail.com>, 
 linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <axK0ZvI1fnH-XuBL@orome>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-3-lee@kernel.org> <axK0ZvI1fnH-XuBL@orome>
Date: Fri, 04 Dec 2026 15:30:34 +0100
Message-Id: <179639463448.3916230.786064231456402771.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1397; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tkwp4Qic/ZQCAg9aNkqmuMgteLajRnB5AwWqCdn4Srg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlC57oMXO4uu2V59++cs+nW+7d9PvLHTGvmrImp/MY1z
 4/N+Kw1paOUhUGMi0FWTJGlhrta/J2k1pdZ03Vuw8xhZQIZwsDFKQAT2ZrK8M/c6XjKqXMu6S1/
 s91W70n5UmEz59JVZSV/ueMbE/nW8yxg+Mm46fiRN3UhHIc/z14m1fNC7uGO5KUX2HcqVp6deUb
 f7zQ3AA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-04 13:41 +0100, Thierry Reding wrote:
> On Fri, Nov 27, 2026 at 07:25:26PM +0000, Lee Jones wrote:
> > tegra_bpmp_clk_register() registers every clock with
> > devm_clk_hw_register(), and tegra_bpmp_register_clocks_one() records
> > ERR_PTR values in bpmp->clocks[i] whenever an individual clock fails to
> > register.  If of_clk_add_hw_provider() fails,
> > tegra_bpmp_unregister_clocks() unconditionally dereferences
> > bpmp->clocks[i] and calls clk_hw_unregister(), crashing on any error
> > pointer and double-unregistering clocks when devres subsequently unwinds
> > on probe failure.
> > 
> > Remove tegra_bpmp_unregister_clocks() and rely on devres to unregister
> > the clocks cleanly.
> > 
> > Fixes: ca6f2796eef7 ("clk: tegra: Add BPMP clock driver")
> 
> Not sure it's really worth porting this back to 10 years worth of stable
> trees since there's not been a single report of this ever happening. But
> it's also not a very big patch, so might as well leave it here.
> 
> Brian, do you want me to take this via the Tegra tree? I already have
> that "clk: tegra: bpmp: Do not cache the EMC clock rate" patch in that
> tree, and while I don't think it's going to cause any conflicts, seems
> reasonable to keep them all together.

Hi Thierry,

I already applied it. Send what you have. I'd deal with the conflict if
there is one.

-- 
Jerome

