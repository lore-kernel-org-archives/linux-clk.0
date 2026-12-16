Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411951;
	b=Zj2i8/j95wSGcAZlb3koTe05FmpLsQtnbm5WYjwX8KkCeTPVmSd8CxzNtz5a74ZpZrSy
	 yuouPIvsk/U0jmqvXoWG8u4BqZ4dyDHEzTJok7baKVoG34XZfpHyy4ITSjdh4Zx/viGGQ
	 29F2nEB+hBfyaTLxmYlXdSDGZF4LE/O0QTbjB8SAuvN+35ZmwMKtK3nkA4N7SoBuwNZmp
	 ivbzKAoM+YgqqE+3n3udr/gGx2cL5jpbTHX/ViutuedkA49N+lD0LnqU2puJHe9Aooh+Z
	 vYtzEsz5C/iycszmCXpwhg2CAtkQ/Y7n1YiMOIUSgkSTtDetyF4Pdwo2DqngC7y6Crw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411951;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2ATUOZItcLwe/TxN2zQhIjDFk67aq87JrsIdTpuCd8I=;
	b=inV9HJxJyVozrIHDF3+jPFW8AiyIShUm6va1kRAmtEPKW+yJfIBmPavyVCtdGCxwSOvr
	 JQQcay7+yeMnnffl3K5+NfNTCgi3ewEzVJK8vTeOLS4nDv1U4CrJW+oq343HXpV+9PCEc
	 a26V+MQZb843b1oWM/LHBP9fIHTBAEW4BGhCk2QRg0y0g9hBbCdk/ZSVFTdch3zgXSMhj
	 Mc64nadgtNBSA+z9eP7Ewwos0AqwfbM56bGO7gEyoBVRRGWAGW+UsqnuYNWPoxZRFgBIV
	 qvw7aRoL/aVPLJrOExXfU8p/3BamepQhQjpRsxDHYoZj7zuqAUR8UrmhDedTCW5d7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqU9gGt7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C65B606A320;
	Wed, 16 Dec 2026 09:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqU9gGt7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB061F00936;
	Wed, 16 Dec 2026 09:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411950;
	bh=2ATUOZItcLwe/TxN2zQhIjDFk67aq87JrsIdTpuCd8I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UqU9gGt7M8DesujJtujvqMTPthEaf9R7W8fE9kMP2hZJNLab7YTWmW/erOT9Xa/l9
	 hclltXQgcnkYhgwbHpit5zjo+CGfLXOJV7T7/IC6aL0DodWtcybUHC5JT9QsFBJzCH
	 phY6amzVux+NQubrQl1sWVZ6NQfzCut60S6nS5XTFMjH6vZJKsyb5zEN3Aji/9OyLD
	 iojoY+KOHQtLUxLlygWwfNdm0zY4uiW/Jrm+ESUlaGHxb0VNc2WYjqaqgIvzvMZ8q3
	 TdKrA67IYMWG2YoIxs3yrhiMNvG5EHITU9mtc5QDotbipchl1QcUe2mZDU8fYKIiML
	 Ypk+JkcxW9KtQ==
Date: Wed, 16 Dec 2026 10:05:47 +0100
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
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <20261216-admirable-junglefowl-of-flowers-d193bc@quoll>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 07:00:36PM +0530, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the

Really so how did it work in the first place? This breaks users of the
DTS.

Best regards,
Krzysztof

