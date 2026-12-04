Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415933;
	b=ErLHTpXXf0sHs18UbeKPpXfsNc3BJgoJCGFlbVzF70q6LRToDYaNjIGTLJi4W+rp8ift
	 rF1wlG+CCb6vSvZEYgwHTUCprsy93Jigv19NCcz9E4edQR9BjWdsIj+6r78L90LKwYrIX
	 Qhu8n8JLxzetMgmVQP+AT9lRJgWgZO2OPMgYGeVjOGxklntB03NeJa9wCisi5gav4T3wt
	 oivM6xeTPYsCNmle2tq0bQI4gFtl92iAyNMhU372VY9uJkgr0DWwv3/5/rWImcDnou+ZG
	 +mXj6AcP4pImd1LUzHMQM/stZ8SOr8fArJ2CMGeT7f9usmjB1JysoXwqT4MDBBPk+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415933;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=MqbzPq2ktdS2VPwiH+qdXvMYye7GZ9OkOjz/zeVg8ek=;
	b=cjuMqn6IbsMXcR/98SwN75pkhHEeMPZjVMoSOHLqOyyDpWUWsQw3PW4HvaRWysV+d7w4
	 AsEIWAhRstl3SOuO5oYuOI+zVMZCyWLky2R8sPWuE5HvIKrFX/z4eWJHoJPOmyt4SeBG2
	 q30gOdHtOw+WpJ/pNIb5zJTRJZZx6x1sLbzobbal5pvcK1R08r2NqL/dPBdJtaZhOlVyu
	 GDBKc4xntvFWDPwWT9xxjbNAUzbQkfx0zV0Qs9xIJyZgpb69Jt2EkTsILL7Gw+Jjyeioj
	 xHaaTG2Byp/1DHgNhPDtwIgYjQfhEIzeQRZkrcVt6hvuVAti6N523AseZIpv0n2HWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gg4Pr0ma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB640606A32C;
	Fri,  4 Dec 2026 20:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gg4Pr0ma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60CBE1F00A06;
	Fri,  4 Dec 2026 20:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796415932;
	bh=MqbzPq2ktdS2VPwiH+qdXvMYye7GZ9OkOjz/zeVg8ek=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gg4Pr0mai+KMLdSC7TyGwaqIdSyCp76dJwHknC51TBSCQgle1bgEtNVO+3miBl8Fq
	 v/GlPayPB7YvUX2aV7j6duh+bEUm5iUfuXoPC9pjQq4bd2faL3hThuAHAAIarQCE2v
	 VkrH7Borl4HVESOrmwbLCjLdcRrQ+a8ahk9au3dPfmuzT7lfViWCr+ymI0uLIH3NEf
	 zyhc0wEtJlxB2Uoa57U787QIRwgHAHUq7uyl2JcW8Z33OC8o8f8dvI3a3NB77/d2GP
	 d8n+vp5mdmZFK/dIxDddf+9iTrSJ08pEYVWG8hgt7doURkC1roEw5oncLVL+pRj3qL
	 plrzVGGWLm9/g==
Date: Fri, 4 Dec 2026 14:25:30 -0600
From: Rob Herring <robh@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Yao Zi <me@ziyao.cc>, Icenowy Zheng <uwu@icenowy.me>,
	Han Gao <gaohan@iscas.ac.cn>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chen Wang <unicorn_wang@outlook.com>,
	Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, sophgo@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] clk: sophgo: sg2042: Keep gates used by firmware
 enabled
Message-ID: <20261204202530.GA1014287-robh@kernel.org>
References: <20261122-b4-sg2042-efi-rtc-v2-0-6d087e03e4e8@iscas.ac.cn>
 <179579169278.2788166.8963233310700352675.b4-review@b4>
 <20261202145034.GA768275-robh@kernel.org>
 <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
 <axGvtPcYNBXVHOtK@pie>
 <179632286978.3916230.15353016991874586858.b4-reply@b4>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179632286978.3916230.15353016991874586858.b4-reply@b4>

On Thu, Dec 03, 2026 at 07:34:29PM +0100, Jerome Brunet wrote:
> On 2026-12-03 18:06 +0000, Yao Zi wrote:
> > On Thu, Dec 03, 2026 at 12:29:33AM +0800, Icenowy Zheng wrote:
> > > 在 2026-12-02三的 08:50 -0600，Rob Herring写道：
> > > > On Fri, Nov 27, 2026 at 04:01:32PM +0100, Jerome Brunet wrote:
> > > > > > On Milk-V Pioneer, firmware uses I2C0 for the EFI RTC and the serial
> > > > > > flash for its own image and EFI variables. Both sit behind clock gates
> > > > > > shared with devices Linux drives, so runtime PM on the Linux side can
> > > > > > turn them off under the firmware, and GetTime() returns EFI_NOT_READY.
> > > > > > 
> > > > > > Let firmware list such gates in protected-clocks on the clkgen node,
> > > > > > and keep them enabled.
> > > > > > 
> > > > > > qcom, the only current user of protected-clocks, does not register such
> > > > > > clocks at all. That would break the I2C controllers Linux uses, as the
> > > > > > DesignWare driver needs the clock rate, so here they stay registered and
> > > > > > are only kept on. I'm not sure this fits the intended use; suggestions
> > > > > > welcome.
> > > > > > 
> > > > > > Tested on Milk-V Pioneer.
> > > > > > 
> > > > > > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > > > > > ---
> > > > > > Changes in v2:
> > > > > > - Drop the EFI MMIO patch, Ard is taking it through the EFI tree
> > > > > > - Use protected-clocks instead of scanning reserved nodes under /soc
> > > > > >   (Krzysztof)
> > > > > 
> > > > > Hey Krzysztof,
> > > > > 
> > > > > Using protected-clocks in the way proposed in this series would give it a different
> > > > > behavior/meaning compared to what introduced it in Qcom:
> > > > > 
> > > > > - Qualcomm skips registering listed clocks. A consumer requesting a listed ID gets NULL.
> > > > > - SG2042 still registers listed gates and marks them CLK_IS_CRITICAL.
> > > > >   A consumer gets a valid clock handle, can read its rate, but releasing its enable
> > > > >   reference won’t turn off the hardware gate.
> > > > > 
> > > > > Having different meaning for the same property is not ideal, is it ?
> > > > > Eventually that might be something we could fold into the framework, but that can only
> > > > > happen if the meaning is consistent.
> > > 
> > > Well in fact the purpose isn't the same on QCOM and SG2042 here:
> > > 
> > > - On Qualcomm platforms, all resources specified as "protected" in DT is
> > > really protected by the TEE. If Linux even dare to touch these resources,
> > > the TEE will consider this as tamper of TEE security and hang the system,
> > > so these resources should never be touched by Linux.
> > > - On SG2042, there's no security enforcement on these resources, and Linux
> > > has the permission to access them. However this will render some part of
> > > the EFI runtime service unavailable, so for the sake of EFI runtime service
> > > availability these resources need to be kept on by Linux.
> > > 
> > > These two behaviors are not possible to be unified, although the latter
> > > isn't restricted to SG2042 and is common on EFI-booted embedded systems.
> > > 
> > > Maybe a new name (instead of protected-*) could be chosen for the latter
> > > behavior. Considering it would behaves like the `assigned-clock*` family
> > > when in the clock framework, maybe something like `assigned-clock-on = <0>
> > > /* doing nothing */, <1> /* keep the corresponding assigned-clocks entry on
> > > */;` ?
> > 
> > If we are introducing a property to protect clocks used by firmware,
> > it should probably protect all its states from changing, e.g., rate.
> > 
> > The firmware might expect a specific rate for the clock, and if its rate
> > is changed by requests to sibling clocks sharing the same parent, the
> > firmware wouldn't be able to restore the expected state without racing
> > with the kernel.
> > 
> > assigned-clock-rates/parents aren't a solution here, since they're only
> > initial settings and not exclusive.
> 
> Maybe something on the same model as gpio-hog ? the use-case looks very similar.

gpio-hog tells the kernel to configure a GPIO a certain way when there 
is no consumer to configure it. Doesn't seem similar to me.

Rob
