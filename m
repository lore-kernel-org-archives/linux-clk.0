Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905798;
	b=iQeJHbBkD4JYSd6e249KMNBVrhwxBilbZ3xO8NxMw15txpwiir5phlJTp7550dv1zIIn
	 qzpikXvwlpvRuLOptrn+U6PKyk9DaAV7JF8c73idvdr7V94NTlBzA9FtYKaK0SP3/uDFQ
	 sRaGZ/+kUfiCBE77jQMqH8hnVmvI/ljxvQBEQyKraddODuKTxRMxQFp1vfwIVqcC0ihOa
	 5nRuKRHm/yy8+gOKnfL98TjPS9q8QK3vAKByA9y8n+9Fz2SSNAB2LOPlbH8Axmsi5y92A
	 c2SAiFhoCE0pNmKumFLPgzGoRIXq7gn+V37XuCeY4230IwfEDcZb0Kr4YmFPWQcXFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905798;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	b=wZQG5KBT236GRvXqpgIXblaGDdzm0AD2hw7lduTt748Bwe43uuK7QCxtxpIU/LMoJtr+
	 gZNAJQ5dpoT6xI+41ZptbChJ9Q4xXsBSxQI5FDAjUQ/d6YXTyGPi+VzlDgBicMfCu0oBP
	 S1um7ZKFMG6cKzfwUqTK2QKVhJ4so2PzarmX4QGYICnfQfSaMUzWZ6z3Fi9XJ5Do4lwBc
	 zvTvrjKvMDvzFFR2cVtzOZOTuK9iCSffNYJBFo7ZjNt/K2Ml4hqlm/orOW95uJH1Rdcto
	 dQ447vhM0XhTgQSW4nnpywTL/Ct2kqc5kzC2OU3bDIOlzkbIr6r/4b/YgczmzokmgTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLtqAbp7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC66606A32D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLtqAbp7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EBBB1F00A1F
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905798;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CLtqAbp7HxSDLfMdQepW64xdtCf/xOO+uDbohRZkcFpzzk4fzxCgPDCELnnwBiL0d
	 tTR+xmppy7/yJtCTYQePwHH4yIKaZqjqgWSkoiPMKKyCjTcJADBoz5xZ0S75Po3ylz
	 R7RblrsduywVK5a5t52Hbfmf2tm5atuvDOxOFAitXBbx3J1tTUWinCO1g+SojfI5K/
	 ih/dKDijx2qSnNaZTFxfon3UzBJJpG5mYTTC6JDJ51lysOmsPKi+Z4MIn0XvPYEDSW
	 O+Xd2npgKPNVhNKIRDNUHvrm0xPqgjsmHozKj2Dq85t/5QJIcbrBoFWfdEJGFni2Ij
	 NzGMKKrXgS+eg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso6310721fa.3
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 04:29:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGMo3+PDgtQ2wpwmOVEDq50ocVAq0m4xSMACfi0vplzEEqKAZFkO4U3Ro18P/y7sao2AHiTqzcF1aQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiCNxOvhl5ImJMAJrvrxtzpXPTEKHLNrdUhj1ByjJV0E+pIEGq
	irpeGikZX75rDRi1PA7NQ+OZSM0joNOvsfv+Wx7nN8m5LGHLqul5QYQyS4ECne6yjgXezuS3ZU5
	FAJ4VBaSXXNAGa6Ml0RfyVjiGsfP37y8=
X-Received: by 2002:a05:6512:b9b:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c3b4bfc43cmr1637578e87.54.1796905796754; Thu, 10 Dec 2026
 04:29:56 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <179683320689.90236.9542022765678895560.b4-ty@b4> <20261209162359.GP12361@kernel.org>
In-Reply-To: <20261209162359.GP12361@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:29:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
X-Gm-Features: Aa3M54p4Uqhh2dzKSvITJuTwVkAf42dms_B7jy_1-flzKTjuoVCMa9EZoISAA4c
Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rafal Milecki <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:24=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> > Applied, thanks!
(...)
> Sent for build testing.  When all is clear, I'll send out the PR.

Thanks a lot Lee, really appreciated!

Yours,
Linus Walleij
