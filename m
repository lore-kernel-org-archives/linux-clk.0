Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757982;
	b=o2g3ArgVqE9RcGqKO07qrk/12rl9xF76ZSesDBHIa9dDLIA3DF4g828A6szZ4cNUONOq
	 0Tn2f6oR+DhLzJHqoGitIUZccRD6s41wYVut5BFYc/HZ7ITlSZzMCf6qT8xcVbwujjWwE
	 tbRPVa+DT9M3FTo21tQFplQdne6fgkELXYAcNhnTgGwZXFjZuq0zb4yyu26tDLGn7o+P8
	 yK+g9r469nH6EdYSZKloyDRjG7mUtRD9ffvw7ZOMG40jkfcVWMbGoyZS01rGmdSRoR8Vw
	 hSXsE/Vp9OhkudyyaJk6hggvRHIc4cx3CnwfcereKp1TObAhPWwAAW/vJs8VdoF5DGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757982;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RQ/5Mdq8sIGhyVNEpQO5hLx562p6/EcXnHw62fW6hWY=;
	b=MSDCosyYPYJoD7w9jPV+P5OIqTITduAjuja0DtSGIqfROJp5Tl3SIe4PT7HG8I22d/+V
	 octPalavy19rr34e7AYF+/WkrWP+c/5IYwKsWqa0vgbQQyoGfFcmRceuGLEyy+el6ktYq
	 xUbXk1stjxNropljzWV9sTHDXEPp4dYugTFCp9cEWukUapB9cHzHKwUyEgP525Jti/9jI
	 3/Tkap5qcRJhyyHXSeGUALK1ZSKEGyeD+HWdqhvytoVtOLgBLzjehfYg+TR+ipDwIYKLx
	 RjKEonLnyNROU7ZY5152atN6miLETzTGGUZd5yML2YW4CTT1I/cEL8I3QYTKFjof2mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ao9VflgN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11E5606A31D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 19:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ao9VflgN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8201F00A11;
	Tue,  8 Dec 2026 19:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757982;
	bh=RQ/5Mdq8sIGhyVNEpQO5hLx562p6/EcXnHw62fW6hWY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ao9VflgNVMhDJI1KTQkNEt2CNbVZ49IQZ8VoJKR4xSIz8IdVf9AFGZ5GCcnqMiT7u
	 moHSlKkjCHBYNiz4Xvt4TEWh8rZoYYtEY1KIwzxcEiFAEKYG0o42Db841w/J5KwHWs
	 E3YiMhnlKBAf8Gno1wbbphvWxVF0R/jcIOtPksKwcm2k6atxMEoNhMMStbUvs97onr
	 OFm6M1hEykHY8SzvdAOe6xWhiHlvwD1vTQeJ5aEW5ly0cI8bTPeD+LwROlt30QZaOq
	 gB+/WQNNm1JWhzXvIaGe+dcGPWr0mRfAsiKYMcsgWnhQptI1/s9helcojx8MfVBtpr
	 QuJ78nBL+mYog==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: Skip parent enable when reparenting unprepared
 orphan clocks
From: Brian Masney <masneyb@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261206-clk-orphan-reparent-unprepared-v1-1-fb54ee1ea2c0@gmail.com>
References: <20261206-clk-orphan-reparent-unprepared-v1-1-fb54ee1ea2c0@gmail.com>
Date: Tue, 08 Dec 2026 14:26:16 -0500
Message-Id: <179675797675.189647.7470236747690474295.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=2711; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=0QiwXiRvFmoiKTFbCTa9Li1BaizEkPArDOd8X2oCFeA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlIm/+5O55JhEZubfoZc2DiWILstIuaTH8SVczfvfjW
 JDbSoUNHSUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExEW4zhx/F6B2M/728vvROr
 wn2knS9e4OhJ4vObIqRTo/dp/yoVhr8yqzkFLoc9zn38eOHHo4YZ3+KmmH/1D7isfKLX+mulriE
 /AA==
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Lorenzo,

> Commit 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
> reverted commit f8f8f1d04494 ("clk: Don't touch hardware when reparenting
> during registration") so prepared or critical orphans migrate their
> prepare/enable counts to newly registered parents via
> __clk_set_parent_before() and __clk_set_parent_after().
> 
> When an orphan clock has prepare_count == 0 and carries
> CLK_OPS_PARENT_ENABLE, however, __clk_set_parent_before() still calls
> clk_core_prepare_enable(parent) and __clk_set_parent_after() immediately
> calls clk_core_disable_unprepare(parent), even though
> clk_core_reparent_orphans_nolock() never invokes ops->set_parent() and
> has no prepare/enable count to migrate. On platforms where a parent clock
> is active from the bootloader (e.g. continuous-splash display paths) or
> lives behind an unpowered domain during probe, that redundant enable and
> disable cycle needlessly toggles hardware state during registration.
> 
> Only call __clk_set_parent_before() and __clk_set_parent_after() when
> orphan->prepare_count is non-zero; otherwise update the software tree
> directly with clk_reparent() under clk_enable_lock().
> 
> Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
> Verified on Qualcomm SM8750 (OnePlus Pad 3) where unprepared orphan
> clocks carrying CLK_OPS_PARENT_ENABLE no longer transiently enable and
> disable newly registered parents during clock-controller registration.
> 
> Tooling note: patch formatting, upstream linux-next verification, and
> changelog drafting were assisted by Antigravity (Gemini 4 Neon).
> ---
>  drivers/clk/clk.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4f6396725057..480bec4d7f3c 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -3957,8 +3957,15 @@ static void clk_core_reparent_orphans_nolock(void)
>  		 */
>  		if (parent) {
>  			/* update the clk tree topology */
> -			__clk_set_parent_before(orphan, parent);
> -			__clk_set_parent_after(orphan, parent, NULL);
> +			if (orphan->prepare_count) {
> +				__clk_set_parent_before(orphan, parent);
> +				__clk_set_parent_after(orphan, parent, NULL);
> +			} else {
> +				unsigned long flags = clk_enable_lock();
> +
> +				clk_reparent(orphan, parent);
> +				clk_enable_unlock(flags);
> +			}

A comment on the if/else would be useful to add.

Also for any core clk changes need to be accompanied by kunit tests as a
separate patch.

Brian

-- 
Brian Masney <masneyb@kernel.org>
