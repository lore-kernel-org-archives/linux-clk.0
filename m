Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222276;
	b=E9t1lcQ+MVxPOeJ9OHYkmR/PdjvuqeRCUXWzHH6K7149WWSLu0gx0HISvcjnz0tJCOMt
	 UZl6z/eNgvRlhKQXFNdAIHAkps3GPEgTQ76/99ysUrdYUlTno7GH4oJlsRmKwnO8nJ2AI
	 KGrrPPcjhRi6wLX2pU8QSJOd/9cI+CNYYtGVWu+7upCB+DUl7CPH4kI/YMdNJFSqmcpOy
	 HILJH90NN4Gk7JvnaZxwTW5chsTPVN3Cd7dKS0AjzCd6iYfr1mRKiJTpDrNo/n7zKpurf
	 5ACyzzAEwPiIhheiPpHvRdKTrDVd62flTnfW30sanjSh/uxel/ec3Y8KwHZeGIDZbLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mrGTkpOw0ek8XNGVa/JvBtN7U6gi7lElvNVfQDVRvRg=;
	b=o+qU7kXZe65G6la4BsS1+/IfZU5/B+dwR7XNMXG6cN8CbcnIDlXfQKhtNWuDlOalxubx
	 OFihBUbXJmVhtLaaM/UEBgXbB7qMvlcAlsabsICAAfUIzWOnj5vmG9YlG02bE1wDiKaj1
	 3q1eH6JAnMyoMTpy4OiheJ6CIHP57vtxIwwANtIaDGLtX8sYF3NpQUnbjakQ8iMGfiTsW
	 n//22RciKDj3PO520MMI4SG7UxnC8wJ/JVl0wXOkzXNdIqMCdg0OlflZL88bure37E+Fn
	 /dBNZldAzVDw5unDl0VweJXU+tJ9jeh2Npn9QgqcCQu9kRpGaWzNii3qUoK/3J3eXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Wv33dELm;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06593606A329
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 04:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06593606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Wv33dELm
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f06ff94acfso13891655ad.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 20:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797222275; x=1797827075; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mrGTkpOw0ek8XNGVa/JvBtN7U6gi7lElvNVfQDVRvRg=;
        b=Wv33dELm3cJE4vmjPodlhtDwfwyu4wpLNxaYqfYwT2mQmuMXpkLCKc0ZOHPaQHe2ZV
         dRACMTtes1+QzPTddemA0HJM0HyyCLYphpP/yStPTwkXxnSh1X/FuYpxJHKBwnBFilmU
         mMwvtDuO+33DO06aS8guvg0ce/yEaEv56ZyWk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222275; x=1797827075;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrGTkpOw0ek8XNGVa/JvBtN7U6gi7lElvNVfQDVRvRg=;
        b=wjjsmZVrFyspdG2ndG/1SIx9PsDVx4FQ+xOPTEvOv+ycePrflpuoHAAN9KS8f2cfVg
         tQtt/ndPo54+V0THiXV5jOORydLDjiicq1FXI1Xxx/9UmDtxgrqZNAqyekdfhOLealJL
         4gWRNYmJSzPseTEJnlFIChIZDUXdn97aMxbuiYuAXFgcOiWZ1tX41QbsC1SheoPM9i9F
         WELkZl+ux4yRyVzN51KwE7aMKtUoqmfHjCUufHgAhpN2LFrNghvVcGziX3ESH99UqTys
         jj09SXfQo31g9/eooDpgyWLeA18G/XgyFKZPTHPX2Veztzs+paItuFChi2zQ0r48o32Y
         yAPA==
X-Forwarded-Encrypted: i=1; AL+hErEwwq5nC4mZUsNdoD/dhyy+pjwHkS8i53Jvpmdy08t8XhE0ZGsVPF5UScIPEvu0FtbZlG/+U0Mfxs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNwKSlBO9lvlNjKYPkQ7fTQSh/wbsgaYvX8hHotrV7qKxKIseX
	ukDzg1LCzvy9DbMzBqNAda8AmPu2XTnfwcsqY7Ioa4Uh2JHeUNWscbozLaAWmezrIA==
X-Gm-Gg: AZFdTZeKzOXR71PprFInE/ErqIOUjUZdqYQcaiGXIWcgPPmwsWkSmhD+jyk+oHY3yfe
	lhqbtfeGRYHMtyfTF8ccWvy+GdwFsWoNuVEfsm+vvf4k06pGNCHfLuSil7/unVzXljp8jx/1zOi
	5VzCLVe0gueUlatKlpFHcCknCG2hy0wKjvWDt5nGJpYQEqRbN1vVkq9OorwuYq8eALPFVkGO4OO
	tZkfPFjJazIBXxwzfJ+58FcysJPG3umA5sWVtvWRhGEjvUuWWiPpp6SlpCd2ooGWX3ObLb1AudN
	KCDQQdNVZPGL1lmlTLUxIMq1Ag7gJyfouw+IzJh41H4DXNtkNavkXPOqmq/tuJOLBRLNpQsRj/J
	rS7KiRB7vNVOak+ddtH7LtxyuzKytZwK1cjXhs3m0BP8IUhzeQe77hoMuwBrXZpRatXThYbVLFO
	hyEM94CxtOsYKi6G/w9DrQKD7vpENMl3d9nT3fKh0psH2ixRbUarXRtOzm9ZdjLYYgSs5sxX9zo
	Aa7Zpmn8eindz5n059XMjqYOA4XhTC/DjveNsv1LadSEYNK456Kcjqvk+Rzpq5aYWM037OqANiI
	nheq1l3/q/fPb6e/LpFXPXW8lQuJYzJ1lZ7RoQWwk14s7180ftid8Gxxv05vwBonZ/Z8YAyYc/I
	cs+LGvtY=
X-Received: by 2002:a17:902:ebc5:b0:2dd:ad73:5b6c with SMTP id d9443c01a7336-2f49f53bf92mr47254895ad.28.1797222275259;
        Sun, 13 Dec 2026 20:24:35 -0800 (PST)
Received: from google.com ([2a00:79e0:203d:7:66d9:e038:83a4:69b5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm29058415ad.53.2026.12.13.20.24.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:24:34 -0800 (PST)
Date: Mon, 14 Dec 2026 12:24:32 +0800
From: Chen-Yu Tsai <wenst@chromium.org>
To: Yong Zhang <zy349931@163.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] clk: don't enable parents when reparenting an orphan
 clock
Message-ID: <20261214042432.GA888917@google.com>
References: <20261213225123.31059-1-zy349931@163.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213225123.31059-1-zy349931@163.com>

On Mon, Dec 14, 2026 at 06:51:23AM +0800, Yong Zhang wrote:
> clk_core_reparent_orphans_nolock() uses __clk_set_parent_before() and
> __clk_set_parent_after() to migrate the prepare and enable counts of an
> orphan clock to its newly found parent.  No clock op runs there, the
> hardware mux is not touched, yet the helpers enable and disable the old
> and the new parent when CLK_OPS_PARENT_ENABLE is set.
> 
> That is unnecessary and can fail: the parent may be a PHY PLL that has
> not been initialised yet, so clk_core_prepare_enable() returns an error
> and the matching disable then warns about an unbalanced refcount.
> 
> Only enable the parents when the mux is really changed and leave the
> orphan path to the prepare and enable count migration.
> 
> Tested on the Xiaomi Pad 6S Pro (sm8550): the DSI PHY PLL is no longer
> prepared during the orphan reparent.
> 
> Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
> Signed-off-by: Yong Zhang <zy349931@163.com>
> ---

Please include a changelog in the footer here describing what changed in
v2 and v3. Folks have no idea what changed.

>  drivers/clk/clk.c | 32 ++++++++++++++++++++------------
>  1 file changed, 20 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4d2cc86bf..59e18db96 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -2164,7 +2164,8 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
>  }
>  
>  static struct clk_core *__clk_set_parent_before(struct clk_core *core,
> -					   struct clk_core *parent)
> +					   struct clk_core *parent,
> +					   bool enable_parents)
>  {
>  	unsigned long flags;
>  	struct clk_core *old_parent = core->parent;
> @@ -2189,8 +2190,12 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
>  	 * See also: Comment for clk_set_parent() below.
>  	 */
>  
> -	/* enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set */
> -	if (core->flags & CLK_OPS_PARENT_ENABLE) {
> +	/*
> +	 * Enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set, unless
> +	 * only the software topology is updated: no clock op runs in that
> +	 * case, and the parents may not be initialised yet.
> +	 */
> +	if ((core->flags & CLK_OPS_PARENT_ENABLE) && enable_parents) {
>  		clk_core_prepare_enable(old_parent);
>  		clk_core_prepare_enable(parent);
>  	}
> @@ -2211,7 +2216,8 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
>  
>  static void __clk_set_parent_after(struct clk_core *core,
>  				   struct clk_core *parent,
> -				   struct clk_core *old_parent)
> +				   struct clk_core *old_parent,
> +				   bool enable_parents)
>  {
>  	/*
>  	 * Finish the migration of prepare state and undo the changes done
> @@ -2223,7 +2229,7 @@ static void __clk_set_parent_after(struct clk_core *core,
>  	}
>  
>  	/* re-balance ref counting if CLK_OPS_PARENT_ENABLE is set */
> -	if (core->flags & CLK_OPS_PARENT_ENABLE) {
> +	if ((core->flags & CLK_OPS_PARENT_ENABLE) && enable_parents) {
>  		clk_core_disable_unprepare(parent);
>  		clk_core_disable_unprepare(old_parent);
>  	}
> @@ -2236,7 +2242,7 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
>  	int ret = 0;
>  	struct clk_core *old_parent;
>  
> -	old_parent = __clk_set_parent_before(core, parent);
> +	old_parent = __clk_set_parent_before(core, parent, true);
>  
>  	trace_clk_set_parent(core, parent);
>  
> @@ -2251,12 +2257,12 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
>  		clk_reparent(core, old_parent);
>  		clk_enable_unlock(flags);
>  
> -		__clk_set_parent_after(core, old_parent, parent);
> +		__clk_set_parent_after(core, old_parent, parent, true);
>  
>  		return ret;
>  	}
>  
> -	__clk_set_parent_after(core, parent, old_parent);
> +	__clk_set_parent_after(core, parent, old_parent, true);
>  
>  	return 0;
>  }
> @@ -2483,7 +2489,8 @@ static void clk_change_rate(struct clk_core *core)
>  	}
>  
>  	if (core->new_parent && core->new_parent != core->parent) {
> -		old_parent = __clk_set_parent_before(core, core->new_parent);
> +		old_parent = __clk_set_parent_before(core, core->new_parent,
> +						     true);
>  		trace_clk_set_parent(core, core->new_parent);
>  
>  		if (core->ops->set_rate_and_parent) {
> @@ -2496,7 +2503,8 @@ static void clk_change_rate(struct clk_core *core)
>  		}
>  
>  		trace_clk_set_parent_complete(core, core->new_parent);
> -		__clk_set_parent_after(core, core->new_parent, old_parent);
> +		__clk_set_parent_after(core, core->new_parent, old_parent,
> +				       true);
>  	}
>  
>  	if (core->flags & CLK_OPS_PARENT_ENABLE)
> @@ -3958,8 +3966,8 @@ static void clk_core_reparent_orphans_nolock(void)
>  		 */
>  		if (parent) {
>  			/* update the clk tree topology */
> -			__clk_set_parent_before(orphan, parent);
> -			__clk_set_parent_after(orphan, parent, NULL);
> +			__clk_set_parent_before(orphan, parent, false);
> +			__clk_set_parent_after(orphan, parent, NULL, false);
>  			__clk_recalc_accuracies(orphan);
>  			__clk_recalc_rates(orphan, true, 0);
>  
> -- 
> 2.56.1
> 
> 
