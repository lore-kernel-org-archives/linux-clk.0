Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793391;
	b=qQqoLndMpgHUsVMXvcGf72YyXKSfdg2hg6g/yjOu7hP+LPcq/u431QNMVr/0sQgrRd7Z
	 z90Xl7VDM1N5cP8fhS40jKIIlvTPBMnwWFxtvfYTYLDoDYkrMwzzJY8MO18UkkXExVa8A
	 ROoOTaVf5/ZSv+l5ZHVnsedy+mD494GCi8WXTIrMiuOPK009WglZpdm+/pLjuXXfuZdqD
	 sBjQJk1YGTD50en+RCUEImX9CWUxMI0w7NfcU68CyEUfupd33u1CcmGZsc+/8HS5W2ZPc
	 2GALAAi5wi8SZuHvXxMXe6JvNrmP3CKLhAu/NpccYyLZMXu05Y7EArIZvsoDAoBU0iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793391;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=42vB7rXraZDW7taBkn//gt3n8tKsJvPRfhtkR1/sL1U=;
	b=nlCWQAhWrxQZEBR3HhZwCaAS0GY4ocG6eY0FMMWCZv2tJu7lG/7eNBVBRudnPoP4dwpz
	 PhgeCM9wwiH1S8HuGvnZI+ZmFMXYpIsqcV7UF7VGt6QYg3TQibjfOKoiL3RWmrCi86aQj
	 wQj3eYRYkPXmibNW55/N/dQK/pX1kpgoKc4TEkBapl364EyT+0q1xi6tFflbbvsAUY0vv
	 2JZ/jHIrrtk46coZPG40fQZasxoLWsV+wBO0d36lxMM/ypFTeamaOXQRLTWhz8txrtuT4
	 P8fHgd7rv5XUbTQsblL80P4dCsZU0BPX4DLEb+HjqHuATmZloZnWHAHYXIbsLcOLcnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFZR21zy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5296B606A31A;
	Sun, 20 Dec 2026 19:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFZR21zy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B73F1F000DA;
	Sun, 20 Dec 2026 19:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793391;
	bh=42vB7rXraZDW7taBkn//gt3n8tKsJvPRfhtkR1/sL1U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YFZR21zyhN5zaiINLwdPIruXpEC1YGS6MkvMvFATIKziUkkx+sTmM+7j9eRLOPTPF
	 XrJZhVOwKIdVMoDwaXUCowWuCTx+9makTPrnh/OeWAC1HwGG9nBSn0NHpnYiCQ9awB
	 CCxX+P6AFVOAocl2ZGDMKBcodCQAzxHU1EqAkQz5ZjavycoXHIGISuADNZSB8svWK3
	 lZvq1gi7hkll6mSddMPi/RhXdP3ft307Q4VWZuQheHzdDrCgN20QDHnXD/KF4XQudH
	 HQ7GUR3GTYB6Csk6VGHcI5fN9RZpk7hq6EgB3yYca2/VpAauu6wNEgPUbyrWO8ra+j
	 yQeBfZ85MBmNg==
Date: Sun, 20 Dec 2026 20:03:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH v2 3/5] dt-bindings: clock: qcom: Document the Camano
 RPMH Clock Controller
Message-ID: <20261220-pastoral-interesting-chamois-3c377a@quoll>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-3-7c392a88448d@inferno0230.in>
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
In-Reply-To: <20261218-camano-clk-v2-3-7c392a88448d@inferno0230.in>


On Fri, 18 Dec 2026 08:43:47 +0000, Aditya Choudhury wrote:
> Add bindings documentation for the Camano (e.g. SM7550) RPMH Clock
> Controller.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




