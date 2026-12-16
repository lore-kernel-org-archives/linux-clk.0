Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415452;
	b=dc3Qotzxr3JKvtTlBloxSGQ4wtPUlo9ZycQCkZXtybaIYWKrTrIscFClR9xTd4SiKCUx
	 mEdc1RPCFd0ht0AF3HjKE4GpPaCDWk+dRZR8E1GVL1faTVVaurXlx5PVPruUx3oq0OAI0
	 PDC8/t2/dOv5DyZRDU3zHhEngww0DLIe9TcLQ4pi2Us6zEf7iqeObKxquDK4DkyES6PmH
	 sJA+EI2NXg4vtfUpbFbj7A0EcWaPS2+Iv5CFperdl18UmnA7Jk+7Q394+9AqKWQ5pBxOm
	 A6Euf/qksIBxEN+Ii1OiiQXifATeUHDfMSqZcPgg+0P/NSEjJqLl8/MFRxYjUgmw7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415452;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=URDDj+HJy65VodrbLR5tJBuc3s7iqDo18C4r4CGnWUc=;
	b=lcY+9E5X5IBH2E8Krut6FWnvUyIEXMmgFaySyBAoXo9yS8zs2VyZhmrcgWzrK+KX+vEJ
	 9+M9kK2I3o/cp3pdb7JtRRVFL4HrkGsDfrfDcATHQTURnuMGzzvoIiQ1h39ieGvRKzxfg
	 +7tVA6SA/pIGACSZA/hTW2oaHshfuXKPMiWFK5rDviuGsgyLTf8czi07JMfWFJTPa2dTa
	 CmQ9hFl6ogEtGkQtM0hiz+wrb1BsSYmkMI7ukx5TSqjBiNLzq2iId0CpnzSaT0lEIHDae
	 Ret4nYjeq4XHCJxNidheYMcsJW4AuRPGayyU82kpTPAvKNfcpFra7IRRbmtP70ZkVYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpi9OxyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F18606A31F;
	Wed, 16 Dec 2026 10:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpi9OxyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDF5B1F01562;
	Wed, 16 Dec 2026 10:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415451;
	bh=URDDj+HJy65VodrbLR5tJBuc3s7iqDo18C4r4CGnWUc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cpi9OxyMwMIbZtudpZIqwad+BkuyhS5fUkG0L64hD4+WmAcqxpWUe9h2lTalLfxxO
	 KnCrmQVTIuSjaT3gvGRHKBfc4zDXqHyKPUnGo+eXqFsnde/AocENGaYEfLAuzbrnv3
	 0iXXJ6ScKP3hZZFDEcc8Ysn2jQQd6wwSKOIzXcAEtabQYVwW3v4OQgutkZYtmsjMKL
	 d1HzuILsE4yMgRvpWmKZbuG7jy5aWoc4lAgkTj88FMKc/AN+ly22/MIISwloYcgFNI
	 Fnk77hBCAqLMPoV2Gu12DLEQp+eRGfVydB9znXrw0ch6024cK34ZnT9myLNtF8A1FE
	 y0Riou+1ZLomg==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/5] dt-bindings: clock: qcom: document the Camano
 Global Clock Controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-camano-clk-v1-1-46819cc1f5fb@inferno0230.in>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-1-46819cc1f5fb@inferno0230.in>
Date: Wed, 16 Dec 2026 11:04:08 +0100
Message-Id: <179741544840.18224.14653823492162456610.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 07:17 +0000, Aditya Choudhury wrote:
> Add bindings documentation for the Camano (e.g. SM7550) Global Clock
> Controller.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../devicetree/bindings/clock/qcom,camano-gcc.yaml |  70 +++++++
>  include/dt-bindings/clock/qcom,camano-gcc.h        | 222 +++++++++++++++++++++
>  2 files changed, 292 insertions(+)
> 

Please address Sashiko comments.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
