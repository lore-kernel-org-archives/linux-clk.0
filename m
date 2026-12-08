Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749519;
	b=dIELTSS4QJRY3ULZpXlrzSb7CcG6a+5GQv+2d0nrcZo7c5TpBlH3wPy2pammfd1tql2v
	 hz+Z4OXCJI9tbIIRoktLbxyqitAITwDdQXjI9WcGhToDjQGDIEY4OFis1LnAjOEeN7vta
	 HeMdi2X96DftP6f+NwegBiqk9N3OCYsdh3xxZ4F+RvhM9WU3/KF4/DenhLznRyrHniFid
	 DYIx/8bIbEyBYHS5MDSdS/zFDuLYoYgoR7ayYIOLe4U4aytb8JqroofiQhge+mskLUPM4
	 E1Ym1jzi/WsXlJCGvOZJjuCOgONAAhlbJsbDOccEG+m7wJz/4W9d7eK9uvGMewTiJ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749519;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=lQdhvOhGcq5KoObCkMRvNPHzWeu/Peh+P9eNywRUClI=;
	b=cOIQjSdF5oRShbfsvPJK3nBrdRU/ProGine3RAPiaW3ZVgp69+K8Eui8//QUxAcqQ9xq
	 t+qSJM1IrlkQ0n4ErXgca0oBdR/RT2abOdCwvlBKJkf62Ir/n3isRDl/xOlC9IFxqvg4e
	 ehPj4UOmbq0B3D7fVoYVHMW35QeBl0o4FTfZh+lExKPkIuNht4ElceZFz43MYMUgmYS6L
	 SSVO6UNXH+wB5RE2ZbAdHsZMAbD8wiugCrPgqSjLod/dbhadJ1CeqBdtJkf7M+fPoBKHa
	 rTjh2+oGYmiMe+hHSCu2a/ZRnFKD4TmeyoRrA71qWKwNNRg2Bte9/p+Zpht9HVhXV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnI5aPxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41CA606A31D;
	Tue,  8 Dec 2026 17:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnI5aPxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F338E1F0092B;
	Tue,  8 Dec 2026 17:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749519;
	bh=lQdhvOhGcq5KoObCkMRvNPHzWeu/Peh+P9eNywRUClI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MnI5aPxWqdlxROgHiToaEra5E85iljTsEK/YbdntVn7NnhOy1x7PYb2RYSah/xMoT
	 8yck4WI26FUEduVr4xGUtqfrEYwuWQDC1+TiyVMLdqE5vi7l1mdwAaBcCn52KAMPP/
	 nr7Zte8+rJhZ2nx1zh2ZX5A2V4plJkw9WN8WSwEFSHxKloLuVYtA/si3z3JuqcGlRU
	 5Uml8CaEZVmaZUMZRTRvNrJwfgCplrmvpL12qMH6WJXFyWXhWfNL+Dk96UKm9cTT9u
	 kyJRTRTBZKpICZLqkmfPoBu1lVCan808wwVpvSsiWep5+Z38q90SUJy57ElB/SuL7J
	 f91yR3XAMa0HQ==
Date: Tue, 8 Dec 2026 12:05:16 -0500
From: Brian Masney <masneyb@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
Message-ID: <axg4zKJ1qttDkCp-@x1g10>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
 <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Tue, Dec 08, 2026 at 08:53:35AM +0300, Fil Dunsky wrote:
> Would you prefer a first revision that exposes only the verified
> strap-selected outputs, with the three CCF gates deferred until their
> parents are known?

Yes please only post what is know right now. You can look at the clock
tree in debugfs and right now all of your clocks will be orphans.

Brian
