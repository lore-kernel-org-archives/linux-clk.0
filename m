Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810063;
	b=Qnjw0a2D+E4TNRbtAlTmFMpx02vSnOhHrZkhTslydxYI10Z0Oo7qDUzkUlg0OLHAu5k4
	 KWk55rpQ6lQCoEOP2CNeTx8UHgwGDyETvo2bH3gP/hbuC6SM9FAuw1pRfuZQ6qb/S5j6P
	 bE7rDuDaFxNVTn3OeMFPTMEUuPAZlkMruBpDAO+830Metae3HsbqEUWO8iGOJ7Yi+jSRj
	 e55IHOS4ie35cJ6jpp0VD4tGLsrlS0IailNmkmnjcCz5L1d3PzmcbBCqwxDAQmk9R7W1D
	 QrumLp8aNPt3fmWAT/mYofF4iPJDemMwhBYepheCve6kiE0Fa9m9K7mvfOxmXKFUe7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810063;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=RPip6SgEX9r9yKcpxRpmc6ynPz82fC3UDtIB2B+a4Pg8KQ/PZgbX8nHwA1PQ7x1+3K9v
	 DfnL2gyAxshq6XvncUceJToH1BvNGR5vTXm6YHj0xqkQZ3UEawQhK1+Dt7rX1OxM4M8KS
	 Uirb6Wwk7xvvq0PE66mMz3po0KmkI0xgsJqFuEmBlGWWul0rD1CBhegVGpGJm1Es456/+
	 JnF7Mbc6jTO23UhN3CRa5sw9heZ5lt3bxDKkfpXTjThA3pqyY78tnv2HTTpG2PERhWujP
	 SHDmDfxFOtF2FNKf9KZ2IoLhohpA2HktoQ7BSdu6SQtHiV8R/CnB5jjSOmiO/18vsSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=AvNYh5uM;
	arc=none smtp.remote-ip=54.240.8.53
Received: from a8-53.smtp-out.amazonses.com (a8-53.smtp-out.amazonses.com [54.240.8.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B683606A31D
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 09:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B683606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=AvNYh5uM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810062;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=AvNYh5uMseHL+LCj1HptiRG1xgU3hn4JP0O3TEjnYeDTi6ygYjHZVOP0YpW1Ha5s
	/NZ6vX/DZe0GzkWYsQ45CBMuzbeFdjWcnsujZ0l+QiPkOp22dEZ2fNOOG2didHjGtPD
	aY+jHCAk9/t9lN5WvgJpgEqMWALDOL8oZ8ysPBUk=
From: Customer Billing <support@mslogicmx.net>
To: linux-clk@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8B?=
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a39ba4f-c7a3eb05-c560-46be-b9d3-880cb6641a29-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:54:22 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.53

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
