Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595261;
	b=Dcn3NBCI1cmkDxytMC48dy0m6+Ca4q9hBOCWUvSX/AM8XkqFpKwr2yecA6sOdFtmj5g8
	 842zR5ji0I/8rjzVJKIffbe5qFRijaRG/9s8L53omCIkRPNdHERq3Ww3ThGyqpODRs7fK
	 cElvzLivrAa5B8YGFfmc/dBkbPKNe/flvjShdNxss96IGuVqLBWtEsNJbdSbINPo1UQ28
	 qCFUakW2I1P8B0JPDg4SJqrvPQOs5L28SIN+uYOWZYYlvM/0E0Cl07FCKsq+lHUwckkmS
	 QudgMvlFGb+hrS5TCZxszadIDGGim8jgUY68Q30YhQyckK5Qe7z/bSaPLFVi5CbUX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595261;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=Uc7mY4NNiL3BYPlMIabgOlfdQARwJX+DpWowehS0Dno=;
	b=zPMIdxu7l/+iwRQ52RxT9LrswTFpA/OYLII4kwSIur6LNJUWFe/Pl3BoPi2FHYmHP4Rr
	 i1MI2dI2ppHWZ4iybozNUid6T+Zg1ZAzrNaR9kqvjhe254rK0FjyxKAn9jIdSwIrOwEqH
	 AhWgNMjuKxBRdAx8k4PDbeX4JYOCu55DPDWAcV5DY9QXxQX/ErElV0yhPo2AgEdU4YvHu
	 NlhNhFPdi3E2LXALQLPGKLNPg6dG8Yst7/kTtMUFxOfw5lI+EXRceNcCH5v0puz87SJPd
	 or1aklRU06IM920Vo5qQO1WLiw62YSKfl6NrifyTBkrQ3uOXB0gm3SnI5GkWX4G4o8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=FuVWPfE+;
	arc=none smtp.remote-ip=136.175.108.199
Received: from mail-108-mta199.mxroute.com (mail-108-mta199.mxroute.com [136.175.108.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0960F606A335
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 01:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0960F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=FuVWPfE+
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta199.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c4a18ae7000b42b.002
 for <linux-clk@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 01:47:30 +0000
X-Zone-Loop: 1e709227f65b0907ec2f9be17a1afb46a9048ddd2d9b
Received: by filter007.mxroute.com (Postfix) id 4jzXy524V5zWZYy;
	Wed, 30 Dec 2026 01:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Uc7mY4NNiL3BYPlMIabgOlfdQARwJX+DpWowehS0Dno=; b=FuVWPf
	E+5E3nKVQxHE/gb53vvH5fHBWnsbnbo3UoyehWQZI2i4AcczwY+6IPpAzMVCEqpHS7AiVKJxOJUAw
	EisQ1Q7CJUlYQREyWYIAzDHYmX0zgeNtGwtCL4FGmrplgEbI2R2ekgTl0B00mCeALaE4jUK0nj1UE
	Kn8KbIQem8VEQlO0UcP0ZEK3F6b3zLsjqovBP3Ds1NoVIG9cpOSXh9eJ13s79RkuqhnqIxIKuaFq8
	Tb96Kj6tjqbTIRb/IMLPksJk/wF8bkz/U6lV7OrOJTJI9mHBysWPbmok/Q4OyXTStLjyXjLN/OE/t
	ve2XFThBLI2d9oYCzp7AzGCmmBFQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xiimh-00000002MGA-3KZA;
	Wed, 30 Dec 2026 02:47:24 +0100
From: Dra <oss@bydra.dev>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: tests: Add tests for critical clks that fail to enable
Date: Wed, 30 Dec 2026 12:47:16 +1100
Message-ID: <20261230014716.81827-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-292181@kernel.org>
References: <sashiko-outbox-292181@kernel.org>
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
X-Authenticated-Id: oss@bydra.dev

> Can clk_prepare_enable(user) remain unbalanced if the assertion in
> clk_critical_enable_fails_register() aborts the test?

Yes. I reproduced this by injecting -ENXIO instead of the expected
-EIO. The parent remained prepared and enabled, and unregistering
it produced an additional warning.

> Tracking clk_disable_unprepare(user) with kunit_add_action_or_reset() and
> releasing it early via kunit_release_action() where clk_disable_unprepare()
> currently runs avoids leaving the clock prepared on abort.

I've prepared that change and verified that the injected assertion
failure now releases the consumer reference without the additional
teardown warning. The existing regression tests still pass with the
fix from patch 1.

I'll include this in v2.

Thanks,
Dra
