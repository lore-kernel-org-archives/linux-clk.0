Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320922;
	b=ynA1DD+OJnr+9jMKAc4wQXWeOVJfpCjrlKZ+V4Qkhj+GHEBKVXuRWc9PRDdsnUdOZBHa
	 IeiRM/PaNTJSrAjrl07AD2CC8XwtYrvbQWJZjwZrDCew7pkVGtNcaOpQY5pkqKJK6Emxv
	 8YlucglaTxi4BjreNn60xTTsaNKtt8QAeSMNlVTNqaGUfLnnIFgaebFVFVSV/t5Eo3jPe
	 nFFVdAu5JhC0fIIcVvobWEgwBnCtGjPidBw7xfT+J5yikxAkXltV2yTjCjNLqyMKUcZ6l
	 nIASIICjvuhHSYgdQRaW9ClcQvnsUepN8y5NiPWCIflanS7I5Nk9YdNO4Z+E4KuGI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
	b=sgeyak5S04eoMVnc5XAb1UFUhjxQGcsCVQa7fDazXhgfEVEAMijEBzqB8NbEa7ValHAo
	 pT6nc1Id4wK57eiU6dA+arvlgTQN3s2zNZzkRLhM9dGppRwHpIPcDe00uoSrqLsUIaUw9
	 +nD5cE+ndFwwCoNgBnKL30FMoQHufCE63X93eGmNf+BXZP7xyXtuWZllwzY/ebXRcHxhg
	 v61RAeuTpOAw1kgk2HY0990MurFdIIJd238o4kQOX7BLubSOm9E01Sz2CpRTQQCiANQgD
	 VD9hZNHwlInsmA7nOL6pe/66A3V28A4OyNkZu+o09fJ6k15dNgCOLHXAABecKVJujjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="A/70PS3I";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4B9606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A/70PS3I
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso277287f8f.1
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 23:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797320920; x=1797925720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
        b=A/70PS3IrSQ5kwX6IUfrJmWPUBIYu7UdBL5svKzNV1qVRunZF8IQhdY5Xx5CQjZlnc
         Dy09TMuz5iFiFQdzjfkKLKNaiKkSUvRaj27S3/kaKaYLR5xwDySMLKcBKFmHGptM/xc2
         XRyVqri0e16sq70/f3efd3roL+BAd8b9nxEn9MmjEBv50md764lNSCW/9GkcaJuoJs6u
         +b5peTFFhoTVf7gtdZlijtVpXh51rNP6oXND3ZrS/2coa1Iv0KRnS2uuMhS/bLZRTZ5B
         tnTOEyfXJpmmoXNk8voCZ9iXgxLeAO5xLbXthvTj1yMDPM7TaEk5hpeykV3ENgWmawBs
         JB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320920; x=1797925720;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
        b=raStlaAKEPHJrF+auhq7DgSxvdznO3UK2xfRuHiRlKuSvk/RM01qobkswLjxyJ6sAL
         V4KqzHB+1i9pPq8owwMCCXK85bDJj15u817S5YaezXd20S2KOr7R6AstJI4elvGBPbwv
         GBkbDIOygJ/4+uTHfma8MwY58yyLX+sAw4HbVcro5K64TRRO+vnTfmcKDPlkqKa3Nks9
         XwPFIthxqTefW2qdd06afvp9jbwj8hKCjNSbvzHC9Mf3XyKHEQAbF+1W47P09LSBb0sU
         a7WRKfBEmtV76ZeF1AH1o0dH6mG/1GVw23aNlDd0Y7+1Z4UKWR5eMb2Hb3xxFcW4x7EM
         NxCw==
X-Forwarded-Encrypted: i=1; AL+hErFhO91yDoCaXG8AjQVJxyI0o8YKQW9vvL5x2VRlK0s3YqSjOeJwK/XTC1fbXv0T83deVLF+eu2OlhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/6WJx8zYsYAIfgpJeFiy0BTldLvAutkTJuyZhdzCZ43MqysA0
	PPGxn1ErJ4ICKBmHhKN3jQn0iVPgmlRaIQsjL8wdd9oxwgNC9TNzxpZSDZeUQKB7fVQ=
X-Gm-Gg: AZFdTZd5YkiUOd0C4ih7fi7bWBPObtUXgy5dX2jSvJF2GDWJ1b+JEhsQAj9aZbwfkdu
	+KpWIyvEibax+fikLG2Uz3zLYVMVsniMH+xUDPfGH6D7VMOhmSztpwrDh8aieKONvvSB+Nl9OSf
	TkoUD1yVNIWuot1WXZixq/jL3T/1ynre1Cgc8DNb2zfYWBPdRxtY1HWylA2XPhwTWFlIzKGnJy0
	JNtCo/dOCvtU6qhBm0sXIR7+xOU/NN0kb8NJ7Npgxp6P/RKJYCGkrsGKlZXJCTIJlLE/bkbIhZF
	asF/ihLKwcRbNx4x8Fj6tCMmYzHIJ9VXzKSmK0aRLw5xceiL+icutYZ2cEI1f6FrAYIULdfBe08
	uHv7R3PBTDyXvllz5ZI/+hWsnXdFJ3q7BRjW/DE/zoVNNYarKJ8auDUABH/bVPRUrWRo6F676R5
	WR1ehSJdWp2AUHQjoFaVXcc18s0lSNDShmPJLuHumjIBJ3wAHDeVa4rX3JcxdiiKLZXM7+tmg4K
	pajPpKVEsGqrdvVjNx75pjJmmCYUpT0P7qXONoo7yLvbmpQLK2ju7yiPeJTsjUv/CQ7BJpcxojm
	024N88ftxdathEQHe/CVbsfzh3oGpgK17wf+CdPc8n6G2dFXWPJ7eHPZasE2TZjavzJ6EPjMPGK
	tD/kavxiWM7nq0lNmpsfzeXqlb3KhSDfldYF0V2TxxwvWCw/VOvM=
X-Received: by 2002:a05:6000:4618:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4e9023f6f1amr2940549f8f.4.1797320919559;
        Mon, 14 Dec 2026 23:48:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:5524:ea29:a745:e19e? ([2a01:e0a:106d:1080:5524:ea29:a745:e19e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f582bsm1781835f8f.28.2026.12.14.23.48.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:48:39 -0800 (PST)
Message-ID: <9ad9e666-c4e2-4909-b6df-c65f48895ee9@linaro.org>
Date: Tue, 15 Dec 2026 08:48:38 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v5 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-1-02f2fde714b7@linaro.org>
 <20261215-accelerated-beautiful-nightingale-d1c59d@quoll>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261215-accelerated-beautiful-nightingale-d1c59d@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 05:54, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 06:44:57PM +0100, Neil Armstrong wrote:
>> +  compatible:
>> +    enum:
>> +      - qcom,sm8650-lpassaoncc
>> +      - qcom,sm8650-lpassaudiocc
>> +      - qcom,sm8650-lpasscorecc
>> +      - qcom,sm8650-lpasshm
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    minItems: 1
>> +    maxItems: 3
>> +
>> +  clock-names:
>> +    minItems: 1
>> +    items:
>> +      - const: bi_tcxo
>> +      - const: iface
>> +      - const: tx_mclk
>> +
>> +  power-domains:
>> +    maxItems: 1
>> +
>> +  required-opps:
>> +    maxItems: 1
>> +
>> +  '#clock-cells':
>> +    const: 1
>> +
>> +  '#power-domain-cells':
>> +    const: 1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - power-domains
>> +  - '#clock-cells'
> 
> Are you sure each device is a clock controller and needs clock-cells?
> Your commit msg suggests that but lack of headers for all devices
> suggests otherwise.


Exact lpasshw only exposes a GDSC, will fix that,

Neil

> 
> Best regards,
> Krzysztof

