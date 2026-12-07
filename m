Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667463;
	b=bZV8hFxWWNctOObgnY0aBclwca6R0nna2zkxUS4o4Nq0hLS0+rDqAUkaKJSD0Hnu3Lho
	 c242KjRHvBaobXO7QZ/yArgdDfBYl6+RRkPNDI13fq6IKGvMeNve4UdJvI5xKQcL6yO6z
	 3Tgw1/+5E5fDSnC8iKhPde/W8GT+A14SAPqtSeEC80PTgy8gw03PZHd3m/hEfSSCKK/6C
	 ZezeeuKQiwysukwpSCYsK4bUvyFSQ/skenB9kcmlgOZ85gojFPoW+sRsrHq2qGVtcSwbI
	 +I5JNHG6+f9H9jdINIeqk0RGLBf+qKZuTTGiwv8UKQ5N6OntsnoWI9YF04RfK2l5h5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667463;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vZg/WE83kxwoh4a2MWEBVUuOOd5HVaZV8Z9gjmu0vow=;
	b=NYUjx++utyiB3k0dZnllm3t97Ur4DDxVvKvscSjmD1M0rXTMPFVDQYYC2xN82033S9lb
	 BumTXyDC8vlEvxNqAhgTlCjfk7CPMAAw5Iw9sl4QLlFUl1jt56XfNNw6PnzFqkq0iKTlC
	 2b5rWylaJjq8NlD3CptmfFlH6AC2DMMVzIGDuLAqN6WJUaA3I+8vfdJOMjyc96EHBAtmh
	 aX0w/CXC+iw7ZSqp5nZH+l6CjQL98EFqWs2qIlasBD1mKvTb7A33DSaxGBhoumeuRQn9n
	 WagKJK1JYcD6xqbZHKtCKgrTmpvYxuy7XmhS823toT1g9thEyY7i1tt2DLN3tOFM2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csMu5m3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98E2606A32F;
	Mon,  7 Dec 2026 18:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csMu5m3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF821F00A04;
	Mon,  7 Dec 2026 18:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667462;
	bh=vZg/WE83kxwoh4a2MWEBVUuOOd5HVaZV8Z9gjmu0vow=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=csMu5m3dAHFCXuMvMh4V22D/XjbMrsu4QX95bPTWNgccL8CFwnVh7YzHXnkIg1jH2
	 j+90l2vMaYORa3/lfbsolNfTjqbW/KWr2Ts0kIKId+5sP432Q6YlzY5PK++vML59ZG
	 DDnYraHd+knaKT2Jq9mWLSJHgeah7EUfNUzt/06OR6NSzQHcjHhGP5nIdSb/jTlObv
	 EfYD+Mn2rQ27j8YE7CUN95K5OS4qP7qXPlY0G9eBBJ5sXxgjnNnkxum8HDqDMkakTi
	 MrYuQLLYAjGWIJ96zhsayOdhzMRcLuSWnEgLpCIcPgIyVy2syKqdV2qVG2u92WhpO+
	 hrS+T+d1yUIIg==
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
Subject: Re: [PATCH] clk: vt8500: Return the error from
 vtwm_pll_determine_rate()
From: Brian Masney <masneyb@kernel.org>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261203-kbug-l1923-v1-1-590e67d6beaa@illinois.edu>
References: <20261203-kbug-l1923-v1-1-590e67d6beaa@illinois.edu>
Date: Mon, 07 Dec 2026 13:17:37 -0500
Message-Id: <179666745775.22468.11050552498283988273.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=462; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=58txQwNRUs9wT3ph1WYm8cNUXHQxMum0fi+t7Jizt3U=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFfjitX1clf1joUwiP7NSOrdU2K/Nn7Foc873ft373C
 qeFSg2yHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExEkIOR4fyeEC+XHYd+3Tgx
 IbK+2Nnx8lPBqFxfba0Aw6LysswDzYwMZ1gOfdit0bfzX958/8hXCpItoRktSk/19itv15oh94C
 TDQA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

> When a *_find_pll_bits() helper rejects the requested rate,
> vtwm_pll_determine_rate() stores the negative errno in the unsigned
> req->rate and returns 0. The clock core then treats the request as
> successful and clk_round_rate() reports a bogus rate near ULONG_MAX
> instead of an error.

I agree with Sashiko that the commit message needs to be updated here.
Otherwise the fix itself is correct.

Brian

-- 
Brian Masney <masneyb@kernel.org>
