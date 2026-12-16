Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411888;
	b=XmZ01y88UKjgtPhD2sP9JnuZ+JkwqRM6657fBkYUQKpANrm7mPUi07ing+9dCg4bLZRQ
	 7Ln+67HhmHiFii8PtHKEn2H/FZRSfGsLoTuzma93aLX7J3JVlc7z2sL1mY0Hwgp1qTqOP
	 gFNzTV4GXTlkjBlp3N2LpWPFpfmbFuRJmSDQv3XJKkqtKu8y2MgZXrBsB5t113jYAyfcI
	 4pGblG8X77LJo6eralts9i0lOsbquBct5VaZOu4CsQVu415Mg/iRRMqfQ/2t9XtW2H6kS
	 FHS7Nacot3VOm76QFMQCLgvVSjmAHEw4HAJcl4im3Owv3Ev7SzL2tYoUxyN27M3DBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411888;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/MCgVB7MvBg3wFXP+W302e0bf4IL5lwXPtIHcGaSbK0=;
	b=MCDQDcXpC3+n9uCoceLB8D/hffumjZ07VPpBEkk3+jgvgoPD+/ykhbflgGEPeZX0HinN
	 uF/EMXIU0LqIhayVhRGZMgaZQYtCA+oNsydAf5LA15DBgj20rUsvwBKctfTDiW5mx6jZT
	 plUbitx5a6OprM3Sdu0VU4BO0AuFGyrDgocJIUqhxnJOieqt55IPWjKBIfbh/akwxeQaX
	 O9ZIhWmMfRF9k0mJ6Z9Q7E1K1/VwapFAKSnEXHjjsQLsnCnIXNOmlAlVySyFw5zgC9wPt
	 8YMAew1BhBA+lv7N2dtMApaxRHEbSN6QAJBVXj0iO9JNDhZu5mkprLJdz7EZemL46XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9QqRQBJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FF7606A31F;
	Wed, 16 Dec 2026 09:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9QqRQBJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC701F00936;
	Wed, 16 Dec 2026 09:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411888;
	bh=/MCgVB7MvBg3wFXP+W302e0bf4IL5lwXPtIHcGaSbK0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N9QqRQBJk+3STdTwxWRrtxaERhKi7lCFBMQoh9IZ1nlRP/GLMob83ismMW43oazeg
	 XF/mJV/qWrOh0ZsHzOszrH0slPtZwxR9qXXTjkD++5m90t5AiT8qT49upAB3YWnEVF
	 AeZ95EahW/pA51WiORrArcJ5Qs1c5eLUdByOvlKPTDuQJHQ+NaY3/z8eHhWZe2ftsj
	 5yFutaEKvcgZsSMghbkO9CRx1Jc57xVpWAFDjPmC2zCaWItVNeF0gkWcD+3ww3tfMk
	 guOaORge/Oc4M5MJWfkAjI/dU3TYsT4xmrxRx86sW4r+UcC7MuJW1YYhAA1Wrcfy1A
	 I7a/RPlPix6Ew==
Date: Wed, 16 Dec 2026 10:04:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jordan Crouse <jordan@cosmicpenguin.net>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
Message-ID: <20261216-glistening-degu-of-agility-bddaab@quoll>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 07:00:27PM +0530, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL has an additional GX Malu power domain at a different
> register offset from the Kaanapali controller. Select the Hawi-specific
> descriptor for its compatible and register both of its power domains so
> consumers can control GX and GX Malu independently.
> 
> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")

Missing feature is not a fix, since this did not have to be complete
since beginning.

Drop or explain what is the bug being fixed.

Also, I see no reasons based on this patch why compatibility with
Kaanapali is being dropped.

Combined with previous commit which also is marked as fixes and other
patches recently, I have impression you push things to stable which are
not fixes. Don't.

Or please explain EXACTLY user visible impact of this bug.

Best regards,
Krzysztof

