Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108115;
	b=wUiZYad9JwwUlm2zAU6jZCp8/LlRQ+K2jLn3D7W7vPpNoD6ZWtBn3MSThtsGqtuJ2rb+
	 zfUhDwW5cm8XkvGi07BSiqEqoyeASWI1+IE5G4L+dk2pC3nZUUlpmsvc3dD0ollgPdZnc
	 lZJFYDwCgm+HSU9WfnLjA4aAAeo4SZ+mb7748+lgkZdRynHZsyjEncNOjQ4uCovuvxkhs
	 9TQd7quYn5Falxg2CvU7u5RHBJOzamaOcO1KDJFwpQ8bGnSUDI+nXhPODoyt8DLi43nTD
	 3PUgLLfeCxePFpP4LKvVPVevE0t0jPTJm2X43bY9p0BgUH/ajctIESzLVhRjWxW2Wmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108115;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RYgvYOAXwo3U4X4wYvhkt2Pu83RsW99mHG8ofa7iYv0=;
	b=GzW4+iINhsm8+oLgWo21zunbx3MRPsYPT9l96jUmjrc4LwtFdJKLYfOKVnu+gUiyn/ze
	 9OMwx4X8Cy9mM/Lf3KbKDFgoMkccLhAmNiWok8mwd6971HsSccG7tIXTvBoeziBXaxnu/
	 fsaoH+CADxzmLnso5JkodqbvhVWc6wxb5VzPRfg1rshp7jo2UL5oMiq7NSZ4o/0tB9dz5
	 4yqRm929nstJ9iAnXt2P8M/yOpve2KJjHIP1dFuONwDvYs5b6Em+73G4GNXYFyrgV1+42
	 tleYMid1P8h7TZabIN7HPOr+vYMewAuMsctIW45kjaw+GLOodQHArDZduMnM4NXxRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGfGsn2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23925606A338;
	Thu, 24 Dec 2026 10:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGfGsn2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA9951F000DA;
	Thu, 24 Dec 2026 10:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108114;
	bh=RYgvYOAXwo3U4X4wYvhkt2Pu83RsW99mHG8ofa7iYv0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jGfGsn2U6BPdgo/Tnp0is3mMIWj24qFq+HW9EQTGQDOiA12tY9fRVCnW7XLOWzug+
	 CozMcbHLCWxjsZlUdBSXLf944tKqDxuBufTFFi0PdZb5WueJQQ0M0ijBV4NisRvrA/
	 QCW1Ci3BzRFK/DuZvoNAH2aZhovV2X9tGw/sejwiE1xCn6ETobtK0t+JEcT+bXsLwW
	 DwQvSnXHZdCb9KxVnYvjmNAry3y0WeUPztNjkfjW6BGHapCPAgFdh8J2JdeZBfVgOU
	 aZs8gsiBMpjILC/Pf8iXYs32wMfMq6bWvdnA9uM2KVO9id+sGwoNtVkjTI9fIB2xkd
	 CGqEgFLA7TuSg==
Date: Thu, 24 Dec 2026 11:28:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Robert Marko <robimarko@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, linux-clk@vger.kernel.org, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH 1/3] dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3
 PHY PIPE clocks
Message-ID: <20261224-indefinable-orangutan-of-opportunity-e4a9ee@quoll>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
 <20261222213001.1600696-2-julius@bairaktaris.de>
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
In-Reply-To: <20261222213001.1600696-2-julius@bairaktaris.de>


On Tue, 22 Dec 2026 22:29:59 +0100, Julius Bairaktaris wrote:
> The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC,
> like the two PCIe PHYs, but the binding does not list them. Add them as
> optional inputs after the existing ones.
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
>  Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




