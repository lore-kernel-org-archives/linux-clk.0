Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039261;
	b=oJ1KHDuWuQE+fdxM5QLfWWm7lYTHXe4rkDzJPhwkbLOmsZtf5WKV9EejHpltP0n+rB75
	 /xJFR6V/VjUy35KbziKD92vv314uKUQGOr8DKB5LeTXK3Ma0kg6qedEIcZMmQfRyMa9Z8
	 QCZStPhUjFBAeWVZJ9QeKXQrZ0IQAL9JNesRakkCyFQL2T+GOdv7mLldXVOKEO50dMwE9
	 lUknACmeLRH3BeCIFuczMj06Sg43J57svtwLVmBLDzqkN36l1XJarVL9/49lW6owXUVNj
	 MTGjmde8UY/ePZztLS8NndeKCKVs83gdMkAG/l0pwIwec9+DZWkqvNhU9GVvuVOZUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039261;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 In-Reply-To:References:Message-ID:X-Debian-User;
	bh=cfHGLIXH1MJq7iVzIDWCh7guAEHaHCKeQ+VvsNLYTH4=;
	b=IsRD1hvycnXPuVHViJPptRKmseutuqgyntWuyogLZJQiYWHeyjFh6mmtYFhSJr/MoHmB
	 SNVB3rxAodJOebQxIUqV60J76mRj8KVcoYWVTBq82GihWL9r+gcADtHZC4cvFe5RUQ8Ro
	 h4Fta47lds+JGEXPgEcWjRKOojhS6Nv6+fEcapbQDekRgpFhiBErzJXlfyJF0cR3T1poj
	 yA3jJUxPzngG09289LXyRwCQnVT/gw2t6aKGIO46oLfHIDe9JPfjF7AbCHiucPeCleFm+
	 4cBN5vdkStdRoJ9RTUKe9ZY5o23bCVy0YZTLCEAvHDfwdpCQrq1eYdaEqwdQAiq0uFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Y7aq5abw;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D500D606A31A;
	Sat, 12 Dec 2026 01:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D500D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Y7aq5abw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Message-ID:References:In-Reply-To:
	Subject:Cc:To:From:Date:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=cfHGLIXH1MJq7iVzIDWCh7guAEHaHCKeQ+VvsNLYTH4=; b=Y7aq5abwkUfT44mpxuLbw031ly
	RP4cEsh9ZHnNOZFABA0hZiyuAmx2JEziFsI+JjLz5UsxwZM5Qcbz4hOYoCV2waEb03RPGkse3HpyB
	2Rb0HlcsTBUZm28KFXHHvqnxYd8mPiah2Nv8na9dEU2uUc76KLPT0nku21b6ZCVvlZWFBKSc2+5VE
	MQ8T2iI+vjZyAhf6goNsRtvAvBgwvXRR0CAO/cvSGh7CoPPADIz4Q9mnzYwomIY8Zyef6T4KQ81MQ
	y17sYWNxJzXdVMnxPpC4wB3kMk5WD/Ti9oCn+hWjnYM1wP1OHPGjcMne7FsDb4FbElnIG5uUI4Yx0
	HfotVfPg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcC03-001kXW-02;
	Sat, 12 Dec 2026 01:34:11 +0000
Date: Sat, 12 Dec 2026 09:34:03 +0800
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Conor Dooley <conor@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Romain Perier <romain.perier@gmail.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
In-Reply-To: <CAFr9PXnXe0JD1O2gu3TUWSZD630ue2dKNKk7c6Ts=S-34w_uVg@mail.gmail.com>
References: <20261210082710.7-1-emfox@debian.org> <20261210082710.7-2-emfox@debian.org> <20261210-aviation-catcall-6e911dcccdd3@spud> <CAFr9PXnXe0JD1O2gu3TUWSZD630ue2dKNKk7c6Ts=S-34w_uVg@mail.gmail.com>
Message-ID: <1797039226.emfox@debian.org>
X-Debian-User: emfox
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Hi Daniel,

Thanks, that is a useful pointer. The sigmastar DTS in your WIP tree show
the power/gate/mux/clock split much more clearly than what I had guessed
from the registers alone.

But I cannot hack on it for some days, though: I bricked my TV by
accidentally spamming writes to MBOOT, so I have to open the TV up and
recover it first before I can test anything.

Once it boots again I will rework the PLL node along those lines (power
bit, gate, output mux, then the clock), split the gate register out as
Conor suggested, and resend.

Emfox
