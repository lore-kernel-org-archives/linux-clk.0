Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533662;
	b=Rj2mXjcRsryNdJVVQ0iayjS7nCmoJu7ZHR977fBxHLzoWobOmqdygXkdxH+YWu4J5Vki
	 fQJzLmYJvQ0MqFZ3dQK8sS7HPiJ7HdeidvpsAXS2MtiQ5NwiKCkOpvV46HvbmLP7tXzwh
	 LqJAekRNG2PoMA5mGS4K+yjh0UtvS0QXh8pplznKr5jnFqF0OFV47IT+C1LTD/VlGIBjn
	 wZoQy3Cl0A7gLa0zwESrugFQy81lawYCfgbN7STw9uRc0jaP4PndBf63C0CHa5LmPOZsE
	 qbpfqZUM83/gOzUfwZhBko5ypVkAPADw4ymy9O1lgfl5IbXeEfXTMwF5j5FqVqqUkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533662;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iEYqPbvPG41DBQHzqXruqYRLYw/5csLFXBmZ0IM5Q9c=;
	b=MUs/igZRpT2i/zQL2eihL/Wx10rFxnbUP15FCnAdpR4oCtxieKXIa4zHB9Kujhv8K6Ud
	 4VAyimdjdqG1hKaa4liGp+R/6HnNY6EZpcPdKxJDrgZm+jzj8r2EgBQKhC8y9NMcO0ssx
	 4MWILar5dt/rAcNLgwvHfxYqvthXOxkMTPsiwvlLF/Ge3UX5UGsKiiVXkUvlzAUIpvDLx
	 G1JXhQghkay6Fuo1otfrg15OfKmS0YqmuOsSroJwoPjW/2rTMAoCf3fdHKyzK6/y4d1gl
	 uVM/aniIyCXhfZxY2gHk0d+UIjO2Olr9yvD+YisSeoJ3ctR8aCkE5qqt88r5QQyYQZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8qOQf3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E628C606A31F;
	Tue, 29 Dec 2026 08:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8qOQf3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956B01F000D9;
	Tue, 29 Dec 2026 08:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533661;
	bh=iEYqPbvPG41DBQHzqXruqYRLYw/5csLFXBmZ0IM5Q9c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J8qOQf3cJ43fN1UK0v45sRcdt73OX77SkU5jv4F608pAEKKhOMA4kgDJmniyrFgiR
	 1/6q1M1G9pICq+5I0KF1UICn1KfNMpEWkTPgGz3ppawTWrVofIerB2GvZoa/lvplOK
	 nnwSDiXrF9JipklbpQaNvRwYm4tZC7/oeXIFVgB+h2b+yAEr9TgPK10JKNTbNa2r66
	 kmqNoksXFxTGTzll91F8rc4gfZB9cwOzCfz9NIS/cvIIXoKXj99XITjLJaX2Nlca0H
	 Q9x4kT6KN5GPfInhs3mxUli1qbMd8/KIvZyXTCBX3e5CwCOmZgdVu1gq4h3v/vp+Ax
	 t5lz1NukCarIA==
Date: Tue, 29 Dec 2026 09:40:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: SignKirigami <prcups@krgm.moe>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>, Dra <oss@bydra.dev>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: Add Qualcomm Netrani GCC
Message-ID: <20261229-elated-saffron-millipede-44987f@quoll>
References: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
 <20261228-netrani-clock-v1-1-72194960bb04@krgm.moe>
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
Content-Disposition: inline
In-Reply-To: <20261228-netrani-clock-v1-1-72194960bb04@krgm.moe>

On Mon, Dec 28, 2026 at 01:44:55PM +0800, SignKirigami wrote:
> Add the Netrani global clock, reset and power-domain controller.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>

There was v3 already, so you should continue versioning. b4 does it
automatically.

Otherwise please share how this is supposed to work:

b4 diff '20261228-netrani-clock-v1-1-72194960bb04@krgm.moe'


Best regards,
Krzysztof

