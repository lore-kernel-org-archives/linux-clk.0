Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861094;
	b=kYX4n3CymeOA57mn7iGwZrQe3B+kLTZZf3NsEX2J6BzTeM4Q4R4F1dyVBC6PRB2tSUXw
	 20zZA40OvvCj3qaY1RLZ46qJrfOWY2Lhdhuq/r2V7fj8M6SBHHGzG7E2uUvsTKdcvH7Py
	 fr0zME7m4xVebsHzC3htBrFJQ6zckeENH8yDrKGvuaLX9VJkrcGM7xnPwcQDO49gFW1Ii
	 nu1NkAHrXMwY6r+v8MdeZEHW6l9nxnmXA/schbhqRFFL8tscUXIn55PANL5k+sHZXgkX4
	 SDSAOWgzCWIsUM3Pf37S7zt51MLqChFIBVOIFk5UsrgUkY1wFvN7wR3M2zBs4BsJXLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kp4hH/RQOCovi3PG6kWkjEGW0MyXZPW9QYSOB6BtDIk=;
	b=2Az7/K/1fATu3eTJKpvtpThcL+8ZkPnnpzk+MhUSS8+6UBSm8Ys3yxp6YwzbrkiCR2TE
	 luOLYO0HdxlcmdkDrCYM6n0B2tgPK5bBflNVb43Toxrjlr9N9hlkj9pMi2U7ErC8f3wvf
	 bcoYe8t9G1+wY97xSDVyF7EBDYBxJtgFpdcBwnOzdXOYblHYEEC9x0pJ3wPgbT2XcSzc6
	 gZuRcgyX5b5fdnhwUszGiWloA3qQxdgg654tSWwgo3a4H1NfuwftwU3v4YHmMW3GCNVT3
	 7vCBVw5JDCn/utB300zwPR6qHSO8wpjVNoCzI3Q0pEBp41wAuM1xY9IEBbgEC6ZMfhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YZAoKK5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32C7606A334;
	Mon, 21 Dec 2026 13:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZAoKK5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1BC1F000D9;
	Mon, 21 Dec 2026 13:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861094;
	bh=kp4hH/RQOCovi3PG6kWkjEGW0MyXZPW9QYSOB6BtDIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YZAoKK5/ztBlkNa1mN8mrOsYTtvbhQ1Re72QTdhggFhiyPygm0hEXWFp4lXfYn5RT
	 4mYyf9YfuZ7BFu6HdRehIDnLiE9KtGsewXfN7lQiEsJl6WSoPiWx19YiXBAi91+ulE
	 CAwDtRtVpWwud+8hHTa/pVehBDvwnS+2M1edikyWA8G+v6anFqixSwJfaDj5CcoNkL
	 BPwIRHsuMTEdWJlBtQ02gONCZo4Pl4mLxA5TCWEtvRj24f3JUhuZzmkAkyJYiuC5KN
	 di0wiOyVf4ScFD5H87dtJeh4wmbmeG3/2PNfx89s7bxhtoD7lGh59zH1Q3M1ctjZSG
	 s9QMLchIkDqLQ==
Message-ID: <sashiko-outbox-281743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/18] clk: mediatek: Document populate_children
 limitation with pdev probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akari Tsuyukusa" <akkun11.open@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok1FRElBVEVLIENMT0NLIERSSVZFUlM=?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221134402.3672780-5-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-5-akkun11.open@gmail.com>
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
Date: Mon, 21 Dec 2026 13:51:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mediatek: commit message cites non-ancestor SHA
  afcec47eb847
--

commit aacfd230e32d09a2b65eff37e2683f0f4811c532
Author: Akari Tsuyukusa <akkun11.open@gmail.com>

clk: mediatek: Document populate_children limitation with pdev probe

This commit adds a comment to struct mtk_clk_desc noting that
populate_children is for OF probe only and should not be used with pdev
probe.

> Commit afcec47eb847 ("clk: mediatek: Add child-device population to
> probe/remove helpers") added child-device population support.

[Severity: Low]
Should this reference commit f7c3c89d2611 ("clk: mediatek: Add child-device
population to probe/remove helpers") instead?  The cited pre-rebase commit =
is
not an ancestor of this branch and will become an unresolvable hash once
merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221134402.3672=
780-1-akkun11.open@gmail.com?part=3D4
