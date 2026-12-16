Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412062;
	b=vbTKkhGuJigOKMZiTpYgn1QQEqHLin81MOTf1DErPB98K23tEwGi7ljnnrqAnaKMVkui
	 tydfHp6WVM6sp1xb/lWAv2aWO2C/bSoObUnOqJ7eIbu/UaJX5WiNwhDqJPwu9qu79eTHy
	 REtP3Ez8V9iiAwtlic7J3q4DBPDtuJJAdbLR7bgVK++Uw2piUiJLPsIKUpJAw7mqWh31q
	 h5Pbg0uTqAarw+XyAmNur9DzSp9durylrwSvbaktUMn/xoY9zra15KYxqiZ5QYmQXKLae
	 +7sFJOmTssyJfXzxc9gUbuudcId/mn+lVCYUYFR5tw0SJ/4XrWbGcDq6r22xBk9Pj2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fAGcR9qjWk+nsJEsa8Dw96xNRaYzepJjMtOyYtVEXrs=;
	b=eMQ+3BkyFatGGICIKqAr48IhJJpM3q/funIL0wtK5WGqyTjN3ngmlN2WNGYXzSrULU23
	 bUi9fEdmkdK8+7eXa1B8rqu8X3j1CCVqf015RZRDjCD4cYngU2+GhPx8mPdWytXKiPRk2
	 6l6Y+Fw8jb/QkQ3Cx/CxXNUVKRbDTk8x3a2+lU6+TEhuGFtzbzp2zn88MM1tVsVPwXGnw
	 OtuGAltVWq6jHVpHp0LcZN+/5nGGpGJSkcWLI7jUAgI4NPl4EYSMsEMot9xx4o4BG1Ka2
	 TymLmv6xTctXNIo1pWXLzoJIBvHdbWdaJ3riSCKiNCizn/ZXXk8xUr5I4K6SmZsLPtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYyv5qs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE20E606A31F;
	Wed, 16 Dec 2026 09:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYyv5qs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0C71F00936;
	Wed, 16 Dec 2026 09:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412062;
	bh=fAGcR9qjWk+nsJEsa8Dw96xNRaYzepJjMtOyYtVEXrs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hYyv5qs3BXVbjKTyww7ovFzLGDYT7lv73sbf81dApnO6SuJCkbx0AMtw8GsLy2lp6
	 oYC6jXCetvNfVEk6R/b767IVI5sECnlQYBoXl00vx8Lzvi0TuHhUUaKMIDn5MkGnsx
	 lPJ1volX7rqg6wqmE6ClyIkElyvVJR45/MZ2zupfAd7YLgNjaPUAT2D2Z9MAbCMCOw
	 it/wj4IAz5VWnW0dntBKKJ7wTdVjFcOtGp3/24ADYK9r0fQJEMqQHUm2Oz3zIFlDd1
	 3yZoBF1XlvE2aI6QUxsM/gbDv0OyralZZeUJLR44hpdXc5QAvo7nVcn0Z1RHJauu9Z
	 30dpa9/OX5I+w==
Date: Wed, 16 Dec 2026 10:07:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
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
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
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
In-Reply-To: <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>

On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
> On 26-12-15 19:00:36, Akhil P Oommen wrote:
> > From: Taniya Das <taniya.das@oss.qualcomm.com>
> > 
> > Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> > Kaanapali fallback compatible so the node is bound only by the
> > Hawi-specific driver descriptor.
> > 
> > Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> > Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> > Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> 

Commimt msg is not sufficient to justify broken bisectability and users
of the DTS (including CURRENT user, so the branch where this is going to
be applied). Please do not accept such compatible renames with such poor
explanations.

Best regards,
Krzysztof

