Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410593;
	b=y+AG1CFOAWni9vZffD+KJw9iO8VShlB2EWI6PNTr6AUSqkrcNHkMDIDqlvl4hb9ftZDJ
	 EeyyuljO3uf35yKJ0FroZ72d/8XrQY9GveUIJwP/QG6G8eWBDEZjZ/GNEXgOECoapG7i4
	 5m17JpiDe9QrvM9Qyz8kuf1+vwpAmYdBOCMDfk+a50qJemryk9D6alMC2J2OBQL39iA2Q
	 9OuTEIfnwyCcWqqNknmVQibEQrj3dWASzQXhC1XJ4eJe2sz9hDBsAJvhSYewXzNyQSZ20
	 wIXWGr9iZUSWNdmtbOjh2Win/5HA0B5IvdPjWWOsvU9bU3MBiiSlebuEL1zrxGy69oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410593;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FH/jnL/30bFblMKHUTuUWuAZuD/iu22jCqCWfLY/raM=;
	b=Q+2QqS+imK9bO8AF1yN2wpX324p17Q5r4rokNzDo77wDK5iRVtHc+UBpW6em3+VwM0xP
	 6fhC7NyteJU2ok5HyLbFJDY5SSnEhYNlXYlf+V8V1I7c0VenbOBIKTaRp5S799MXSXlD1
	 2oaYuI43/uYCSKMDK3IwmgjUypo9ClsEbJkM3rJ8nKAvNV8H9vf/TeDQBzg6n0txcB931
	 bLdn3VRlsvpng/2RyA92NfM+b0apSRC1vWKpivoyxHZkT4w7I+UyVhdJbobx92FyOnshA
	 J1gVTBLisR5ryqZYNsIRVX+5qWG7CiKBdxvQ0MZZLjCG3Dg7hrrtZNOnEe575xk1UWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXHqQSsY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650B0606A33D;
	Wed, 16 Dec 2026 08:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXHqQSsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725021F01562;
	Wed, 16 Dec 2026 08:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410593;
	bh=FH/jnL/30bFblMKHUTuUWuAZuD/iu22jCqCWfLY/raM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jXHqQSsYO9qpBAsms4sWl1JXkNH9Emuotg6rGjG3H91B0nKo2CRqV1SGBNQeKp6RN
	 kQznLpXmEVyyUT6ViIUe0h82E+IJ1YcMr56BVevwAaU8g/tbYBSYNc0r6dFlT1sAm4
	 EHYQw1HVG6zXGodMuloFX9Ohph5QPT7h3PS19FBJZ9Mfu2Fkom2y/F0yiVDDeDpLbX
	 veHqxedtJ2rDG8H7P9RlwkKS4gFaiHUwP1709Ssk76EUa65Uwi0/X4mKgAEF3FE03N
	 ik1VhaD/ZVKycuDU3OHafgetglHmk66I+1BP5KubJoTMz3NO1rvbHKCtgV67+jabUr
	 9dLUtA5+wbuBw==
Date: Wed, 16 Dec 2026 09:43:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: qcom: rename the Seca TCSR clock
 controller compatible
Message-ID: <20261216-macho-mustard-groundhog-1ca37b@quoll>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
 <20261215-seca-tcsrcc-fix-name-v1-1-a2106e51f378@oss.qualcomm.com>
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
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-1-a2106e51f378@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 09:46:59AM +0100, Bartosz Golaszewski wrote:
> The Seca TCSR clock controller uses the qcom,seca-tcsr compatible, which
> on the cousin platform Nord, names the TCSR register block represented
> as a syscon. Seca also has that syscon register range.

I see no relation between above statements. It does not matter that
cousing platform has that compatible, because this platform cannot use
other platform compatibles.

Probably you meant something like - the name conflicts with other device
like TCSR which you are adding in next patch.

And then add the next patch.

Best regards,
Krzysztof

