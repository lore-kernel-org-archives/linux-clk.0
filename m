Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344181;
	b=upJ1T13nhc6hHZK0Jygs7gaAdjInw9zsya4yYkj1GYadl3zQ+BzBM1e29xVVVk5m8eB/
	 SB4nT4+h8VvXsR1lLhPg/c+2Xs6q5lKIsybGABtqyud6V0CeQWn+NABMOjFKcm5P9w8dA
	 6D1CrMMRJu6vKJef4+aw8lzzU2P8wfTE2Xy5rRfu61W0G8gdTt24f36u3NdWP/MIdHdlv
	 vCVFa03ptwKALATztfQ/vvHAyxOpwnIf0lZJQ1vP7gel5x1IuLMOIsav3kmdo093eR5p2
	 ROQoeU1gItDKak5kT3qz39TUI9e6650wmGPZb62KwK6aV5xMoWZm2gqKkYc8lZRXfYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
	b=PwF3rbn+xNnWIrDwkr977oaYu2tVJkPz2+5VVIDbSQsxObkqYfj6pDNT1iUa7RytvU4U
	 KZqPkbLeG6e6YSANxdobRn8K7kIgMiqCkT1TpqLj/4uRxR+viY9iAFSHDHSf3FtO0A5p3
	 o3x/SU7ImEChc+P5LWwA3Lt1PiydeWvjJNNmRj9dYodR8t1cYiVRGVmENWIMC8hn3HZmC
	 7bBY3h4YQOoRqsiOrqg35hNNWEY4qFk6lYODkNY9s6sn9JnkrjCk+zQj6lp6S2hsHscm7
	 NAZMETgrfk7kDYxPiwmg0QL4yBdssfLj9/bbZVzO+JZUZRdiWVzFumKZIYua4TaZuYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=geyU7rYL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE51D606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 14:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE51D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=geyU7rYL
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so7345445e9.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 06:16:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344179; cv=none;
        d=google.com; s=arc-20260327;
        b=WkcyO1aXlxFARz81Lwfin8xG7JzwYGMnBTyFTIMG28NUiplRqJnr+Y0AWsPA0kiNu+
         kMTr8M0qRKGRJ7yYb8pjw4wTt9EXGwfPyXisMo1T/HgquEeOCLhI2X/TSMjaoo6Dbumy
         Ger517bcPaoObJKF27JquS9glUvGhwkeUgLAy049fEB8fVtYwfWenxRnuVLHj6Qvsy+T
         horf+y84IbmyIYzDS58hHeH0sJdaTmwOK5ou4F8XWQN0niCoSXGC8gAoqo0nlG364e+Q
         7PNt3CykpLgVs6Gsn7RsHLBllNotPowV377K20j2Lo1aBLeTn6gqDlakLvTVJc6fxBhq
         NcWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        fh=y24mTKYRi1YR2TtMKUFwALdpyuRwT2zpVBlPby+LdkY=;
        b=Hkttuqg/IM3xE3Vu74CUJwGZoTIvFz78HvB8hhFFch+s18k+r1RNInYh9bi5uHF6kc
         Y4uVx5f5jWDgvzZI2usJi26JBXHTIVj2AM00D6/eFP7/OQ2ESxwrxr0NipEqciXKODcA
         fegFDg/YyWB/gNVPJ8equLiMCNgtqKcb/Dfu46Koo/nSigOb82shKJD8TWtWCpWcZyaF
         VEyiXTkd6MVKrHb+1kieZ0mpQhlsLMukOZ8SeR3R3jvQ1ImfEYYuyB4julnTfVxa5CDn
         +TPYOt6YfioSe0LAehtRnJJQX/coxxIXGmIRrb/A0qVhEkaYH8Y06hf/C8AQunttfmtu
         Cy1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797344179; x=1797948979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        b=geyU7rYLeKvqWGRLV9GpJ/JpqlKYpZg5Tav7x9R5IPig3xn58ZiJVjlAUoN49rUhPe
         npH8iPet00HSo86BgDDhH99yg6LAdAue05qtuDqNHnYRC5NFN1FF6NycNQ/3zYaLh9ey
         7dAFa5+UdO8tIiSk1gRnBurckn4liAexlci7lUxGG7LMeV7lmbdITBXbp5AzUTGPIqtD
         m3oKdrE+rIDi+WYdfsPYnJ++whRoCJKbR7CB9rOXgh536/QRi5EzUztiCwO/RsAuJnFS
         xKlYHlE9kinYNO0y78QySg/086TQP1iQkbzMX+QH1+6pvEz+/s02s+V1vKmbxhmkjtrv
         RdEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344179; x=1797948979;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        b=rRsiHa223anhM4B0iukdGc3HDQKefQDiMWRts2A0D4hc5jGqckzGjxi+oWtYVCPq1S
         mnCikKQu/TkDEM+rBKdUdCbaSEpNdgjC9sMBjZ7QGjnPa6vZQqdsJAXt+HNQTPLmqVI9
         RvaoxrSZuKz4EDSjGssh3oFYK2Gc2Ry8Tfq3FPMAZRYDN46Ap/0nrjGhy/ZCftVbSxF7
         En3bq7gtknLWwCDfz4whDRV7VRppKDb3koITSih+LYPRkO/MEksXZmoRIRq/bnLJ4pxV
         /s4rfc1pzAIGnTajPECoIXc5eO011PUzUR23cMg20jBp2Gu1RVCpgZI0wArxgOB+I1Hq
         IVcQ==
X-Forwarded-Encrypted: i=1; AL+hErHONaWJLIkj8CA+FzDSrQuOk5C/+DDjmJjYAH51NqZwSytrSDTSw9xMgAcaRXx8s/Et04ESNy/jQAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwk6YdcJUJfZ3WUJ4KnAtlNDjhG90AJed3+MsK+ohIqdGWL85S
	PyL7o/A8DjFU7UPwh3HIUyVVUMjBe+4tONt8fuElbURDR/HaJO25Rim48KOMDl+MUEqBFITsYny
	JrKIzYYLEdC5/Jz97rziRJUFPNBK9WTWtXaY3ToiFAA==
X-Gm-Gg: AZFdTZdNCoXNI+on0mZ6/q3sBPX+V3co2N0sFTtHnXklVMpSZJ44SCde3vPB5jjI5rL
	e8T7y5A7dR9igdHNCMnQR3GjP43R+KtFEd7/1GbceTBzakY1H24a9JZxGy0/joltVseMFqi6fC+
	K8mMt7VtVQHEsECqa8LwyVNuG1uKzgHVV3aJMwQdWuP7mr2zhussSxLO9xiWDL6k0mPQEcBD4Ly
	EG63oOoBca848H6ABnwJaq/w4ZS6KlKKfk0Tco70CIF1RxJBRZZndi59Xy2iMD8OWkTI4VE0z1j
	j8P4Il0/hOP35Oe2eT3kZ/eof5ngUadyHHJkb/8/TQY+6//iy5uikqzJ6/sBBR0HImMKFUhvyzP
	Rbb1hb1oEC008hqD6qCPeYp6eYWneguf3rlEC3kC/YvZfyxg2hXCNpA7JqTPG9ImPFqEXa1ZGtT
	XZmiFi5zV3oIWCv9IEsclZIigiSRgEuOBA1GRxnENYCjO56v3mo/zjbnlN5IhegkjBXaohdzSyd
	2X/uQ==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:549a:d53 with SMTP id
 5b1f17b1804b1-4bc549a0fa1mr136377415e9.5.1797344179175; Tue, 15 Dec 2026
 06:16:19 -0800 (PST)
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
In-Reply-To: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 19:46:05 +0530
X-Gm-Features: Aa3M54qbjQfE-zPTNndV_gnrA_XqoZ90i_6cUOvW9Ekc15mVzZ0ac8-1yYASaX0
Message-ID: <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm.=
com> wrote:
>
> This series primarily extends mailbox framework and SBI MPXY mailbox
> driver to allow sending messages in-parallel from multiple CPUs. It
> also serves as perparatory series for the upcoming RISC-V ACPI EINJ
> support and RISC-V TEE support.
>
> These patches can also be found in the riscv_mpxy_imp_v3 branch at:
> https://github.com/avpatel/linux.git
>
> Changes since v2:
>  - Rebase on Linux-7.4-rc5
>  - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
>    sbi_mpxy_send_message_without_resp() for PATCH1
>  - Dropped last paragraph in Documentation/driver-api/mailbox.rst
>    added by PATCH4 since it was citing a non-existent source file.
>
> Changes since v1:
>  - Rebase on Linux-7.4-rc2
>  - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisition
>    with a new patch to Use irqsave to prevent interrupt when accessing
>    MPXY shared memory
>  - Adopt Jassi's implementation of mbox_send_message_sync() from:
>    https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git/=
log/?h=3Djsb/rfc-synch-xfer
>
> Anup Patel (2):
>   RISC-V: Move common MPXY helper routines to arch/riscv
>   RISC-V: Prevent interrupt when accessing MPXY shared memory
>
> Jassi Brar (3):
>   mailbox: add direct synchronous transmit API
>   mailbox: document direct synchronous transmit
>   mailbox: convert RISC-V SBI MPXY to direct transmit
>
>  Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++-
>  arch/riscv/include/asm/sbi.h                  |  86 +++-
>  arch/riscv/kernel/Makefile                    |   2 +-
>  arch/riscv/kernel/sbi_mpxy.c                  | 344 +++++++++++++++
>  drivers/clk/clk-rpmi.c                        |   3 -
>  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
>  drivers/mailbox/mailbox.c                     | 144 +++++-
>  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++---------------
>  .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
>  include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
>  include/linux/mailbox_client.h                |   9 +-
>  include/linux/mailbox_controller.h            |  38 ++
>  12 files changed, 1006 insertions(+), 404 deletions(-)
>  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
>

Can this series be considered for Linux-7.5 ?

Regards,
Anup
