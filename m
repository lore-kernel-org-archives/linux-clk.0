Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797470632;
	b=Nu3GxWJBML5wl5CMaGoJFq1qpYWQ9/ElIoX5NiUWoQWEWSki4iv3vlMdAwQ8dn2K5/U+
	 Wo976qRn1eP2qktzSl4AK38ipIBiDKFAOwaqS4rbpddo3A7hqylB2fzbIqe01ATnqIxa7
	 wUAXz160hu+YD7UdxarnU4m+K9EG/Bc75f5PwDVDtQR7Wqa+eDBNdMcg+brITrnLcTmsN
	 zq7zZKZ5Ocy2c1UrZpEMNEQAkPf4JfUCRbonipe+66O8zCh4Zqi3L4oO137NOIeBhtK+g
	 wBJQrbjDDDv+4IiJLI0QHuoRi/JFcJkAsr3BcTUajJl7EoQY1anKExN14R+rAeFniKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
	b=Rwn4+9kmem0dFL6ZhM9Q2gykXy69GihYX7V5sOA6HXld5l7+Q+h2mCh0wQjByBnvagAM
	 6PuFp/b3XzTLYre2UEtY1YurcH9a61exNk3fzI8B88RsiTTM3/ZH2nQ84ofdtJ1U9C8x2
	 oEGeZFdLBejh8G6MW5t1Um+spiTEG6eEAO9SuF3V2FR15TslAdK8gIhz3UU7c8Md7A2CT
	 VgB+Cf0kIOvElhj4qDnNDGikqTF1b5x3May/PnAT4Zia9JxqvM3x5tVvMzFm9QGmloJim
	 xbPi1IB5YP4UNLk10hXN0/4XtvlrapqT03KC+TDetJiEQ78/wgY314FCiBfcmlUaO4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YcghVVa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4795606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 01:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4795606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YcghVVa
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-50b4d20c635so152470fac.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 17:23:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797470630; cv=none;
        d=google.com; s=arc-20260327;
        b=Rp5DEXyPhJZMlqZjiUtNvoswB+p1ZCIw6RHY2iXx3MvWAOw/8QiPzc/a14D9fzXNNs
         I1UhlR6O+vHqGcoHuNASJ9lf+RAi6RvfeIT5thgjPXCzSGVTXZZYmo1+Dpg8RJfxlLgn
         0ACqVDGoqIZHNA1RM4ftwaBpLpWbx3/qSeoD7GFOzoGX6LGSiEm+awfbqnkmhfZhafLe
         G/atbVnv/POiANEqQY3VXGD6V+RmTUvceB+PJ1wVwlw89BkFxQEU2tmglZj9Earogy1A
         zSCQp47Diw/bfDoMNvnGo+XRt5wZ8VeHtG19w+u1dGW4cZzaEgu4oOx7CmPow8nI0o1O
         nkrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        fh=/T2h/Jqvt2iwZuN7obwKA8RXNffPCo6tPEZIkzbl+8E=;
        b=IGl+GPBm9yGkJXuSCvM0wQhZKSICwy1mC00RpHquEd+ci4yD5lwd33Rh9V+H7BwaTU
         Xer9wi4o1aBaKIi1s0VT2LsOshHeatrA+t6lQ8YYmHCz95vtn3Bjq26IgRtiJu3pna9r
         /GGSjo6uZdYisUjA39Ers665H1cACtNDoF3ob4SqCYnzKfVE0afiNdAKMEmIbgn5GARO
         75mHxcaFE7We5CNoMBYm4jSkZbVw1p0SpVK+1sRD1PEYtxCVWLtbDXp9MnZZK2j1K+RP
         2oLYuSjsMA/5w27zGcmn990e1A52QXGO53p/jEYH/A/LIUk9Bj3Hc6ikRPxUi1M4wAet
         eaZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470630; x=1798075430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        b=0YcghVVahgO6FK6jKszdJ5aiKCImU50yv5WTz+bmdtqDvEEzHtJOo/W67p7kr+P3HF
         EVK6y+Ll4tDzOoewvfckGUfNcD1XR4rymNHqepHhBrNL+Lam0m5j3U8tA1IoKmASaUgf
         eAYXjw+W1U23hW87OZ3sPzhRmkt5PFUopKX56msEUJZ2GVbiYZ5YCN6hL10NOOzgIAGf
         5zYx4oqP+JsSB2yUAfFvVBGEcydkbJXHS1QQLVQHwhETlmzDY1fCzBJLROSezW3egySC
         X2UmDNb7NN8x/PrZ/1zB+kg1LcUDuCFvhK8HCjLoeicE2QZvI2BwQhAgfVnTCoNZD885
         VToA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470630; x=1798075430;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        b=jYiTtVnf3EB+INVggPClc8lpJcb132+ClHiBV8ddW8qmWc9S0X/LyVGkoyP55fjlnS
         t29QYP8Z3dUqBA3l+tbSIwiWlUWCSsANnd6+Uh1YSPMybNVPDtcoGTW2l6I6wdAAh6I5
         IFoy2VUmKon/59NJh+FW7tbneGiEi3ukhHqhFFO4WrVa0BIuzkIqIwmrQ4AjqAZlLyTv
         jvKbknd1sqTjZHGGmRxVT0O78CwxF9GTSHG9CiL616SUpeh2cvPk9ZJeXVj3xKcxE4Vj
         K5MNmmTpwN31v9sCRmwOLvzqODpZn1Ca4T6fMY9y1Eg4TWasvEcXGQau4fQWWAynBS80
         +X3g==
X-Forwarded-Encrypted: i=1; AL+hErHshDR+aVnLm6Bjn0/W49klwSOldvV0MmaXNgavamgGFXn3RmF31UkuZk5hh31ZiJuU/tyB3f8QjsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi86qyhkTHTyagu5m7nFkNLn8PxRvPVy2sHDUgt9W6bfej56TI
	06MNdA5D6bLY6VRUrMlK4KZAA2E9q/lrXdu3e+ElwWs5YmmtAtu0F4ylYLma+RZN9jtyRLuiejb
	B7pEgV6Zf7DVYiLC3mQMIci+xswmIrjE=
X-Gm-Gg: AZFdTZeHjwOMQP7S/QyCSfZlswjDmVTeHQrdu50P3ZPXWoqpVo1xEVGf9gz8jtwrvhx
	oUlygwwSviKP78o47rdW5fkBN/M4D9af2jJjEt1oKdTnXFEpCJtRozwPqzGS+opiDONflCH2pt9
	4HzL9CG+CrcsKAAqUQ23NgR655JyaNNQmIGQ5i8ogIBV54uSK86dwfa0SBljmP8e+j1wR8WrLfJ
	fkJfJv0SDrWLpSvNMowFE1IwqddkXiF5QeIgThE+rrncstWShUSLVE0Zx4iq/MLUUrORRMX55Wc
	clYl21JQkYAW7CESXmjApwOzF9Oop/Rhb9h2zeABGP4EjKKULZwxXdUp+1Ll6uhiiFBedgNUI9n
	CztZ96+c3RwOiME6KlfowVeJ7EFoYqWVRZrhof2qfs7uKA880tqbpguIo7VGVRPU2akT4Pxm3GB
	gTAPKos5AUylt8LynnFg==
X-Received: by 2002:a05:6870:812f:b0:50a:3032:cd70 with SMTP id
 586e51a60fabf-50c8de33828mr158335fac.17.1797470630548; Wed, 16 Dec 2026
 17:23:50 -0800 (PST)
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
 <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
 <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com> <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
In-Reply-To: <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Wed, 16 Dec 2026 20:23:39 -0500
X-Gm-Features: Aa3M54pgeD2pxmL9u9vwLz-EKdbly8IzZY9KqBmMWIWPEMatMnFGKok1Bimmk3k
Message-ID: <CABb+yY0wQpQV19NKatYXRCCzyG24p3WvOTOoFJpXWx8jaAiE_g@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 11:44=E2=80=AFPM Anup Patel <anup@brainfault.org> w=
rote:
>
> Hi Jassi,
>
> On Wed, Dec 16, 2026 at 1:57=E2=80=AFAM Jassi Brar <jassisinghbrar@gmail.=
com> wrote:
> >
> > On Tue, Dec 15, 2026 at 8:16=E2=80=AFAM Anup Patel <anup@brainfault.org=
> wrote:
> > >
> > > Hi Jassi,
> > >
> > > On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Anup Patel <anup.patel@oss.qua=
lcomm.com> wrote:
> > > >
> > > > This series primarily extends mailbox framework and SBI MPXY mailbo=
x
> > > > driver to allow sending messages in-parallel from multiple CPUs. It
> > > > also serves as perparatory series for the upcoming RISC-V ACPI EINJ
> > > > support and RISC-V TEE support.
> > > >
> > > > These patches can also be found in the riscv_mpxy_imp_v3 branch at:
> > > > https://github.com/avpatel/linux.git
> > > >
> > > > Changes since v2:
> > > >  - Rebase on Linux-7.4-rc5
> > > >  - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
> > > >    sbi_mpxy_send_message_without_resp() for PATCH1
> > > >  - Dropped last paragraph in Documentation/driver-api/mailbox.rst
> > > >    added by PATCH4 since it was citing a non-existent source file.
> > > >
> > > > Changes since v1:
> > > >  - Rebase on Linux-7.4-rc2
> > > >  - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisi=
tion
> > > >    with a new patch to Use irqsave to prevent interrupt when access=
ing
> > > >    MPXY shared memory
> > > >  - Adopt Jassi's implementation of mbox_send_message_sync() from:
> > > >    https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbo=
x.git/log/?h=3Djsb/rfc-synch-xfer
> > > >
> > > > Anup Patel (2):
> > > >   RISC-V: Move common MPXY helper routines to arch/riscv
> > > >   RISC-V: Prevent interrupt when accessing MPXY shared memory
> > > >
> > > > Jassi Brar (3):
> > > >   mailbox: add direct synchronous transmit API
> > > >   mailbox: document direct synchronous transmit
> > > >   mailbox: convert RISC-V SBI MPXY to direct transmit
> > > >
> > > >  Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++=
-
> > > >  arch/riscv/include/asm/sbi.h                  |  86 +++-
> > > >  arch/riscv/kernel/Makefile                    |   2 +-
> > > >  arch/riscv/kernel/sbi_mpxy.c                  | 344 ++++++++++++++=
+
> > > >  drivers/clk/clk-rpmi.c                        |   3 -
> > > >  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
> > > >  drivers/mailbox/mailbox.c                     | 144 +++++-
> > > >  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++-----------=
----
> > > >  .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
> > > >  include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
> > > >  include/linux/mailbox_client.h                |   9 +-
> > > >  include/linux/mailbox_controller.h            |  38 ++
> > > >  12 files changed, 1006 insertions(+), 404 deletions(-)
> > > >  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
> > > >
> > >
> > > Can this series be considered for Linux-7.5 ?
> > >
> > I will pick p3 and p4, while the p5 goes via risc-v.  ok?
> >
>
> I think you can pick p3, p4, and p5 since all three are in
> mailbox controller and mailbox client space. The p1 and p2
> have a good amount of changes in arch/riscv space so I will
> sync-up with Paul.
>
> Separately, I did test p3, p4 and p5 independently (without
> p1 and p2 applied) which worked fine for me.
>
Applied p3,4,5 to mailbox:for-next

Thanks
Jassi
