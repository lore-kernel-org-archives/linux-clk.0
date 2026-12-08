Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740811;
	b=H5WIE1w2SVMDVnvhJ3OUCTKVFyx2UYJ+KRhUK2otNzZ8gYwkWA1HPI2LxvOUUG4vtAbL
	 ezdA3nGEIy+WKrRJGf4KlF4Dfgulk3okztfx9sIyTN2xUkc6lCb761NTEXQcVGL5vyPqp
	 Y0JqzPvFWl1gNfmpe8oc/vNo4lCf44wwmiLR73dcB7tdjHFHXHRiexfjUWKxoVotcIqvN
	 nEmTtd2ipdaZab31EP+YjFsn8WNDoAjzD8byOMrfpf1ovpY/fdIlFjbv7ACVq1CA23RBn
	 kZJxbHD9mrDh97tn9XJoSpvyjmNqUgkcX8sCjC9U3t9RiYXuRHJb3M/VB+uR4/fXMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
	b=Q/20+zDWHj7X5WZ8oc0P4n89OeoV6ea9J62xv5islutxx3z2kkDwoFFZxYmlInc9mqL/
	 i4zduDWA9Objj41XWaRhohScSY9luuyafgaxnJSEDG/evGdXIPT2X1+hLHcyZ/23dmU7I
	 2o7SileiBBRfeKfVP3Z54XBrU3ikoigryJxSwvNkmBRbFmw5Wzjgs70cXvIqDi1qSVW9m
	 jnNI/Mcpcu1pW+tfFSKo0luCIMnYF3W3IwsQLCfFl/UNapN8vB9p1W6hDQ81cG08VV0WI
	 MU2UDkRFgcjnAKI+GVmONaXo2ME1juR7AxDKIUwtJUBKFSyBWXDy+A946MArWtyNx7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fSwXdIQA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382D3606A32D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 14:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fSwXdIQA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dee593f18so4547340f8f.3
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 06:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796740810; x=1797345610; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=fSwXdIQAtuVnELqmGk0sKogh/Q/VFkZrTEn0eT/rBKPy1hWRNlSo4nWx1Gb4tfy8X0
         6w02f4WPjm4I9uEDdtbrXEnGfS/BapQL0D5IoIgUQxRjMDNBTrCUSEudGu3TJYyn60Cd
         9fdWg5t8KuU0F0Bci2bjvPrP3eP5bwtdiRAf3ot6WoYIMv7BwpSXRayE1iNQbsQVSlgs
         OTC1pUw/2UHCkv2yFXGrVTQkboE0nxJF5Jz7OiEm2NXAL+nWaEgVJQVQutRBb2wkFXuP
         G+Z44ZRzioXeXy4YmyOlLUcffDFypys9bQmt1Lxusq7mCkLPt9xZ4G1TDP7QgtZwdcfi
         1i1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740810; x=1797345610;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=BrzDqH8CkkZCVnC9mhRK1mTnssNdJVc7MZx8Uc+LrSkUxhm5JFdGrVC/0YBmHJNtlJ
         go3R1X9t6jabg5gsNLrJFzviR3JTslzqUjY7urBXsqiMLHpscZBR3MKoa023xjuMLBkB
         zvzMslhO9GvFt5fDE9L+IP4+H6MiQVpEYhvgBQUFhMUiDpedUScGQedO++Fq3TCIBPRM
         L9Rmnx0Kyx0ibTnB/AE/z08DOgFHWuKxMQwQpZLeHHsaIvcFAiItWrAp+ovjNCPW0EQ2
         ETD7gzEHSIn+vfVE6PQjodggwe+vk2jRGPfrIQeG8CQe4TQBVmFoNuZPS56GA0vEcIS5
         z7Rw==
X-Forwarded-Encrypted: i=1; AL+hErGZa6kLsJvY7OOSi5rnZ1rEZec0qkkskKzlGREemTrCyFmBFpWy5ug6snRaCWZVdaR+T2/juqRfjzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcPyx/erkh100pborRvnqI6cHfFIHRQty8La2a3HODe/X3LHln
	/w8WPTUfzqUPaPe86DErill9PxsG51ypQ55/YmSQJdnkNUYVCXulECb1aM9f9Rlm6KI=
X-Gm-Gg: AZFdTZeTYiGzyBqJGU0mPWEer0fjk3ybvbAWn5TD3PN4IRdIULy4x7z5cDoTTbda9R3
	jK1tf3os/vt4RzSXwZotN/NkFhc5QrhgqVpy4GqVJcvtd9O2s+/GS1g5bXO8LFreSZJ9EIlXFs7
	ZsmB4907+WphRCnV5ByuKtIX6W30h8rcakvPsac400v2vRceZH+QGJMnYEW7E952skX0pXGyHep
	2XJLQ62y2HfMoyu6rf2utoAHL7p0Zpzy3g9Qt/17uYSx91Z0SCIKpSw6NoUTLnDvXv6r76UbGOw
	/TOX5xLjKTjLkbbBTNHpdXw7ZdyRg9Lbb01h7+Y4aquu42g274YhD8nfQWMC+VvbFjfea7X2NKN
	ezD+0BmhpjWhD4oWStjZfvO8JnNyyxKWmQWYVHP8TdnqBmDKoANzTxGVZ8VqbNgAMASlMTNxsUM
	p3gk07EOSBS7EvCYIygFYQuZU0jkD92A2owp/nRUk2og9d7O85OESXP5MNcThvV2ua47Uggy661
	lEODoju0WGeTGJzGYy7ys+0nBp57XumAvGitzmjGiMSTQcob/LYPxrjbsj9+ZahnXuMDGCAPduE
	3O4fOkDBDBPhCg0g3WVuwKYYdFSe2+wek+jU4JKaHWwvn/pS77SAMFi857JqyV/n/LBFxM3zbFO
	6fu6qowrBMtHv2sbeMfEuyoKQmXRC0uoSxUX9hLtXAw3TPDYIFBx24x72eTOWox62osGPWxMh8K
	SMF+2M
X-Received: by 2002:a05:6000:2b94:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4d1eb03039emr17267495f8f.35.1796740809578;
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm32681115f8f.51.2026.12.08.06.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:40:08 +0000
Message-Id: <DNFFGKACNXMY.1WNINM6YF719M@linaro.org>
Cc: "Tudor Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Peter Griffin"
 <peter.griffin@linaro.org>, "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: firmware: google,gs101-acpm-ipc:
 document Exynos850 compatible
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Sam Protsenko" <semen.protsenko@linaro.org>, "Sam Protsenko"
 <joe.skb7@gmail.com>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <20260929-exynos850-acpm-firmware-support-v3-1-473a69fc8a3d@linaro.org> <CAPLW+4m57BbhsuVaJb382af6b9Ek-raHoftEO9m8z62Z=DEzkQ@mail.gmail.com> <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>
In-Reply-To: <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>

(adding Sam <joe.skb7@gmail.com> to c/c)

On Wed Oct 7, 2026 at 1:27 AM BST, Sam Protsenko wrote:
> On Tue, Oct 6, 2026 at 6:47=E2=80=AFPM Sam Protsenko <semen.protsenko@lin=
aro.org> wrote:
>>
>> On Mon, Sep 28, 2026 at 9:11=E2=80=AFPM Alexey Klimov <alexey.klimov@lin=
aro.org> wrote:
>> >
>> > The Exynos850 SoC incorporates an APM co-processor. Communication with=
 this
>> > hardware block is done using the ACPM protocol, which handles IPC mess=
ages
>> > for clocks, power, thermal management and PMIC control. In this
>> > architecture, the ACPM firmware running on the APM acts as the central
>> > supervisor or arbiter for shared system resources, handling requests f=
rom
>> > clients or agents such as an OSPM. In this design, the OSPM is one of
>> > several clients or agents communicating with APM.
>> >
>> > Dedicated compatible string is required for the Exynos850 because
>> > its firmware utilizes a different initialisation data base offset
>> > (0x7000) compared to the existing GS101 implementation (0xa000).
>> >
>> > Additionally, the ACPM firmware implementation on Exynos850 does not c=
over
>> > all clock management operations (such as clock rate reads over ACPM IP=
C).
>> > To allow the OSPM to resolve rates for these ACPM clock IDs or sometim=
es
>> > called domains, add 'clocks' and 'clock-names' properties to reference=
 the
>> > underlying physical clocks.
>> >
>> > Add the "samsung,exynos850-acpm-ipc" compatible string, binding define=
s for
>> > Exynos850 ACPM clock IDs, clock property constraints, and disallow GS1=
01-
>> > specific PMIC child nodes for Exynos850.
>> >
>> > Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
>> > ---
>>
>> Reviewed-by: Sam Protsenko <semen.protsenko@linaro.org>
>>
> By the way, we discussed earlier the reason for ACPM clocks:
>
>     "PMIC might be controlled by different masters (cores), e.g. when
> Linux is asleep and doesn't control PMIC via CPU, audio co-processor
> can still be up playing audio, thus it needs to control PMIC via ACPM,
> which in turn means some clocks have to be controlled over ACPM, so
> that power supervisor (APM) can decide how to handle/arbiter those
> requests from different IP-cores."
>
> FWIW, I think it may be valuable to have this explanation added either
> in the bindings doc or in the commit message. Otherwise one might
> question why this whole ACPM thing is needed at all, as we already can
> control those clocks via the regular clock driver. It's just a
> thought, and can be done in a separate patch later.

Thanks. Yes, totally agree that it is worth mentioning.
I'll update it then.

Best regards,
Alexey
