Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832063;
	b=3kE8+5O/UCZsItEatfWeJZbGNPZuZSkvAAcEjNKT1L4gCOouLdHQc7nwdZFAP/2JZd3y
	 05kE5e7RLTKv7BYp8qTZ25fVJjhWvpwj6XVEZxyC7F59Y6b0g4ermFmIg7sKcW1JjHY4z
	 d1xefdjzwuV/1jrn393Up2qTrOOVClOdzpnkgJOIkWd5hI4ZAUJvTZS/IUHPIMu7wZoXU
	 2PzFHGesNt7I9TNXv0h/C6P4ANXi2MRuvEymPNDZMOXgUFNFLO2KFQkPxjoF0C2bGIoNd
	 gap3+uUSaAHGfEiPtp0PwVGa7KXxHbi4R7zkpZtaMks5N7cuXRKsJVlf88l2QzJXYUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832063;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=SadzAuKsdQCVNHSpjJdNbH7xEA43OrwQmuDnLE9qcJ0=;
	b=JBmxbxEZ83JS8g39Pu/9+nebP/BI0Jgc9s5kInv8rIYpvCU3PLFSTShV6RmZfN+jPH9I
	 M424Th+IhOq1VCLwj42BvX3qbPhl4QAAcFTieLBk5qByvsngvAgN9geg8wlQN9qbzPvkK
	 mEjwe5sCvfe3iX2MRxfSfeIQkqL2oGM7ko5PMIqN/HSxkjMQdeA8QGVUHTP/2PdUC+Ltb
	 m5lHaUyhkriEgbosed5KF1oLzGiLZ4m5gexlZfr2fT0skZCuoxAPiNI/veU0a4zlcmq44
	 +p3VLh9H3pRYCXcvHtLiq4W1yew99ZgiNh2QhWnd4f8RfzLWb6h4l7OW907l2B5Nrbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eFVp2F10;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F53606A33A;
	Wed,  9 Dec 2026 16:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F53606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eFVp2F10
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 864F720013F;
	Wed, 09 Dec 2026 17:00:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796832056;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SadzAuKsdQCVNHSpjJdNbH7xEA43OrwQmuDnLE9qcJ0=;
	b=eFVp2F10yJqbwJn0Wf2uyzGu3IV48nwHwhZ/2jY+vqyEwhr8BbihJIF4LN8t7rnfdLRjIe
	L1T86bMWV7dN5Qq+kprjxZbIcKCSFx7taHJDLUBXLVRcyCifvIghZv3osNp3aiXpEfk6M8
	8vfCGwHKbPZsFbvnkKTsBw37Sxel20ObM847D+rJUtrjNRLDBRFyxoeD2bV2OlmDkwJSKc
	NdVVCYn0VqgePzQkuPuHWCKrt84k0KpYB1qOF8mfds9FW565Bns3kTjEhgcgk/eFae1WDW
	MfYhY453ibGLYe2mlfOYyhq5k5UNst9YvAFJzw0CkZ1CN16rBHzHDu43NZxJMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796832056;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SadzAuKsdQCVNHSpjJdNbH7xEA43OrwQmuDnLE9qcJ0=;
	b=IYRLLXpPGgytsabs9BGFdn4CdM++0eAPxoz2v86sdnwyEhqWSKtROOEVlvmYd9vVoqJDRY
	Wfd2YMSpdwt9o2wPsSOMzqEwhkg5cP9yJY77eHVe4+Dq3bYua3bmGPk261fS/Sn23Ewrl8
	V6rKEgvbxMthLx1KX32IRP4kY5YOVqxiO105dQxAC3kJ6CSL8cJhNS7VgN/gzIwWtbGcYQ
	79vnYJ1YqxWihU/E0t6BGG+pUIs0IU7BwTbGx8+CQOOS5JONoyrvnauCQyByyJ/stSm3P6
	SwV1YCKYOHRKPFPQCIRcj85N35kaJqfFOwrAySv6boN/LiHwho2LcN4O37GuVQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796832056; a=rsa-sha256;
	cv=none;
	b=OS499fEz1wTT5BjcEWFLueZ3l+RtIGu5m3A9xpV62oTVlisGu3F1cC7Ozt6mqTGvFlRtmU
	2NyUzvGooxilbS98BFR9GTdeJznOe8SMAmZ8kHXlzwZAmhnsFHe0TeOuF6quE6y39apan8
	QARtwKD5wbRoKj581ffN0EACXcqFQnX1bbaqomk93y9wq3PIeZxwHK3qjvBw3Wvsp8XCUn
	uAofB7uRV+H2xdr926wmk1s3CiOwwSQv8Exk0imEiLHAXkHrrYK9yEB0NlZKFfXYZcosJr
	KfFoKKGlNsVakzpSY/SpnhcjCFM2tit6HPnoeQR1iap5Snu/hVqq20rRgOPuww==
Message-ID: <a86a83dcbec7bdd19e857f37fd8a2d63671874df.camel@pengutronix.de>
Subject: Re: [PATCH v1 0/2] Add System-1 CRG for JHB100 SoC
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jerome Brunet <jbrunet@baylibre.com>, Changhuang Liang
	 <changhuang.liang@starfivetech.com>
Cc: Brian Masney <bmasney@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>,  Stephen Boyd <sboyd@kernel.org>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 17:00:56 +0100
In-Reply-To: <179683127420.3916230.14933553013049223961.b4-review@b4>
References: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
	 <179683127420.3916230.14933553013049223961.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mi, 2026-12-09 at 16:47 +0100, Jerome Brunet wrote:
> > The JHB100 SoC includes CRG (Clock and Reset Generator) for multiple
> > subsystems:
> >=20
> > The JHB100 SoC is divided into multiple subsystems, and basically
> > each subsystem includes a CRG(Clock and Reset Generator):
> > =C2=A0- sys0crg/sys1crg/sys2crg/
> > =C2=A0- per0crg/per1crg/per2crg/per3crg/
> > =C2=A0- voutcrg
> > =C2=A0- vcecrg
> > =C2=A0- gpu0crg/gpu1crg
> > =C2=A0- cpucrg
> > =C2=A0- usbcrg
> > =C2=A0- host0crg/host1crg
> > =C2=A0- pcierpcrg
> > =C2=A0- husb0crg/husb1crg
> > =C2=A0- husbcmncrg
> > =C2=A0- husbd0crg/husbd1crg
> > =C2=A0- npucrg
> >=20
> > [1]: https://lore.kernel.org/all/20261008123338.11081-1-changhuang.lian=
g@starfivetech.com/
> >=20
> > This is a split of the previously sent large series [1].
>=20
> Ideally, keep the version numbering going next time. It is a lot easier t=
o follow
>=20
> > The original series had too many patches, and there was a lot of
> > similar logic among the patches. To reduce the burden of repeating
> > similar comments and reviews, the original series of patches was
> > split up and a new series was established.
> >=20
> > This series is based on the clk-next branch.
> >=20
> > Changes since previous submission:
> > - Change RESET_STARFIVE_JHB100 from select to imply.
> > - Describe each clock parent with a struct jh71x0_parent_data. The cloc=
k
> > =C2=A0=C2=A0table is now made of struct jh71x0_crg_clk_data entries, fi=
lled with
> > =C2=A0=C2=A0JH71X0_EXT_PARENT() and JH71X0_INT_PARENT().
> > - Drop the ext_clk/num_ext_clk members of struct jh71x0_crg_domain_info=
.
> > - Drop the CLK_IS_CRITICAL and CLK_IGNORE_UNUSED flags.
> > - Index the reset map by reset ID and drop .discontiguous.
> >=20
> > Changhuang Liang (2):
> > =C2=A0=C2=A0clk: starfive: Add JHB100 System-1 clock generator driver
> > =C2=A0=C2=A0reset: starfive: jhb100: Add System-1 reset controller supp=
ort
>=20
> Nitpick: reset should come first since the clock driver instanciate it.
>=20
> Does the reset part depends things we merged through clk in this cycle ?
> - If no, I can apply the reset change now, and leave the reset to Philipp
> - If yes, then the reset will have to go through clk too and
> =C2=A0=C2=A0I'll wait for Philipp's Ack on this change.

It's yes, this depends on d856a10191b8 ("reset: starfive: Add StarFive
JHB100 System-0 reset driver").

regards
Philipp
