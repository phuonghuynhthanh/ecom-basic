<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <title>${product.name}</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
        body{font-family:system-ui,-apple-system,Segoe UI,Roboto,Helvetica,Arial,sans-serif;background:#fafafa;margin:0}
        .container{max-width:1160px;margin:0 auto;padding:16px}
        .breadcrumb{font-size:13px;color:#888;margin-bottom:8px}
        .layout{display:grid;grid-template-columns:520px 1fr;gap:24px}
        @media (max-width:992px){.layout{grid-template-columns:1fr}}

        .panel{background:#fff;border-radius:12px;box-shadow:0 2px 12px rgba(0,0,0,.06);padding:16px;display:flex;flex-direction:column;gap:14px}
        .title{font-size:22px;font-weight:700;line-height:1.35;margin:0}
        .priceBox{background:#fff5f1;border:1px dashed #ffd3c7;color:#ee4d2d;padding:12px;border-radius:12px;font-size:22px;font-weight:800}
        .muted{color:#555;white-space:pre-wrap}

        .section{display:flex;gap:12px;align-items:flex-start}
        .label{width:120px;color:#666;flex-shrink:0;margin-top:8px}
        .options{display:flex;flex-wrap:wrap;gap:10px}
        .opt{position:relative}
        .opt input{position:absolute;opacity:0;pointer-events:none}
        .opt label{display:inline-block;border:1px solid #eee;border-radius:10px;padding:8px 12px;background:#fff;cursor:pointer}
        .opt input:checked + label{border-color:#ee4d2d;color:#ee4d2d;box-shadow:0 0 0 3px rgba(238,77,45,.08)}

        .qty{display:flex;align-items:center;border:1px solid #eee;border-radius:10px;overflow:hidden}
        .qty button{width:36px;height:36px;border:0;background:#f6f6f6;cursor:pointer;font-size:18px}
        .qty input{width:56px;height:36px;text-align:center;border:0}
        .actions{display:flex;gap:12px;flex-wrap:wrap}
        .btn{padding:12px 16px;border-radius:10px;border:1px solid #ee4d2d;background:#fff;color:#ee4d2d;cursor:pointer}
        .btn.primary{background:#ee4d2d;color:#fff}

        /* ===== Gallery like Shopee ===== */
        .gallery{position:sticky;top:12px;align-self:start}
        .carousel{position:relative;border-radius:12px;background:#fff;box-shadow:0 2px 12px rgba(0,0,0,.06);overflow:hidden}
        .carousel .viewport{width:100%;aspect-ratio:1/1;overflow:hidden;touch-action:pan-y}
        .carousel .track{display:flex;height:100%;transition:transform .28s ease}
        .carousel .slide{min-width:100%;height:100%}
        .carousel .slide img{width:100%;height:100%;object-fit:cover;display:block}

        .carousel .nav{
            position:absolute;top:50%;transform:translateY(-50%);
            width:40px;height:40px;border:0;border-radius:50%;
            background:rgba(0,0,0,.45);color:#fff;cursor:pointer
        }
        .carousel .prev{left:10px} .carousel .next{right:10px}
        .carousel .nav:disabled{opacity:.35;cursor:not-allowed}

        .thumbs{display:grid;grid-template-columns:repeat(5,1fr);gap:8px;margin-top:8px}
        .thumbs button{border:2px solid transparent;border-radius:8px;background:#fff;cursor:pointer;padding:0;overflow:hidden}
        .thumbs button.active{border-color:#ee4d2d}
        .thumbs img{width:100%;aspect-ratio:1/1;object-fit:cover;display:block}
    </style>
</head>
<body>
<div class="container">
    <div class="breadcrumb">
        <a href="<c:url value='/products'/>">Sản phẩm</a> / <span>${product.name}</span>
    </div>

    <div class="layout">
        <!-- =================== GALLERY =================== -->
        <div class="gallery">
            <div class="carousel" id="prodCarousel" data-index="0">
                <button class="nav prev" type="button" aria-label="Prev">&#10094;</button>
                <button class="nav next" type="button" aria-label="Next">&#10095;</button>
                <div class="viewport">
                    <div class="track" id="carouselTrack">
                        <!-- Slide 0: ảnh chính hoặc placeholder -->
                        <c:choose>
                            <c:when test="${not empty product.imageUrl}">
                                <div class="slide" data-src="<c:url value='/images/${product.imageUrl}'/>">
                                    <img src="<c:url value='/images/${product.imageUrl}'/>" alt="${product.name}" />
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="slide" data-src="https://via.placeholder.com/800?text=No+Image">
                                    <img src="https://via.placeholder.com/800?text=No+Image" alt="${product.name}" />
                                </div>
                            </c:otherwise>
                        </c:choose>

                        <!-- Các slide ảnh phụ của sản phẩm -->
                        <c:forEach var="img" items="${product.imageUrls}">
                            <div class="slide" data-src="${pageContext.request.contextPath}/images/${img}">
                                <img src="${pageContext.request.contextPath}/images/${img}" alt="${product.name}" />
                            </div>
                        </c:forEach>

                        <!-- Các slide ảnh của biến thể (nếu có) -->
                        <c:forEach var="v" items="${variants}">
                            <c:if test="${not empty v.imageUrl}">
                                <div class="slide" data-src="<c:url value='/images/${v.imageUrl}'/>" data-variant-id="${v.id}">
                                    <img src="<c:url value='/images/${v.imageUrl}'/>" alt="${v.name}" />
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Thumbnails: ảnh chính + phụ + ảnh biến thể -->
            <div class="thumbs" id="thumbs">
                <!-- Thumb cho ảnh chính hoặc placeholder -->
                <c:choose>
                    <c:when test="${not empty product.imageUrl}">
                        <button type="button" class="thumb active" data-index="0">
                            <img src="<c:url value='/images/${product.imageUrl}'/>" alt="">
                        </button>
                    </c:when>
                    <c:otherwise>
                        <button type="button" class="thumb active" data-index="0">
                            <img src="https://via.placeholder.com/200?text=No+Image" alt="">
                        </button>
                    </c:otherwise>
                </c:choose>

                <!-- Thumb ảnh phụ -->
                <c:forEach var="img" items="${product.imageUrls}" varStatus="s">
                    <button type="button" class="thumb" data-index="${s.index + 1}">
                        <img src="${pageContext.request.contextPath}/images/${img}" alt="">
                    </button>
                </c:forEach>

                <!-- Thumb ảnh biến thể (gắn data-variant-id để auto chọn radio khi bấm) -->
                <c:forEach var="v" items="${variants}">
                    <c:if test="${not empty v.imageUrl}">
                        <%
                            // Không thể tính chỉ số trong scriptlet vì JSTL đang chạy; nên ta sẽ map theo src trong JS.
                        %>
                        <button type="button" class="thumb" data-variant-id="${v.id}">
                            <img src="<c:url value='/images/${v.imageUrl}'/>" alt="">
                        </button>
                    </c:if>
                </c:forEach>
            </div>
        </div>

        <!-- =================== INFO =================== -->
        <div class="panel">
            <h1 class="title">${product.name}</h1>

            <div class="priceBox" id="priceText">
                <c:choose>
                    <c:when test="${product.priceMin != null && product.priceMax != null && product.priceMin ne product.priceMax}">
                        <fmt:formatNumber value="${product.priceMin}" type="number" maxFractionDigits="0"/>đ –
                        <fmt:formatNumber value="${product.priceMax}" type="number" maxFractionDigits="0"/>đ
                    </c:when>
                    <c:otherwise>
                        <fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0"/>đ
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Biến thể -->
            <c:if test="${not empty variants}">
                <div class="section">
                    <div class="label">Phân loại</div>
                    <div class="options" id="variantOptions">
                        <c:forEach var="v" items="${variants}">
                            <div class="opt">
                                <input type="radio" name="variant" id="v${v.id}" value="${v.id}"
                                       data-price="${v.price != null ? v.price : product.price}"
                                       data-image="<c:if test='${not empty v.imageUrl}'><c:url value='/images/${v.imageUrl}'/></c:if>">
                                <label for="v${v.id}">${v.name}</label>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:if>

            <!-- Số lượng -->
            <div class="section">
                <div class="label">Số lượng</div>
                <div class="qty">
                    <button type="button" onclick="changeQty(-1)">−</button>
                    <input id="qty" type="number" min="1" value="1">
                    <button type="button" onclick="changeQty(1)">+</button>
                </div>
            </div>

            <!-- Actions -->
            <div class="actions">
                <!-- FORM MUA NGAY -->
                <form id="buyNowForm" action="<c:url value='/buy-now'/>" method="post" style="margin:0">
                    <input type="hidden" name="productId" value="${product.id}">
                    <input type="hidden" name="variantId" id="bn_variantId">
                    <input type="hidden" name="qty" id="bn_qty" value="1">
                    <c:if test="${not empty _csrf}">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    </c:if>
                    <button type="button" class="btn" onclick="doBuyNow()">Mua ngay</button>
                </form>

                <!-- FORM THÊM VÀO GIỎ (tuỳ chọn) -->
                <form id="addForm" action="<c:url value='/add-product-from-view-detail'/>" method="post" style="margin:0">
                    <input type="hidden" name="id" value="${product.id}">
                    <input type="hidden" name="variantId" id="variantId">
                    <input type="hidden" name="quantity" id="quantity" value="1">
                    <c:if test="${not empty _csrf}">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    </c:if>
                    <button class="btn primary" type="submit" onclick="beforeSubmit(event)">Thêm vào giỏ</button>
                </form>
            </div>

            <div class="muted">
                <c:out value="${product.description}"/>
            </div>
        </div>
    </div>
</div>

<script>
    // ===== Helpers =====
    const priceTextEl = document.getElementById('priceText');
    const qtyEl = document.getElementById('qty');
    const variantRadios = Array.from(document.querySelectorAll('input[name="variant"]'));
    const variantIdInput = document.getElementById('variantId');   // form giỏ
    const bnVariantId = document.getElementById('bn_variantId');   // form mua ngay
    const quantityInput = document.getElementById('quantity');     // form giỏ
    const bnQty = document.getElementById('bn_qty');               // form mua ngay

    function formatVND(n){ if(n==null)return ''; return new Intl.NumberFormat('vi-VN').format(n)+'đ'; }
    function changeQty(d){ const v = Math.max(1, (parseInt(qtyEl.value||'1',10)+d)); qtyEl.value = v; }
    function beforeSubmit(e){
        quantityInput.value = Math.max(1, parseInt(qtyEl.value||'1',10));
        if(variantRadios.length>0 && !variantRadios.some(r=>r.checked)){
            alert('Vui lòng chọn phân loại trước khi thêm vào giỏ.');
            if(e) e.preventDefault();
        }
    }
    function doBuyNow(){
        bnQty.value = Math.max(1, parseInt(qtyEl.value||'1',10));
        if(variantRadios.length > 0){
            const checked = variantRadios.find(r=>r.checked);
            if(!checked){
                alert('Vui lòng chọn phân loại trước khi mua ngay.');
                return;
            }
            bnVariantId.value = checked.value;
        }
        document.getElementById('buyNowForm').submit();
    }

    // Đồng bộ khi đổi variant (để cả 2 form cập nhật)
    variantRadios.forEach(r=>{
        r.addEventListener('change', ()=>{
            if (variantIdInput) variantIdInput.value = r.value;
            bnVariantId.value = r.value;

            const price = r.dataset.price ? Number(r.dataset.price) : null;
            const img = (r.dataset.image || '').trim();
            if(price) priceTextEl.textContent = formatVND(price);

            if(img){
                // nếu ảnh biến thể trùng trong slides thì nhảy tới
                const i = idxOfSlideBySrc(img);
                if(i >= 0){ goTo(i); }
                else {
                    // fallback: thay ảnh slide hiện tại cho phản hồi tức thì
                    const cur = slides()[index]?.querySelector('img');
                    if(cur){
                        slides()[index].setAttribute('data-src', img);
                        cur.src = img;
                    }
                }
                // đồng bộ thumb active theo src
                const tIdx = idxOfThumbBySrc(img);
                if(tIdx >= 0) goTo(tIdx);
            }
        });
    });

    // ===== Carousel =====
    const carousel = document.getElementById('prodCarousel');
    const track = document.getElementById('carouselTrack');
    const prevBtn = carousel.querySelector('.prev');
    const nextBtn = carousel.querySelector('.next');
    const thumbsWrap = document.getElementById('thumbs');

    let index = 0;
    function slides(){ return Array.from(track.querySelectorAll('.slide')); }
    function thumbs(){ return Array.from(thumbsWrap.querySelectorAll('.thumb')); }

    function clamp(i){ const n = slides().length; return Math.max(0, Math.min(i, n - 1)); }
    function goTo(i){
        index = clamp(i);
        const w = carousel.querySelector('.viewport').clientWidth;
        track.style.transform = `translateX(${-index * w}px)`;
        const N = slides().length;
        prevBtn.disabled = index === 0;
        nextBtn.disabled = index === N - 1;
        thumbs().forEach((b,idx)=> b.classList.toggle('active', idx === index));
    }
    function idxOfSlideBySrc(src){
        if(!src) return -1;
        return slides().findIndex(sl => sl.getAttribute('data-src') === src);
    }
    function idxOfThumbBySrc(src){
        if(!src) return -1;
        return thumbs().findIndex(b => {
            const im = b.querySelector('img');
            return im && (im.getAttribute('src') === src);
        });
    }

    // Gán data-index cho mọi thumb theo thứ tự slide, nếu chưa có
    (function syncThumbIndices(){
        const listSlides = slides().map(sl => sl.getAttribute('data-src'));
        const tbs = thumbs();
        let cursor = 0;
        tbs.forEach(tb => {
            const img = tb.querySelector('img');
            if(!img) return;
            const src = img.getAttribute('src');
            let idx = listSlides.indexOf(src);
            if(idx === -1){ // với các thumb biến thể không có trong listSlides (hiếm)
                // tạm thời map theo thứ tự
                idx = cursor;
            }
            tb.dataset.index = String(idx);
            cursor++;
        });
    })();

    // Thumbnail click
    thumbs().forEach(btn=>{
        btn.addEventListener('click', ()=>{
            const i = parseInt(btn.dataset.index, 10);
            if(!Number.isNaN(i)) goTo(i);
            // tự chọn radio khi thumb là của biến thể
            const vid = btn.getAttribute('data-variant-id');
            if(vid){
                const r = document.querySelector(`input[name="variant"][value="${vid}"]`);
                if(r && !r.checked){ r.checked = true; r.dispatchEvent(new Event('change')); }
            }
        });
    });

    prevBtn.addEventListener('click', ()=> goTo(index - 1));
    nextBtn.addEventListener('click', ()=> goTo(index + 1));
    window.addEventListener('resize', ()=> goTo(index));

    // Swipe / Drag
    (function enableSwipe(){
        const viewport = carousel.querySelector('.viewport');
        let startX = 0, curX = 0, dragging = false, startTx = 0;
        const vw = ()=> viewport.clientWidth;

        function onDown(x){
            dragging = true; startX = x; curX = x;
            startTx = -index * vw();
            track.style.transition = 'none';
        }
        function onMove(x){
            if(!dragging) return;
            curX = x;
            const dx = curX - startX;
            track.style.transform = `translateX(${startTx + dx}px)`;
        }
        function onUp(){
            if(!dragging) return;
            dragging = false;
            track.style.transition = 'transform .28s ease';
            const dx = curX - startX;
            const threshold = vw() * 0.15;
            if (dx > threshold) goTo(index - 1);
            else if (dx < -threshold) goTo(index + 1);
            else goTo(index);
        }
        viewport.addEventListener('mousedown', e=> onDown(e.clientX));
        window.addEventListener('mousemove', e=> onMove(e.clientX));
        window.addEventListener('mouseup', onUp);

        viewport.addEventListener('touchstart', e=> onDown(e.touches[0].clientX), {passive:true});
        viewport.addEventListener('touchmove', e=> onMove(e.touches[0].clientX), {passive:true});
        viewport.addEventListener('touchend', onUp);
    })();

    // Keyboard arrows
    window.addEventListener('keydown', (e)=>{
        if(e.key === 'ArrowLeft') goTo(index - 1);
        if(e.key === 'ArrowRight') goTo(index + 1);
    });

    // Khởi tạo
    goTo(0);
</script>
</body>
</html>
