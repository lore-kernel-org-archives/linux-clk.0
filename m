Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=FQsZc2kUeDnpb2ELzIQWVUSKMY/gvcR1XHlcuaiFhraAeZxSeaBm7Z1FwpSpMAxo+Bq1
	 mLvNiTdPM8dqNiTiElzi/dYgij4iOV492QgDya93avVHjmKnBytvHtS5WFRsoFf/W//NL
	 9dooeqtfBmatslMh5aNDo9i3YGbtLX1IRauFlJ3lYfAPGm2hhgPI73z5dD67sqoIlP3S0
	 rZu59ez5Fn7ByQN+gDh8B/6YT3EDsZgfTVoF2MK3qkRWYMLNHqAsOmrDtJnEVTacdgAGQ
	 qsCiHMmJ7lq+paSTMfTAmtkle+Hn4I99DOWr33Vo5nihANJHcku+BEiY1YISvBVEbmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rJZVnOlzg2NQkH7aG7HjOOrQbYPTm1TkEEkTd9pnE3A=;
	b=0wAH8+gyvTB31q4PNpXzzcD/5FR+RKAtilqNWz3KTqjfj+mE27nQQjyhq1eaY+uVVPOw
	 1N7K3nsrIXRA+A8l66DzlZ7+iA0SefbecPpkv8GKfAfCCPB04bDM2Ii6PYYwRlp9J9yXp
	 CRae4CC/a09+S/+YNHkyeXQ5AcewRKJd+jaDqkNORQ7sVeq+sX9fYXazWV6oaxzoFFGDH
	 c3oXk/I06yR743kocDnPlZzBCY+3yXdpqdc+Xh3gMlHFyxrfh9nHP5OwJQFo10ji3pEhC
	 X0Fp14ewBSJlUeRMzVYY70V2pK9v1SHofb8K0vttzJwoVPbqFiPuuNZZjJkpjgiAkTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS9HnHCr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64160606A337;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS9HnHCr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB5E1F000DB;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=rJZVnOlzg2NQkH7aG7HjOOrQbYPTm1TkEEkTd9pnE3A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IS9HnHCrJ5bA+8E5+RBZpDprIW8OJFlSwjzjFAdonSpaJLZiYFKYWs/wIr3xAUBkP
	 r3Gw5QSw5qcF+1hw7jg2x1qKDsd5TiiLBD+0ej7WC5AtuJ/yTTAhAIHgE4vI6BxuqS
	 NT8x2T+25kXlMwQ8kiLPNh6s8V+dnWM7xffEF1ZefBHg2/p4szxQ8Ixk+7YFptNspX
	 m+Gr1JM9w4QDkvwL+nJe/DtfL7HqoVSjyUpUIFXdm+hCZGvLoC7q5iXwQ7qUsgnehI
	 UacsPSvZ7IseIIC2Injnv2dnMS8GqKDMTZGpEhUxbYdg6U7l3qdAipUSTCrrGrbHDW
	 JvtLAyj+9Gr3Q==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Imran Shaik <imran.shaik@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH 05/12] dt-bindings: clock: qcom: Add Seca graphics clock
 controller
Message-ID: <20261222-snobbish-screeching-chowchow-ff4f32@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-5-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-5-9ecfc2684fc9@oss.qualcomm.com>


On Thu, 17 Dec 2026 09:26:07 +0530, Taniya Das wrote:
> Add the compatible for the graphics clock controller found on the
> Qualcomm Seca SoC. Seca shares the clock topology of the Glymur
> graphics clock controller and reuses its clock-ID bindings, differing
> only in the PLL type and the RCG frequency plans, so document it under
> the shared Qualcomm graphics clock controller binding.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




