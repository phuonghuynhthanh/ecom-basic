<%@ page pageEncoding="UTF-8" %>
<svg class="market" viewBox="0 0 680 320" aria-hidden="true" fill="var(--paper)" stroke="var(--ink)" stroke-width="2.6" stroke-linejoin="round" stroke-linecap="round">
    <defs>
        <g id="booth">
            <path d="M14 51h172v144H14z"/>
            <path fill="var(--tint)" d="M25 68h150v65H25z"/>
            <path fill="currentColor" d="M8 133h184v11H8zm12 11h160v51H20z"/>
            <path stroke="var(--paper)" opacity=".55" d="M36 153v33m16-33v33m16-33v33m16-33v33m16-33v33m16-33v33m16-33v33m16-33v33m16-33v33"/>
            <path fill="currentColor" d="M0 42 19 0h162l19 42v12a10 10 0 0 1-20 0 10 10 0 0 1-20 0 10 10 0 0 1-20 0 10 10 0 0 1-20 0 10 10 0 0 1-20 0 10 10 0 0 1-20 0 10 10 0 0 1-20 0 10 10 0 0 1-20 0 10 10 0 0 1-20 0 10 10 0 0 1-20 0z"/>
            <path d="M35 0h16L40 42v12a10 10 0 0 1-20 0V42zm32 0h16l-3 42v12a10 10 0 0 1-20 0V42zm32 0h16l5 42v12a10 10 0 0 1-20 0V42zm32 0h16l13 42v12a10 10 0 0 1-20 0V42zm32 0h18l19 42v12a10 10 0 0 1-20 0V42z"/>
            <path d="M0 42h200"/>
        </g>
        <g id="bag">
            <path fill="none" d="M11 17V9a9 9 0 1 1 18 0v8"/>
            <path fill="currentColor" d="M4 14h32l4 36H0z"/>
            <path d="M11 20v1m18-1v1"/>
        </g>
        <g id="plant">
            <path fill="var(--awning-olive)" d="M0 0q-39-27-26-44 15-5 26 36-13-59 3-61 15 1 4 55 16-43 27-29Q40-30 8 0Z"/>
            <path d="M-19-5h44l-6 35h-32z"/>
        </g>
    </defs>
    <g stroke="none">
        <circle cx="481" cy="74" r="54" fill="var(--action)"/>
        <path fill="var(--canopy)" d="M28 264V139h49V86h34V48h60v56h65v40h187v-36h80V75h50v53h58v47h45v89z"/>
        <path d="M35 75q6-15 26-14 15-38 48-11 21-2 27 25zm380 12q4-17 27-15 15-30 40-6 15-2 21 21z"/>
    </g>
    <path fill="none" d="M82 20q112 66 222 4M305 24q137 77 320 6M543 17q7-4 13 4 4-9 12-7"/>
    <path fill="var(--awning-orange)" d="m123 39 21 7-18 16zm263 15 25 4-15 18z"/>
    <path fill="var(--awning-plum)" d="m173 51 23 2-13 20zm273 10h25l-12 19z"/>
    <path fill="var(--awning-blue)" d="m226 51 21-5-6 22zm277 8 23-4-7 22z"/>
    <path fill="var(--awning-olive)" d="m332 37 22 9-19 14zm228 11 22-7-6 23z"/>
    <path d="M13 275h654m-531 15h97m-36 13h56m245-12h79"/>
    <use href="#booth" transform="translate(42 122) scale(.78)" color="var(--awning-blue)"/>
    <use href="#booth" transform="translate(459 111) scale(.84)" color="var(--awning-plum)"/>
    <use href="#booth" transform="translate(213 80)" color="var(--awning-orange)"/>
    <g transform="translate(71 179) scale(.7)">
        <path fill="var(--awning-olive)" d="M0 13 25 0q12 19 24 0l25 13-11 20-10-6v37H20V27l-10 6z"/>
        <path d="M25 0q12 31 24 0" fill="none"/>
        <use href="#bag" x="87" y="19" color="var(--action)"/>
    </g>
    <g transform="translate(253 155)">
        <rect width="81" height="52" rx="4" fill="var(--awning-slate)"/>
        <path d="M-9 52h99l-5 6H-4z"/>
        <circle cx="40" cy="26" r="5"/>
        <rect x="98" y="14" width="24" height="44" rx="4"/>
        <path d="M106 20h8m-6 32h4"/>
    </g>
    <use href="#bag" x="496" y="172" color="var(--canopy)"/>
    <use href="#bag" x="544" y="172" color="var(--awning-olive)"/>
    <use href="#plant" x="46" y="245"/>
    <use href="#plant" x="624" y="245"/>
    <g transform="translate(369 262)" fill="none">
        <circle r="32" stroke-width="5"/>
        <circle cx="113" r="32" stroke-width="5"/>
        <path d="m0 0 40-51L57 0H0m57 0 39-46m17 46L87-79h15M40-50l-5-12H22h25m5 62 13 11h8" stroke-width="4"/>
        <path fill="var(--canopy)" d="M95-67h45l-7 24h-31z"/>
        <path d="M102-55h33m-26-10 4 21m14-21-3 21"/>
        <circle cx="57" r="7" fill="var(--paper)"/>
    </g>
</svg>
