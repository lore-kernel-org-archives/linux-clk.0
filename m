Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157711;
	b=UQ8n3A0CV3Y9IFvqCENarQkMUNEu1uI89SBA0qiSNCg3raKznd8nk1HCrojktV6Wx7qy
	 7PZqRdztZD2J25wP1y13LFXVRJU6UeIuXpMkyKIzDzOplGt0AHXqEc5lZgmFZmLL/p5LP
	 0mMHIbN4TaCLeQ8yEWuNDGa2ULak0J3a+sEFHgSX7n1ildQihEJ7qmXbzl+ECmX/jZnGw
	 8bjqFYHeJ7oIRebIwqjiMxuYEV3o0U3BpUUHz37oOAHc9pT/VO+pvwmbp/E4kmC4/Scyd
	 r9xPqejBTPCWJ/gUqOa3+ilb/AiXV3dKZECLwQwYVO9OABf65zFDsP663HQ79G0JzwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z/F6azz6qCANiBB61rqGTWoHlahF7iy6mvMFMtZmhiQ=;
	b=rxyiXgCoVupyVceRQsMGrbF061UwjMxorQoGiH/z4+P6dCGm9maj4JeeR8z7I/+O7t91
	 rUpl7UrKyop/8JMRCFDJhZf+cyxzAhJqQ3RKtK0EfEJeBxF77Rvdr7tPv7sPbArkmkpM4
	 Nag4FUkZCpBrW1xD4itX2bn1Xpfo3IeuCV76uTSNKl0ZhwYWUrreNYxWwGp++lxmPt1b2
	 q4a0X84lw8HUYw2Qu83rQlGilPMqLQPTDZvnJUGY6xfEoQRsnX9uhyUx1p5/vdxjqscX8
	 qSWO+b4mh7N+cDyNQuQLor4E9XDq7BW4xoWp0RvB+hkCq3EpkpJpbuo2j2tJIoAOm0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFuYH+1Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC87606A32D;
	Sun, 13 Dec 2026 10:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFuYH+1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1BC1F00936;
	Sun, 13 Dec 2026 10:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157710;
	bh=z/F6azz6qCANiBB61rqGTWoHlahF7iy6mvMFMtZmhiQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QFuYH+1Qp2cugx3owx4Vft8TA6hjpswtjAGVvaAOpX/aYr5DR0o3IqHkQuAD45fAp
	 arFTYpYi+CT8TVZIypcjutIRnnRCD6dIrpNWtPWBOv8u13y9Mi4HaSoXpbenL1djbq
	 hCKgjPHGuS9jqv86UDVM5ExoP0YCWsstPjj2isOkRQI56DmaHHTHY4nGcWe2K0r01U
	 BA5hIFLqGPHvtRbDBsstlHlTzLqaoDjRj28Eld9CEpg7qQ55/64X21HjU+D47RMhSA
	 iFkizQwlXiEUSF+B7VG9x3+yYBI/nhd/BVoJYmNBhmPw/7yreQrVwax0WcS6VN7Dfz
	 sz6e70fcXrSkw==
Message-ID: <sashiko-outbox-266634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 15/22] drm/meson: t7: add a cursor plane
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-16-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-16-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:28:29 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/meson: t7: DMA use-after-free of old cursor fb on legacy
  cursor updates
- [High] drm/meson: t7: DMA base address underflow on left/top-clipped
  cursor
- [Medium] drm/meson: t7: missing 12-bit stride upper bound in
  t7_plane_atomic_check()
- [Medium] drm/meson: t7: missing async plane hooks stalls legacy cursor
  updates
- [Low] drm/meson: t7: cursor size checked on clipped rect in
  t7_plane_atomic_check()
- [Low] drm/meson: wrong legacy cursor rationale in
  t7_crtc_atomic_flush()
--

commit c76d496788318f6576bb543dee233f2cdf1d4eef
Author: Lucas Tanure <tanure@linux.com>

drm/meson: t7: add a cursor plane

This commit adds a 256x256 cursor plane backed by OSD2 on blend input 1 and
updates t7_crtc_atomic_flush() to complete any still-pending vblank event
when a new event arrives.

> diff --git a/drivers/gpu/drm/meson/meson_t7_drv.c b/drivers/gpu/drm/meson=
/meson_t7_drv.c
> index c55f32c646d46..6d418046b0c1c 100644
> --- a/drivers/gpu/drm/meson/meson_t7_drv.c
> +++ b/drivers/gpu/drm/meson/meson_t7_drv.c

[ ... ]

> @@ -334,8 +360,7 @@ static int t7_plane_atomic_check(struct drm_plane *pl=
ane,
>  		cs =3D drm_atomic_get_new_crtc_state(state, ps->crtc);
> =20
>  	ret =3D drm_atomic_helper_check_plane_state(ps, cs, DRM_PLANE_NO_SCALIN=
G,
> -						  DRM_PLANE_NO_SCALING, false,
> -						  true);
> +						  DRM_PLANE_NO_SCALING, cursor, true);
>  	if (ret || !ps->visible)
>  		return ret;

[Severity: High]
Can allowing negative cursor coordinates underflow the DMA base address in
t7_plane_atomic_update()?

When the cursor is clipped at the left or top edge (crtc_x < 0 or crtc_y < =
0),
drm_atomic_helper_check_plane_state() advances ps->src.x1/y1 while leaving
ps->src_x/src_y at 0.  drm_fb_dma_get_gem_addr() uses the unclipped
ps->src_x/src_y, so the subtraction below underflows addr below the start of
the framebuffer:

drivers/gpu/drm/meson/meson_t7_drv.c:t7_plane_atomic_update() {
    ...
	u32 src_x =3D ps->src.x1 >> 16, src_y =3D ps->src.y1 >> 16;
    ...
	addr =3D drm_fb_dma_get_gem_addr(fb, ps, 0);
	addr -=3D src_y * fb->pitches[0] + src_x * fb->format->cpp[0];
    ...
}

When (src_x * cpp) & 0xf is non-zero, s->addr =3D addr >> 4 rounds down to =
the
previous 16-byte boundary and OSD2 performs out-of-bounds DMA reads before
the framebuffer; even when aligned, the subtraction cancels the clipped
src_x/src_y programmed into BLK0_CFG_W1/W2 and breaks left/top clipping.
Computing the base address directly as
drm_fb_dma_get_gem_obj(fb, 0)->dma_addr + fb->offsets[0] avoids this.

> @@ -343,6 +368,10 @@ static int t7_plane_atomic_check(struct drm_plane *p=
lane,
>  	if (ps->fb->offsets[0] & 0xf || ps->fb->pitches[0] & 0xf)
>  		return -EINVAL;

[Severity: Medium]
Should this also reject ps->fb->pitches[0] >=3D SZ_64K?

t7_plane_atomic_update() sets s->stride =3D fb->pitches[0] >> 4, and
t7_osd_write() writes s->stride into a 12-bit field of osd->blk2_cfg_w4.
DRM core allows pitches >=3D 65536 bytes, so without an upper-bound check h=
ere
such framebuffers silently truncate modulo 65536, corrupting DMA line
stepping (and amplifying the negative-offset address underflow above).

> +	if (cursor && (drm_rect_width(&ps->src) >> 16 > T7_CURSOR_SIZE ||
> +		       drm_rect_height(&ps->src) >> 16 > T7_CURSOR_SIZE))
> +		return -EINVAL;

[Severity: Low]
Is checking the clipped ps->src rectangle after the !ps->visible early retu=
rn
intended here?

drm_atomic_helper_check_plane_state() clips ps->src in place against the CR=
TC
bounds, so an oversized (> 256x256) cursor passes atomic_check while
off-screen or clipped at an edge to <=3D 256x256 and then fails with -EINVAL
once moved onto the screen.  Checking the unclipped ps->src_w >> 16 and
ps->src_h >> 16 before the !ps->visible return would make validation
consistent regardless of cursor position.

[ ... ]

> @@ -588,8 +618,16 @@ static void t7_crtc_atomic_flush(struct drm_crtc *cr=
tc,
>  		drm_crtc_vblank_put(crtc);
>  	t7->vbl_held =3D true;
> =20
> -	if (event)
> +	/*
> +	 * A legacy cursor update does not wait for the previous flip, so an
> +	 * older event can still be pending here. Its frame is replaced by
> +	 * this one, so complete it now.
> +	 */
> +	if (event) {
> +		if (t7->event)
> +			drm_crtc_send_vblank_event(crtc, t7->event);
>  		t7->event =3D event;
> +	}

[Severity: Low]
Is this comment (and the matching paragraph in the commit message) accurate?

Because t7_plane_helper_funcs does not implement atomic_async_update, legacy
cursor updates take the normal commit_tail() ->
drm_atomic_helper_wait_for_dependencies() path and do wait for the previous
commit's flip_done.  In addition, drm_atomic_helper_setup_commit() leaves
new_crtc_state->event NULL when state->legacy_cursor_update is set, so lega=
cy
cursor updates never enter the if (event) branch here; in normal operation
t7->event is already NULL unless drm_crtc_commit_wait() hit its 10-second
timeout.

[ ... ]

> @@ -913,7 +953,14 @@ static int t7_kms_init(struct meson_t7_drm *t7)
>  	if (IS_ERR(primary))
>  		return PTR_ERR(primary);
> =20
> -	ret =3D drmm_crtc_init_with_planes(drm, &t7->crtc, primary, NULL,
> +	cursor =3D t7_plane_create(t7, &t7_osd2, DRM_PLANE_TYPE_CURSOR,
> +				 BIT(DRM_MODE_BLEND_PIXEL_NONE) |
> +				 BIT(DRM_MODE_BLEND_PREMULTI) |
> +				 BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (IS_ERR(cursor))
> +		return PTR_ERR(cursor);

[Severity: Medium]
Should t7_plane_helper_funcs implement atomic_async_check and
atomic_async_update for this cursor plane?

Without atomic_async_update, drm_atomic_helper_async_check() returns -EINVAL
and every legacy cursor ioctl falls back to synchronous commit_tail() ->
drm_atomic_helper_wait_for_dependencies().  Whenever a primary-plane flip is
in flight, pointer moves stall the caller for up to 1-2 vblanks while holdi=
ng
crtc->mutex and plane->mutex.

> +	ret =3D drmm_crtc_init_with_planes(drm, &t7->crtc, primary, cursor,
>  					 &t7_crtc_funcs, "venc0");

[Severity: High]
Can attaching the cursor plane here cause a DMA use-after-free of the old
cursor framebuffer on legacy cursor updates?

With crtc->cursor set, DRM_IOCTL_MODE_CURSOR and DRM_IOCTL_MODE_CURSOR2 go
through drm_atomic_helper_update_plane() or disable_plane(), which set
state->legacy_cursor_update =3D true.  In drm_atomic_helper_setup_commit(),
that flag completes flip_done immediately and leaves state->crtcs[i].commit
NULL, so drm_atomic_helper_wait_for_flip_done() in t7_atomic_commit_tail()
returns without waiting for vsync.

drm_atomic_helper_cleanup_planes() and atomic state teardown then drop the
last reference to the old cursor framebuffer (drm_mode_cursor_universal()
already dropped its temporary reference) while t7_crtc_atomic_flush() only
staged the new OSD2 state in t7->osd_pend[1] for a later t7_vsync_irq().  If
userspace destroys the old cursor BO before that vsync latches OSD2,
dma_free_wc() frees the backing DMA pages while OSD2 is still scanning out
from them, risking display corruption, IOMMU faults, or transient disclosure
of reallocated CMA pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D15
