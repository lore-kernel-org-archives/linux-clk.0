Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793391;
	b=fo+4YW0avPNc4y4O6AK7wvgC/UGg5EmjspZA12VN/Yhvwi3V3+wDwT/3cIx8JK3GvCI3
	 JcSCxKx7pia+2rLnzYD4GElmWj1eogvOEEDHsDW/HCNIy/+B7EV/YAA/0ApiCh37sTDh3
	 ho6VPXqRTXYt2JeEAf5lQxbiGnryk0NIrlPjGrkIG1rbZh/odCvUQBVnlKxvGD9ElLyM1
	 t5IiQkgrXuM1RD2GpaBCM6Ry5IZdgBv6a/UEVhLXVs70OV8j9Goq8LglC2FbryHCpiMFp
	 K1m65AwAHS8rf5qk3MJ+Qbwh9Sr/XDwvSrG4Cvi080peV6lWjEc7dJ7WOuLX1THG4qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793391;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5nf1GuJPSfPRHjxfHWVJnyX72kGCbYV/oR4BeJilmtA=;
	b=WqIkp/EVifnYLjXo8hSUbhgBlILlYKRGTIO/HbpdP2iP2byvz/mZ/taYlTv/0yDqnx97
	 Vui5yx8Ve/sJvGMEymi/++Wrr6sTg/VFekCEm/QxZ9OzMl6gQTR8EHSsn3U4Qt7IL6Xvj
	 qWjE/IcU3myodm+o9wdiJl9snOErg3n0g8z0ZOylwGbcVVTQ8Q3BOlIYavv2bBrbOryvf
	 vQm/B12YaPNReqWn0Dfu06nLrnm796kircB0dF8xuvDIlavUjQvjA6gwyp5rkRCmsJRCl
	 Kk64co7iTaweO7BrmwjcU10RlznnmrdsDuKkaK4+LhEEENtXuIa4iNw7jGjPFOO3giA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMZzKk3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870BD606A335;
	Sun, 20 Dec 2026 19:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMZzKk3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3721F000D9;
	Sun, 20 Dec 2026 19:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793391;
	bh=5nf1GuJPSfPRHjxfHWVJnyX72kGCbYV/oR4BeJilmtA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AMZzKk3ydgUc/epJySM/HxWuJV8BV+v5B4L5IKvzt7WObs6p96XpmKALWxmVgGsf7
	 HQn3XyE3LpPEvTgytSHNIJaiT9hrsAZcW8OMa0b/BSWzvYK6ZCfFYkFXHekGEVWDkZ
	 E7jN72JqTlpjNA6yXEXQxqoFS1HIJQe6FSuKLVfn7N+09pAUjePFD3JjzejManyyYw
	 BsBcL7mjX75W7JZ9oDBirtOpO4zrjOli0u38SUOtToXjyzu+XgK1vgZM1HpQrYrQDa
	 U2PI5+mLHCOxYSLCSE2ptrLNAF88hzQZ80A1AJH/JUZYzb3GH5Fc7sL5G2zuVO5eNB
	 eBXY20Yzff9GA==
Date: Sun, 20 Dec 2026 20:03:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Brian Masney <bmasney+clk@redhat.com>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Subject: Re: [PATCH v2 1/5] dt-bindings: clock: qcom: document the Camano
 Global Clock Controller
Message-ID: <20261220-buffalo-of-fascinating-plenty-4dabe7@quoll>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-1-7c392a88448d@inferno0230.in>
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
In-Reply-To: <20261218-camano-clk-v2-1-7c392a88448d@inferno0230.in>


On Fri, 18 Dec 2026 08:43:45 +0000, Aditya Choudhury wrote:
> Add bindings documentation for the Global Clock Controller on Qualcomm
> Camano (e.g. SM7550) SoC. Reuse the SM8550 bindings schema since the
> controller resources are exactly the same, even though the controllers
> are incompatible between them.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../devicetree/bindings/clock/qcom,sm8550-gcc.yaml |   8 +-
>  include/dt-bindings/clock/qcom,camano-gcc.h        | 222 +++++++++++++++++++++
>  2 files changed, 228 insertions(+), 2 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




