Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381918;
	b=5LQkQu5wXe6RP0GUoznl/M2ZH/fHT2BRNuMDBsdO1lGemp9TLQzu2hfnNRKGz2uWvphn
	 Q0CbjqY8uaVIsXdR/bikv6YJZfKLrkJopbvUYJWqJP8nzHVmgb8uWlgzcdr4QNq5qESgd
	 8EWvxaMXfVh64zaqRGPUaI7qeBoo5SvooVuonSu7h1XG6Arn6Vn1/rJ9zRDArSUIsdc7Q
	 +kRRkUvvD4I2d8/6JHgYbUhHb6jCxpcwB3yuHxEycNBtvMA/dgew4MYlE/ReUJWiWklBq
	 L0rzBTyY1F1A8czBDMqQBP0kjcmTCCJyjoUwBxYNCFDrkO4+1IPT26BAjmG4/MCArTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
	b=gqJjATOCIikIllHnQdbccrRCUpUV1otFCjlwgvaAomluG8PY0ptq2jMm0OSWrke6bl/y
	 vL+a4unABZqq+aXL+WjUzbhG0sb6sDjBR8epqVBGsJCjgpX9oq0D8B4oII4zNmIdZzGnC
	 ZkUhcC28preJPrPZWTBtWjNYeJiHAW5jU/4J57eGQkTzC+iiFs1S4Gkq06DWsxTWnFvbk
	 Kn4j47j1WsIFhB8LDhxq8eK9KKyVsrYLbztENlMZ0V+RNAi4kRmEVx1y9IY3hZH5ve0jk
	 fvKGJRvs6vUJwUzpXdqBhIbzhzXMbquys5np0ZLhVNV1L4nueIVZe+BNMjq0YXM1D5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="l2FGAvA/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C070606A32F
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 10:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C070606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=l2FGAvA/
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so691369f8f.1
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 02:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796381917; cv=none;
        d=google.com; s=arc-20260327;
        b=GIdPMAcan5lAr/iXye6TUzB35WSnkdhpTWeNJeNoPO7mWDeEcpNHG9BrTHJtci+1SF
         u/f1aT7N+CRLkGr7WR8edCZ1kr2S6+/LmmRyV58QSC01Dwr3U6TP01LCUOtUnpibGQ6I
         zH/ZuhBeQJvdcm78rC5ryqsC6B5ebMCOUGNyeRcTvRzpoe87cGYg/vW9ayxihgyyEwR4
         n8PWS3l7PwYU1GTf+irsR/hzNY1qiz+l9Kk+HQCotI4y2AaTrc6AZEdAaCdcA3okTv1P
         vqZtxtTAm5zdD9EyHKEnuA1qjQEINjA/d2064qSiyrM8MexK5mTTShf3Tsrizcdy4WJ0
         v/Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        fh=aBvWLE+AqNJ5D5IQ775DdU7D36mWxTvZx8cde7oEino=;
        b=Ox5c06OSlSw4uAySzf8Y9NC5PQjUDQmEgeyHa/Wqr0Yy7V+iO3NMoseQVCeFl4wzfC
         ZllpppbdTKboYLAnDWU97X1fR5uLZiaG147xSL5pJCfrR7xA09Jkhh9rpxWpQWgzngzQ
         Jf4KWtSpX6vuZ5vSZCzQk2HTgPvQ97i57pnRb4OTzhM6iXavDljguwXUGDfvtv6u2aup
         9KQRrvPDiZ+a4p8JmfjEvsGmJ8sJAmKI5dfn3VOOKdpkY+bkhHgYQnpcgWRrH0rmSa2X
         2O1KHQnvzft/gcLc8YVgQt8j4867Sh+p14WkV2rGtfOe7Qp3terED2W3pK+nzvfy2Meu
         NJyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796381917; x=1796986717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        b=l2FGAvA/7cyF7AKgb8sELebO9M7esrdZW8KfnZq3EjiyhEx+dWcKz501HaGonoA/ZE
         I8DZGdYRbXk08jsgsN4TJTGSQTJVMcD2QXvafKtec+qmAqUl6C02hMXi9ljUltZB5f33
         KPkAwU/iFztbsxslH22lodzkkTuWvwtvSfYTH2Rbj/YTHGq1lPw8dFvFrl8AO7/LWiul
         xiZAICt92KO6njKqDwU76QvUKzTN/hblAKCHrVclmHnJGF14Oi4oK55Mkw9PupuYcqKD
         9lg2ECyBSFWSF3M8hDWRef5HWjKYV4QRLKlib1KU2pBqcgiNiUwrqhjah1o1qfHZjXN3
         cB0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381917; x=1796986717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        b=ra0LdRwqxHWa6wxw+1s6gnoypc0W3T1Hgn0FKnErb948DX/dzabT1SboYPlL/6qeM/
         Et4Sy97qCdatRbSUBEn0PrPxWYhPrZrIrNX0tfJ/hZ6m/rmScdEORJ84vfhwwPPB8EMc
         KXPneBvD4HL/UbqAy2hgwrmqp/Uv3n6pwOiPakyzi0WfoezUvpNh2BvWvvQ6zZe9jV+o
         /UBNmUzucyhsWn1VjpWkvmk12rn1ZwLgsMETdKcpfZ1Oc2/sJRceK4vaslmxts24fs/O
         9q1+D/iGpCoE+eg7eyQIBm5HEdxyFVHbPq2/cLn05n9TON3qhBAgvzl6qrDquLJ7VQRY
         XmwQ==
X-Forwarded-Encrypted: i=1; AL+hErF3KBGOOloWksv0hbkQuWboyN+Vh3+Xrv8HpmkxUDbZvL29jvjzjrCc81oLAcpuGwD+Rx2nz4+ilwY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9siKLPTt7tqhKUbFN66RBsBo55Ys1nPRMevr5bSdKY5CIcfMrW
	JGGzjLYJO8LK+0XvgQkR8gZZIpUEwEgJ0X41an4VS4o+1ANIIm+TMxxnDQhbHsyEPDk81/3m1Np
	8SGT4OIQ7N387Ffk/r14G9qx/L7jjbKHzT3+K6ZAgyQ==
X-Gm-Gg: AZFdTZdcN2Ueo7N1vkCGyoEZCXsggEplUcRoZGrG7nfaO/V7wSL2l/SG4HLgaGo6idn
	d7Cl3r6TI8qsc1rThvIKg3R0Z6U209fkpja3rci8uJsICngc9NnbVwJEQjfhzAGA/g45W5m19uB
	HHptu1oQIoQxGSC/vCcjLuTzCcd7COD8mBHtDsbnOXFx8eo+Ltp7ckAXED0nrzafXhMFIqf+X5X
	jZNZy4eIZNDB5XzyQfTFK9ZnBfnvvgB9fYFXZh8IwS3USMN4mgA9PlbYQBLX2AH5DeYkpzJ0vFJ
	BhQ6bXexWvHymhzvOSi4/P7gNodxlgS5ebR06DfRHnSP1JEu2IexHNQtgB4H/TkX1W0YzLGM1BV
	wK9YBQ6qpnn/jGSftIeH4Q3E4PsBPrTEZaHOo+oXu76EvqM/VPDS5uUdvZP+D/94/rrP732Pfr0
	PgMy0d8LvzW5ynt4/m70poms1ZytfqwCDjvoa5jZySvn5OXJGv6OrDRt0=
X-Received: by 2002:a05:6000:2881:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4d1eb8cd405mr2879285f8f.46.1796381916605; Fri, 04 Dec 2026
 02:58:36 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com>
 <20261116040049.1795610-5-anup.patel@oss.qualcomm.com> <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
In-Reply-To: <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 4 Dec 2026 16:28:24 +0530
X-Gm-Features: Aa3M54rz2asauvGF4yk304gGvsAFT14xqUtX2bUIVviVAiCA4ivJFQ_aVRqvRQ0
Message-ID: <CAAhSdy1n=ODNs8XFsBEu2kT7TmD4j-QF5X4ZG38adkGMzhawAA@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] mailbox: document direct synchronous transmit
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 9:23=E2=80=AFAM Rahul Pathak
<rahul.pathak@oss.qualcomm.com> wrote:
>
> >
> >
> > +     - Unchanged; it only reports channel ownership.
> > +
> > +Debugging aids provided by the framework are
> > +``lockdep_assert_not_held(&chan->lock)`` in both direct wrappers,
> > +``might_sleep()`` in the sleepable wrapper, txdone misuse warnings, an=
d
> > +registration-time capability validation.  ``CONFIG_DEBUG_ATOMIC_SLEEP`=
` and
> > +``CONFIG_PROVE_LOCKING`` catch controller bugs that the framework cann=
ot
> > +detect statically.
> > +
> > +The KUnit suite in ``drivers/mailbox/mailbox-sync-test.c`` exercises t=
he
>
> I applied this series but couldn't find this file, is this a typo?

Looks like ``drivers/mailbox/mailbox-sync-test.c`` is not yet upstreamed
so for now let me drop this last paragraph.

Regards,
Anup
