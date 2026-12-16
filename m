Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797399898;
	b=rcYGoboBsZFOec6H4PABFbvIN9B+GhbsQT4Y9NY2pb6ZL2ZG/43lRpKC/bMQVi7Kt+Sw
	 7RgSU1QuzGSWxyx8BU/TPZjXNnnIJXhKh0TPoCqoa8tNiAn9sIEIzKThiH4+Q/4wL5Uuv
	 RfXia6KZyE8KGZee3t65y6RerlUEPdRSOqrmBEOS/1NeRMgx+vHPTwxcrzi91jRDvPU9i
	 +k0jqZkviN2ZartXOkwTGCj2YzAcYk5LJC4vorqHAPc+vOxVK8KJzBHGkfTLiJsxGkO7m
	 SJ5SH2TlndrFZCa/MYid2Uw4U6+U9/DUqCW3DNxJutG5snn3LXyjbgmA44ZloFXhm0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
	b=Np2fPQbovZNbc70/vZ05rPOFrcisc7qC0yRNSYSEeR1dOLfDQ9GkQf3gFLMpxz4x9vHK
	 zkKGJzeVE+eWQHVVuApimSa12DPIkv4UDWVPDk7Pq2QxEp4kKLkIuCdjtnfi4I6pKx9oU
	 UlBsAGKqVhD23WMws4ftcicxiFazeKpIfpQtAKFbyqZr5vnOQ2/Zqo+4PT4rOYlwzt0yF
	 dczxOKK0/E0jooybkBUS3pwpytQtWwLiqemReMDfb2DKlw4+WUX6NzJPwgUmnSW3oIZmp
	 a6ozz7aTBfx9Rz9th0ZT30Vc61lZRkL1lJOf0dnUGJnTMS92AcyeFO9QC+H4siPTKvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=nnIfQWhs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4DF606A326
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 05:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4DF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=nnIfQWhs
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd84544573so10995665e9.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 21:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797399897; cv=none;
        d=google.com; s=arc-20260327;
        b=HCs0tDDF+FRBOqNv0lAj5pPCeBFerrcuC5mbB6ubiHNuuWWD/txkk39ge6ZenPjxFB
         WWOtMQqVPxxtn6vPtFv2jer8WW/HqTbrfgA8rAuITw4vnd0kvkCA6rpZwTuDc7/RcG1G
         a6PQ+2Fcg7eg7VzdARXj++r0ivj/jSQeYNEfMUUymiXvUddzAlZQbGGTw9jMkoJ9WNkh
         Z6pY0HEVx+i5PONv24FuVxFKoiNcDzOnd2WTSGw5PmQLkwdU+SnUKoK+NiGPnJDbMB6p
         H+q/FKULnrhzEoaBZS3q0oGUT3ENwYNRYmmFT/F36wsL92MTNAFzOEOXBEu0dEnti4kf
         GSCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        fh=fqzWVOodQ4MGbtRYt341l/rHTpJG7Z9p+Pi+lqlB+xU=;
        b=nmbq9ZRzupRP5bx++4mHsGR4KjZoUyx0vXZz53+Z7v3U9OmemwN9pmUBaDFp+2z2j7
         oF7sl2fPDx1lw4LZu178TTKIA5Sy12/OirPaI+Nqx/9ley9LuroBKyPkU00QBXlY3IiZ
         2SErZj4LD6pxpenseZGiJobpLBj02g89Vx5ORvXQ8yQToAex6BMiLUdAkc3PtEPmzq9R
         yga7Q9TXfqDNMh06vBNYULwkhH0oUv0mpBB2zOeNUz7aZPl6f7s8a1uV7bTvs6IZThTv
         svb1SwGgMi3SOVzjG5vO9wkH85oHyo4l9HUHF8T2Gk0ZqqRuDlrkyWlqmqlPfb2oH0JQ
         j7UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797399897; x=1798004697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        b=nnIfQWhse6KDPwdQtYaAIzJup3srN3OHNij7iNTEQccOyHsDLLDJb7TDITm8OdJnCR
         HtUILS/CAxwvhqn2wXhzGQ8YWNZgIySJX1fkJV3ag1IHRlS+47+5U9bwZt2x4k80pUoN
         qe/8cv+xNtuowNaCYrQj+O7TO0xSlMpmRW8kwu+LFpmT8iZJ7+G0YmiI7cTSkdVNk8q1
         HjzbjqZY/QADDvtE4UBwPltyV3L9Nax/AhWVjuRnNQLgIO69YtYAefd4P8ua1EJV/tTG
         MnDWae1cS9bisCfW1ErOkESUHhedJjhjN5G/vmnCrCmUz2tRjIDe9tbetE13XyLcu8J2
         dsEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399897; x=1798004697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        b=Ggs6WtlGASb5wgqRI2gslLFihxlh8d10ZhOoUabaT1Xw/watP1MISmtD595cGn8L7l
         iKQVBEIOj+k8dUsoyEWUnSV0GhcvQCFRgtEJREkBqEtCO9XHQfK5gKYlJiSmiBRoPVdd
         PRWQY+fpWsdKRQpR00L4PPg3EuW/9zb7WkPENVoJCbtqKO4Mom9yN4Erx8dIzzV7IjxW
         /6J6U5cqtyHijsmuWGGuPpdQuwuQdhcwkA9Xay1FdO9sBiENHly1YZKPbuFszi7yLakK
         /Nm3i3iAyf1dlvj+KZZNb9kQoVPe2focLczXS+9SqcLZsHRICGYmXe8bJj16AgSWjtbB
         O07A==
X-Forwarded-Encrypted: i=1; AL+hErFtQCiG9m6U97I2geYHTm4B1gsSvJx3cyoTfnGLQmaqm0OfpScZQckr/K8Xbliy7EJohWJDygsUows=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTtIAvP3Tjbr2LGttDOknFTHK7tMYkhavBmPqyi7VErI2jFjpu
	TjjzCINUOU8WARgC790twUG69C3274dfrnI3B5XE5MV0tq0Ds6ctmaIS2mynqqm8ree5GnEBZiC
	dhv5xNvM9HPGVk0oRNydfmFDXJXzjmtzFwVmzQRyxZw==
X-Gm-Gg: AZFdTZfhpHpXGLu48SI6nvx6+JfAfdUSL8EwTAq/YuGUhzuqdZYcofXG8xim0L9T/Mz
	mNqeBnQZYB+YllyvAPAi5ss3bQjzznYipqgaSE1g2oGuEFY7BqjuuJD83N3KNKOh51S1o8PTiCO
	alpPV7co12RL9Z02MXaOvaOukOZSZnFr9X18KQuTgf9AiyydkSruPxkYrJaDd2s0TEL1uM5k8tE
	PWTDlz63WQ0xG4k4nnHmcSjDFcz/3RmmVGox/bRcnzoIrVm4rrFNN+5Nn2b0P/WlrXfmgxPwq/3
	drodrrNmzGzRW/iIQ9Zu2Xl4B2MIHGkap+Z6jk6etrQTdwiX9rnJuy7/6g5kAouICybOH/scuDT
	puOp2p7nKec4K6eGtT8uuMPfhoUv3UAZ9MhhCCjdLh6RmjA3i/752qn6Qwd3WWIIAUbFELF1mPM
	4AJr1BnazetlliORYg//L00ru3joifzzUHlprkWaxh0N5/gi9xyIclXGBT2w/PfAGhuszuuOLl1
	rD7
X-Received: by 2002:a05:600c:3496:b0:4bc:1347:f92d with SMTP id
 5b1f17b1804b1-4bd92d0cb95mr24018955e9.8.1797399896605; Tue, 15 Dec 2026
 21:44:56 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com> <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
In-Reply-To: <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 11:14:45 +0530
X-Gm-Features: Aa3M54pEqR_TpYlNenSmnrexVzgjQ4HU0XFBEG0reGhbdk303HT_Doe8VoGKbhc
Message-ID: <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Parallel message send using SBI MPXY
To: Jassi Brar <jassisinghbrar@gmail.com>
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

Hi Jassi,

On Wed, Dec 16, 2026 at 1:57=E2=80=AFAM Jassi Brar <jassisinghbrar@gmail.co=
m> wrote:
>
> On Tue, Dec 15, 2026 at 8:16=E2=80=AFAM Anup Patel <anup@brainfault.org> =
wrote:
> >
> > Hi Jassi,
> >
> > On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Anup Patel <anup.patel@oss.qualc=
omm.com> wrote:
> > >
> > > This series primarily extends mailbox framework and SBI MPXY mailbox
> > > driver to allow sending messages in-parallel from multiple CPUs. It
> > > also serves as perparatory series for the upcoming RISC-V ACPI EINJ
> > > support and RISC-V TEE support.
> > >
> > > These patches can also be found in the riscv_mpxy_imp_v3 branch at:
> > > https://github.com/avpatel/linux.git
> > >
> > > Changes since v2:
> > >  - Rebase on Linux-7.4-rc5
> > >  - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
> > >    sbi_mpxy_send_message_without_resp() for PATCH1
> > >  - Dropped last paragraph in Documentation/driver-api/mailbox.rst
> > >    added by PATCH4 since it was citing a non-existent source file.
> > >
> > > Changes since v1:
> > >  - Rebase on Linux-7.4-rc2
> > >  - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisiti=
on
> > >    with a new patch to Use irqsave to prevent interrupt when accessin=
g
> > >    MPXY shared memory
> > >  - Adopt Jassi's implementation of mbox_send_message_sync() from:
> > >    https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.=
git/log/?h=3Djsb/rfc-synch-xfer
> > >
> > > Anup Patel (2):
> > >   RISC-V: Move common MPXY helper routines to arch/riscv
> > >   RISC-V: Prevent interrupt when accessing MPXY shared memory
> > >
> > > Jassi Brar (3):
> > >   mailbox: add direct synchronous transmit API
> > >   mailbox: document direct synchronous transmit
> > >   mailbox: convert RISC-V SBI MPXY to direct transmit
> > >
> > >  Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++-
> > >  arch/riscv/include/asm/sbi.h                  |  86 +++-
> > >  arch/riscv/kernel/Makefile                    |   2 +-
> > >  arch/riscv/kernel/sbi_mpxy.c                  | 344 +++++++++++++++
> > >  drivers/clk/clk-rpmi.c                        |   3 -
> > >  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
> > >  drivers/mailbox/mailbox.c                     | 144 +++++-
> > >  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++-------------=
--
> > >  .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
> > >  include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
> > >  include/linux/mailbox_client.h                |   9 +-
> > >  include/linux/mailbox_controller.h            |  38 ++
> > >  12 files changed, 1006 insertions(+), 404 deletions(-)
> > >  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
> > >
> >
> > Can this series be considered for Linux-7.5 ?
> >
> I will pick p3 and p4, while the p5 goes via risc-v.  ok?
>

I think you can pick p3, p4, and p5 since all three are in
mailbox controller and mailbox client space. The p1 and p2
have a good amount of changes in arch/riscv space so I will
sync-up with Paul.

Separately, I did test p3, p4 and p5 independently (without
p1 and p2 applied) which worked fine for me.

Regards,
Anup
