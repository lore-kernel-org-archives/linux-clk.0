Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797030934;
	b=4do/98nZPRXKM8lgbgn3Q3s/Sf0axWpz+aiQTdgTVzOZrF3qFOsjMXNS2JeXIY6zAE6K
	 aZ82Pz6UVs5ltNzpXa+mniAnyFFf1MoaJhQ9vCkYc1WA7bbkwfOIRpjrbMToXn+zY4XNQ
	 kZxa8nNQ0OvV6ZNujDcoTB4ye7C2kDAe9SQi0pVjpMTz2sXaGmb+2UxVQOcaAqNtIjE+N
	 v8EvNXzgReuSnwT1x0S+3JjQsIcE0tGuZUx1FCYGUdEuWlw+fijpw5RbDx29WT7COPWAn
	 MDKKklCYn4ORVVvRGWFhbbZtRskDKzVUUBj5XPhRJ5q0Be0egWycOfR2JnxWdEssfQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
	b=EPWHWrcq9frZ6F4JdwL9J6Sl39MHw8VN3HBoFT/eUOqLUA7urHYlJFq3luo9TFvHlZSk
	 AN+4urH2fC2u1jbeCv3PJrVK5Av8FAvtEdRU5/+bHa6dr+2oepTZgIAr893cL8nKZ89go
	 tzI8NC+vrSo92x6i1itBk63VNCuoxOzl/fwg0rYJQ8vzq4QAS3MMBBXuwfc5AA7hv3lqm
	 2uY0ZEijMXGlfghRUHvnmRwZiEg7cn3R4CvYjcOC6xGKwhcIh4KFWDdVXQrJOLPUeFlJN
	 uvOA+3EljAGsZqUarlV7synsUPRLyqhQf6yljmsEqCZLAvoGuX80PQRXPTIq4yi6rDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V/pD3KYm";
	arc=fail smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F1C606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 23:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/pD3KYm
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f037bc348dso11921645ad.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030933; cv=none;
        d=google.com; s=arc-20260327;
        b=ZI235CZcNfov86wJOam2NMlhh9rouVOOrZ0EPlW8jB1Sy5w6jE1uYaCdoMEo4Sw5mY
         YhGOMU/TP2cvwLtcJsiefdAYp7K2+/PXUW1K0Ov80VBPX8mi/8/oKXxdyTYfh3YBKWf/
         6IDEcRE8m1ZiM5ADL5nCWd8ataGTPQ1gzZJn4agkqkqlnNTZjVNgf23XF3hz3EWrfyTv
         2HrR1wAMdXifJWjOXbDhxzlS7hX94++Me346ZVtqBQdkXBAsQ6wxe86LPpy+KyUPx5ug
         YyE8CsxdgulL2+JiFxp+Vw6Ej+VgD90qtT9Mphc31WrhKK4zBCkvF2/dEXb3jaI/NATL
         HfEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        fh=2VELt6OBoN8AElETXaMDHQRyfgWohTBE0O5yhxIEVqo=;
        b=KwF6d/YtDh3M/gG+f5TCO3hsEY8C5/xTEw0Fbi2TpYJiUtIFaHYA/daHow5Kd9cJld
         qUyP+WWYyHbptVWOlVhKtbnNYOIjHcr79AfW4ywo527lGfQ5DCZc0vGR7auzVSgXXyND
         iNmwrFqGCISocSD/rI7Ibdu+y1WXLLquLmupjHXwPocQW1744W49ECr+4+SxfkUOQIYO
         /Db/46W8lI6JxjHG6G2MxH8BSLfZeVlLSCe06JbXlTOjXJ0O5vSlITKUtTKx6D+5rE6z
         Jz5lEIrhFC59/YXbl1NCE0pkJI+HoLwiKkxSUk2V/xE9dwB9padhMQ02g6Loqy82YGe2
         EjPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030933; x=1797635733; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        b=V/pD3KYmh/CJg/R2BEFTOEwWvKCL1BXe432xd+Kvryfws94/NRH35duqoAgw2uBHOy
         vrfww7UUPo4b9e8jKkb8Q59Zr2PUn/zx8wf/d+quMbZNSpZ4Fn7Mhvm53cMqqqRB1xr4
         FUbqwRZjcN7qLAiLih3KCLt+r6gOabsbFRwsYo6jkiprT+gnYuyEARgenuhJJMC5IexQ
         d3D2ZeeJgzmlzvfYdFfbX5caZTJI6ZI4kSVFpYIk82HGJ5g/TvAg/RqD9SaCmA4B+1wI
         clqvoQxPRdmgsIvzQkucq+9iFRHZd94kKws0Obw5Nrlu4PaYiLbWMq+X0lsVcEaOS+Gg
         Ew3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030933; x=1797635733;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        b=uv6Z8lU8fWmq2d2yLuctVfhJnrBsO+ZmuhIk+kI3ird6zVRrBEp4RAZWJDICZ/1Z4l
         tkPejpi5Yj+Osa7CC6rJqPo75hx2ZPe6S9MSoGSuibV8ANLUkWRK3xPHP0Ijd5TpQVld
         TlSxZn+2i+z2o9BvMKJbr4zt5vIK3oUR/755TzmaaU41JdoeIf+jecNPibnzHg2L4D6m
         nkwHn7r6w8JnBo/Nc3A6MtsXsXXRy6HnZp55U+xrM1guCGhp1rejlfzFDv6ArKnjZsr8
         hPeM7VYrFJvUOI5UikZ+jk07wwCV3MdGiBohUrWi7A88nb/zBSeSY1WiHBzeDDNWAQh2
         qUdw==
X-Forwarded-Encrypted: i=1; AL+hErF6rLgr5RqJQlsCmw3Uz7hCiCMexLZ3IAaY7du6OgEw4ycVPdvBEBIZkVleoKgfBNKOeFBsQwG9TKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbpnZL+kqgWEoGNfUqaKVA7HpxQ7auFXE7WrcVkZqNajYKqeZW
	mI9wBjZdXWr1GL4zuZR45Poyr0pArUxqj5XSaVbvJq5HB9WNo38/3LxgJFRXHJRyRf6D4sni7Nd
	C3jVjOAkcp/4unHi5lczPUEd8QWxr5vE=
X-Gm-Gg: AZFdTZe30LsNc/JKWeVXySo7sQ6vpVeO//0rpISDrmqhwES8go1PsVm6curxGA2gS5e
	IDqd+RS5vw9yY4E1bdZiQp0wxsKTkcGSVxnCa6HOAhqArdqSJF1zpi4qYfFF61ykILPLRCkLvbD
	azSQGdvvmtaIIbmNHN7xeMiltuuRjCdU1BALHGaoMPFBbmNvnnu412Uajow5LEzvuCDjrY+wD0r
	TwPmbY193v+U6h8Gcq3/HX+0i/w86FXnrzsUtiV3wBW4AiGBMaqb5fFqCTvTFipREQqOuxSHPQd
	XLh67vYFKlL66LtV0yIlQDsPVib9VkQDm290jZJJs7j6BVFtZlhfowQTFJiu97n+CX/1XnTqF+i
	qeVBIYdE6bkjPI+oYCAFgKFe4czXd/GbuHUeC3RjMzNiEfwUX4S6O3tHotGxCGlmhJr6JaMykdX
	ig22QwIWXR3eq4dOPvQ2RhQTojlAewsOnZa+eQH+rNAtUUsTLgsTrAt9Sm+GJF5gqE/19VejMEm
	ncA541cgj1WshNtxosZNy0uFPU/MQSh9bJTeXqwCXbI2jjEQtHn3DTMWjoGgrjpSoIs2063wa3E
	KPEBPjpJOKtZHit6KooTjLWQBwwgYMlN7app5a1o
X-Received: by 2002:a17:903:985:b0:2f0:313b:3fa0 with SMTP id
 d9443c01a7336-2f49f55aa3amr1046255ad.45.1797030932978; Fri, 11 Dec 2026
 15:15:32 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 23:15:31 +0000
In-Reply-To: <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
References: <20261110173354.41274-1-jesse.casco@gmail.com> <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jesse Casco <jesse.casco@gmail.com>
Date: Fri, 11 Dec 2026 23:15:31 +0000
X-Gm-Features: Aa3M54rM_6qSaJ2e-tTnTsxdrHY6nZWefxKdich89XKvG7qHL_bsfR3YPvtPb34
Message-ID: <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com>
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration fails
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Jesse Casco <jesse.casco@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Abel Vesa <abelvesa@kernel.org>, Herman van Hazendonk <github.com@herrie.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-arm-msm@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 05:05:02PM +0100, Konrad Dybcio wrote:
> Do you think we could introduce a devm_pm_genpd_init() instead?

Yes, though provider and subdomain removal still have to run ahead of
pm_genpd_remove(), and a new pmdomain helper wouldn't be suitable for
stable. Happy to send that as a follow-up if you want this fix in
first, or I can spin a v2 with devm_pm_genpd_init() instead.
