Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797366445;
	b=T0dbhZpQt8+7x1HAn3jEUveiPQZHmt18iZLXwHRcC4GWvs6RWf7aSfx4kAWGTxtBWwza
	 H9OuWmS0figaXLM2WTCBSb7ZDrooGLpa/nWue4NIeoJ97ajBE2Ydt3jLifWjQ5hCxdMaf
	 nJ4SDxKAAEuNJCZ+IEIiiyCurC/JFwEQRjCH7I7QcoZVtDqnQ7nOjixqQPX94N4iAOssg
	 p1nKO/wjO862SPyIE4Tsda4Uc3OBVauOVIRlVuaNFpyz0rvY0pE04hrUc4CiPTzMQxJDo
	 Ac6e8nxaxRb3Cl8kKGHybInriLz8e3ZR6kBk5DxkpPwNTj9bmVIeEoIJrfznq7cU0KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
	b=rH44O9Y71Z0iZ3B1E9SXgXOMtVzkqxb7b6bnz1pM0y31QwCTzgnOY6JX9CH60zMeS0M6
	 ho1t3Vb97ULUB5naIPegQoDO8AAmhyAZl2383KoJ4UcouS/O9CmbVUHMvfqV6AbPt2K6C
	 5/d5gYP5N2gCGHWk6kAvGBxNfPG/q1CP2hrnxP+xc+k7P1+xLkh9CrlCML2rbxG9zdj2p
	 8asRzf+7x+n+sZkZAONE1oaB7TzukB5NtGD04pZNbmVD+ucicuaM0M4CfokovEBUX9XZp
	 9GxzwZTzkfGtjUoZB2Pahhjxp/eSGkZmYEhx3/J3Hv0knkS2y81EITn6lo+T095e9Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLBjQ6eB;
	arc=fail smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BCF606A31F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 20:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLBjQ6eB
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4d7034a99a9so806937b6e.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:27:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366444; cv=none;
        d=google.com; s=arc-20260327;
        b=kxacOD0vDTFVWboRU1sgZh+S+QpR/2kIyo85PevqV2WqjFjHv6ZvLQ/tdr6It0tNPa
         9fGycAOsPTt9rIBw9h5mSUbfk3tHNeAR4geEJOZC15fkxPLW8/rE3+HYWV3zacuGGiGi
         FI8uTEemXj6LXZJiRligMd3m7GyfW1lHxiQ0xy3BvdlUooDXF6CNBWN6jYEe1WZdbSPX
         ZSrpzC00fFgSvq59XaMl8Ucz8rXAi2TEE10jKbaVWBEgUsDDaVzBiLl5FIIa95bzhmIe
         xZoPH9hPj6o0X8Q03+KRe8AcULzikjOVSb4stqD0COvKFtSQeE5I4Pyg0CPyPXQH5OKg
         LRzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        fh=CCgCyEKqglUd10sEGmtu+5HzOWph4mTzcCV9QDqdyvI=;
        b=FL7CIv+iuAhbVuNdGBMX3Eu5YHeobynqw5dfI2FlxDhTCJAipFeN0yx1IWKz1DIuxM
         xaPPI5ID0NiiBh0TTXYuiMeUDymPN3K6ZbenFTBi+e/Afb9StKGEtoid+XQBWFC8HbGC
         AqcQWCGd1GykL9QTPGt23ckMzrOra3wqbxzvJfQEA9gnfbIHWZIi3BuVAwUHGNCG4cz0
         F5wF/GxZGqsEja+/C4kpnF2H6m4GPTqzxEHQ4SoL3oK+jmXcyJUxkGsAqZMFCCPAAjmy
         00e6yoA826NQvFcu0v5rKRxvQAPFm7UOurLalrN4EIu4aPLrUmI4ei8x8GuGdIEphOxK
         mVeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366444; x=1797971244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        b=VLBjQ6eBjdm3m698p+l4D/FYCmx8JK0jaq+IgVSt419efZcajOFnn7Gm3kjjUD0YL7
         MPcwbBZWIBtbaVGg+HGEnovasBqR4OoTtuqcUJuLh82TEL+v797y0pKO8Aog4lcjhWKP
         zR61Iea9igI1QKSnFW2i2vQT1KEIJb5UZdaoO3rzMIKwD0rbcazT2boFfqf37Quodo3b
         rFhGoU6lQeTv+1OpBzdo1BPzBNvO+grqgyFLFJFn02Lz9pRuFhU+DOmyMUzv/9xXd21F
         fPlJUolUThhf7dHqThbwlab0K9FM/qCDtmxGThiGqMROO4yfY84D+oz8HvkqlHaG4Tet
         LYPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366444; x=1797971244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        b=k795rEMKVLsju77KxvHYaPiClOz80XDK91DjzGjjx9lXdfdcH2EZOreuwk8z7YhL+F
         VeVQRPdKqRsGRp169aYnvH10deFlhu1Tl6IHlcHkeIgeoxd2SF5D/szngkXqCw+rjjEd
         dofVpKzeQQ8cadPuHA2aYatA2ahg4EGOh3sPGUOrgGrztkN0doRscCZzkBifaGQWPcFx
         d2Dzy9Hqv1WW0wf2gqzznLBIo5Wyj77/+hw8wLGusxx8nHb/DoN9/em8tEznHvDTo2Cz
         tsgYmZebpI26k0u0XgwzvbRAyAnc4aafi1y2Vh6KIivKahmOWVAy9O8gudWtetgxdASt
         i7iQ==
X-Forwarded-Encrypted: i=1; AL+hErHJYlp8ZSoRGM2npCSwgjYo9v0JFLBz99JTprG5UPLi5jGJWfBRFgSJ5/HodjlbtogVC/oM4SjfDPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgp6K6JGP/iHE4daNtC2aT0cHpkdHDN4zOYyXjiBiqX1O6kUyd
	BGAzdkLvgk1e0y1IA6ZdTJrMDiR1bkTCB7dSsEJKjMWzBfGDH+EQusYm8o/GEchJjiv0D0wivtC
	jcOBLV6sp+gEfJMmxqz2cu5jVJeUPk8o=
X-Gm-Gg: AZFdTZdH95SgsIIk8CI4tSdwd6rxHGKfU3TvVzX7IqWD6scH+LlZbKlIE/SQey9EWap
	iQXPQyH7pP3CmjYd5beUv/cKRgcqEDVIHijJ7+ODJEW6B6K7bxqGJFwEAcVV7CBCM860Mx7/z3c
	j5ABs4oBDKR91/7hC3xtfgzKEBNLLWrXK1grtYp4Gs8r5Nv6/5ulDprXBMEiJTUd4qkSoZe+DNP
	yycqNVSABQwIAw4MvTEhTlo6gw762KHaDEiB/G1gumluZailHUkYkMX0YdJMYj+z+smHIiGmkSs
	oozkkRzih9d6Zm84RVLRc9ekifxKRBwuAVw85O/clgnOuaHX5B7n8MrSBTR/aC6A9hQCyjEHqzg
	Iie48E2wgqNHDgX+ehyNsJtLPDDsic04lewh362utaPlqbD0iqRX/gs9OPX+VDAF9+Qw7qMhZ
X-Received: by 2002:a05:6808:320c:b0:580:3763:b385 with SMTP id
 5614622812f47-581f2248550mr769529b6e.63.1797366443656; Tue, 15 Dec 2026
 12:27:23 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com> <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
In-Reply-To: <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Tue, 15 Dec 2026 15:27:11 -0500
X-Gm-Features: Aa3M54qXqiR9U4HnGtvCM-wzCNmTrkQrLm2HcBvpEz51qsI3VpQExQGvgXsrYAw
Message-ID: <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Parallel message send using SBI MPXY
To: Anup Patel <anup@brainfault.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	Anup Patel <anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 8:16=E2=80=AFAM Anup Patel <anup@brainfault.org> wr=
ote:
>
> Hi Jassi,
>
> On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Anup Patel <anup.patel@oss.qualcom=
m.com> wrote:
> >
> > This series primarily extends mailbox framework and SBI MPXY mailbox
> > driver to allow sending messages in-parallel from multiple CPUs. It
> > also serves as perparatory series for the upcoming RISC-V ACPI EINJ
> > support and RISC-V TEE support.
> >
> > These patches can also be found in the riscv_mpxy_imp_v3 branch at:
> > https://github.com/avpatel/linux.git
> >
> > Changes since v2:
> >  - Rebase on Linux-7.4-rc5
> >  - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
> >    sbi_mpxy_send_message_without_resp() for PATCH1
> >  - Dropped last paragraph in Documentation/driver-api/mailbox.rst
> >    added by PATCH4 since it was citing a non-existent source file.
> >
> > Changes since v1:
> >  - Rebase on Linux-7.4-rc2
> >  - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisition
> >    with a new patch to Use irqsave to prevent interrupt when accessing
> >    MPXY shared memory
> >  - Adopt Jassi's implementation of mbox_send_message_sync() from:
> >    https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.gi=
t/log/?h=3Djsb/rfc-synch-xfer
> >
> > Anup Patel (2):
> >   RISC-V: Move common MPXY helper routines to arch/riscv
> >   RISC-V: Prevent interrupt when accessing MPXY shared memory
> >
> > Jassi Brar (3):
> >   mailbox: add direct synchronous transmit API
> >   mailbox: document direct synchronous transmit
> >   mailbox: convert RISC-V SBI MPXY to direct transmit
> >
> >  Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++-
> >  arch/riscv/include/asm/sbi.h                  |  86 +++-
> >  arch/riscv/kernel/Makefile                    |   2 +-
> >  arch/riscv/kernel/sbi_mpxy.c                  | 344 +++++++++++++++
> >  drivers/clk/clk-rpmi.c                        |   3 -
> >  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
> >  drivers/mailbox/mailbox.c                     | 144 +++++-
> >  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++---------------
> >  .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
> >  include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
> >  include/linux/mailbox_client.h                |   9 +-
> >  include/linux/mailbox_controller.h            |  38 ++
> >  12 files changed, 1006 insertions(+), 404 deletions(-)
> >  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
> >
>
> Can this series be considered for Linux-7.5 ?
>
I will pick p3 and p4, while the p5 goes via risc-v.  ok?

Regards
Jassi
