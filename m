Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427402;
	b=fNvfwNZcgZlbnYHQwOIXS5idPCO27ThlZT+Ug4liFht8XhXn4N9GjXtUHzCd0td3b1tM
	 I8maAFHcf/516qTOSU6GE6Vtiis2J1VDFwhmiZcK4v9NdmYycmb7OmaRBbMIhBjLeT6YH
	 ZyXON5jZsFH5F7xLXQnwCzqXueSLxmnGVc7Y43349FUnCnsr9p4YUfZX8W2q8zJJf8eZs
	 S63ieY+Qa25BmMnSN3yzscB8BC7Q+WqUhWtOr+jW867FyM+PMtCsEcnG6rGX2kYmioyB/
	 rrc8gvFEL5sgVRKTM+XDsAApb5gBoGOLk3I15QOYtWeUv17ENbJu7KTjStrySWYr7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1gfwk2dBp3NbBYEyLOf80gloeqaV/tI5s3PpAHCpJg4=;
	b=qgLjtlR9cGmYSfugWS7exKeXfBDZBTaj78CSzlFSFmeb0MXseFkDD67YedpGM8KWw6Yn
	 EML8APnnlzMF1/91TnaGu8zN/CgadwSLssZcsl7Uflvy019iv02xu36ZXZMNAMgydszO4
	 E/iL/Yj61J0+TBi8Nv0qknO7da4RMFgGJJ44z5/jBZ51/1eEC6n+Y4+9i4nDx9S2gys/v
	 ttQj9//4DIn7JhkpmIGrIPksVvD7o68faglslJB2/Ym6ajTT8tRZ4N8FZh629dKq9BGGk
	 vY4G0orRfQxfki3FBk8InXJzj1Rm118MX8WGWHoXgz43c62/Yav8lJ2QkOaBt0L/jCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Au3Gs7/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB87606A698;
	Fri,  4 Dec 2026 23:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Au3Gs7/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 896001F00A12;
	Fri,  4 Dec 2026 23:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427402;
	bh=1gfwk2dBp3NbBYEyLOf80gloeqaV/tI5s3PpAHCpJg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Au3Gs7/88D08fRyrjTFsFMdvm5yVLPVaaTWHjM4Ou6h8uBnqRZ9SDsU+Q2Qgo9Oxg
	 j21eeH5HpOFAywEcjTgae4cm/3HAHulZER/YqyiIbeiQSzxv3wMSvoM/URlpscvRXR
	 3RvKQaIV31yF3faVgEoH+K+R6YBJGnVfgu5+4XX8bt3ir/Rbx74KU7kJwrEtR1/2wU
	 brhPaCbGHZJxXo4atUIPf6PqwOFCwO5gWk0AEpq/kbA9sGiFuW5Gev4p9nUqwDyiD0
	 6M02AmwZHGVCnxrM/Ufr+Qd1vg0jT56SHxxX5a0FVfpjvv0smHDK+ZcM7APf4sVzFO
	 WHjoZdbHjIeng==
From: Bjorn Andersson <andersson@kernel.org>
To: Roman Linev <admin@mswin.me>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: dispcc-sm8250: Don't park mdp_clk_src at registration
Date: Fri,  4 Dec 2026 17:36:02 -0600
Message-ID: <179642739297.1649732.17845524447176885102.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122024001.375239-1-admin@mswin.me>
References: <20261122024001.375239-1-admin@mswin.me>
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
Content-Transfer-Encoding: 8bit


On Sun, 22 Nov 2026 05:40:01 +0300, Roman Linev wrote:
> Parking disp_cc_mdss_mdp_clk_src at registration time breaks the EFI
> GOP framebuffer on the HUAWEI MateBook E Go 2022 (gaokun2, SC8180X):
> the panel goes dark as soon as dispcc-sm8250 probes and stays dark,
> while simpledrm keeps rendering into the framebuffer.
> 
> Use clk_rcg2_shared_no_init_park_ops for disp_cc_mdss_mdp_clk_src, as
> was done for sc8280xp and x1e80100, so registering the clock no longer
> reconfigures it. The firmware framebuffer then keeps working until the
> display driver takes over, as long as its other resources (MDSS_GDSC,
> the MDP branch and the display PLL) stay enabled.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: dispcc-sm8250: Don't park mdp_clk_src at registration
      commit: da435413e63682318f38651c436d2e95eb39008e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
