Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793361;
	b=sCUbWUCgwzaZP0Fi7xG1skFJJXFc8wQM7LjRPWeeewNrgxMwtcJDoKJQbNfJflOWB5dz
	 ZfKtrd3Q6lLbLUzIFGit17Nj6SLhGfVE96cehE9t6ZxlTvCZ57GSwVkVfvJSvBYIFsxJV
	 tA1dme23cgUXqJ+/cjq5duVXjQdJkwNbEKaf4tBeLxcJUjzEygnsbKOhR7XmcDi00hmIQ
	 g2uMuh+dbq2NM7EUyh08hgCgtr9p+gU4uP4fdJXdBqpdMQeh/31xTDigNy2kwOLoFS+CF
	 ctoV/VelLYmfzSpfEr4VUZ1X3ESAoCbkzziT9RvCEV+2GlFOKaOFlZgSqSLI4J9JgOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RJAwALvxHRYB8AH2k3Q2v7Vpd8olouLhT48PZaR0C1Q=;
	b=q4S8W6z39l7Vo83/hbgKaravwZMJQmhDEirGQeLMEPXjMRQhEEuwpJ7OfapVi0D6DjWS
	 cS8MeYqd+H3YAPGZeex0Q7y660zUCpE9BXyS9iYBuzXS110G/4d8hiJw8rmb3qo/O15T/
	 zmx1ZOJSPnsbjJcNJbjhbMstuYYk5h/GgM/QLRrAuu8pwTz+A81Zq3UsXUJry/hIUi3gm
	 djFqM5x2vsx0gCkhiBzVEo5WcWd/FGQpIsM9NelkGxb4ejC40Vg02CKttSJtrqjKrc3PE
	 Vc1DOd98moe27ha1cMpUolYeJQF65fb1Q+6/I3xidrKkxQ0qjGFaTXvEnaFUk8+/n0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoBCJFcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E909E606A31A;
	Sun, 20 Dec 2026 19:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoBCJFcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047741F000D9;
	Sun, 20 Dec 2026 19:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793360;
	bh=RJAwALvxHRYB8AH2k3Q2v7Vpd8olouLhT48PZaR0C1Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EoBCJFcH0S45mWzG0N8H0SL1l8II9Zz3HaoqtgAwYudsLcSqFg5j3WCMrIs5x3Orw
	 PAUR7V7q4UDTM6AyYLQMlQVh4DTEdcez53wS7yoVTWzNOKsVJAu8SumUIOER8TNwMF
	 uj+eCgmbvve7eO3dvha/eIcgUP+mtTPO246If6Y8anIO8NYDYtsppCdjXIO4jR0qhi
	 1flAdY21MOGk/5M1SnXIAHYbp1XrqnRnL5v/MeSSBu/rciRPb7EDW2plXtAk/7Pmek
	 0rMiqOt4bn/7iYvkyPDEp5ncuBwzyypc0wLf/cKmRvLzfCrTbcdBdyt9TLSHs4AFlq
	 YZhoHU1NjrlnA==
Date: Sun, 20 Dec 2026 20:02:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
Cc: Aditya Choudhury <mail@inferno0230.in>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
Message-ID: <20261220-celestial-shiny-cat-7e18c2@quoll>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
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
In-Reply-To: <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>

On Sun, Dec 20, 2026 at 06:08:56PM +0200, Andrei-Lucian Bogza wrote:
> Tested on a Motorola Edge 50 Pro (SM7550): gcc-camano, clk-rpmh and the
> TCSR clock controller probe; UFS (300 MHz AXI), USB 2.0 and the four
> remoteprocs run from these clocks, and the UFS and USB GDSCs switch on.
> Suspend to RAM and resume work.
> 
> Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
> 

So this applies only to two out of five patches here...

Best regards,
Krzysztof

