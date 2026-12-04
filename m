Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381913;
	b=o3NbLBH6LwX69hQkSX2y5SdVLNccFhk9ZV4Nz5BUmO0p9gx8KMy78XfLCg0ZM0uovHp7
	 itL3pSa5S+ET5bC8hn/7doMd7nYUXJHihaEd4UElPx3jMVjI9oWPVYPrGtPBs53MQQo94
	 UAOQqC99WLMcgoZNjU5KDVOAUzppZrR2jQ9kWEsv9LiaKqJvI3cWAW0qmOAxBAaB+ADAk
	 /KDm/Rjg4hcx7+yYX7GTu827dqEplFXac2WstY51xoeE71LNAUEN5SW98DzjgqRHNTqVV
	 +wL45OXNlfNn6uJ0uv/wmAYhVhEPbU9Vtk/p199VuzemWJHmRnYbWsNFQBx78U9nMLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
	b=qniyexzV6+Y+ojOLj8MV1obkEv6uJyPeZlcMFwp4nRHVVXzY9gkyOQh8WCdCPFImGgB4
	 3WboKx4AVffWZVGY5308HhWRP2kysHIgDrsk8nNMJQeMuIGQhwJyuObv7Ld2ObKgY7Z0m
	 N3Bu/0cVf2yH9CHOmIqQD9FVTiM7BV4Ld08yssSuPAj9Gai6yprXI+7UaaUa5RchCZplw
	 JBKr1DSkqozgV6H5BWWsiVHzqW7vQzwGoYuXOYgunx5hw27YpClMwJS0mFXzJV3WiUU57
	 nwCBElAv0IoYDZCVV5KZEr+IDJgnNIbiNZHxvAJhCVneovAP5AFfCOw33N91jrDJwoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=CWDGR9z6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0F8606A322
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 10:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=CWDGR9z6
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e3b22e971so402800f8f.0
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 02:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796381912; cv=none;
        d=google.com; s=arc-20260327;
        b=RLVRtxnd2VjbsqYD/WDTKbghriaGH3So1RYoz3gH3FSz7kzXHHqgbPG2ZJRnrTbIqB
         DdubW2GLQ97AyVkYm5EDIVxNtIKVKPNHRBlEg0Czj7F+4vI5+eJQn82/wswStnWNRbhK
         Z+Ihp1OaGrfP/ATyQDvVJFcLJ14mka0/3Ig9pj1tX09KyHkRjvto6te8BO/XE3gbCEJd
         x2CDMr49JwsWhdX3pf6g1gsA1IUQGn9rVn0Ui4CCc/PY+aelF5g4gXOYCa2IKE1vPhk2
         tEfnPmBiAoSwHu06ZNRn6xlHQwxCsTvRCtCirJL21mWm2ZUVEp6JsHA0K41v+DvRnrf4
         vA8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        fh=wKn3hSYemy0a5Con1tmw2BZBaLSpb3ZYSiIQ2gUalsg=;
        b=fti4vu7P1Nhmt0voDwcuWH/WJWipjNcPFn+tKqhmmJHS/snjL2ZvipasUOlbOA38+f
         o5JMNGewTz7PSkDXnXTsZcNqOzQl3tU81LMjvD5NOSJdcnECX0IdNeLT2FIs3E2msXqx
         5iefnUBmwEwl+1Bwb46fi4fCmozRpfQCZKoUyRA00gjtSu1JCsOBLKdCLRxLYHTwgMmR
         LEUS4F+swavTQ9qlc8QS93hfR/IOinivdbwkHjedfhBLp5C23o0WsmtG8NWKtzbNFXRb
         jW7LZayWqsVCT0z4fEAbpF6DMKTGNIS92Tek4h7tid1gx62F7jZCrKYmngSO3UbOkcYs
         oVhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796381912; x=1796986712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        b=CWDGR9z6FTVbrrYOcJ5ULlTjI2QZW4jHOxpRpHEA3iCbCVoorcb8npjgtmeKpldSaE
         Q5YFixOpmDwtsldercKuDeEkVIuuaW9yM1O1HbWHx3TbIbudoOL5nVH73yO8txrD9JwW
         GLIB7SFkJdNLumT3e8yKXgxUj5v7cc9YZ7lr+EgnEacrc1wp17Ixz0jEFLFiT9Ll+dzt
         ajg0EY+QtxVzpyxwvPOV4sU/ihmXG55E00GPeOVrqWes83EEeBhGt0w8AYR4zgQSWoZ+
         yB7kXdhxMY2tfjMimt8IiEHADpGDA+UPtB04JThE4etzYORoiBDJzn5nWVe8tOSksqab
         RvIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381912; x=1796986712;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        b=VsTkMBVmuLKiRkqwe3UVSVq66AOuV8cslS3AnuTUvMpcSnty0hXhL236kSLGI2esQH
         cgeyIwA5WhyryX/GB0egpe1FycXGzjCBm/8MnmdPrBDM5XlXQZol4PCItl6VzFOpHE6x
         yn6R/00hHliwQx5262pC/UX3qYL34n7vIoVLF+sJ+kPR5hIMEt+v4mMAPeoM6yGwXiwt
         /TOAyFW1K7ZuPKV+yBb+Mt9LbfwOtLuUQk+gscX3YdDm4/WS86ahmmztCkST/9ge5jIl
         PDyEiosW2vWeSLwUc4AP6fzV3WO2IcI5AOqhIKGqvV6qeNPvWeuovANk5z9f8Sjydown
         bXaw==
X-Forwarded-Encrypted: i=1; AL+hErF9steK8Ix5c60UDKlkfDW76+00YKjKFeN+Piw7yt9rRsfAigkcGzo5J8i3UpmRbO0DXIvp/EnED8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3Q3nSmg7mkriA53dTFMF2vOXA3zl1QmptBRAF+vf/+QpX3Oep
	kyAMLyhOm2DwkWtBoJWBc/ol5m5DYrTLnyIBZDfqOrRIC7unoOekBf5CUJVE/OQvorGrhBAES6w
	PbdEK4/rVomgy3VFs3M7x61+ER5BcmRyk1ydQ3ubeUA==
X-Gm-Gg: AZFdTZcl2tand6Qk9oHx6UiFgjh3H8oK9H9SjrMarifkc/SPD5bcZi+v/uiUuxvqbyx
	UpYsGgcewq+thRvzjkB+qt5dQQgCrsy/RyhgLpZYDNBwbOLl8P/DajFKTnOQhsa79s/dKagyn90
	kZxZ21tocUUqwW07Xn819kstf/76rfnp/VVAQgURz6eU0jSX/4hcrZyEQOP8kTyrP6kqcLwiaqA
	l0sN9ZNIx9L1tYr6DC3lCC56nFphpyayivj6e+7bmaJAJ20M+5TroWPOtWwDRJKYsdrUkYJJrKx
	1JWkrbJtA/2uyYr0lAIqReaa2KKE9Mfj6QC6/9vmIBrttYvRgLCB/ObYpzK+mAVnD2L6qKCT25X
	NI+QWgrw8xJnjqwTK1ecg+WaLQVrDDsinN/txnRvu7guD4+06g6zofhY6pYV+cVeH+SJfpD6Wdw
	ZootlyQB+s5BZ+iotkscmF4p9vDivkFEqfHampAbaJkIoSq3Q6S8l+Rh7OHaucIpp0/6iQL8bdV
	1p0
X-Received: by 2002:a05:6000:2012:b0:4af:e519:ccd1 with SMTP id
 ffacd0b85a97d-4d1eae45707mr3357678f8f.49.1796381911249; Fri, 04 Dec 2026
 02:58:31 -0800 (PST)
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
 <20261116040049.1795610-2-anup.patel@oss.qualcomm.com> <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
In-Reply-To: <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 4 Dec 2026 16:28:19 +0530
X-Gm-Features: Aa3M54rXgUk0Yl6jBsyPAT2fZy1gPuxeqnpB0FdDUzKQEnGcOYsBn6O3M5sWXLI
Message-ID: <CAAhSdy3sKA2RE=4i0TQWUvK6iqQBizUmTVE3YF30RvbW9skmgg@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to arch/riscv
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:17=E2=80=AFAM Amirreza Zarrabi
<amirreza.zarrabi@oss.qualcomm.com> wrote:
>
> Hi Anup,
>
> On 11/16/2026 3:00 PM, Anup Patel wrote:
> > +int sbi_mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
> > +                                 void *tx, unsigned long tx_len,
> > +                                 void *rx, unsigned long max_rx_len,
> > +                                 unsigned long *rx_len)
> > +{
> > +     struct mpxy_local *mpxy =3D this_cpu_ptr(&mpxy_local);
> > +     unsigned long rx_bytes;
> > +     struct sbiret sret;
> > +
> > +     if (!mpxy->shmem_active)
> > +             return -ENODEV;
> > +     if (!tx && tx_len)
> > +             return -EINVAL;
> > +
> > +     get_cpu();
> > +
> > +     /* Message protocols allowed to have no data in messages */
> > +     if (tx_len)
> > +             memcpy(mpxy->shmem, tx, tx_len);
>
> Before this patch, both send helpers were private to the mailbox driver.
> Their caller, mpxy_mbox_send_rpmi_data(), checks request_len against
> mchan->max_xfer_len. That limit is the smaller of the MPXY shared-memory
> size and the channel's maximum message length.
>
> Now that callers can use these helpers directly, should not both helpers
> check tx_len against mpxy_shmem_size before the memcpy()?

I agree. Since, both sbi_mpxy_send_message_with_resp() and
sbi_mpxy_send_message_without_resp() are copying Tx data to
MPXY shared memory, we should check tx_lex against the MPXY
shared memory size.

I will update in the next revision.

Regards,
Anup
