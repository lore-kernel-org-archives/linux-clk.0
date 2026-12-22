Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936116;
	b=Q+Etqqx1nBUmlmJpNhor+1q8K57n3HyiF+ofEDnKzGtz8d3kS8vNWZ5p1rWxvckalIk8
	 2dqYtDjzhYxveonUTLveMYp1AbocB5ob9+7oR65gIaEVImuk15j4Nkv14AI0/VgDse5b7
	 HDqTz5JJILHNferXcYTTcV1i5TA65Az3XdNxWhHeRfSBcmauoJj9LPWGExchgEeCGLTKh
	 e5xu9s+x2Ag87iTVclGGFnTthsdwlKLn1JhYRnZPwd2cN/uI7O7pc17fnPot/6HurQ1xQ
	 oqsCMGkwkAjlqFMZxDejodrojLZGJjA7FO4hM1h/Whkadg0WMq5sXn+Cs1jT38E3Wwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u/cdQmLXR89a5PYIgB3X6SWd/+I8XYjdJaz2QF+xwOU=;
	b=N3cJ77VNqAI9E4WcP3bLtvgZb/JJbfH/5xMFzv2XRlO218p4iGZOkpdZmHvabYkeBoGy
	 gLOqBFzu42qEZaSaIGil/2CTpaHgvFQ/yMmnRdJ4q7pOCyHn1n+gakymrJ9ZXWmHIyTSv
	 PJqoVQKMVDMvbmxgTQaaJMXzXTj1j1rrSj7d0JAkNmEAmmeF7T19c2yxxVD/yyXX8rELt
	 ZH3qT+87OMnvn8XXSln+dOFSwYII3pT5hEVTbjKsd4oaFxtPAn5/3RliaueULJnH5oPDf
	 +P7+VXbZAHZbgZAxvRhRD8W3V1mSrnZpAJb8g7HYgLkBuMhM8vLwnGz71baXJ9uiFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLrIPPDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11BB606A31A;
	Tue, 22 Dec 2026 10:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLrIPPDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB15B1F000D9;
	Tue, 22 Dec 2026 10:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936116;
	bh=u/cdQmLXR89a5PYIgB3X6SWd/+I8XYjdJaz2QF+xwOU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NLrIPPDHoHHn2vtZFuv1/WEYD3kDRK+xSdebr2r0bJikjc+fGRfhRBpvK1PBzxyRQ
	 /9t1lVdrVoTp3hvaLSeISlWu00eBQmkTi4LWKzgoFoRt8ExNOJKP6qlLxAs6HwGRG7
	 opSXj16V90w3HW1me1+z0g73FVvEoFtdgehzJVPaTjxqoBPSTp1PohkkfTmpkhUt9Y
	 nRZO+5gG9rkSW2dccTqofk75+pSU28ivTZFtNIqx60Qk/6p8EpCM3Jh3Q56TNp9+a6
	 oWhckRJd0PsKgLL+Vbvpf3RThHF5z1r3ChAcGpk65vg5nMFWTRxz5hQHghyGSWb1zh
	 D6fuSMmiW49FQ==
Date: Tue, 22 Dec 2026 11:41:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Ajit Pandey <ajit.pandey@oss.qualcomm.com>, 
	Imran Shaik <imran.shaik@oss.qualcomm.com>, Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 07/12] dt-bindings: clock: qcom: Add Seca graphics GX
 power domain controller
Message-ID: <20261222-smart-heron-of-feminism-d0efd7@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-7-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-7-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:09AM +0530, Taniya Das wrote:
> Add the compatible for the graphics GX power domain controller
> (GXCLKCTL) found on the Qualcomm Seca SoC. Seca is register
> compatible with the Kaanapali GX power domain controller, so document
> it under the shared binding.

I do not understand this reasoning of "shared binding". It absolutely
does not matter and we never asked to explain that in commit msg.

Best regards,
Krzysztof

