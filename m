Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808785;
	b=ctSwLdPcMihdJQRz1QwOsKz1OD6SDtzDSTuejOlT1KLKZWYY1qYb99iDodKREDFZAcsR
	 1JYGedNrVPHWES7oDnatanpHJq2wq2Oiba3kk1benmGdqrgoQpp3HRhKsjfIU64rkSGLK
	 QlCVMXYRX2wAdabhNulBIkNgAmIJcL+BT4K2FTmL94BWGGt7wRehjC4qYEb+BLGk6MtcT
	 aoBGdYRuEU8gEqk0DcRv72xda6P2EkpQ/R1liH+XCe6/QqK31S4puzOeHRwDlp9va9nks
	 00HNKJV2UhoS7sV5LY/jvL3lJbMduBvK+CPcfuhRt2n+R01TAnKDZst1Mdv/dd94L6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fPUgGHyA/CqKm5k/qz4uCLsSe2/I3oSRsdBrA9IjHA4=;
	b=02RHo9MfEsIM36xO0clLy9HB+V/ZGr/0znBKmutkEizEDHkpDRfgre+JTN1G9XWWGvng
	 /EiTXOjQYTPH3lozWnS3ccjtVlxde44DqXxjwurifEKUysS9GAOz7mFf0LH18Ec6raY5o
	 zNYnKLb6FYHbbO7nwDVD6XjkYjDx03uRUKk0zoYelmNBiMEWz088lctzu8XMs9oMxof1l
	 RR2YF+OwwBFcrZhYNEMHDYieTEr0qJU/nC9CQ6oP+Wobrp5JJqMoZCBtn6n18Ym7OMOcE
	 sY9mwYWG+7cZb3fB9c0aqJ1EShNWYMG6Da8tDJWAmOfw/SaLliJMKbCLSLo3PuUOC2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNnssb3O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007FA606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 23:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNnssb3O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7321F000DA;
	Sun, 20 Dec 2026 23:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808784;
	bh=fPUgGHyA/CqKm5k/qz4uCLsSe2/I3oSRsdBrA9IjHA4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NNnssb3O17Wi4hZUzsMB3bxJhMsMGks/IKSrpLEuo+7ddbSrkxQu9eL81PVtUDSyY
	 RU5e92vJDNnUHzbSPKd+uhrX1FrJk5VFG0aiUvjfn1ly4wlv/gBWIRsh4nlaR6PDkF
	 +7zS0v7fTFDwN2KIDL9lo0s4yUd2v/Ffc3qFbRFgs+4ViGRVOlDsOYuPeJgTFq8OcT
	 5nbPpLFQ1Em5FEB7PktdCPnPEUDEaJYkMxVJY/u9+iyG0aUYfYQtabZPwA3CWXaZTT
	 RJ9RUEceWgjT5qxOpCyKSdwvhUl1Z3beb2WwAYWmzs80nslIwcLplF7wg2jXetr7mH
	 19eThTOzzKc8w==
Message-ID: <sashiko-outbox-280710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] clk: mvebu: size the CPU clock provider by the
 possible CPUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261220225839.275525-3-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
 <20261220225839.275525-3-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 23:19:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mvebu: unused MAX_CPU macro left in clk-cpu.c
--

commit f12f364a9008b7dbbc8e624acaed4711ef5239e5
Author: Rosen Penev <rosenp@gmail.com>

clk: mvebu: size the CPU clock provider by the possible CPUs

This commit sets clk_data.clk_num to ncpus instead of MAX_CPU in
of_cpu_clk_setup() so the registered clock provider matches the number of
possible CPUs.

> diff --git a/drivers/clk/mvebu/clk-cpu.c b/drivers/clk/mvebu/clk-cpu.c
> index a7646a25726b6..57e3768053d60 100644
> --- a/drivers/clk/mvebu/clk-cpu.c
> +++ b/drivers/clk/mvebu/clk-cpu.c
> @@ -220,7 +220,7 @@ static void __init of_cpu_clk_setup(struct device_nod=
e *node)
>  			goto bail_out;
>  		clks[cpu] =3D clk;
>  	}
> -	clk_data.clk_num =3D MAX_CPU;
> +	clk_data.clk_num =3D ncpus;

[Severity: Low]
Does this leave MAX_CPU unused in drivers/clk/mvebu/clk-cpu.c?  This was its
only remaining reference, so the macro definition can be removed as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220225839.2755=
25-1-rosenp@gmail.com?part=3D2
