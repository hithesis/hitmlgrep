%% Generated from hitmlgrep.dtx. Edit the .dtx file and run luatex hitmlgrep.ins.
\NeedsTeXFormat{LaTeX2e}
\ProvidesExplClass{hitmlgrep}{2026-12-22}{2026.12.22}{哈尔滨工业大学研究生《机器学习理论与算法》课程实验报告 LaTeX 模板}

\RequirePackage{iftex,fix-cm,etoolbox}
\sys_if_engine_luatex:F {\RequireXeTeX}
\LoadClass[a4paper,oneside]{article}
\RequirePackage[preset=none]{docxlike}
\RequirePackage{graphicx,array,longtable,booktabs,caption,subcaption,xcolor,listings,tcolorbox}
\tcbuselibrary{listings,skins,breakable}
\RequirePackage{enumitem}
\setlist[itemize,enumerate,description]{nosep}

\cs_new_protected:Npn \__hitmlgrep_caption_font:
  {\docxlike_style_use_no_strut:nF {Caption}{}}
\cs_new:Npn \__hitmlgrep_caption_sep: {.\space}
\renewcommand\tablename{表}
\DeclareCaptionFont{hitmlgrep}{\__hitmlgrep_caption_font:}
\DeclareCaptionLabelFormat{hitmlgrep}{#1#2}
\DeclareCaptionLabelSeparator{hitmlgrep}{\__hitmlgrep_caption_sep:}
\captionsetup{font=hitmlgrep,labelformat=hitmlgrep,labelsep=hitmlgrep,justification=centering,skip=0bp}
\captionsetup[table]{position=top}
\captionsetup[figure]{name=图,position=bottom}
\renewcommand\thesubfigure{(\alph{subfigure})}
\cs_set:Npn \p@subfigure {\thefigure\nobreakspace{}}
\DeclareCaptionLabelSeparator{hitmlgrepsub}{\hspace{0.5em}}
\captionsetup[subfigure]{font=hitmlgrep,labelformat=simple,labelsep=hitmlgrepsub,
  position=bottom,justification=centering,skip=0bp,hypcap=true}
\captionsetup{subrefformat=simple}

\RequirePackage{fontspec}
\tl_new:N \g__hitmlgrep_song_font_tl
\tl_new:N \g__hitmlgrep_hei_font_tl
\tl_new:N \g__hitmlgrep_serif_font_tl
\tl_new:N \g__hitmlgrep_mono_font_tl
\msg_new:nnn {hitmlgrep}{font-unavailable}{No~available~font~in:~#1.}
\prg_new_protected_conditional:Npnn \__hitmlgrep_font_available:n #1 {T}
  {
    \bool_set_false:N \l_tmpa_bool
    \sys_if_engine_luatex:T
      {\tl_if_in:nnF {#1}{.}
        {\docxlike_font_if_indexed:nT {#1}{\bool_set_true:N \l_tmpa_bool}}}
    \bool_if:NTF \l_tmpa_bool {\prg_return_true:}
      {\fontspec_font_if_exist:nTF {#1}{\prg_return_true:}{\prg_return_false:}}
  }
\cs_new_protected:Npn \__hitmlgrep_font_pick:nN #1#2
  {
    \clist_map_inline:nn {#1}
      {
        \__hitmlgrep_font_available:nT {##1}
          {\tl_gset:Nn #2 {##1} \clist_map_break:}
      }
    \tl_if_empty:NT #2 {\msg_fatal:nnn {hitmlgrep}{font-unavailable}{#1}}
  }
\__hitmlgrep_font_pick:nN
  {SimSun,FZShuSong-Z01,FZShuSong-Z01S,Noto~Serif~CJK~SC,Songti~SC,FandolSong-Regular.otf}
  \g__hitmlgrep_song_font_tl
\__hitmlgrep_font_pick:nN
  {SimHei,FZHei-B01,FZHei-B01S,Heiti~SC,Noto~Sans~CJK~SC,FandolHei-Regular.otf}
  \g__hitmlgrep_hei_font_tl
\__hitmlgrep_font_pick:nN {Times~New~Roman,TeX~Gyre~Termes} \g__hitmlgrep_serif_font_tl
\__hitmlgrep_font_pick:nN {Consolas,Latin~Modern~Mono} \g__hitmlgrep_mono_font_tl
\RequirePackage{amsmath,unicode-math}
\unimathsetup{math-style=ISO,bold-style=ISO,partial=upright,nabla=upright}
\setmathfont{XITS~Math}[StylisticSet=8]
\setmathfont{XITS~Math}[range={cal,bfcal},StylisticSet=1]
\addnolimits{\int\iint\iiint\iiiint\oint\oiint\oiiint}
\AtBeginDocument{
  \cs_set_eq:NN \le \leqslant
  \cs_set_eq:NN \leq \leqslant
  \cs_set_eq:NN \ge \geqslant
  \cs_set_eq:NN \geq \geqslant
  \RenewDocumentCommand\dots{}{\mode_if_math:TF{\cdots}{\textellipsis}}
  \cs_set_protected:Npn \Re {\operatorname{Re}}
  \cs_set_protected:Npn \Im {\operatorname{Im}}
  \@ifpackageloaded{bm}{}{%
    \ProvideDocumentCommand\bm{m}{\symbfit{#1}}
    \RenewDocumentCommand\boldsymbol{m}{\symbfit{#1}}}
}
\NewDocumentCommand\dif{}{\mathop{}\!\symup{d}}
\DeclareMathOperator*{\argmin}{arg\,min}
\DeclareMathOperator*{\argmax}{arg\,max}
\DeclareMathOperator{\softmax}{softmax}
\DeclareMathOperator{\diag}{diag}
\DeclareMathOperator{\tr}{tr}
\DeclareMathSizes{12bp}{12bp}{9bp}{6bp}
\sys_if_engine_xetex:T
  {
    \RequirePackage{gbt7714}
    \bibliographystyle{hitmlgrep}
    \renewcommand\refname{参考文献}
    \cs_set_protected:Npn \bibsection {\section{\refname}}
    \setlength\bibsep{0pt}
    \clist_new:N \g__hitmlgrep_bib_resources_clist
    \NewDocumentCommand\addbibresource{m}
      {
        \tl_set:Nn \l_tmpa_tl {#1}
        \regex_replace_once:nnN { \.bib \Z } {} \l_tmpa_tl
        \clist_gput_right:NV \g__hitmlgrep_bib_resources_clist \l_tmpa_tl
      }
    \@onlypreamble\addbibresource
    \NewDocumentCommand\printbibliography{}
      {\exp_args:NV \bibliography \g__hitmlgrep_bib_resources_clist}
  }
\RequirePackage[hidelinks]{hyperref}
\sys_if_engine_luatex:T
  {
    \RequirePackage{citation-style-language}
    \cslsetup{style=hitmlgrep,locale=zh-CN}
    \NewCommandCopy \__hitmlgrep_print_bibliography: \printbibliography
    \RenewDocumentCommand\printbibliography{O{}}
      {\__hitmlgrep_print_bibliography:[heading=bibnumbered,title=参考文献,#1]}
  }
\AtBeginDocument{
  \hypersetup{pdftitle={\@title},pdfauthor={\@author}}
}

\sys_if_engine_luatex:T
  {
    % 「国」字视觉基线相对 SimSun、SimHei 的偏移（em）。
    \prop_const_from_keyval:Nn \c__hitmlgrep_font_baseline_prop
      {
        SimSun = 0, FZShuSong-Z01 = 0.021484375, FZShuSong-Z01S = 0.017578125,
        Noto~Serif~CJK~SC = -0.010171875, Songti~SC = 0.069328125,
        FandolSong-Regular.otf = 0.064328125,
        SimHei = 0, FZHei-B01 = 0, FZHei-B01S = 0.001390625,
        Heiti~SC = 0.016890625, Noto~Sans~CJK~SC = -0.019609375,
        FandolHei-Regular.otf = 0.061890625
      }
    \cs_new_protected:Npn \__hitmlgrep_font_baseline_set:n #1
      {
        \lua_now:e
          {
            local~records=docxlike.run.baseline_records;
            table.insert(records,{delta=\prop_item:Nn \c__hitmlgrep_font_baseline_prop {#1}});
            token.set_macro("g_docxlike_baseline_id_tl",tostring(rawlen(records)),"global");
          }
      }
  }
\tl_new:N \l__hitmlgrep_font_options_tl
\cs_new_protected:Npn \__hitmlgrep_font_load:nNnnN #1#2#3#4#5
  {
    \tl_clear:N \l__hitmlgrep_font_options_tl
    \sys_if_engine_luatex:T
      {
        \docxlike_font_metrics_get_option:nN {#1} \l__hitmlgrep_font_options_tl
        \prop_if_in:NVT \c__hitmlgrep_font_baseline_prop #2
          {
            \exp_args:NV \__hitmlgrep_font_baseline_set:n #2
            \tl_put_left:Ne \l__hitmlgrep_font_options_tl
              {RawFeature={+docxbaseline=ref\g_docxlike_baseline_id_tl},}
          }
      }
    \use:e {\exp_not:n{#3}{\exp_not:V #2}[#4,\exp_not:V \l__hitmlgrep_font_options_tl]}
    \docxlike_font_gset:nn {#1}{#5}
    \tl_if_eq:NnF #2 {#1}{\exp_args:NV \docxlike_font_gset:nn #2 {#5}}
  }
\__hitmlgrep_font_load:nNnnN {Times~New~Roman} \g__hitmlgrep_serif_font_tl {\setmainfont}{} \rmfamily
\__hitmlgrep_font_load:nNnnN {SimSun} \g__hitmlgrep_song_font_tl
  {\newfontfamily\__hitmlgrep_song:}{AutoFakeBold=\c_docxlike_font_fake_bold_tl,AutoFakeSlant} \__hitmlgrep_song:
\__hitmlgrep_font_load:nNnnN {Consolas} \g__hitmlgrep_mono_font_tl
  {\setmonofont}{Ligatures=TeXOff,Kerning=Off} \ttfamily
\__hitmlgrep_font_load:nNnnN {SimHei} \g__hitmlgrep_hei_font_tl
  {\newfontfamily\__hitmlgrep_hei:}{AutoFakeBold=\c_docxlike_font_fake_bold_tl,AutoFakeSlant} \__hitmlgrep_hei:
\sys_if_engine_luatex:T {\docxlike_font_baseline_set_active:n {true}}

\bool_new:N \g__hitmlgrep_page_numbers_bool
\bool_new:N \g__hitmlgrep_float_blank_line_bool
\bool_gset_true:N \g__hitmlgrep_float_blank_line_bool
\NewDocumentCommand\hitsetup{m}{\keys_set:nn{hitmlgrep}{#1}}
\@onlypreamble\hitsetup
\keys_define:nn {hitmlgrep}
  {
    styles .code:n = \docxlike_styles_gset:n {#1},
    info .code:n = \keys_set:nn {hitmlgrep/info} {#1},
    page-numbers .bool_gset:N = \g__hitmlgrep_page_numbers_bool,
    page-numbers .default:n = true,
    float-blank-line .bool_gset:N = \g__hitmlgrep_float_blank_line_bool,
    float-blank-line .default:n = true,
    lua-fidelity .code:n = \docxlike_setup:n {lua-fidelity={#1}},
    lua-fidelity .default:n = true,
    word-linebreak .meta:n = {lua-fidelity={#1}},
    word-linebreak .default:n = true
  }
\clist_map_inline:nn {experiment,affiliation,speciality,student-id,teacher}
  {
    \tl_new:c {g__hitmlgrep_info_#1_tl}
    \keys_define:nn {hitmlgrep/info} {#1 .tl_gset:c = {g__hitmlgrep_info_#1_tl}}
  }
\keys_define:nn {hitmlgrep/info}
  {
    title .code:n = \title{#1},
    author .code:n = \author{#1},
    date .code:n = \date{#1}
  }
\title{}\author{}\date{}

\exp_args:Ne \docxlike_setup:n
  {
    compatibility-mode = word-2013,
    default-tab-stops = 21bp,
    balance-sbcs-characters-and-dbcs-characters = true,
    add-space-for-underline = true,
    underline-trailing-spaces = true,
    adjust-line-height-to-grid-height-in-the-table = true,
    character-spacing-control = compress-punctuation,
    page-setup = {
      paper = {width=595.3bp,height=841.9bp},
      margins = {top=25.4mm,bottom=25.4mm,left=25.4mm,right=25.4mm},
      layout = {from-edge={footer=49.6bp}},
      document-grid = {grid=specify-line-grid-only,lines={pitch=15.6bp}}
    },
    styles = {
      Normal = {
         font = {cjk-text-font=SimSun,latin-text-font=Times~New~Roman,size=xiaosi,
          snap-to-grid-when-document-grid-is-defined=false},
        paragraph = {
          alignment=justified,
          indentation={special=first-line,by=2~ch,
            automatically-adjust-right-indent-when-document-grid-is-defined=false},
          spacing={line-spacing=multiple,at=1.2,before=0bp,after=0bp},
          snap-to-grid-when-document-grid-is-defined=false,
          pagination={widow-control=false}
        }
      },
      Heading1 = {based-on=Normal,
          font={cjk-text-font=SimHei,size=16bp,font-style=bold},
        paragraph={alignment=left,indentation={special=none},
          spacing={before=1~line,after=0.8~line},
          pagination={keep-with-next=true,keep-lines-together=true}}},
      Heading2 = {based-on=Heading1,
        font={size=15bp,font-style=regular},
        paragraph={spacing={before=0.5~line,after=0.5~line}}},
      Heading3 = {based-on=Heading2,font={size=14bp}},
      Table = {based-on=Normal,font={size=wuhao},
        paragraph={alignment=left,indentation={special=none},
          spacing={line-spacing=single,before=0bp,after=0bp},
          snap-to-grid-when-document-grid-is-defined=true}},
      Caption = {based-on=Table,paragraph={alignment=centered}},
      Footer = {based-on=Normal,font={size=xiaowu},
        paragraph={alignment=centered,indentation={special=none},
          spacing={line-spacing=single,before=0bp,after=0bp}}},
      Code = {based-on=Normal,
         font={latin-text-font=Consolas,size=10bp,kerning-for-fonts=false},
        paragraph={alignment=left,indentation={special=none},
          spacing={line-spacing=exactly,at=15.6bp,before=0bp,after=0bp}}}
    }
  }

\cs_new_protected:Npn \__hitmlgrep_headings:n #1
  {\docxlike_define_new_multilevel_list:n
  {
    listnum-field-list-name=hitmlgrep-headings,
    click-level-to-modify=1,
    number-format={enter-formatting-for-number=\%1、,number-style-for-this-level=japanese-counting},
    position={follow-number-with=tab-character,aligned-at=0bp,text-indent-at=24.1bp},
    link-level-to-style=Heading1,
    click-level-to-modify=2,
    number-format={enter-formatting-for-number=\%1.\%2#1,legal-style-numbering},
    position={follow-number-with=nothing,aligned-at=0bp,text-indent-at=0bp},
    link-level-to-style=Heading2,
    click-level-to-modify=3,
    number-format={enter-formatting-for-number=\%1.\%2.\%3#1,legal-style-numbering},
    position={follow-number-with=nothing,aligned-at=0bp,text-indent-at=0bp},
    link-level-to-style=Heading3
  }}
\rmfamily
\tex_iffontchar:D \tex_font:D "2003\scan_stop:
  \__hitmlgrep_headings:n { }
\else:
  \__hitmlgrep_headings:n {   }
\fi:
\docxlike_heading_gset:Nnn \section {Heading1} {section}
\docxlike_heading_gset:Nnn \subsection {Heading2} {subsection}
\docxlike_heading_gset:Nnn \subsubsection {Heading3} {subsubsection}
\docxlike_body_setup:n {cjk=native,normalsize=body}

\docxlike_styles_gset:n
  {
    TOCHeading={based-on=Normal,font={cjk-text-font=SimHei,size=xiaoer},
      paragraph={alignment=centered,indentation={special=none},
        spacing={line-spacing=multiple,at=1.25,before=0bp,after=0.8~line}}},
    TOC1={based-on=Normal,font={cjk-text-font=SimHei},
      paragraph={alignment=left,indentation={left=0bp,special=none}}},
    TOC2={based-on=TOC1,font={cjk-text-font=SimSun},paragraph={indentation={left=12bp}}},
    TOC3={based-on=TOC2,paragraph={indentation={left=24bp}}}
  }
\renewcommand\contentsname{目录}
\tl_new:N \l__hitmlgrep_toc_depth_tl
\keys_define:nn {hitmlgrep/toc}
  { depth .choices:nn = {1,2,3} {\tl_set_eq:NN \l__hitmlgrep_toc_depth_tl \l_keys_choice_tl} }
\cs_new_protected:Npn \__hitmlgrep_toc_numberline:n #1
  {
    \docxlike_hbox_set:Nn \l_tmpa_box {#1}
    \dim_set:Nn \l_tmpa_dim {\box_wd:N \l_tmpa_box}
    \regex_match:nnF {[、\x{2003}\x{A0}]\Z} {#1}
      {\dim_add:Nn \l_tmpa_dim {1em}}
    \dim_gset_eq:NN \g_docxlike_toc_hang_dim \l_tmpa_dim
    \box_use:N \l_tmpa_box
    \skip_horizontal:n {\l_tmpa_dim - \box_wd:N \l_tmpa_box}
  }
\RenewDocumentCommand\tableofcontents{O{}}
  {
    \clearpage
    \group_begin:
      \tl_set:Nn \l__hitmlgrep_toc_depth_tl {3}
      \keys_set:nn {hitmlgrep/toc} {#1}
      \hypersetup{pageanchor=false}
      \pagestyle{empty}
      \pdfbookmark[1]{\contentsname}{hitmlgrep.contents}
      \docxlike_par_use_style:nn {TOCHeading}
        {\str_if_eq:eeTF {\contentsname}{目录}{目\hspace{1em}录}{\contentsname}}
      \cs_set_eq:NN \__docxlike_toc_numberline:n \__hitmlgrep_toc_numberline:n
      \bool_set_false:N \l_docxlike_toc_latin_line_bool
      \use:e {\exp_not:N \docxlike_field:nn {TOC}
        {toc={levels={1,\l__hitmlgrep_toc_depth_tl},links=true}}}
      \clearpage
    \group_end:
    \setcounter{page}{1}
  }

\raggedbottom
\pagestyle{empty}
\AddToHook{begindocument/end}[hitmlgrep-page-numbers]
  {
    \bool_if:NT \g__hitmlgrep_page_numbers_bool
      {
        \docxlike_headfoot_gset:nnn {footer}{}
          {\docxlike_par:nn {style=Footer}
            {-\hspace{4.5bp}\docxlike_field:n{PAGE}\hspace{4.5bp}-}}
        \pagestyle{docxlike}
      }
  }

\clist_map_inline:nn {table,table*,figure,figure*}
  {\AddToHook{env/#1/begin}{\cs_set_eq:NN \normalsize \__hitmlgrep_caption_font:}}
\cs_new:Npn \__hitmlgrep_float_sep:
  {\bool_if:NTF \g__hitmlgrep_float_blank_line_bool {\dim_use:N \g_docxlike_page_lead_dim}{0pt}}
\bool_new:N \g__hitmlgrep_after_block_bool
\bool_new:N \l__hitmlgrep_adjacent_bool
\AddToHook{shipout/after}{\bool_gset_false:N \g__hitmlgrep_after_block_bool}
\AddToHook{para/begin}{\bool_gset_false:N \g__hitmlgrep_after_block_bool}
\clist_map_inline:nn {figure,table,longtable,xltabular,longtblr,longtabs}
  {
    \AddToHook{env/#1/begin}[hitmlgrep-adjacent]
      {\bool_set:Nn \l__hitmlgrep_adjacent_bool
        {\g__hitmlgrep_float_blank_line_bool && \mode_if_vertical_p:
          && \g__hitmlgrep_after_block_bool}}
    \AddToHook{env/#1/after}
      {\mode_if_vertical:T {\bool_gset_true:N \g__hitmlgrep_after_block_bool}}
    \DeclareHookRule{env/#1/begin}{hitmlgrep-adjacent}{before}{hitmlgrep-long-spacing}
  }
\cs_new:Npn \__hitmlgrep_float_before:
  {\bool_if:NTF \l__hitmlgrep_adjacent_bool {0pt}{\__hitmlgrep_float_sep:}}
\cs_new_protected:Npn \hitmlgrep@intextbefore
  {\bool_if:NF \l__hitmlgrep_adjacent_bool {\vskip\intextsep}}
\AddToHook{begindocument/end}[hitmlgrep-float-spacing]
  {
    \clist_map_inline:nn {intextsep,textfloatsep,floatsep,dbltextfloatsep,dblfloatsep}
      {\skip_set:cn {#1} {\__hitmlgrep_float_sep:}}
    \patchcmd{\@addtocurcol}{\vskip\intextsep}
      {\hitmlgrep@intextbefore}
      {}{\ClassWarning{hitmlgrep}{Cannot~merge~in-text~float~spacing}}
  }

\bool_new:N \l__hitmlgrep_layout_table_bool
\AddToHook{env/figure/begin}{\bool_set_true:N \l__hitmlgrep_layout_table_bool}
\AddToHook{env/figure*/begin}{\bool_set_true:N \l__hitmlgrep_layout_table_bool}
\cs_new_protected:Npn \__hitmlgrep_table_style:
  {
    \bool_if:NF \l__hitmlgrep_layout_table_bool
      {
        \docxlike_style_use_no_strut:nF {Table}{}
        \docxlike_setup:n {table-properties={row={specify-height=\g_docxlike_page_lead_dim}}}
        \setlength\heavyrulewidth{0.5bp}
        \setlength\lightrulewidth{0.5bp}
        \setlength\arrayrulewidth{0.5bp}
      }
  }
\cs_new_protected:Npn \__hitmlgrep_table_hook:n #1
  {
    \AddToHook{env/#1/begin}[hitmlgrep-table]{\__hitmlgrep_table_style:}
    \DeclareHookRule{env/#1/begin}{hitmlgrep-table}{before}{docxlike-table}
  }
\clist_map_function:nN {tabular,tabular*,tabularx,tabulary,longtable,xltabular} \__hitmlgrep_table_hook:n
\clist_map_inline:nn {longtable,xltabular}
  {
    \AddToHook{env/#1/begin}[hitmlgrep-long-spacing]
      {
        \bool_if:NF \l__hitmlgrep_layout_table_bool
          {
            \setlength\LTcapwidth{\linewidth}
            \skip_set:Nn \LTpre {\__hitmlgrep_float_before:}
            \skip_set:Nn \LTpost {\__hitmlgrep_float_sep:}
          }
      }
    \DeclareHookRule{env/#1/begin}{hitmlgrep-long-spacing}{after}{docxlike-body-environment-spacing}
  }
\cs_new:Npn \__hitmlgrep_table_continued:
  {\tablename\thetable（续表）}
\AddToHook{package/tabularray/after}[hitmlgrep-table]
  {
    \UseTblrLibrary{booktabs}
    \clist_map_inline:nn {tblr,booktabs,longtblr,talltblr,longtabs,talltabs}
      {
        \__hitmlgrep_table_hook:n {#1}
        \AddToHook{env/#1/begin}[hitmlgrep-tblr-rows]
          {
            \bool_if:NF \l__hitmlgrep_layout_table_bool
              {\SetTblrInner[#1]{stretch=0,rows={ht=\g_docxlike_page_lead_dim}}}
          }
      }
    \clist_map_inline:nn {longtblr,longtabs}
      {
        \SetTblrInner[#1]{rowhead=1}
        \SetTblrOuter[#1]{headsep=0bp,footsep=0bp}
        \AddToHook{env/#1/begin}[hitmlgrep-long-spacing]
          {
            \bool_if:NF \l__hitmlgrep_layout_table_bool
              {\SetTblrOuter[#1]{presep=\__hitmlgrep_float_before:,postsep=\__hitmlgrep_float_sep:}}
          }
        \DeclareHookRule{env/#1/begin}{hitmlgrep-long-spacing}{after}{docxlike-body-environment-spacing}
      }
    \DefTblrTemplate{caption-tag}{default}{\tablename\thetable}
    \DefTblrTemplate{caption-sep}{default}{\__hitmlgrep_caption_sep:}
    \SetTblrStyle{caption}{font=\__hitmlgrep_caption_font:,halign=c}
    \SetTblrStyle{capcont}{font=\__hitmlgrep_caption_font:}
    \DeclareTblrTemplate{caption}{hitmlgrep}
      {
        \noindent\hbox_to_wd:nn {\hsize}
          {\hss\parbox[t]{\textwidth}{\UseTblrTemplate{caption}{simple}}\hss}\par
      }
    \SetTblrTemplate{caption}{hitmlgrep}
    \DefTblrTemplate{capcont}{default}{\makebox[\hsize][r]{\__hitmlgrep_table_continued:}\par}
    \SetTblrTemplate{contfoot}{empty}
  }

\definecolor{hitmlgrepCodeText}{HTML}{23282D}
\definecolor{hitmlgrepCodeKeyword}{HTML}{D63847}
\definecolor{hitmlgrepCodeValue}{HTML}{005BC4}
\cs_new:Npn \__hitmlgrep_code_red:n #1 {\textcolor{hitmlgrepCodeKeyword}{#1}}
\cs_new:Npn \__hitmlgrep_code_blue:n #1 {\textcolor{hitmlgrepCodeValue}{#1}}
\dim_new:N \l__hitmlgrep_code_row_sep_dim
\bool_new:N \l__hitmlgrep_code_first_row_bool
\lst@Key{hitmlgreprows}{0bp}{\dim_set:Nn \l__hitmlgrep_code_row_sep_dim {#1}}
\cs_new_protected:Npn \__hitmlgrep_code_space:
  {
    \dim_compare:nNnTF {\lst@currlwidth} = {-\lst@pos\dimexpr.5em\relax}
      {\hskip .5em\relax}{\ }
  }
\lst@AddToHook{Init}{
  \dim_compare:nNnT {\l__hitmlgrep_code_row_sep_dim} > {0pt}
    {
      \cs_set_eq:NN \__hitmlgrep_code_lst_newline: \lst@NewLine
      \cs_set_eq:NN \lst@NewLine \__hitmlgrep_code_newline:
      \lst@ifshowspaces\else
        \cs_set_eq:NN \lst@outputspace \__hitmlgrep_code_space:
      \fi
      \sys_if_engine_xetex:T {\bool_set_true:N \l__hitmlgrep_code_first_row_bool}
      \__docxlike_if_tex_lines:T {\cs_set_eq:NN \noindent \para_raw_noindent:}
      \hyphenpenalty=50\relax
      \exhyphenpenalty=50\relax
    }
}
\cs_new_protected:Npn \__hitmlgrep_code_newline:
  {
    \bool_if:NTF \l__hitmlgrep_code_first_row_bool
      {
        \bool_set_false:N \l__hitmlgrep_code_first_row_bool
        \mode_if_horizontal:TF
          {
            \cs_set_eq:NN \__hitmlgrep_code_lst_par: \par
            \cs_set_eq:NN \par \prg_do_nothing:
            \__hitmlgrep_code_lst_newline:
            \cs_set_eq:NN \par \__hitmlgrep_code_lst_par:
          }
          {\__hitmlgrep_code_lst_newline:}
      }
      {
        \mode_if_horizontal:T {\par\vskip\l__hitmlgrep_code_row_sep_dim}
        \__hitmlgrep_code_lst_newline:
      }
  }
\cs_new_protected:Npn \__hitmlgrep_code_font:
  {
    \normalfont
    \docxlike_style_use_no_strut:nF {Code}{}
    \docxlike_font_select_cjk:n {SimHei}
    \docxlike_linebreak_select_tex:
    \color{hitmlgrepCodeText}
  }
\lstdefinestyle{hitmlgrep}{
  basicstyle=\__hitmlgrep_code_font:,
  commentstyle={\itshape\spaceskip=.5em\relax},
  keywordstyle=\color{hitmlgrepCodeKeyword},
  keywordstyle=[2]\color{hitmlgrepCodeValue},
  literate=*
    {0}{{\__hitmlgrep_code_blue:n{0}}}1 {1}{{\__hitmlgrep_code_blue:n{1}}}1
    {2}{{\__hitmlgrep_code_blue:n{2}}}1 {3}{{\__hitmlgrep_code_blue:n{3}}}1
    {4}{{\__hitmlgrep_code_blue:n{4}}}1 {5}{{\__hitmlgrep_code_blue:n{5}}}1
    {6}{{\__hitmlgrep_code_blue:n{6}}}1 {7}{{\__hitmlgrep_code_blue:n{7}}}1
    {8}{{\__hitmlgrep_code_blue:n{8}}}1 {9}{{\__hitmlgrep_code_blue:n{9}}}1
    {=}{{\__hitmlgrep_code_red:n{=}}}1 {+}{{\__hitmlgrep_code_red:n{+}}}1
    {-}{{\__hitmlgrep_code_red:n{-}}}1 {*}{{\__hitmlgrep_code_red:n{*}}}1
    {/}{{\__hitmlgrep_code_red:n{/}}}1 {<}{{\__hitmlgrep_code_red:n{<}}}1
    {>}{{\__hitmlgrep_code_red:n{>}}}1,
  columns=fullflexible,keepspaces=true,tabsize=4,upquote=true,
  showspaces=false,showtabs=false,showstringspaces=false,numbers=none,
   breaklines=true,breakindent=0pt,breakatwhitespace=false,
  frame=none,lineskip=0bp,hitmlgreprows=1.5bp,aboveskip=0pt,belowskip=0pt
}
\cs_new_protected:Npn \__hitmlgrep_code_before:
  {\par\nointerlineskip\docxlike_par_omit_strut:\noindent}
\tcbset{hitmlgrep~code/.style={
  listing~only,listing~engine=listings,listing~options={style=hitmlgrep},
  enhanced,breakable,compress~page=none,shrink~break~goal=\baselineskip,
  sharp~corners,colback=white,frame~hidden,
  boxrule=0bp,toprule=0.5bp,bottomrule=0.5bp,boxsep=0bp,
  extras~unbroken~and~first={borderline~north={0.5bp}{0bp}{black}},
  extras~unbroken~and~last={borderline~south={0.5bp}{0bp}{black}},
  grow~to~right~by=3.05bp,left=0.75bp,right=0.75bp,
  top=-0.5bp,bottom=2bp,
  before=\__hitmlgrep_code_before:,before~nobreak=\__hitmlgrep_code_before:,after~skip=0pt
}}

\__hitmlgrep_font_available:nT {STXinwei}
  {
    \newfontfamily\__hitmlgrep_xinwei:{STXinwei}[AutoFakeBold=\c_docxlike_font_fake_bold_tl]
    \docxlike_font_gset:nn {华文新魏} {\__hitmlgrep_xinwei:}
  }
\__hitmlgrep_font_available:nT {LiSu}
  {
    \newfontface\__hitmlgrep_lisu:{LiSu}
    \docxlike_font_gset:nn {隶书} {\__hitmlgrep_lisu:}
  }
\docxlike_font_gset:nn {宋体} {\__hitmlgrep_song:}
\docxlike_font_gset:nn {黑体} {\__hitmlgrep_hei:}
\iow_log:e
  {
    hitmlgrep~fonts:^^J
    SimSun~->~\g__hitmlgrep_song_font_tl ^^J
    SimHei~->~\g__hitmlgrep_hei_font_tl ^^J
    Times~New~Roman~->~\g__hitmlgrep_serif_font_tl ^^J
    Consolas~->~\g__hitmlgrep_mono_font_tl ^^J
    Math~->~XITS~Math^^J
    STXinwei~->~\cs_if_exist:NTF \__hitmlgrep_xinwei: {STXinwei}{outline}^^J
    LiSu~->~\cs_if_exist:NTF \__hitmlgrep_lisu: {LiSu}{outline}
  }

\exp_args:Ne \docxlike_styles_gset:n
  {
    CoverNormal={based-on=Normal,
      font={size=10.5bp,font-style=regular,kerning-for-fonts=0bp,
        snap-to-grid-when-document-grid-is-defined=true},
      paragraph={alignment=centered,indentation={special=none},
        spacing={line-spacing=single},pagination={widow-control=true},
        snap-to-grid-when-document-grid-is-defined=true}},
    CoverLargeBlank={based-on=CoverNormal,
        font={size=26bp,cjk-text-font=SimHei,latin-text-font=黑体,font-style=bold,
        character-spacing={spacing=expanded,by=1bp}},
      paragraph={indentation={right=88bp,special=first-line,by=89.25bp}}},
    CoverTitle={based-on=CoverNormal,font={size=26bp,font-style=bold},
      paragraph={indentation={right=0.2bp}}},
    CoverExperiment={based-on=CoverNormal,font={size=15bp,latin-text-font=宋体}},
    CoverBlank={based-on=CoverNormal,font={size=14bp,latin-text-font=宋体}},
    CoverCell={based-on=CoverNormal,
        font={size=15bp,cjk-text-font=SimHei,latin-text-font=黑体}},
    CoverSignoff={based-on=CoverNormal,font={size=16bp},paragraph={indentation={right=-1.25bp}}}
  }
\cs_if_exist:NT \__hitmlgrep_xinwei:
  {\docxlike_styles_gset:n {CoverTitle={font={cjk-text-font=华文新魏,latin-text-font=华文新魏}}}}
\cs_if_exist:NT \__hitmlgrep_lisu:
  {\docxlike_styles_gset:n {CoverSignoff={font={cjk-text-font=隶书,latin-text-font=隶书}}}}

\box_new:N \l__hitmlgrep_outline_box
\fp_new:N \l__hitmlgrep_outline_scale_fp
\dim_new:N \l__hitmlgrep_outline_spacing_dim
\tl_new:N \l__hitmlgrep_outline_stroke_tl
\tl_new:N \l__hitmlgrep_outline_paint_tl
\cs_new_protected:Npn \__hitmlgrep_outline_literal:e #1
  {\sys_if_engine_luatex:TF {\tex_pdfextension:D literal {#1}} {\special{pdf:literal~#1}}}
\cs_new_protected:Npn \__hitmlgrep_outline_glyph:nnn #1#2#3
  {
    \hbox_set:Nn \l_tmpa_box
      {
        \__hitmlgrep_outline_literal:e
          {
            /Span~<<~/ActualText~<FEFF#2>~>>~BDC~q~
            \fp_use:N\l__hitmlgrep_outline_scale_fp\c_space_tl 0~0~
            \fp_use:N\l__hitmlgrep_outline_scale_fp\c_space_tl 0~0~cm~
            \l__hitmlgrep_outline_stroke_tl #3\c_space_tl\l__hitmlgrep_outline_paint_tl\c_space_tl Q~EMC
          }
      }
    \box_set_wd:Nn \l_tmpa_box
      {\fp_eval:n {#1 * \l__hitmlgrep_outline_scale_fp}bp + \l__hitmlgrep_outline_spacing_dim}
    \box_use_drop:N \l_tmpa_box
  }
\cs_new_protected:Npn \__hitmlgrep_outline_text:nnnn #1#2#3#4
  {
    \group_begin:
    \fp_set:Nn \l__hitmlgrep_outline_scale_fp {#2 / \int_use:c {c__hitmlgrep_#1_upm_int}}
    \dim_zero:N \l__hitmlgrep_outline_spacing_dim
    \tl_clear:N \l__hitmlgrep_outline_stroke_tl
    \tl_set:Nn \l__hitmlgrep_outline_paint_tl {f}
    \str_if_eq:nnT {#1}{xinwei}
      {
        \dim_set:Nn \l__hitmlgrep_outline_spacing_dim {2bp}
        \tl_set:Ne \l__hitmlgrep_outline_stroke_tl
          {\fp_eval:n {\int_use:c {c__hitmlgrep_#1_upm_int} / 35}\c_space_tl w~}
        \tl_set:Nn \l__hitmlgrep_outline_paint_tl {B}
      }
    \hbox_set:Nn \l__hitmlgrep_outline_box
      {
        \str_map_inline:nn {#4}
          {
            \prop_get:cnNTF {c__hitmlgrep_#1_glyphs_prop}{##1}\l_tmpa_tl
              {\exp_after:wN \__hitmlgrep_outline_glyph:nnn \l_tmpa_tl}{##1}
          }
      }
    \box_set_ht:Nn \l__hitmlgrep_outline_box {#2bp}
    \box_set_dp:Nn \l__hitmlgrep_outline_box {#3bp}
    \box_use_drop:N \l__hitmlgrep_outline_box
    \group_end:
  }
\cs_new_protected:Npn \__hitmlgrep_wordmark:
  {
    \hbox_set:Nn \l__hitmlgrep_outline_box
      {
        \__hitmlgrep_outline_literal:e
          {
            /Span~<<~/ActualText~<FEFF\c__hitmlgrep_wordmark_text_tl>~>>~BDC~q~
            \fp_eval:n{181.45/516}\c_space_tl 0~0~0.3285~0~0~cm~
            \c__hitmlgrep_wordmark_path_tl \c_space_tl f~Q~EMC
          }
      }
    \box_set_wd:Nn \l__hitmlgrep_outline_box {181.45bp}
    \box_set_ht:Nn \l__hitmlgrep_outline_box {32.85bp}
    \box_use_drop:N \l__hitmlgrep_outline_box
  }

\cs_new_protected:Npn \__hitmlgrep_cover_title:
  {
    \cs_if_exist:NTF \__hitmlgrep_xinwei:
      {\docxlike_run:nn {font-type-hint=cjk,character-spacing={spacing=expanded,by=1bp}}
        {机器学习理论与算法实验报告}}
      {\__hitmlgrep_outline_text:nnnn {xinwei}{26}{8}{机器学习理论与算法实验报告}}
  }

\cs_new_protected:Npn \__hitmlgrep_cover_school:
  {
    \cs_if_exist:NTF \__hitmlgrep_lisu:
      {哈尔滨工业大学计算机科学与技术学院}
      {\__hitmlgrep_outline_text:nnnn {lishu}{16}{4}{哈尔滨工业大学计算机科学与技术学院}}
  }

\cs_new_protected:Npn \__hitmlgrep_cover_date:n #1
  {\exp_args:Ne \__hitmlgrep_cover_date_text:n {#1}}

\cs_new_protected:Npn \__hitmlgrep_cover_date_text:n #1
  {
    \cs_if_exist:NTF \__hitmlgrep_lisu: {#1}
      {
        \regex_match:nnTF {\A [0-9年春夏秋冬季]+ \Z} {#1}
          {\__hitmlgrep_outline_text:nnnn {lishu}{16}{4}{#1}}
          {#1}
      }
  }

\cs_new_protected:Npn \__hitmlgrep_cover_row:nn #1#2
  {
    \docxlike_par:nn {style=CoverCell}{#1} &
    \docxlike_par:nn {style=CoverCell}{#2} \\ \cline{2-2}
    % 让 \cline 的线厚计入行高。
    \noalign{\vskip\arrayrulewidth}
  }
\cs_new_protected:Npn \__hitmlgrep_cover_fields:
  {
    \group_begin:
      \bool_set_true:N \l__hitmlgrep_layout_table_bool
      \docxlike_setup:n {table-properties={word-formatting=true,
        table={options={default-cell-margins={left=5.4bp,right=5.4bp,top=0bp,bottom=0bp}}}}}
      \cs_set:Npn \LTcaptype {}
      \setlength\arrayrulewidth{0.5bp}
      \renewcommand\arraystretch{0}
      % OOXML 两列 2038 和 4544 缇，扣除每格左右各 108 缇。
      \begin{longtable}[c]{m{91.1bp}m{216.4bp}}
        \__hitmlgrep_cover_row:nn {题~\ \ \ \ \ \ 目}{\@title}
        \__hitmlgrep_cover_row:nn {学~\ \ \ \ \ \ 院}{\tl_use:c{g__hitmlgrep_info_affiliation_tl}}
        \__hitmlgrep_cover_row:nn {专~\ \ \ \ \ \ 业}{\tl_use:c{g__hitmlgrep_info_speciality_tl}}
        \__hitmlgrep_cover_row:nn {学~\ \ \ \ \ \ 号}{\tl_use:c{g__hitmlgrep_info_student-id_tl}}
        \__hitmlgrep_cover_row:nn {学~\ \ \ \ \ \ 生}{\@author}
        \__hitmlgrep_cover_row:nn {任\ 课\ 教\ 师}{\tl_use:c{g__hitmlgrep_info_teacher_tl}}
      \end{longtable}
    \group_end:
  }
\RenewDocumentCommand\maketitle{}
  {
    \clearpage\thispagestyle{empty}
    \hypersetup{pageanchor=false}
    \docxlike_par:nn {style=CoverNormal}{}
    \docxlike_par:nn {style=CoverNormal}
      {\docxlike_picture:n {\__hitmlgrep_wordmark:}}
    \prg_replicate:nn {2} {\docxlike_par:nn {style=CoverLargeBlank}{}}
    \docxlike_par:nn {style=CoverTitle}{\__hitmlgrep_cover_title:}
    \docxlike_par:nn {style=CoverExperiment}
       {\docxlike_run:nn {size=10.5bp}{\ }实验
        % Word 的行末空格保留下划线，但不计入居中宽度。
        \docxlike_run:nn {cjk-text-font=黑体,latin-text-font=黑体,underline-style=single}
          {\ \tl_use:c{g__hitmlgrep_info_experiment_tl}\kern.5em}\null\kern-.5em}
    \prg_replicate:nn {4} {\docxlike_par:nn {style=CoverBlank}{}}
    \nointerlineskip
    \__hitmlgrep_cover_fields:
    \nointerlineskip
    \docxlike_par:nn {style=CoverBlank,paragraph={indentation={right=67bp}}}{}
    \docxlike_par:nn {style=CoverSignoff}{\__hitmlgrep_cover_school:}
    \docxlike_par:nn {style=CoverSignoff}{\__hitmlgrep_cover_date:n {\@date}}
    \clearpage\setcounter{page}{1}
    \hypersetup{pageanchor=true}
  }

\tl_const:Nn \c__hitmlgrep_wordmark_text_tl {54C85C146EE85DE54E1A59275B66}
\tl_const:Nn \c__hitmlgrep_wordmark_path_tl {
    20.67~57.84~m~20.67~55.35~20.67~52.85~20.52~50.36~c~20.45~48.7~20.14~47.05~19.96~45.44~c~20.03~
    44.98~20~44.52~20.14~44.14~c~20.56~43.01~20.95~41.85~21.54~40.8~c~22.18~39.71~22.95~38.76~24.5~
    38.79~c~26.18~38.83~27.27~39.88~28.5~40.73~c~29.7~41.57~30.4~42.84~30.75~44.28~c~31.1~45.79~
    31.84~46.17~33.07~45.33~c~34.65~44.24~36.23~44.38~37.88~45.12~c~39.36~45.75~40.87~46.31~42.42~
    46.81~c~43.96~47.3~44.88~48.39~45.26~49.86~c~45.55~50.95~44.74~51.76~44.07~52.53~c~43.96~52.64~
    43.86~52.78~43.75~52.89~c~42.84~53.91~42.8~54.33~43.79~55.24~c~45.19~56.54~46.67~57.74~48.11~59~
    c~48.78~59.6~49.41~60.27~50.01~60.97~c~50.5~61.53~50.43~62.13~50.08~62.76~c~49.69~63.46~49.38~
    64.2~48.95~64.9~c~48.57~65.54~48.11~66.13~47.58~66.66~c~46.74~67.54~45.79~68.35~44.91~69.23~c~
    44.21~69.93~43.37~70.42~42.38~70.07~c~41.08~69.58~39.82~68.98~38.59~68.35~c~36.94~67.5~35.35~
    66.52~33.7~65.68~c~32.79~65.22~31.77~65.04~30.86~64.59~c~30.47~64.38~30.08~63.78~30.05~63.32~c~
    29.94~62.2~32.86~59.67~34.02~59.77~c~34.05~59.77~34.09~59.77~34.09~59.77~c~35.6~59.95~36.37~59~
    35.74~57.63~c~34.97~55.94~34.09~54.33~33.21~52.68~c~33.07~52.39~32.82~52.15~32.61~51.94~c~32.12~
    51.48~31.66~51.55~31.24~52.08~c~30.72~52.75~30.65~53.52~30.82~54.29~c~31.31~56.19~30.86~57.77~
    29.38~59.11~c~28.5~59.91~27.62~60.72~26.96~61.71~c~26.01~63.08~24.71~63.85~23.34~64.59~c~22.35~
    65.12~21.79~64.9~21.19~63.96~c~20.88~63.46~20.63~62.9~20.28~62.44~c~19.58~61.5~19.75~60.55~20.14~
    59.53~c~20.35~58.97~20.67~58.37~20.67~57.84~c~h~18.59~20.63~m~19.29~20.7~20.03~20.77~20.67~20.59~
    c~22.25~20.21~23.72~20.56~25.2~20.98~c~27.1~21.54~28.99~22.14~30.89~22.7~c~31.14~22.77~31.38~
    22.84~31.56~22.95~c~32.75~23.68~33.91~24.42~35.07~25.23~c~36.3~26.11~37.43~27.13~38.73~27.87~c~
    40.06~28.6~41.15~29.55~42.17~30.64~c~42.35~30.85~42.56~30.99~42.77~31.17~c~43.23~31.52~43.65~
    31.45~44.07~31.06~c~44.81~30.36~44.77~29.52~44.7~28.6~c~44.63~27.65~44.67~26.67~44.67~25.72~c~
    44.67~25.44~44.7~25.12~44.63~24.84~c~44.21~22.81~44.84~21.08~46.14~19.57~c~46.63~19.05~47.2~
    18.55~47.76~18.13~c~48.95~17.22~50.22~17.32~51.17~18.55~c~51.59~19.12~51.91~19.78~52.29~20.42~c~
    52.89~21.43~53.42~21.51~54.22~20.66~c~54.47~20.42~54.68~20.13~54.93~19.89~c~55.53~19.36~56.19~
    18.98~57.04~19.08~c~58.41~19.26~59.74~19.43~61.11~19.57~c~61.36~19.61~61.67~19.57~61.92~19.5~c~
    65.08~18.52~67.37~20.63~68.21~23.05~c~68.84~24.88~68.07~26.07~66.17~26.46~c~65.75~26.53~65.26~
    26.92~65.08~27.27~c~64.94~27.58~65.15~28.18~65.4~28.46~c~66.38~29.52~67.47~30.47~68.49~31.52~c~
    69.34~32.36~69.86~33.45~69.51~34.51~c~68.91~36.26~68.14~37.95~66.45~39.04~c~65.43~39.71~64.49~
    39.81~63.47~39.15~c~62.73~38.69~62.03~38.16~61.25~37.81~c~59.5~37.07~57.7~36.44~55.91~35.77~c~
    55.53~35.63~55.07~35.6~54.65~35.63~c~53.03~35.81~52.36~35.35~52.12~33.73~c~51.98~32.75~51.03~
    31.94~50.36~32.33~c~49.45~32.86~48.53~33.45~47.72~34.16~c~47.02~34.79~47.09~35.42~47.69~36.16~c~
    48.11~36.69~48.6~37.14~49.02~37.67~c~50.01~39.01~50.92~40.41~51.94~41.71~c~52.19~42.03~52.85~
    42.38~53.1~42.27~c~53.52~42.06~53.73~41.5~54.01~41.04~c~54.08~40.94~54.01~40.76~54.01~40.66~c~
    54.08~39.74~54.82~39.32~55.6~39.71~c~56.4~40.09~57.21~40.55~58.06~40.94~c~58.76~41.25~59.5~41.71~
    60.23~41.75~c~62.38~41.85~63.89~42.98~65.26~44.49~c~65.79~45.08~65.79~45.68~65.43~46.35~c~64.8~
    47.44~63.85~48.25~62.73~48.84~c~62.2~49.16~61.71~49.16~61.22~48.81~c~60.23~48.07~59.21~47.51~
    57.95~47.37~c~57.25~47.3~56.65~47.19~56.19~47.79~c~55.7~48.42~56.12~48.95~56.47~49.48~c~57.53~
    51.06~58.58~52.64~59.64~54.26~c~60.13~54.99~60.52~55.8~61.01~56.54~c~61.32~57~61.82~57.21~62.27~
    56.79~c~62.87~56.22~63.54~55.63~63.85~54.89~c~65.12~52.11~66.28~49.3~67.44~46.49~c~67.86~45.44~
    68.07~44.24~68.6~43.26~c~69.44~41.68~70.64~40.34~72.64~40.59~c~74.22~40.8~75.8~41.29~77.31~41.78~
    c~78.54~42.2~79.63~42.94~80.86~43.36~c~82.51~43.96~83.57~45.08~84.52~46.49~c~85.5~47.97~84.59~
    49.02~83.39~49.41~c~81.88~49.86~80.3~50.04~78.72~50.32~c~78.68~50.22~l~78.4~50.25~78.09~50.29~
    77.8~50.32~c~75.98~50.64~74.68~51.83~73.45~53.1~c~71.9~54.71~70.39~56.37~68.95~58.05~c~67.54~
    59.7~66.28~61.43~64.94~63.11~c~64.56~63.6~64.52~64.2~64.8~64.8~c~65.19~65.61~65.68~66.35~65.96~
    67.19~c~66.59~69.09~67.75~70.6~69.37~71.76~c~70.64~72.67~71.23~73.9~70.78~75.48~c~70.46~76.54~
    70.07~77.55~69.69~78.57~c~69.48~79.14~69.16~79.7~68.88~80.23~c~68.56~80.82~68.18~81.39~67.97~
    82.02~c~67.65~82.86~67.05~83.39~66.31~83.81~c~65.75~84.13~65.15~84.48~64.66~84.9~c~64.06~85.43~
    63.68~85.46~63.15~84.86~c~62.31~83.88~61.75~82.79~61.53~81.49~c~61.39~80.54~61.15~79.59~60.87~
    78.68~c~60.34~76.96~59.85~75.27~59.21~73.58~c~58.23~70.98~57.21~68.38~56.09~65.85~c~55~63.43~
    53.8~61.07~52.57~58.68~c~51.48~56.58~50.32~54.54~49.23~52.43~c~49.09~52.18~49.06~51.87~48.92~
    51.62~c~48.5~50.78~48.15~49.83~47.55~49.09~c~46.46~47.76~45.05~46.77~44.24~45.08~c~43.05~42.55~
    40.77~40.8~38.94~38.76~c~37.74~37.42~36.3~36.3~34.9~35.21~c~32.75~33.59~30.61~31.98~28.36~30.54~
    c~26.82~29.55~25.13~28.74~23.41~28.08~c~21.97~27.48~20.42~27.16~18.94~26.74~c~18.14~26.53~17.26~
    26.5~16.55~26.14~c~15.29~25.51~14.83~24.67~15.61~23.51~c~15.99~22.95~16.27~22.28~16.62~21.68~c~
    17.15~20.91~17.71~20.52~18.59~20.63~c~h~52.85~29.83~m~52.96~30.15~53.45~30.36~53.77~30.57~c~
    54.12~30.43~54.37~30.36~54.58~30.26~c~55.21~29.97~55.84~29.73~56.58~29.97~c~56.9~30.08~57.42~
    29.8~57.67~29.55~c~57.84~29.34~57.88~28.78~57.74~28.53~c~56.79~27.2~55.84~25.79~54.72~24.6~c~
    53.94~23.75~52.89~24.28~52.71~25.44~c~52.61~26.04~52.4~26.67~52.43~27.27~c~52.47~28.15~52.61~
    29.03~52.85~29.83~c~h~101.13~60.86~m~101.63~60.25~102.41~59.9~103.11~59.55~c~103.47~59.34~103.96~
    59.37~104.35~59.16~c~106.08~58.27~107.64~58.66~109.13~59.8~c~109.76~60.29~110.36~60.82~111.07~
    61.28~c~111.32~61.42~111.82~61.42~111.99~61.28~c~112.24~61.07~112.38~60.64~112.38~60.29~c~112.38~
    60.04~112.17~59.76~112.03~59.48~c~111.04~57.39~109.02~56.26~107.36~54.81~c~106.51~54.06~105.52~
    53.5~104.63~52.76~c~103.86~52.08~103.89~51.59~104.6~50.85~c~105.8~49.57~108.56~49.29~110.01~
    50.28~c~111.5~51.27~112.95~52.33~114.5~53.18~c~116.06~54.03~117.62~54.84~119~56.05~c~120.66~57.5~
    121.37~61.25~119.21~63.08~c~117.69~64.36~117.83~65.28~119.49~66.41~c~119.63~66.52~119.81~66.62~
    119.95~66.73~c~120.59~67.12~121.22~67.12~121.72~66.55~c~122.78~65.31~123.38~63.83~123.35~62.24~c~
    123.28~59.9~122.96~57.6~122.71~55.3~c~122.68~54.95~122.57~54.52~122.36~54.24~c~121.3~52.72~
    120.13~51.3~118.25~50.67~c~117.83~50.53~117.44~50.24~117.02~50.1~c~115.71~49.64~114.61~48.62~
    113.09~48.65~c~112.63~48.65~112.1~48.37~111.67~48.12~c~110.82~47.66~110.58~46.99~111.11~46.14~c~
    112.27~44.27~113.65~42.74~116.17~43.13~c~116.45~43.17~116.87~42.92~117.02~42.71~c~117.12~42.53~
    117.02~42.07~116.84~41.86~c~115.99~40.87~115.53~40.69~114.43~41.08~c~113.94~41.26~113.3~41.22~
    112.77~41.08~c~112.03~40.87~111.92~40.3~112.45~39.7~c~112.73~39.38~113.09~39.14~113.37~38.78~c~
    113.8~38.25~113.65~37.58~113.05~37.15~c~112.45~36.73~112.17~37.19~111.85~37.58~c~111.25~38.36~
    110.68~39.14~110.01~39.84~c~109.69~40.16~108.99~40.59~108.77~40.48~c~108.31~40.23~107.82~39.6~
    107.82~39.14~c~107.89~37.51~107.22~36.13~106.72~34.68~c~106.51~34.08~106.37~33.51~106.19~32.91~c~
    105.91~31.95~105.66~31~105.34~30.08~c~105.06~29.16~104.46~28.31~104.99~27.29~c~105.09~27.07~
    105.06~26.79~105.09~26.58~c~105.55~23.68~106.54~21.17~109.76~20.35~c~110.15~20.25~110.68~20.32~
    111.04~20.49~c~112.27~21.09~112.52~22.4~112.88~23.54~c~113.3~24.88~114.19~25.59~115.42~26.05~c~
    116.17~26.33~116.91~26.72~117.69~26.93~c~118.11~27.07~118.68~27.11~119.07~26.93~c~120.69~26.26~
    121.76~25.16~121.4~23.22~c~121.4~22.79~121.37~22.33~121.4~21.91~c~121.51~20.49~123.14~19.33~
    124.23~20~c~125.26~20.67~126.25~21.45~127.13~22.33~c~128.16~23.36~128.48~24.63~127.77~26.05~c~
    127.45~26.65~127.24~27.29~126.96~27.92~c~126.71~28.45~126.57~28.91~126.96~29.44~c~127.38~30.01~
    127.88~30.22~128.62~30.19~c~129.18~30.15~129.86~30.29~130.35~30.61~c~131.7~31.46~131.73~31.57~
    132.79~30.47~c~133.92~29.34~135.09~29.09~136.54~29.76~c~136.83~29.9~137.46~29.76~137.67~29.55~c~
    137.96~29.23~138.13~28.63~138.03~28.28~c~137.71~27.29~136.79~26.29~135.38~26.86~c~134.95~27.04~
    134.53~27.18~134.1~27.39~c~133.29~27.82~132.51~28.35~131.7~28.77~c~131.17~29.05~130.6~29.09~
    130.14~28.56~c~129.72~28.03~130.07~27.6~130.39~27.18~c~130.6~26.9~130.81~26.61~131.02~26.33~c~
    131.94~25.02~132.97~23.78~133.71~22.37~c~135.02~19.96~136.19~17.45~137.96~15.29~c~138.98~14.05~
    140.33~13.35~141.81~13.63~c~144.36~14.13~146.2~16.88~145.1~19.22~c~144.96~19.54~144.93~19.96~
    144.93~20.35~c~144.78~22.69~144.64~24.99~144.54~27.32~c~144.43~29.2~144.36~31.03~144.29~32.91~c~
    144.29~33.12~144.36~33.33~144.36~33.55~c~144.4~35.07~144.47~36.62~144.4~38.15~c~144.36~39.45~
    144.15~40.76~144.11~42.11~c~144.04~43.42~144.08~44.73~144.11~46.03~c~144.11~46.28~144.15~46.53~
    144.18~46.78~c~144.43~47.98~144.75~49.18~144.89~50.42~c~145.14~52.47~145.74~54.35~146.94~56.08~c~
    148~57.6~147.9~60.36~146.73~61.85~c~145.95~62.8~145.07~63.69~144.22~64.61~c~143.05~65.88~143.09~
    66.23~144.01~67.65~c~144.36~68.14~144.64~68.85~144.57~69.42~c~144.36~71.12~141.78~73.2~140.04~
    73.34~c~137.5~73.52~135.02~73.2~132.55~72.81~c~131.17~72.6~130.56~71.36~131.24~70.12~c~131.38~
    69.88~131.45~69.63~131.52~69.38~c~131.66~68.82~131.52~68.32~131.02~67.93~c~130.56~67.54~130.1~
    67.54~129.61~67.86~c~129.08~68.18~128.51~68.46~128.02~68.85~c~126.6~70.02~126.67~71.19~128.3~72~
    c~129.64~72.67~130.67~73.7~131.84~74.55~c~133.96~76.07~136.26~77.34~138.52~78.65~c~139.37~79.15~
    139.83~78.86~140.4~78.01~c~141.25~76.7~141.78~76.6~142.91~77.34~c~145.28~78.93~147.76~80.24~
    150.52~81.13~c~152.46~81.73~153.28~83.25~152.85~84.84~c~152.64~85.58~152.36~86.26~152.04~86.96~c~
    151.65~87.78~150.94~88.27~150.09~88.45~c~147.19~88.94~144.54~88.1~141.99~86.79~c~141.35~86.47~
    140.75~86.01~140.12~85.65~c~138.98~85.05~137.82~84.56~136.75~83.89~c~135.48~83.07~134.31~82.12~
    133.08~81.27~c~131.13~79.92~129.26~78.54~127.03~77.69~c~126.64~77.55~126.32~77.34~125.97~77.13~c~
    124.41~76.17~122.85~75.18~121.3~74.23~c~121.01~74.05~120.69~74.02~120.38~73.91~c~119.42~73.52~
    118.5~73.17~117.58~72.74~c~116.94~72.42~116.34~71.93~115.71~71.61~c~114.5~71.01~113.16~70.62~
    112.03~69.91~c~110.01~68.67~107.68~68.46~105.45~67.97~c~104.1~67.68~102.69~67.51~101.27~67.9~c~
    100.18~68.18~99.47~67.37~98.83~66.59~c~98.27~65.88~98.34~65.14~98.8~64.39~c~99.58~63.16~100.25~
    61.92~101.13~60.86~c~h~114.04~28.2~m~113.62~28.38~113.23~28.84~113.05~29.3~c~112.88~29.73~113.76~
    30.54~114.4~30.68~c~114.72~30.29~115.1~29.94~115.28~29.48~c~115.42~29.09~114.43~28.03~114.04~
    28.2~c~h~118.32~34.25~m~118.01~33.58~117.44~33.16~116.59~33.16~c~116.02~33.16~115.49~32.98~
    114.72~32.84~c~114.57~32.98~114.19~33.19~114.04~33.51~c~113.97~33.69~114.33~34.11~114.57~34.25~c~
    115.39~34.71~116.2~35.14~117.09~35.49~c~117.37~35.6~117.9~35.49~118.11~35.28~c~118.36~35.07~
    118.47~34.5~118.32~34.25~c~h~121.44~38.22~m~120.94~38.18~119.81~39.21~120.06~39.56~c~120.41~
    40.13~120.94~40.62~121.51~40.9~c~121.93~41.12~122.64~40.3~122.64~39.67~c~122.6~39.1~121.93~38.25~
    121.44~38.22~c~h~122.25~43.42~m~122~43.35~121.54~43.66~121.3~43.91~c~121.01~44.27~120.69~44.73~
    120.69~45.15~c~120.69~45.43~121.15~45.93~121.44~45.93~c~121.76~45.96~122.22~45.64~122.46~45.36~c~
    122.68~45.11~122.64~44.73~122.78~44.19~c~122.64~44.02~122.5~43.49~122.25~43.42~c~h~133.36~39.95~
    m~132.9~38.99~132.33~38.5~131.87~38.5~c~130.46~38.78~129.33~38.96~128.19~39.24~c~127.95~39.31~
    127.63~39.67~127.59~39.88~c~127.56~40.13~127.84~40.44~128.05~40.62~c~128.23~40.76~128.58~40.87~
    128.8~40.8~c~129.82~40.55~130.67~40.98~131.45~41.54~c~131.91~41.86~132.4~42.14~132.9~41.68~c~
    133.43~41.19~133.71~40.66~133.36~39.95~c~h~130.03~51.34~m~130.95~52.26~132.19~52.37~132.83~51.62~
    c~133~51.45~133.11~51.09~133.08~50.85~c~132.9~50.07~131.7~49.18~130.92~49.18~c~130.17~49.15~
    129.54~49.43~129.4~50.07~c~129.33~50.46~129.72~51.02~130.03~51.34~c~h~137.82~34.54~m~137.78~
    34.47~137.21~34.57~137~34.75~c~136.54~35.14~136.47~35.67~136.75~36.2~c~137.39~37.33~137.32~38.46~
    136.68~39.6~c~136.58~39.77~136.47~40.02~136.47~40.2~c~136.51~40.44~136.58~40.76~136.75~40.87~c~
    136.93~40.98~137.36~40.87~137.46~40.73~c~137.78~40.23~137.99~39.67~138.24~39.14~c~138.17~39.1~
    138.1~39.07~138.03~39.03~c~138.13~37.97~138.31~36.91~138.31~35.81~c~138.35~35.42~138.06~34.96~
    137.82~34.54~c~h~137.92~45.43~m~137.82~45.26~137.39~45.15~137.14~45.22~c~136.58~45.36~135.66~
    46.64~135.66~47.24~c~135.62~47.84~136.61~49.22~137.18~49.43~c~137.71~49.61~138.28~49.25~138.42~
    48.58~c~138.49~48.16~138.42~47.73~138.42~47.31~c~138.67~47.24~l~138.42~46.6~138.21~46~137.92~
    45.43~c~h~138.95~55.34~m~138.95~54.59~139.02~53.89~138.91~53.14~c~138.88~52.72~138.67~52.26~
    138.42~51.91~c~138.1~51.45~137.57~51.45~137.25~51.91~c~136.65~52.79~135.94~53.53~134.99~54.06~c~
    134.53~54.31~134.49~54.81~134.88~55.16~c~135.59~55.83~136.29~56.51~137.11~57.04~c~137.89~57.5~
    139.02~56.43~138.95~55.34~c~h~130.28~61~m~130.74~61.6~130.99~62.2~130.99~62.98~c~130.99~63.62~
    131.31~64.32~131.66~64.92~c~131.8~65.21~132.33~65.38~132.69~65.38~c~133.85~65.38~135.06~65.31~
    136.22~65.24~c~136.58~65.21~136.93~65.21~137.25~65.1~c~138.24~64.82~138.56~64~137.99~63.16~c~
    137.07~61.74~135.76~60.75~134.38~59.83~c~133.25~59.09~132.12~58.34~130.99~57.64~c~130.67~57.46~
    130.14~57.28~129.93~57.42~c~129.54~57.67~129.29~58.13~128.87~58.66~c~129.4~59.48~129.79~60.29~
    130.28~61~c~h~128.34~46.6~m~128.41~46.67~128.87~46.25~129.36~45.93~c~128.87~45.5~128.58~45.18~
    128.19~45.01~c~128.09~44.97~127.56~45.47~127.59~45.61~c~127.73~45.96~128.02~46.35~128.34~46.6~c~
    h~127.77~35.81~m~128.34~35.81~129.22~34.86~129.22~34.25~c~129.18~33.65~128.3~32.7~127.73~32.7~c~
    127.17~32.73~126.57~33.55~126.6~34.29~c~126.57~35.07~127.17~35.81~127.77~35.81~c~h~198.74~83.14~
    m~200.29~82.54~200.65~81.51~199.83~80.06~c~199.73~79.88~199.62~79.7~199.48~79.49~c~199.2~79.03~
    199.05~78.61~199.52~78.18~c~199.94~77.76~200.37~77.9~200.83~78.14~c~203.13~79.42~205.47~80.62~
    207.77~81.9~c~208.37~82.22~208.97~82.68~209.43~83.17~c~210.18~83.95~210.53~84.91~210.07~86.01~c~
    209.22~87.92~207.66~89.09~205.86~89.98~c~205.61~90.12~205.22~90.08~204.9~90.01~c~204.16~89.83~
    203.45~89.59~202.7~89.37~c~201.53~88.98~200.37~88.59~199.69~88.35~c~197.78~88.42~197.11~87.74~
    197.18~86.33~c~197.18~86.11~197.18~85.9~197.18~85.69~c~197~84.41~197.46~83.64~198.74~83.14~c~h~
    191.62~68.4~m~192.47~67.73~193.46~67.2~194.41~66.6~c~195.51~65.92~196.65~65.96~197.71~66.6~c~
    198.77~67.2~199.76~67.91~200.83~68.47~c~203.16~69.71~205.08~71.41~206.78~73.47~c~207.52~74.35~
    208.55~75.03~209.54~75.7~c~210.28~76.2~210.92~76.02~211.38~75.42~c~211.88~74.74~211.35~74.35~
    210.96~73.96~c~210~73.04~208.97~72.23~208.02~71.27~c~207.77~71.06~207.59~70.46~207.7~70.25~c~
    207.91~69.96~208.41~69.75~208.76~69.71~c~209.15~69.68~209.61~69.93~210~70.07~c~211.81~70.71~
    213.58~71.45~215.42~71.98~c~216.94~72.41~218.29~73.11~219.53~74.04~c~220.87~75.06~221.16~75.91~
    220.7~77.58~c~220.66~77.72~220.66~77.86~220.63~77.97~c~220.17~79.88~219.07~81.23~217.12~81.72~c~
    216.38~81.93~215.56~82.01~214.85~82.32~c~213.61~82.86~212.62~82.5~211.67~81.69~c~210.25~80.48~
    208.83~79.28~207.31~78.14~c~206.21~77.33~205.01~76.62~203.87~75.88~c~203.13~75.38~202.42~74.85~
    201.64~74.39~c~200.76~73.82~199.8~73.33~198.91~72.83~c~197.14~71.84~195.3~71.1~193.25~71.1~c~
    192.86~71.02~192.43~71.02~192.04~70.88~c~190.55~70.28~190.38~69.36~191.62~68.4~c~h~173.05~15.91~
    m~174.01~14.21~174.93~14.03~176.17~15.52~c~177.09~16.62~178.01~17.75~178.01~19.31~c~178.01~20.48~
    178.01~21.65~178.01~22.82~c~178.01~22.82~177.98~22.82~177.98~22.82~c~177.98~23.77~177.87~24.73~
    178.01~25.65~c~178.3~27.77~178.65~29.9~179.01~31.99~c~179.08~32.34~179.25~32.7~179.47~33.02~c~
    179.96~33.76~180.35~33.87~181.17~33.44~c~183.11~32.41~184.39~32.56~185.74~33.94~c~187.47~35.71~
    189.17~37.44~190.94~39.18~c~191.23~39.43~191.9~39.71~192.01~39.61~c~192.4~39.25~192.89~38.65~
    192.79~38.26~c~192.4~36.49~192.08~34.58~191.23~33.05~c~190.23~31.28~190.02~29.51~189.95~27.6~c~
    189.88~25.83~190.84~24.76~192.32~24.06~c~192.75~23.84~193.21~23.63~193.6~23.35~c~194.1~22.99~
    194.2~22.5~193.67~22.14~c~193.07~21.72~192.43~21.36~191.79~21.08~c~190.8~20.62~190.38~20.05~
    190.77~19.31~c~191.26~18.39~191.83~17.47~192.5~16.69~c~192.82~16.3~193.56~15.94~193.99~16.05~c~
    195.51~16.44~196.82~17.29~197.67~18.67~c~198.35~19.73~198.95~20.87~199.73~21.89~c~201.07~23.7~
    202.03~23.74~203.52~22.07~c~205.25~20.12~207.02~18.18~208.65~16.09~c~209.72~14.7~210.96~13.61~
    212.37~12.61~c~213.19~12.05~214.04~11.98~214.68~12.58~c~215.6~13.46~216.41~14.49~217.16~15.52~c~
    217.76~16.37~217.9~17.29~217.62~18.39~c~217.33~19.56~216.55~20.44~216.06~21.5~c~215.21~23.38~
    213.75~24.37~211.88~24.98~c~210.53~25.44~210~26.25~210~27.67~c~210~28.8~210~29.94~209.93~31.1~c~
    209.86~32.2~209.65~33.3~209.65~34.4~c~209.65~36.03~209.93~37.66~209.75~39.25~c~209.61~40.53~
    209.75~41.77~209.86~43.01~c~209.96~44.56~210.5~45.95~210.92~47.4~c~211.42~49.03~211.28~50.59~
    210.46~52.04~c~209.68~53.42~207.98~53.56~206.88~52.36~c~205.57~50.91~203.94~49.88~202.24~48.99~c~
    201.92~48.82~201.61~48.57~201.29~48.57~c~200.86~48.6~200.29~48.74~200.05~49.06~c~199.87~49.24~
    200.05~49.88~200.26~50.2~c~200.61~50.73~201.07~51.22~201.57~51.65~c~202.88~52.78~204.19~53.92~
    205.54~55.05~c~206.03~55.47~206.53~55.9~207.06~56.25~c~208.58~57.32~210.18~58.31~211.7~59.41~c~
    212.94~60.29~214.04~62.13~212.83~64.15~c~212.62~64.51~212.52~64.9~212.34~65.25~c~211.84~66.1~
    211.38~66.99~210.81~67.8~c~210.43~68.37~209.93~68.26~209.5~67.8~c~209.33~67.59~209.19~67.38~
    209.04~67.13~c~208.34~65.75~207.52~64.44~206.99~62.98~c~206.21~60.96~204.62~59.65~203.2~58.2~c~
    202.84~57.81~202.38~57.49~201.82~57.88~c~201.22~58.27~200.86~58.88~201.18~59.55~c~201.53~60.29~
    201.96~61.11~202.6~61.57~c~204.16~62.7~205.08~64.19~205.78~65.89~c~206.17~66.81~205.43~67.23~
    204.93~67.73~c~204.51~68.16~203.98~68.08~203.55~67.7~c~202.99~67.2~202.53~66.67~201.96~66.21~c~
    201.25~65.68~200.54~65.11~199.76~64.72~c~198.95~64.33~198.03~64.12~197.14~63.9~c~196.54~63.73~
    195.94~63.66~195.34~63.55~c~194.7~63.44~194.02~63.48~193.39~63.34~c~191.76~62.91~190.8~63.52~
    190.66~65.22~c~190.59~66.1~190.13~66.7~189.46~67.23~c~188.71~67.84~188.04~68.55~187.37~69.25~c~
    187.01~69.61~186.73~70.17~186.13~69.89~c~185.52~69.61~185.42~69.08~185.49~68.44~c~185.63~66.63~
    185.42~64.9~184.39~63.3~c~183.79~62.38~183.43~61.32~183.04~60.29~c~182.76~59.55~182.9~58.8~183.4~
    58.2~c~184~57.46~184.67~56.79~185.31~56.11~c~186.16~55.23~186.2~54.91~185.7~53.81~c~185.52~53.42~
    185.45~52.89~185.56~52.5~c~185.81~51.79~186.16~51.08~186.55~50.48~c~187.65~48.85~189.56~48.53~
    191.01~49.88~c~192.22~50.94~193.35~52.11~193.99~53.67~c~194.31~54.45~194.27~54.98~193.64~55.55~c~
    193~56.11~192.4~55.86~191.79~55.51~c~191.08~55.08~190.34~54.66~189.6~54.27~c~188.89~53.92~187.9~
    54.2~187.54~54.87~c~187.12~55.58~187.58~56.04~188.07~56.47~c~189.1~57.32~190.2~58.06~190.87~
    59.26~c~191.16~59.8~191.69~59.83~192.29~59.55~c~193.21~59.12~194.17~58.73~195.16~58.52~c~196.26~
    58.24~196.86~57.49~196.72~56.36~c~196.68~56.08~196.68~55.83~196.68~55.55~c~196.47~53.35~195.62~
    51.47~194.06~49.91~c~193.25~49.1~192.47~48.28~191.69~47.47~c~191.3~47.04~191.05~46.51~190.62~
    46.12~c~188.71~44.25~186.8~42.4~184.82~40.6~c~184.11~39.96~183.33~39.43~182.58~38.83~c~181.98~
    38.33~181.49~38.54~181.02~39~c~180.53~39.46~180.46~39.96~180.78~40.6~c~181.34~41.84~181.8~43.15~
    182.3~44.42~c~182.41~44.71~182.48~44.99~182.62~45.27~c~183.19~46.69~183.79~48.11~184.35~49.56~c~
    184.46~49.81~184.53~50.13~184.43~50.34~c~184.28~50.69~184.04~51.08~183.72~51.22~c~183.54~51.33~
    183.08~51.05~182.87~50.83~c~182.51~50.44~182.19~49.98~181.98~49.49~c~181.24~47.82~180.49~46.12~
    179.89~44.42~c~179.01~41.94~178.26~39.43~177.45~36.91~c~177.02~35.67~176.56~34.43~176.03~33.23~c~
    175.92~32.95~175.29~32.66~175~32.77~c~174.47~32.95~174.29~33.48~174.4~34.12~c~174.68~36.28~
    175.53~38.22~176.28~40.21~c~176.53~40.85~176.6~41.52~176.85~42.16~c~177.23~43.04~177.66~43.93~
    178.12~44.78~c~178.94~46.3~178.72~47.79~177.94~49.2~c~177.31~50.37~176.6~51.47~175.82~52.57~c~
    175.07~53.63~175.11~54.7~175.57~55.79~c~176.67~58.27~177.91~60.61~180.21~62.24~c~180.67~62.56~
    181.06~62.98~181.49~63.37~c~182.62~64.47~182.83~65.46~182.16~66.88~c~182.05~67.13~181.91~67.38~
    181.84~67.62~c~181.49~69.08~180.6~70.14~179.5~71.06~c~178.19~72.16~176.81~73.22~175.46~74.32~c~
    174.29~75.24~173.59~75.06~173.02~73.68~c~172.17~71.56~172.35~69.43~173.02~67.34~c~173.41~66.14~
    173.98~65~174.47~63.8~c~175~62.52~174.9~61.25~174.58~59.97~c~174.22~58.59~173.73~57.21~173.59~
    55.79~c~173.41~54.16~173.09~52.61~172.35~51.12~c~172.2~50.8~172.2~50.37~172.17~50.02~c~172.06~
    48.74~171.96~47.5~171.89~46.23~c~171.85~45.77~171.89~45.24~172.06~44.81~c~172.84~43.22~172.84~
    41.52~172.63~39.85~c~172.38~38.08~171.92~36.35~171.6~34.61~c~171.18~32.41~170.36~30.43~169.26~
    28.48~c~168.2~26.57~167.85~24.62~169.12~22.57~c~170.58~20.41~171.78~18.14~173.05~15.91~c~h~
    195.65~24.69~m~195.12~24.52~194.59~25.01~194.73~25.68~c~194.73~26.32~194.63~27~194.77~27.63~c~
    194.84~28.06~195.19~28.55~195.55~28.73~c~195.76~28.84~196.36~28.55~196.61~28.31~c~197.67~27.28~
    197.07~25.15~195.65~24.69~c~h~196.89~30.54~m~196.36~30.15~195.9~30.25~195.48~30.71~c~195.02~
    31.21~194.77~31.67~194.98~32.45~c~195.19~33.26~194.98~34.15~194.98~35~c~194.98~35.28~194.87~
    35.67~195.02~35.85~c~195.3~36.2~195.83~36.74~196.04~36.63~c~196.5~36.45~196.82~35.92~197.18~
    35.57~c~197.11~35.5~197.07~35.46~197~35.39~c~197~35.32~197~35.28~197~35.21~c~196.29~34.08~196.75~
    33.12~197.5~32.2~c~197.92~31.67~197.67~31.14~196.89~30.54~c~h~194.13~42.05~m~194.38~42.55~194.56~
    43.04~194.87~43.47~c~195.73~44.67~196.58~44.95~197.96~44.42~c~199.05~44~200.01~44.14~200.93~
    44.81~c~201.32~45.1~201.75~45.38~202.14~45.63~c~203.16~46.26~204.4~45.7~204.19~44.53~c~203.87~
    42.72~204.47~40.92~203.84~39.11~c~203.52~38.22~203.91~37.09~203.94~36.06~c~203.98~35.39~203.87~
    34.68~203.87~34.01~c~203.87~33.48~203.87~32.95~203.91~32.45~c~203.94~32.17~204.08~31.88~204.08~
    31.6~c~204.05~30.25~204.72~29.3~205.57~28.38~c~206~27.92~206.42~27.46~206.74~26.92~c~207.45~
    25.68~206.78~24.66~205.32~24.62~c~204.79~24.73~204.26~24.8~203.73~24.98~c~202.84~25.26~202.46~
    26.18~202.6~27.1~c~202.7~27.63~202.56~28.2~202.42~28.73~c~202.35~29.05~202.07~29.33~201.85~29.62~
    c~201.11~30.5~200.93~31.39~201.75~32.31~c~202.38~33.05~202.21~33.73~201.57~34.33~c~200.58~35.28~
    200.54~36.35~201.18~37.52~c~201.46~38.05~201.68~38.65~201.92~39.22~c~202.21~39.85~202.14~40.42~
    201.75~40.99~c~200.86~42.3~200.22~42.58~198.98~41.59~c~198.24~40.99~197.39~40.46~196.58~39.96~c~
    195.94~39.57~195.23~39.32~194.56~39.96~c~193.92~40.53~193.71~41.23~194.13~42.05~c~h~235.82~29.93~
    m~236.17~27.79~237.81~26.29~239.98~26.19~c~241.02~26.12~242.07~26.01~243.12~25.87~c~244.45~25.7~
    245.74~25.45~247.07~25.28~c~249.41~25.38~249.94~25.14~251.79~27.9~c~254.06~31.29~256.89~34.08~
    260.39~36.22~c~261.4~36.85~262.59~37.2~263.6~37.86~c~266.89~40.03~270.49~41.28~274.44~41.42~c~
    275.9~41.49~276.81~42.19~277.48~43.42~c~278.8~45.86~277.27~48.59~274.47~48.66~c~274.09~48.66~
    273.74~48.73~273.35~48.83~c~272.37~49.15~271.95~49.01~271.29~48.2~c~270.84~47.64~270.38~46.98~
    269.79~46.7~c~268.35~46.04~266.82~45.55~265.28~45.09~c~265~45.02~264.47~45.27~264.27~45.51~c~
    264.09~45.76~264.13~46.25~264.23~46.6~c~264.3~46.88~264.51~47.09~264.72~47.33~c~266.08~48.8~
    267.41~50.3~268.84~51.7~c~271.43~54.25~274.12~56.7~276.74~59.21~c~278.24~60.65~278.63~62.36~
    277.83~64.28~c~277.3~65.5~276.67~66.69~275.97~67.85~c~275.2~69.1~272.34~69.87~271.01~69.21~c~270~
    68.68~268.98~68.12~268~67.57~c~265.91~66.31~263.81~64.98~261.68~63.76~c~261.05~63.37~260.32~63.2~
    259.62~62.95~c~258.92~62.71~258.22~62.43~257.52~62.22~c~257.14~62.11~256.72~62.04~256.3~62.04~c~
    255.7~62.01~255.07~62.11~254.48~62.01~c~253.5~61.83~252.59~61.9~251.72~62.46~c~250.71~63.09~
    249.59~63.58~248.47~62.57~c~247.94~62.08~247.42~61.59~246.97~61.03~c~245.71~59.46~245.88~58.02~
    247.39~56.56~c~248.08~55.89~248.75~55.19~249.41~54.49~c~250.22~53.62~251.09~52.68~252.31~52.61~c~
    253.71~52.5~255.11~52.78~256.51~52.89~c~256.68~52.89~256.86~52.99~257~53.13~c~258.25~54.15~
    259.55~55.16~260.81~56.21~c~261.89~57.12~262.9~58.13~263.99~59.04~c~264.2~59.21~264.79~59.32~
    264.96~59.18~c~265.24~58.9~265.59~58.37~265.49~58.06~c~265.28~57.4~264.89~56.73~264.44~56.21~c~
    262.73~54.18~260.95~52.26~259.27~50.2~c~258.46~49.22~257.87~48.03~257.1~47.05~c~256.44~46.21~
    255.56~45.58~254.86~44.78~c~253.4~43.17~252.07~41.42~250.5~39.89~c~249.55~38.98~248.4~38.24~
    246.9~38.31~c~246.34~38.35~245.74~38.1~245.18~37.93~c~243.58~37.44~242.07~36.64~240.33~36.71~c~
    240.08~36.71~239.87~36.57~239.63~36.53~c~239~36.46~238.37~36.32~237.74~36.32~c~236.55~36.29~
    235.71~35.69~235.05~34.82~c~234.45~34.05~234.66~33.21~235.01~32.37~c~235.33~31.5~235.71~30.73~
    235.82~29.93~c~h~301.4~41.17~m~301.97~40.95~302.78~40.81~303.28~41.06~c~304.55~41.66~305.86~
    42.33~306.96~43.25~c~308.73~44.74~310.42~46.37~311.98~48.07~c~313.26~49.48~314.74~50.58~316.26~
    51.68~c~316.55~51.89~317.08~52.03~317.36~51.93~c~317.61~51.78~317.68~51.29~317.82~50.93~c~318~
    50.47~318.07~49.94~318.35~49.55~c~318.71~49.13~319.24~48.85~319.66~48.46~c~320.19~47.93~320.72~
    48.03~321.25~48.42~c~321.78~48.81~322.28~49.24~322.88~49.52~c~323.16~49.66~323.73~49.59~323.87~
    49.41~c~324.08~49.16~324.19~48.56~324.05~48.35~c~323.73~47.86~323.2~47.43~322.74~47.08~c~322.28~
    46.72~321.71~46.44~321.22~46.16~c~320.12~45.52~318.95~44.99~317.96~44.21~c~315.84~42.55~316.9~
    40.99~318.71~40.25~c~319.2~40.03~319.87~40.14~320.44~40.25~c~320.94~40.35~321.4~40.64~321.86~
    40.81~c~322.46~41.03~323.02~40.88~323.34~40.32~c~323.7~39.72~323.16~39.43~322.74~39.19~c~322.21~
    38.87~321.61~38.69~321.08~38.34~c~320.76~38.12~320.3~37.7~320.33~37.42~c~320.37~37.06~320.83~
    36.67~321.18~36.5~c~321.61~36.28~322.14~36.35~322.6~36.25~c~323.66~36~324.05~34.97~323.34~34.3~c~
    322.14~33.17~320.65~32.57~318.95~32.82~c~318~32.96~317.25~32.71~316.79~31.93~c~316.41~31.29~
    316.23~30.55~315.91~29.84~c~315.63~29.21~315.73~28.64~316.23~28.21~c~316.76~27.75~317.36~27.4~
    317.89~26.94~c~318.92~26.13~318.95~25.38~317.93~24.64~c~316.41~23.54~314.81~22.48~313.19~21.56~c~
    312.05~20.92~310.81~20.64~309.54~21.42~c~309.04~21.74~308.48~21.99~307.91~22.13~c~307.49~22.23~
    306.96~22.23~306.6~22.02~c~305.12~21.28~304.37~18.59~305.29~17.17~c~306.07~16.01~306.96~14.91~
    307.91~13.88~c~308.97~12.75~310.96~12.5~312.27~13.39~c~313.33~14.09~314.39~14.91~315.27~15.83~c~
    316.26~16.85~317.11~18.02~318~19.12~c~318.74~20.04~319.2~20.15~320.09~19.33~c~320.51~18.94~320.9~
    18.48~321.11~17.99~c~321.75~16.68~322.35~15.33~322.88~13.99~c~323.41~12.61~324.3~12.22~325.68~
    12.57~c~327.77~13.1~329.22~14.52~330.53~16.08~c~331.23~16.89~331.62~17.78~331.48~18.91~c~331.34~
    19.97~331.37~21.03~331.34~22.13~c~331.34~22.45~331.3~22.8~331.41~23.08~c~331.73~24~331.66~24.89~
    331.41~25.81~c~331.02~27.26~330.95~28.67~331.41~30.13~c~331.66~30.94~332.3~31.33~332.65~30.8~c~
    333.68~29.35~335.27~28.5~335.94~26.66~c~336.65~24.71~337.43~22.87~337.14~20.78~c~337.11~20.61~
    337.14~20.39~337.14~20.22~c~337.25~19.01~338.63~17.7~339.76~17.88~c~341.21~18.13~342.63~18.41~
    344.04~18.84~c~344.93~19.12~345.85~19.54~346.06~20.64~c~346.17~21.17~346.27~21.7~346.45~22.23~c~
    346.91~23.68~346.98~25.14~346.45~26.59~c~346.2~27.22~346.03~27.97~345.6~28.5~c~344.36~30.05~
    342.63~30.9~340.82~31.58~c~338.84~32.28~336.93~31.58~335.02~31.22~c~334.24~31.08~333.68~31.26~
    333.22~31.79~c~332.79~32.28~333.04~32.82~333.39~33.28~c~333.53~33.49~333.71~33.66~333.82~33.88~c~
    334.24~34.58~334.7~35.26~335.06~35.96~c~335.44~36.74~334.91~37.24~334.38~37.7~c~333.89~38.12~
    333.5~37.81~333.07~37.52~c~332.51~37.13~331.94~36.78~331.41~36.39~c~330.99~36.07~330.63~36.14~
    330.24~36.46~c~329.32~37.24~329.46~38.27~330.6~38.97~c~331.45~39.5~332.37~39.93~333.18~40.49~c~
    334.77~41.56~334.88~42.19~333.68~43.68~c~333.11~44.39~333.11~44.92~333.71~45.63~c~334.14~46.12~
    334.52~46.62~334.98~47.11~c~335.76~47.93~335.8~48.95~335.55~49.94~c~335.44~50.37~335.02~50.86~
    334.63~50.97~c~334.35~51.08~333.78~50.69~333.53~50.4~c~333.07~49.8~332.79~49.06~332.33~48.49~c~
    331.91~47.96~331.41~47.43~330.81~47.11~c~330.17~46.76~329.61~47.11~329.18~47.64~c~328.76~48.17~
    329~48.67~329.43~49.09~c~330.21~49.87~331.02~50.58~331.76~51.36~c~333.11~52.81~334.77~53.69~
    336.65~54.08~c~338.67~54.51~340.01~55.75~340.97~57.48~c~341.74~58.86~341.71~59.6~340.86~60.7~c~
    339.97~61.8~338.63~62.26~337.39~61.9~c~336.65~61.69~335.94~61.52~335.2~61.34~c~334.21~61.09~
    333.46~60.38~333.5~59.53~c~333.53~58.61~333.11~58.08~332.4~57.59~c~332.01~57.3~331.73~56.81~
    331.45~56.35~c~331.2~55.92~331.02~55.43~330.77~54.97~c~329.92~53.27~328.65~51.93~327.27~50.65~c~
    326.85~50.26~326.42~49.91~325.85~50.33~c~325.29~50.79~325.39~51.32~325.75~51.85~c~326.39~52.81~
    327.06~53.8~327.73~54.76~c~328.26~55.53~328.83~56.24~329.25~57.06~c~329.39~57.34~329.25~57.76~
    329.22~58.15~c~328.9~58.05~328.51~58.01~328.23~57.84~c~327.94~57.69~327.8~57.34~327.55~57.16~c~
    326.39~56.31~325.25~55.46~324.05~54.69~c~323.38~54.26~322.46~54.58~322.07~55.25~c~321.61~55.99~
    322.24~56.42~322.67~56.7~c~324.12~57.73~325.61~58.72~327.13~59.68~c~328.51~60.52~329.78~61.59~
    331.41~61.98~c~331.8~62.08~332.15~62.26~332.51~62.44~c~334.31~63.32~336.22~64.06~338.24~64.06~c~
    339.83~64.06~341.35~64.95~342.95~64.31~c~342.98~64.31~343.05~64.35~343.12~64.35~c~344.89~64.45~
    346.66~64.56~348.47~64.7~c~348.86~64.74~349.28~64.77~349.67~64.81~c~350.2~64.88~350.73~65.05~
    351.26~65.05~c~353.03~65.16~354.66~65.59~356.01~66.86~c~357.24~68.03~357.35~69.65~356.5~71.18~c~
    355.51~72.98~354.06~73.51~352.36~72.8~c~350.34~71.99~348.36~71.11~346.34~70.33~c~344.75~69.69~
    343.12~69.16~341.53~68.59~c~340.86~68.35~340.29~68.59~339.9~69.16~c~339.48~69.76~339.8~70.22~
    340.26~70.68~c~340.54~70.93~340.79~71.25~341.11~71.46~c~342.73~72.45~344.33~73.48~345.99~74.36~c~
    348.5~75.67~349.14~78.5~347.3~80.63~c~347.02~80.94~346.73~81.19~346.49~81.55~c~344.96~83.81~
    341.5~83.24~339.8~82.36~c~339.59~82.25~339.41~82.08~339.23~81.9~c~338.06~80.55~336.86~79.25~
    335.69~77.87~c~334.28~76.2~332.83~74.61~330.56~74.08~c~329.29~73.8~328.08~74.72~328.15~76.02~c~
    328.23~77.12~328.79~78.01~329.36~78.93~c~329.61~79.32~329.89~79.74~329.92~80.17~c~330.21~82.18~
    329.82~84.02~328.15~85.37~c~326.77~86.46~325.47~87.88~323.41~86.92~c~323.31~86.85~323.13~86.89~
    323.02~86.89~c~321.57~86.78~321.01~86.11~321.01~84.7~c~321.01~82.11~321.01~79.56~321.01~76.98~c~
    321.11~76.98~321.18~76.98~321.29~76.94~c~321.01~75.07~320.76~73.19~320.44~71.35~c~320.37~70.93~
    319.94~70.47~319.59~70.22~c~318.88~69.76~318.03~69.55~317.36~69.05~c~315.91~67.99~314.64~68.35~
    313.33~69.23~c~313.11~69.37~312.94~69.51~312.73~69.62~c~311.84~70.19~311.34~70.08~310.96~69.09~c~
    310.53~68.1~310.18~67.07~309.79~66.05~c~309.22~64.49~309.26~62.97~309.96~61.48~c~310.53~60.31~
    311.38~59.5~312.69~59.46~c~314.03~59.46~314.88~60.24~315.52~61.44~c~316.44~63.18~317.54~64.81~
    318.64~66.47~c~318.85~66.75~319.48~67.11~319.66~67~c~320.02~66.79~320.3~66.29~320.44~65.87~c~
    320.69~65.2~320.79~64.49~321.01~63.78~c~321.18~63.18~321.4~62.61~321.57~62.01~c~321.78~61.23~
    321.57~60.52~320.86~60.1~c~320.23~59.75~319.52~59.57~318.88~59.18~c~317.33~58.26~315.8~57.3~
    314.25~56.35~c~314.11~56.28~313.96~56.21~313.82~56.14~c~311.31~54.9~308.8~53.62~306.21~52.49~c~
    303.91~51.47~301.58~50.69~298.99~51.39~c~297.79~51.71~296.48~51.57~295.63~50.47~c~294.64~49.16~
    293.97~47.04~295.46~45.41~c~297.01~43.54~299.03~42.05~301.4~41.17~c~h~324.12~23.76~m~324.12~
    23.58~324.19~23.37~324.26~23.19~c~324.79~21.77~323.94~20.46~322.35~20.5~c~321.4~20.54~320.37~
    20.75~319.63~21.53~c~319.24~21.92~319.24~22.3~319.41~22.76~c~319.94~23.93~320.44~25.14~320.97~
    26.3~c~321.18~26.73~321.43~27.15~321.75~27.54~c~322.1~28~322.6~28.29~323.16~28~c~323.77~27.68~
    324.23~27.22~324.08~26.48~c~324.12~25.6~324.12~24.68~324.12~23.76~c~h~333.75~73.05~m~334.77~
    74.36~335.83~75.67~336.9~76.94~c~337.21~77.33~337.64~77.65~338.17~77.3~c~338.77~76.91~339.13~
    76.34~338.77~75.71~c~338.03~74.36~337.21~73.09~336.36~71.81~c~336.12~71.46~335.76~71.18~335.41~
    70.93~c~335.06~70.72~334.49~70.4~334.24~70.54~c~333.78~70.79~333.5~71.35~333.14~71.78~c~333.39~
    72.34~333.5~72.77~333.75~73.05~c~h~325.96~68.17~m~326.14~68.95~326.28~69.76~326.49~70.54~c~326.6~
    70.93~326.85~71.25~327.06~71.6~c~327.38~71.39~327.84~71.28~328.05~71~c~328.61~70.15~329.32~69.48~
    330.28~69.05~c~330.6~68.91~330.88~68.7~331.16~68.49~c~331.73~68.03~331.87~67.43~331.37~66.86~c~
    330.91~66.33~330.42~65.76~329.82~65.34~c~329.11~64.81~328.33~64.35~327.59~63.89~c~326.6~63.32~
    325.82~63.67~325.57~64.81~c~325.5~65.09~325.5~65.41~325.47~65.69~c~325.43~65.69~325.39~65.73~
    325.36~65.73~c~325.54~66.51~325.75~67.32~325.96~68.17~c~h~367.84~33.88~m~368.94~31.55~372.47~
    30.7~374.48~32.29~c~375.54~33.13~376.46~34.12~377.55~34.93~c~379.56~36.42~381.65~37.83~383.73~
    39.24~c~384.72~39.91~385.78~40.58~386.76~41.25~c~387.47~41.71~388.07~41.5~388.71~41.04~c~389.31~
    40.55~389.06~40.05~388.81~39.52~c~388.67~39.24~388.56~38.92~388.46~38.61~c~387.51~35.18~386.02~
    32.07~383.45~29.5~c~381.15~27.2~378.54~25.62~375.33~24.94~c~373.56~24.59~371.8~24.03~370~24.66~c~
    369.68~24.77~369.29~24.73~368.94~24.7~c~367.35~24.52~366.61~23.18~367.46~21.91~c~368.44~20.46~
    369.78~19.4~371.41~18.84~c~372.22~18.56~373.14~18.38~374.02~18.38~c~375.26~18.38~376.49~18.59~
    377.73~18.7~c~379.6~18.84~381.15~19.76~382.81~20.46~c~382.99~20.53~383.09~20.71~383.23~20.81~c~
    384.22~21.7~385.14~22.65~386.2~23.43~c~388.78~25.37~390.86~27.66~392.16~30.63~c~393.26~33.06~
    394.71~35.36~395.2~38.01~c~395.27~38.39~395.77~38.99~396.08~38.99~c~396.44~39.03~396.97~38.57~
    397.14~38.18~c~397.92~36.49~398.98~35~399.61~33.2~c~400.42~30.84~401.84~28.65~403~26.39~c~403.57~
    25.3~404.17~24.24~404.84~23.18~c~405.26~22.51~405.86~21.91~406.35~21.27~c~407.24~20.14~408.3~
    19.33~409.71~18.84~c~411.12~18.38~412.39~18.03~413.73~18.91~c~413.8~18.94~413.87~18.94~413.98~
    18.98~c~415.71~19.58~417.19~20.46~418.36~21.91~c~419.1~22.86~419.98~23.71~420.76~24.63~c~421.46~
    25.44~422.17~26.29~422.73~27.2~c~422.95~27.52~422.91~28.23~422.7~28.51~c~422.2~29.18~421.46~
    29.57~420.58~29.5~c~419.8~29.43~419.03~29.29~418.29~29.11~c~416.42~28.69~414.54~28.83~412.78~
    29.43~c~411.19~29.96~409.67~30.73~408.16~31.51~c~407.63~31.79~407.17~32.25~406.74~32.67~c~406.21~
    33.24~405.72~33.84~405.23~34.44~c~404.77~35~404.27~35.53~403.81~36.1~c~402.12~38.36~400.35~40.55~
    397.39~41.29~c~396.75~41.46~396.19~41.85~396.08~42.59~c~395.87~44.25~397.04~45.81~398.69~46.16~c~
    399.58~46.37~400.42~46.69~401.31~47.04~c~401.98~47.29~402.61~47.68~403.32~47.92~c~406.57~49.09~
    409.81~50.22~413.03~51.35~c~413.2~51.42~413.38~51.45~413.59~51.49~c~414.05~51.6~414.54~51.67~415~
    51.84~c~417.83~52.9~418.22~53.75~418.07~56.25~c~417.97~57.74~417.9~59.22~416.27~60.07~c~414.76~
    60.84~413.31~61.83~411.86~62.79~c~411.05~63.31~410.63~63.28~410.27~62.4~c~410.1~61.97~410.17~
    61.48~410.17~60.98~c~410.13~60.42~410.27~59.78~410.1~59.26~c~409.6~57.38~408.12~56.61~406.39~
    56.11~c~405.79~55.94~405.12~55.83~404.7~55.44~c~403.18~54.07~401.38~53.47~399.44~53.15~c~398.41~
    52.97~397.57~53.68~397.64~54.7~c~397.67~55.2~397.85~55.65~397.95~56.11~c~398.34~57.74~399.08~
    59.29~398.91~61.06~c~398.73~62.61~399.26~64.09~399.86~65.54~c~400.39~66.88~400.88~68.26~401.38~
    69.63~c~401.52~69.99~401.55~70.37~401.55~70.76~c~401.55~72.88~401.55~74.96~401.55~77.08~c~401.55~
    77.08~401.59~77.08~401.59~77.08~c~401.52~77.82~401.66~78.6~401.41~79.23~c~400.5~81.67~399.15~
    83.72~396.75~85.02~c~395.52~85.69~394.53~85.62~393.51~84.78~c~392.2~83.72~391.42~82.45~391.92~
    80.68~c~392.09~79.98~392.16~79.2~392.2~78.46~c~392.24~77.47~392.2~76.48~392.2~75.49~c~392.2~
    74.65~392.27~73.76~392.24~72.92~c~392.2~72.21~392.06~71.47~392.02~70.76~c~391.99~69.03~392.06~
    67.3~391.99~65.57~c~391.92~63.6~391.78~61.59~391.64~59.61~c~391.56~58.73~391.32~57.88~391.21~57~
    c~390.89~54.95~390.61~52.9~390.26~50.85~c~390.08~49.72~389.31~49.09~388.32~48.63~c~386.66~47.82~
    384.96~47.01~383.3~46.19~c~383.06~46.09~382.85~45.91~382.6~45.84~c~380.3~44.92~378.04~44.01~
    375.72~43.16~c~374.83~42.84~373.77~42.59~372.89~42.77~c~370.99~43.16~370.35~43.02~369.36~41.36~c~
    368.9~40.62~368.62~39.77~368.13~39.1~c~367~37.55~366.54~35.99~367.7~34.26~c~367.77~34.09~367.81~
    33.98~367.84~33.88~c~h~437.96~33.82~m~438.56~33.16~439.44~32.59~440.43~33.05~c~442.65~34.07~
    443.99~35.97~445.05~38.05~c~445.43~38.83~445.5~39.75~445.89~40.49~c~446.7~42~447.62~43.48~448.53~
    44.93~c~448.96~45.6~448.6~45.98~448.18~46.41~c~447.79~46.83~447.37~46.72~446.95~46.41~c~446.42~
    46.02~445.89~45.56~445.29~45.28~c~444.97~45.14~444.38~45.1~444.13~45.31~c~443.81~45.56~443.46~
    46.23~443.6~46.51~c~444.09~47.6~444.66~48.77~445.43~49.68~c~446.88~51.34~447.09~51.9~446~53.84~c~
    445.79~54.19~445.57~54.51~445.29~54.83~c~444.76~55.43~444.41~55.46~443.88~54.83~c~443.35~54.23~
    442.97~53.49~442.44~52.89~c~440.25~50.46~438.03~48.06~435.88~45.67~c~434.97~44.64~433.98~43.62~
    434.3~42.28~c~434.26~38.72~435.85~36.12~437.96~33.82~c~h~485.33~66.6~m~486.17~67.73~487.27~68.78~
    487.9~70.02~c~489.1~72.38~490.68~74.39~492.59~76.15~c~494.98~78.37~496.36~81.23~497.63~84.15~c~
    498.3~85.63~496.71~87.08~495.55~86.79~c~494.07~86.44~492.52~86.72~491.04~86.09~c~489.91~85.6~
    488.82~85.21~487.93~84.33~c~486.42~82.78~484.66~81.61~482.54~81.01~c~482.15~80.91~481.73~80.73~
    481.49~80.45~c~480.85~79.71~480.25~78.93~479.72~78.09~c~479.27~77.31~478.45~76.64~478~76.89~c~
    476.59~77.63~475.64~79.32~477.19~80.7~c~477.86~81.3~478.56~81.82~479.3~82.32~c~481.06~83.59~
    482.82~84.78~484.55~86.09~c~485.4~86.72~486.31~87.43~486.24~88.63~c~486.17~89.68~485.96~90.78~
    485.64~91.8~c~485.33~92.86~484.62~93.77~484.38~94.83~c~484.06~96.1~483.28~96.91~482.33~97.65~c~
    482.12~97.82~481.52~97.82~481.34~97.65~c~480.89~97.26~480.43~96.77~480.25~96.2~c~479.79~94.86~
    479.41~93.45~479.16~92.08~c~478.84~90.39~478.03~88.94~477.08~87.57~c~476.06~86.09~474.86~84.75~
    474.26~82.99~c~474.05~82.35~473.66~81.68~473.17~81.19~c~472.64~80.7~471.97~80.13~471.3~80.06~c~
    470.28~79.96~469.19~80.2~468.13~80.41~c~467.07~80.63~466.08~80.8~465.24~79.92~c~464.78~79.46~
    464.71~79.01~465.2~78.51~c~465.56~78.16~465.87~77.81~466.16~77.42~c~466.93~76.43~467~75.9~466.19~
    74.95~c~465.17~73.79~464.04~72.7~462.91~71.6~c~462.67~71.39~462.14~71.18~461.96~71.29~c~461.64~
    71.46~461.33~71.92~461.26~72.27~c~461.19~72.77~461.36~73.33~461.5~73.86~c~461.79~74.92~462.1~
    75.97~462.35~77.07~c~462.56~77.91~462.67~78.79~462.88~79.64~c~463.16~80.63~463.55~81.58~463.83~
    82.56~c~463.93~82.88~463.93~83.3~463.79~83.59~c~463.16~85.1~462.21~86.41~460.76~87.18~c~459.11~
    88.03~457.38~88.66~455.62~89.3~c~454.31~89.79~453.12~88.66~453.43~87.32~c~453.54~86.86~453.79~
    86.41~454~85.98~c~455.12~83.48~456.08~80.98~456.08~78.16~c~456.08~77.52~456.15~76.93~456.25~
    76.29~c~456.57~74.21~456.89~72.13~456.08~70.05~c~455.79~69.28~455.65~68.43~455.55~67.62~c~455.48~
    67.09~455.44~66.42~455.69~65.97~c~456.22~65.05~455.86~64.41~455.19~63.85~c~454.88~63.6~454.28~
    63.32~454.03~63.46~c~453.71~63.64~453.4~64.24~453.43~64.63~c~453.57~65.97~453.82~67.27~454.07~
    68.61~c~454.21~69.42~454.38~70.23~454.53~71.04~c~454.38~72.17~454.42~73.33~453.57~74.18~c~452.8~
    74.95~451.95~75.59~451.07~76.22~c~450.86~76.36~450.51~76.4~450.23~76.33~c~449.24~76.12~448.39~
    74.67~448.71~73.72~c~449.17~72.41~449.66~71.15~450.23~69.91~c~450.75~68.71~450.97~67.59~450.61~
    66.25~c~450.08~64.31~449.2~62.65~447.97~61.1~c~447.55~60.57~447.05~59.83~447.09~59.2~c~447.16~
    57.72~448.22~56.77~449.45~56.06~c~450.51~55.46~451.25~56.13~452.06~56.59~c~453.54~57.44~454.28~
    58.99~455.3~60.29~c~455.9~61.03~456.18~61.98~456.57~62.86~c~456.78~63.36~456.89~63.96~457.24~
    64.31~c~458.26~65.37~459.35~66.35~460.48~67.34~c~460.73~67.55~461.26~67.73~461.5~67.59~c~462.17~
    67.27~462.81~66.85~463.37~66.32~c~463.93~65.79~463.93~65.12~463.44~64.52~c~463.09~64.13~462.63~
    63.82~462.28~63.43~c~461.75~62.86~461.19~62.3~460.8~61.63~c~460.34~60.86~460.62~60.08~461.43~
    59.41~c~462.38~58.64~462.81~58.56~463.69~59.13~c~464.46~59.62~465.17~60.22~465.94~60.71~c~466.75~
    61.24~467.53~62.05~468.59~61.53~c~469.36~61.14~470.1~60.64~470.7~60.08~c~471.55~59.23~471.55~
    58.49~470.63~57.68~c~469.43~56.63~467.92~55.96~466.33~55.82~c~463.51~55.57~460.69~55.5~457.98~
    54.58~c~455.58~53.77~455.09~52.08~456.89~50.35~c~457.49~49.79~458.23~49.37~458.9~48.87~c~460.3~
    47.92~462.21~47.99~463.65~48.91~c~465.1~49.79~466.58~50.71~468.13~51.3~c~469.4~51.8~470.56~52.33~
    471.55~53.21~c~473.03~54.48~474.61~54.79~476.38~53.74~c~476.94~53.38~477.43~53.49~477.96~53.81~c~
    479.34~54.58~480.46~55.64~481.38~56.98~c~482.47~58.6~484.09~58.92~485.71~57.86~c~486.52~57.37~
    486.6~56.63~485.86~55.99~c~485.08~55.32~484.27~54.69~483.46~54.12~c~481.63~52.86~479.93~51.41~
    477.86~50.46~c~476.06~49.65~474.33~48.59~472.57~47.68~c~471.37~47.04~470.1~46.65~468.69~46.72~c~
    467.28~46.83~465.87~46.9~464.85~45.56~c~464.5~45.1~464.39~44.61~464.85~44.29~c~465.52~43.8~
    466.23~43.31~466.97~43.09~c~467.74~42.88~468.62~42.99~469.47~42.99~c~470.31~42.99~470.84~42.53~
    471.23~41.86~c~471.58~41.23~471.05~40.8~470.74~40.34~c~470.56~40.1~470.35~39.92~470.1~39.71~c~
    469.61~39.29~469.08~38.9~468.59~38.48~c~467.99~37.98~467.85~37.31~468.2~36.64~c~468.55~36.01~
    468.3~35.55~467.85~35.16~c~467.11~34.46~466.19~34.49~465.27~34.35~c~462.77~33.93~460.27~33.4~
    457.77~32.94~c~457.66~32.91~457.56~32.87~457.45~32.84~c~456.18~32.59~454.95~32.2~453.61~32.52~c~
    452.48~32.8~451.32~32.24~450.65~31.18~c~450.08~30.27~450.19~29.28~451~28.33~c~452.23~26.88~
    453.82~26~455.51~25.26~c~456.64~24.77~457.84~24.66~459.04~25.33~c~461.29~26.6~463.58~27.87~
    465.87~29.1~c~466.47~29.42~467.07~29.67~467.67~29.14~c~468.38~28.5~469.22~27.97~469.01~26.74~c~
    468.9~26.11~468.97~25.4~469.04~24.77~c~469.15~23.64~469.36~22.51~469.4~21.38~c~469.43~19.94~
    468.34~18.99~466.86~19.02~c~466.23~19.02~465.59~19.13~464.99~19.06~c~463.9~18.92~462.91~19.23~
    461.96~19.69~c~461.54~19.87~461.12~20.05~460.66~20.12~c~460.02~20.22~459.46~19.97~459.18~19.38~c~
    458.93~18.81~459.25~18.39~459.71~18.07~c~459.92~17.93~460.13~17.72~460.34~17.58~c~463.16~15.78~
    465.45~13.46~467.49~10.85~c~468.83~9.12~470.67~8.91~472.22~10.49~c~473.66~11.97~475.04~13.56~
    476.38~15.11~c~477.36~16.24~477.71~17.61~477.64~19.09~c~477.57~20.57~477.5~22.09~477.33~23.57~c~
    477.12~25.54~476.83~27.52~476.48~29.49~c~476.38~30.16~476.52~30.72~476.97~31.08~c~478.17~31.99~
    479.55~32.38~480.99~31.89~c~482.26~31.46~483.39~31.36~484.52~32.13~c~484.94~32.42~485.54~32.52~
    486.03~32.59~c~487.02~32.73~487.76~33.23~488.25~34.07~c~488.6~34.71~488.92~35.45~489.13~36.15~c~
    489.52~37.42~488.78~38.65~487.62~39.29~c~486.17~40.03~484.94~39.46~483.78~38.86~c~481.77~37.81~
    479.65~37.21~477.5~36.57~c~476.8~36.36~476.23~36.43~475.74~37~c~475.25~37.6~475.46~38.23~475.85~
    38.72~c~476.8~40.03~477.78~41.3~478.88~42.49~c~480.22~44.01~481.13~45.53~480.22~47.68~c~479.69~
    48.91~480.6~50.04~481.94~50.28~c~482.79~50.42~483.6~50.81~484.45~51.09~c~484.8~51.23~485.12~
    51.45~485.47~51.59~c~487.19~52.4~488.92~53.21~490.23~54.69~c~491.14~55.75~492.16~56.7~493.15~
    57.68~c~493.75~58.28~494.45~58.85~495.05~59.45~c~495.97~60.4~496.36~61.98~495.83~62.79~c~494.31~
    65.23~492.23~65.93~489.7~64.63~c~488.18~63.85~486.7~62.97~485.22~62.12~c~484.55~61.74~484.02~
    61.81~483.46~62.37~c~482.86~62.93~483.04~63.5~483.39~64.03~c~484.13~65.01~484.73~65.82~485.33~
    66.6~c~h~470.21~70.41~m~470.28~68.47~469.15~67.55~467.25~67.9~c~466.4~68.04~465.52~68.04~464.75~
    68.36~c~463.34~68.89~463.19~70.02~464.39~70.93~c~465.34~71.67~466.33~72.38~467.39~72.98~c~468.38~
    73.58~470.14~72.45~470.24~71.22~c~470.21~70.97~470.21~70.69~470.21~70.41~c~h~472.82~65.82~m~
    472.67~66.39~472.53~66.95~472.36~67.52~c~472.15~68.19~472.67~69.1~473.45~69.35~c~475.42~70.05~
    475.67~70.44~475.78~72.56~c~475.81~73.05~475.92~73.58~476.13~74~c~476.45~74.67~477.04~74.71~
    477.47~74.11~c~477.82~73.58~478.03~72.98~478.31~72.38~c~477.96~70.76~477.82~69.14~477.26~67.66~c~
    476.87~66.64~476.06~65.75~475.28~64.94~c~474.37~64.06~473.13~64.49~472.82~65.82~c~h~479.16~62.23~
    m~478.1~61.28~477.04~60.33~475.92~59.41~c~475.53~59.09~475.04~58.88~474.51~59.34~c~473.98~59.8~
    473.73~60.29~473.91~61~c~474.19~61.98~476.69~63.92~477.96~63.96~c~478.24~63.75~478.77~63.43~
    479.23~63.04~c~479.41~62.9~479.34~62.37~479.16~62.23~c~h~482.75~67.9~m~482.47~67.45~482.05~67.02~
    481.59~66.67~c~481.31~66.46~480.82~66.35~480.57~66.46~c~480.11~66.67~479.83~67.16~480.04~67.76~c~
    480.43~68.78~480.71~69.81~481.17~70.79~c~481.8~72.1~481.31~73.3~480.89~74.46~c~480.25~76.15~
    480.43~76.5~482.23~77.03~c~482.97~77.24~483.71~77.56~484.45~77.81~c~484.76~77.91~485.12~78.02~
    485.26~78.05~c~486.42~78.05~487.12~77.1~486.77~76.22~c~486.07~74.46~485.78~72.56~484.52~70.97~c~
    483.74~70.09~483.35~68.93~482.75~67.9~c~h
}
\cs_if_exist:NT \__hitmlgrep_xinwei: {\cs_if_exist:NT \__hitmlgrep_lisu: {\endinput}}
\cs_if_exist:NF \__hitmlgrep_xinwei: {
\int_const:Nn \c__hitmlgrep_xinwei_upm_int {1000}
\prop_const_from_keyval:Nn \c__hitmlgrep_xinwei_glyphs_prop {
  机 = {{1000}{673A}{
    366~472~m~366~461.333~368.833~456~374.5~456~c~380.167~456~386.5~456.667~393.5~458~c~400.5~
    459.333~405.667~460~409~460~c~419.667~460~427.167~456.333~431.5~449~c~435.833~441.667~438~
    433.833~438~425.5~c~438~417.167~432.833~409.833~422.5~403.5~c~412.167~397.167~402.5~389.5~393.5~
    380.5~c~384.5~371.5~376.667~365.167~370~361.5~c~363.333~357.833~358.667~353.833~356~349.5~c~
    353.333~345.167~352~338~352~328~c~352~318~356.667~311.333~366~308~c~380.667~302.667~390.833~
    296.833~396.5~290.5~c~402.167~284.167~405~274~405~260~c~405~246~403~236.667~399~232~c~395~
    227.333~388.667~225~380~225~c~357~227~l~353~227~349.833~225.5~347.5~222.5~c~345.167~219.5~344~
    202~344~170~c~344~138~344.5~116.833~345.5~106.5~c~346.5~96.167~347~83.833~347~69.5~c~347~55.167~
    349.5~48~354.5~48~c~359.5~48~372.333~58~393~78~c~413.667~98~430.5~126.5~443.5~163.5~c~456.5~
    200.5~463~240.5~463~283.5~c~463~326.5~462~353~460~363~c~458~373~457~382~457~390~c~457~398~
    460.333~404.833~467~410.5~c~473.667~416.167~482.5~420~493.5~422~c~504.5~424~518~428~534~434~c~
    590.667~453.333~632~463~658~463~c~672.667~463~688.833~460~706.5~454~c~724.167~448~733~441~733~
    433~c~733~425~730.333~417.333~725~410~c~711.667~390~699.333~352.667~688~298~c~676.667~243.333~
    671~196.5~671~157.5~c~671~118.5~682.333~86.5~705~61.5~c~727.667~36.5~753.333~24~782~24~c~801.333~
    24~816.833~29.333~828.5~40~c~840.167~50.667~846.833~72.333~848.5~105~c~850.167~137.667~853.667~
    168.333~859~197~c~861~208.333~862~222.667~862~240~c~862~246.667~864~250~868~250~c~876.667~250~
    887.167~230~899.5~190~c~911.833~150~918~114~918~82~c~918~76~919.833~64.5~923.5~47.5~c~927.167~
    30.5~929~15.833~929~3.5~c~929~-8.833~924.333~-18.333~915~-25~c~905.667~-31.667~892.5~-35~875.5~
    -35~c~858.5~-35~845.667~-34~837~-32~c~828.333~-30~820.667~-29~814~-29~c~788~-28.333~765.167~
    -24.333~745.5~-17~c~725.833~-9.667~707.667~1~691~15~c~674.333~29~660.333~43.5~649~58.5~c~637.667~
    73.5~628.833~97.5~622.5~130.5~c~616.167~163.5~613~194.333~613~223~c~613~251.667~614~274.667~616~
    292~c~618~309.333~619~326.167~619~342.5~c~619~358.833~616.667~370.667~612~378~c~607.333~385.333~
    599.333~389~588~389~c~576.667~389~564.167~383.167~550.5~371.5~c~536.833~359.833~526.333~334~519~
    294~c~516.333~277.333~510.333~252~501~218~c~499~210~498~197.5~498~180.5~c~498~163.5~499.5~
    151.667~502.5~145~c~505.5~138.333~507~132.333~507~127~c~507~109.667~492.667~87.5~464~60.5~c~
    435.333~33.5~400.667~19.333~360~18~c~351.333~18~347~12.333~347~1~c~350~-59~l~350~-71~348~-79.667~
    344~-85~c~340~-90.333~331.833~-93~319.5~-93~c~307.167~-93~297.167~-88~289.5~-78~c~281.833~-68~
    278~-55~278~-39~c~279~-5~l~279~-1~278.5~5.5~277.5~14.5~c~276.5~23.5~276~33.167~276~43.5~c~276~
    53.833~277.333~67.667~280~85~c~282.667~98.333~284~120.667~284~152~c~284~162.667~282.667~168~280~
    168~c~277.333~168~274.667~166.667~272~164~c~254.667~148~239.833~136.667~227.5~130~c~215.167~
    123.333~192.667~102~160~66~c~140~44~121.333~33~104~33~c~96.667~33~90.167~35.333~84.5~40~c~78.833~
    44.667~76~49.667~76~55~c~76~65.667~83.667~76~99~86~c~114.333~96~126.667~107~136~119~c~145.333~
    131~158.333~144.333~175~159~c~187~169.667~197~181.833~205~195.5~c~213~209.167~224.333~223.833~
    239~239.5~c~253.667~255.167~261~271.5~261~288.5~c~261~305.5~253.667~312.333~239~309~c~235.667~
    308.333~227~306.667~213~304~c~199~301.333~185.5~297.667~172.5~293~c~159.5~288.333~150.833~286~
    146.5~286~c~142.167~286~138.167~289.167~134.5~295.5~c~130.833~301.833~126.667~314~122~332~c~
    117.333~350~115~362.333~115~369~c~115~382.333~122.333~389.167~137~389.5~c~151.667~389.833~163~
    392~171~396~c~186.333~404~205.667~409~229~411~c~234.333~411.667~245.5~414.333~262.5~419~c~279.5~
    423.667~289.167~426.667~291.5~428~c~293.833~429.333~296~432~298~436~c~300~440~301~446.667~301~
    456~c~301~465.333~300.5~474.333~299.5~483~c~298.5~491.667~298~501.167~298~511.5~c~298~521.833~
    299.167~540.667~301.5~568~c~303.833~595.333~305~618.333~305~637~c~305~655.667~306.833~668.833~
    310.5~676.5~c~314.167~684.167~321.333~688~332~688~c~352.667~688~370.167~684.167~384.5~676.5~c~
    398.833~668.833~406~662.333~406~657~c~406~651.667~402.833~646~396.5~640~c~390.167~634~383.5~
    614.833~376.5~582.5~c~369.5~550.167~366~522.667~366~500~c~h
  }},
  器 = {{1000}{5668}{
    605~312~m~605~304~616~291.333~638~274~c~727~203~l~764.333~174.333~817.167~149.167~885.5~127.5~c~
    953.833~105.833~988~87.333~988~72~c~988~66~981.333~63~968~63~c~954.667~63~940.167~61.167~924.5~
    57.5~c~908.833~53.833~891.667~52~873~52~c~854.333~52~835~53.833~815~57.5~c~795~61.167~783.333~
    64.667~780~68~c~776.667~71.333~774.667~77.167~774~85.5~c~773.333~93.833~768~102.5~758~111.5~c~
    748~120.5~740.833~125~736.5~125~c~732.167~125~723~110~709~80~c~695~50~688~24.667~688~4~c~688~
    -9.333~680.667~-15~666~-13~c~658.667~-12.333~650.333~-12~641~-12~c~611~-12~589.333~-15~576~-21~c~
    569.333~-24.333~563~-26~557~-26~c~546.333~-26~539.5~-19.167~536.5~-5.5~c~533.5~8.167~528.667~
    20.667~522~32~c~515.333~43.333~508~66~500~100~c~498~110~494.667~115~490~115~c~485.333~115~
    479.167~102.833~471.5~78.5~c~463.833~54.167~459.333~31~458~9~c~457.333~2.333~455~-2~451~-4~c~447~
    -6~438.333~-8.333~425~-11~c~411.667~-13.667~399~-15.333~387~-16~c~375~-16.667~365.333~-23~358~
    -35~c~355.333~-39.667~352~-42~348~-42~c~341.333~-42~330.833~-30.333~316.5~-7~c~302.167~16.333~
    292~39.333~286~62~c~284~70~281.667~74~279~74~c~276.333~74~272.333~72.667~267~70~c~249.667~61.333~
    225.167~57~193.5~57~c~161.833~57~141.333~58.167~132~60.5~c~122.667~62.833~118~67.667~118~75~c~
    118~82.333~127.5~88.333~146.5~93~c~165.5~97.667~190.833~109.833~222.5~129.5~c~254.167~149.167~
    287.5~175.5~322.5~208.5~c~357.5~241.5~375~262.333~375~271~c~375~275~372.5~277~367.5~277~c~362.5~
    277~352.5~274.833~337.5~270.5~c~322.5~266.167~313.167~262.667~309.5~260~c~305.833~257.333~
    302.333~256~299~256~c~291.667~256~286~263~282~277~c~278~291~276~301.667~276~309~c~276~316.333~
    277.167~320.833~279.5~322.5~c~281.833~324.167~289.833~325~303.5~325~c~317.167~325~328.5~325.833~
    337.5~327.5~c~346.5~329.167~361.667~332.5~383~337.5~c~404.333~342.5~417.333~346.5~422~349.5~c~
    426.667~352.5~430.5~356.167~433.5~360.5~c~436.5~364.833~440.5~374.167~445.5~388.5~c~450.5~
    402.833~453~412.5~453~417.5~c~453~422.5~449.833~425~443.5~425~c~437.167~425~420.333~422~393~416~
    c~355~406~l~351.667~406~347.333~407.333~342~410~c~336.667~412.667~333.667~415.333~333~418~c~
    329.667~427.333~323.167~437.333~313.5~448~c~303.833~458.667~294.667~476.667~286~502~c~277.333~
    527.333~273~544.167~273~552.5~c~273~560.833~277.667~565.667~287~567~c~309.667~571~332.333~
    577.167~355~585.5~c~377.667~593.833~395.167~598~407.5~598~c~419.833~598~434.833~596.167~452.5~
    592.5~c~470.167~588.833~488.333~587~507~587~c~515~587~521~589.333~525~594~c~529~598.667~532.667~
    601.167~536~601.5~c~539.333~601.833~542.333~602~545~602~c~550.333~602~564.667~606.167~588~614.5~
    c~611.333~622.833~640.667~627~676~627~c~691.333~627~709~624.167~729~618.5~c~749~612.833~760.667~
    608.667~764~606~c~767.333~603.333~769~599~769~593~c~769~587~763.333~573.667~752~553~c~740.667~
    532.333~732.667~519.667~728~515~c~723.333~510.333~719.167~503.333~715.5~494~c~711.833~484.667~
    709.667~475.5~709~466.5~c~708.333~457.5~706.333~451.833~703~449.5~c~699.667~447.167~689.833~
    445.333~673.5~444~c~657.167~442.667~640.333~440.333~623~437~c~605.667~433.667~595.333~431~592~
    429~c~588.667~427~586~426~584~426~c~577.333~426~568~435.667~556~455~c~544~474.333~533.333~
    506.333~524~551~c~523.333~555~522.333~557~521~557~c~519.667~557~518~554.667~516~550~c~506~
    529.333~496.167~514.167~486.5~504.5~c~476.833~494.833~472~483.833~472~471.5~c~472~459.167~
    475.333~452~482~450~c~510~440~524~429~524~417~c~524~411.667~521.333~407.167~516~403.5~c~510.667~
    399.833~506.167~395.167~502.5~389.5~c~498.833~383.833~497~379.167~497~375.5~c~497~371.833~
    499.333~370~504~370~c~508.667~370~517~372.167~529~376.5~c~541~380.833~550.333~383.167~557~383.5~
    c~563.667~383.833~573.167~384~585.5~384~c~597.833~384~611.333~386~626~390~c~640.667~394~660.333~
    396~685~396~c~701~396~709.667~394.333~711~391~c~712.333~387.667~715.833~383.167~721.5~377.5~c~
    727.167~371.833~730~360.667~730~344~c~730~338~729.333~332.5~728~327.5~c~726.667~322.5~723~320~
    717~320~c~711~320~702.5~321~691.5~323~c~680.5~325~669.667~326~659~326~c~623~326~605~321.333~605~
    312~c~h~668~560~m~668~569.333~666.167~575.167~662.5~577.5~c~658.833~579.833~653.667~581~647~581~
    c~640.333~581~630.5~577.5~617.5~570.5~c~604.5~563.5~597.333~557~596~551~c~594.667~545~594~536.5~
    594~525.5~c~594~514.5~594.667~507.167~596~503.5~c~597.333~499.833~600.5~498~605.5~498~c~610.5~
    498~620.833~499.667~636.5~503~c~652.167~506.333~661.333~514.333~664~527~c~666.667~539.667~668~
    550.667~668~560~c~h~373~476~m~385~476~396.833~483.167~408.5~497.5~c~420.167~511.833~426~525.167~
    426~537.5~c~426~549.833~420~556~408~556~c~400.667~556~391.667~553.5~381~548.5~c~370.333~543.5~
    363.333~539~360~535~c~356.667~531~355~525.667~355~519~c~355~490.333~361~476~373~476~c~h~639~210~
    m~639~212~628.5~222.167~607.5~240.5~c~586.5~258.833~563.333~273.333~538~284~c~512.667~294.667~
    496~300~488~300~c~474.667~300~465.333~296.5~460~289.5~c~454.667~282.5~443~273.333~425~262~c~417~
    257.333~403.667~243.333~385~220~c~366.333~196.667~357~183.333~357~180~c~357~178~359.833~177~
    365.5~177~c~371.167~177~379.833~178.5~391.5~181.5~c~403.167~184.5~414.333~186~425~186~c~435.667~
    186~447.333~183.833~460~179.5~c~472.667~175.167~481.667~173~487~173~c~503.667~173~531~180~569~
    194~c~582.333~198~601.333~201.333~626~204~c~634.667~205.333~639~207.333~639~210~c~h~642~118~m~
    642~128~637~135.167~627~139.5~c~617~143.833~608.5~146~601.5~146~c~594.5~146~586.667~144.333~578~
    141~c~569.333~137.667~563.667~133.333~561~128~c~558.333~122.667~557~112.833~557~98.5~c~557~
    84.167~558.333~73.5~561~66.5~c~563.667~59.5~569.667~56~579~56~c~606.333~56~623.667~63.833~631~
    79.5~c~638.333~95.167~642~108~642~118~c~h~362~49~m~378~49~390.5~53.667~399.5~63~c~408.5~72.333~
    413~85.167~413~101.5~c~413~117.833~404.667~126~388~126~c~356.667~126~341~110.333~341~79~c~341~
    66.333~342.667~58.167~346~54.5~c~349.333~50.833~354.667~49~362~49~c~h~764~463~m~768.667~463~
    773.833~459.667~779.5~453~c~785.167~446.333~791~441~797~437~c~825~417.667~839~398.667~839~380~c~
    839~370~831.667~365~817~365~c~772.333~365~750~383.333~750~420~c~750~448.667~754.667~463~764~463~
    c~h
  }},
  学 = {{1000}{5B66}{
    591~513~m~591~505.667~598.667~501.833~614~501.5~c~629.333~501.167~647.167~499.333~667.5~496~c~
    687.833~492.667~703.167~488.5~713.5~483.5~c~723.833~478.5~743.667~465.167~773~443.5~c~802.333~
    421.833~821.833~405.833~831.5~395.5~c~841.167~385.167~848~376~852~368~c~856~360~858~352.667~858~
    346~c~858~339.333~851.5~336~838.5~336~c~825.5~336~813.333~334.167~802~330.5~c~790.667~326.833~
    773.333~325~750~325~c~695~328~l~685~328~677~326~671~322~c~639~300~612.333~285.667~591~279~c~
    569.667~272.333~559~265.333~559~258~c~559~256~560.5~252.5~563.5~247.5~c~566.5~242.5~568.167~
    236.333~568.5~229~c~568.833~221.667~570.833~216.833~574.5~214.5~c~578.167~212.167~583~211.333~
    589~212~c~637.667~218.667~678.667~222~712~222~c~745.333~222~764.667~221.5~770~220.5~c~775.333~
    219.5~780.833~213.5~786.5~202.5~c~792.167~191.5~796.333~179~799~165~c~801.667~151~803~141.667~
    803~137~c~803~127~797~122~785~122~c~778.333~122~772~123.667~766~127~c~745.333~137~713~142~669~
    142~c~625~142~599.167~140.333~591.5~137~c~583.833~133.667~578.167~124.5~574.5~109.5~c~570.833~
    94.5~568.833~68.333~568.5~31~c~568.167~-6.333~564.5~-41.167~557.5~-73.5~c~550.5~-105.833~544.167~
    -126.833~538.5~-136.5~c~532.833~-146.167~527.167~-151~521.5~-151~c~515.833~-151~509.333~-149.333~
    502~-146~c~494.667~-142.667~477~-137.333~449~-130~c~421~-122.667~395.5~-111.167~372.5~-95.5~c~
    349.5~-79.833~338~-70.167~338~-66.5~c~338~-62.833~344.167~-62~356.5~-64~c~368.833~-66~382.833~
    -67~398.5~-67~c~414.167~-67~430.333~-66.167~447~-64.5~c~463.667~-62.833~474.5~-56.833~479.5~
    -46.5~c~484.5~-36.167~488.833~-19.667~492.5~3~c~496.167~25.667~498~53~498~85~c~498~101~497~111~
    495~115~c~493~119~489.5~121~484.5~121~c~479.5~121~451.667~116.833~401~108.5~c~350.333~100.167~
    313.5~93.333~290.5~88~c~267.5~82.667~251.333~78~242~74~c~232.667~70~225.667~68~221~68~c~216.333~
    68~213.333~72~212~80~c~210.667~88~209~93.5~207~96.5~c~205~99.5~204~102~204~104~c~204~111.333~
    211.333~116.333~226~119~c~256.667~125~288.167~134.333~320.5~147~c~352.833~159.667~403.667~174~
    473~190~c~484.333~192.667~490~200.667~490~214~c~490~223.333~487.833~230.833~483.5~236.5~c~
    479.167~242.167~477~246.667~477~250~c~477~260.667~484.667~266.667~500~268~c~510.667~269.333~
    518.5~271.167~523.5~273.5~c~528.5~275.833~535.333~281.5~544~290.5~c~552.667~299.5~558.833~
    307.667~562.5~315~c~566.167~322.333~568~329~568~335~c~568~346.333~562~352~550~352~c~527.333~352~
    510~343~498~325~c~492.667~317~486.5~310.833~479.5~306.5~c~472.5~302.167~460.167~297.333~442.5~
    292~c~424.833~286.667~411.167~281.333~401.5~276~c~391.833~270.667~382~263~372~253~c~366~247.667~
    359.833~245~353.5~245~c~347.167~245~338.667~253.167~328~269.5~c~317.333~285.833~312~297~312~303~
    c~312~309~319.333~313.667~334~317~c~381.333~329~418~340.667~444~352~c~486.667~371.333~527.333~
    381~566~381~c~583.333~381~597.167~377.667~607.5~371~c~617.833~364.333~629.5~357.333~642.5~350~c~
    655.5~342.667~664.333~339~669~339~c~683.667~339~700~346.5~718~361.5~c~736~376.5~745~393~745~411~
    c~745~429~736.333~442.833~719~452.5~c~701.667~462.167~686.333~467~673~467~c~659.667~467~633.833~
    462.833~595.5~454.5~c~557.167~446.167~530.5~438.833~515.5~432.5~c~500.5~426.167~481.5~421.167~
    458.5~417.5~c~435.5~413.833~413.167~408~391.5~400~c~369.833~392~347.5~386.833~324.5~384.5~c~
    301.5~382.167~286.5~379.167~279.5~375.5~c~272.5~371.833~267~370~263~370~c~259~370~255.5~372~
    252.5~376~c~249.5~380~248~384.333~248~389~c~248~393.667~249.167~396.833~251.5~398.5~c~253.833~
    400.167~258.333~401~265~401~c~271.667~401~284.333~405.667~303~415~c~373~448.333~431.333~471.667~
    478~485~c~499.333~490.333~522.667~511.333~548~548~c~573.333~584.667~600.333~628.667~629~680~c~
    637~694~644.167~701~650.5~701~c~656.833~701~668.5~693.167~685.5~677.5~c~702.5~661.833~711~651.5~
    711~646.5~c~711~641.5~706.833~636.667~698.5~632~c~690.167~627.333~680.833~620~670.5~610~c~
    660.167~600~645.333~583.5~626~560.5~c~606.667~537.5~596~524.333~594~521~c~592~517.667~591~515~
    591~513~c~h~514~678~m~519.333~678~522~675~522~669~c~522~663~520.333~657.667~517~653~c~498.333~
    623~487.5~601.5~484.5~588.5~c~481.5~575.5~476.667~569~470~569~c~456.667~569~441.667~577~425~593~
    c~408.333~609~400~622.667~400~634~c~400~640~403.667~643.667~411~645~c~433~649.667~447.833~654.5~
    455.5~659.5~c~463.167~664.5~468.667~667.5~472~668.5~c~475.333~669.5~480.5~670~487.5~670~c~494.5~
    670~499.667~671.333~503~674~c~506.333~676.667~510~678~514~678~c~h~387~520~m~387~513.333~382.167~
    508.333~372.5~505~c~362.833~501.667~354.5~501.167~347.5~503.5~c~340.5~505.833~330.167~507~316.5~
    507~c~302.833~507~292~508.333~284~511~c~276~513.667~270.5~521.667~267.5~535~c~264.5~548.333~263~
    561.333~263~574~c~263~586.667~266.833~596.167~274.5~602.5~c~282.167~608.833~289.667~612~297~612~
    c~304.333~612~311~608~317~600~c~323~592~333.333~582.333~348~571~c~374~551~387~534~387~520~c~h~
    201~312~m~201~296~202~284~204~276~c~206~268~207~262.667~207~260~c~207~250.667~202.333~246~193~
    246~c~183.667~246~167.167~250.5~143.5~259.5~c~119.833~268.5~108~276.5~108~283.5~c~108~290.5~
    113.167~300.833~123.5~314.5~c~133.833~328.167~147.333~339.667~164~349~c~180.667~358.333~191.667~
    363~197~363~c~202.333~363~205~360.833~205~356.5~c~205~352.167~204.333~346.833~203~340.5~c~
    201.667~334.167~201~324.667~201~312~c~h
  }},
  习 = {{1000}{4E60}{
    745~510~m~745~503.333~740~495.333~730~486~c~720~476.667~712.333~466~707~454~c~701.667~442~
    698.667~430.333~698~419~c~697.333~407.667~697~379.667~697~335~c~697~290.333~691.667~240~681~184~
    c~674.333~155.333~671~129.667~671~107~c~671~84.333~672.333~59.833~675~33.5~c~677.667~7.167~679~
    -15.333~679~-34~c~679~-52.667~677.667~-66.167~675~-74.5~c~672.333~-82.833~670.333~-98.667~669~
    -122~c~668.333~-132.667~664~-138~656~-138~c~648~-138~615.833~-124.5~559.5~-97.5~c~503.167~-70.5~
    464~-49~442~-33~c~420~-17~409~-6~409~0~c~409~2.667~412~4~418~4~c~424~4~434~1~448~-5~c~472~
    -15.667~498~-21~526~-21~c~541.333~-21~555.833~-18.833~569.5~-14.5~c~583.167~-10.167~592.167~
    -4.667~596.5~2~c~600.833~8.667~604.667~22.167~608~42.5~c~611.333~62.833~613~86.333~613~113~c~613~
    139.667~611.833~162.833~609.5~182.5~c~607.167~202.167~606~230~606~266~c~606~302~607.167~333.667~
    609.5~361~c~611.833~388.333~613~409.667~613~425~c~613~457~605~480.5~589~495.5~c~573~510.5~
    555.833~518~537.5~518~c~519.167~518~493.833~512.5~461.5~501.5~c~429.167~490.5~399~471.333~371~
    444~c~359.667~433.333~350.5~428~343.5~428~c~336.5~428~327.5~438.333~316.5~459~c~305.5~479.667~
    300~493.833~300~501.5~c~300~509.167~303.833~514.833~311.5~518.5~c~319.167~522.167~333.5~527.333~
    354.5~534~c~375.5~540.667~404.333~544.333~441~545~c~477.667~545.667~511.667~548.167~543~552.5~c~
    574.333~556.833~600.833~559~622.5~559~c~644.167~559~670~553.667~700~543~c~730~532.333~745~
    521.333~745~510~c~h~506~327~m~506~320.333~503.333~314.5~498~309.5~c~492.667~304.5~484.167~
    300.333~472.5~297~c~460.833~293.667~440.167~290~410.5~286~c~380.833~282~359.5~280~346.5~280~c~
    333.5~280~324.333~285.167~319~295.5~c~313.667~305.833~309.333~319.5~306~336.5~c~302.667~353.5~
    301~366.333~301~375~c~301~383.667~305~388~313~388~c~317.667~388~322.667~386.667~328~384~c~
    341.333~376.667~361.333~372~388~370~c~414.667~368~437.833~364.167~457.5~358.5~c~477.167~352.833~
    490.167~347.667~496.5~343~c~502.833~338.333~506~333~506~327~c~h~549~248~m~549~245.333~547.167~
    241.833~543.5~237.5~c~539.833~233.167~536.667~227.667~534~221~c~529.333~209.667~512.833~194.833~
    484.5~176.5~c~456.167~158.167~433.833~142~417.5~128~c~401.167~114~385~103.5~369~96.5~c~353~89.5~
    338~77.333~324~60~c~314~48.667~305.667~43~299~43~c~292.333~43~279.833~55~261.5~79~c~243.167~103~
    234~118.167~234~124.5~c~234~130.833~238.333~135.333~247~138~c~280.333~146~312~160.5~342~181.5~c~
    372~202.5~407.667~220.333~449~235~c~490.333~249.667~517.333~257~530~257~c~542.667~257~549~254~
    549~248~c~h
  }},
  理 = {{1000}{7406}{
    912~17~m~912~8.333~911.167~2.333~909.5~-1~c~907.833~-4.333~904.833~-6~900.5~-6~c~896.167~-6~
    889.333~-5~880~-3~c~779.333~17.667~715~28~687~28~c~659~28~637.333~26.333~622~23~c~562.667~10.333~
    522.667~4~502~4~c~481.333~4~456.167~0.5~426.5~-6.5~c~396.833~-13.5~378.167~-19.5~370.5~-24.5~c~
    362.833~-29.5~356.167~-32~350.5~-32~c~344.833~-32~339.667~-27.5~335~-18.5~c~330.333~-9.5~328~
    -1.667~328~5~c~328~11.667~330.667~15.333~336~16~c~348~18~375.833~24.333~419.5~35~c~463.167~
    45.667~494.167~53.833~512.5~59.5~c~530.833~65.167~545.167~69.333~555.5~72~c~565.833~74.667~
    573.333~80~578~88~c~582.667~96~585~105.333~585~116~c~585~126.667~582.167~133.167~576.5~135.5~c~
    570.833~137.833~559.333~139~542~139~c~524.667~139~508.333~136~493~130~c~489~128.667~485.667~128~
    483~128~c~473.667~128~469~140.667~469~166~c~469~174.667~473.333~179.5~482~180.5~c~490.667~181.5~
    507.667~186.167~533~194.5~c~558.333~202.833~574.167~207.833~580.5~209.5~c~586.833~211.167~
    590.667~216.5~592~225.5~c~593.333~234.5~594~242.333~594~249~c~594~266.333~588.333~275~577~275~c~
    572.333~275~564.667~273~554~269~c~543.333~265~535.833~261.667~531.5~259~c~527.167~256.333~
    523.333~255~520~255~c~516.667~255~512.667~258.5~508~265.5~c~503.333~272.5~497~286.5~489~307.5~c~
    481~328.5~471.333~362.5~460~409.5~c~448.667~456.5~443~486.833~443~500.5~c~443~514.167~452~
    522.333~470~525~c~477.333~525.667~493.833~531.5~519.5~542.5~c~545.167~553.5~576.167~562.667~
    612.5~570~c~648.833~577.333~680.833~581~708.5~581~c~736.167~581~762.667~577~788~569~c~813.333~
    561~829~555.667~835~553~c~841~550.333~844~546.833~844~542.5~c~844~538.167~843~533~841~527~c~
    834.333~511.667~827.5~486~820.5~450~c~813.5~414~806.167~380.167~798.5~348.5~c~790.833~316.833~
    784.5~294.833~779.5~282.5~c~774.5~270.167~768.333~264~761~264~c~757~264~750.333~267.333~741~274~
    c~731.667~280.667~722.5~285.167~713.5~287.5~c~704.5~289.833~694.333~291~683~291~c~671.667~291~
    663.833~288.5~659.5~283.5~c~655.167~278.5~653~269.667~653~257~c~653~244.333~654.667~235.667~658~
    231~c~661.333~226.333~670.167~224.667~684.5~226~c~698.833~227.333~712.667~228~726~228~c~757.333~
    228~773~222~773~210~c~773~187.333~762.333~175.333~741~174~c~723~172~707.167~169.167~693.5~165.5~
    c~679.833~161.833~671.333~158.667~668~156~c~664.667~153.333~662.167~149.5~660.5~144.5~c~658.833~
    139.5~658~131.5~658~120.5~c~658~109.5~659.667~102.167~663~98.5~c~666.333~94.833~673.667~93~685~
    93~c~801~92~l~821.667~92~835.833~93~843.5~95~c~851.167~97~856.667~98~860~98~c~868.667~98~874.833~
    93.333~878.5~84~c~882.167~74.667~888.667~64.667~898~54~c~907.333~43.333~912~31~912~17~c~h~746~
    498~m~746~517.333~740.5~530.5~729.5~537.5~c~718.5~544.5~709.833~548~703.5~548~c~697.167~548~
    690.833~546.667~684.5~544~c~678.167~541.333~673.5~531.833~670.5~515.5~c~667.5~499.167~666~
    488.667~666~484~c~666~479.333~667.667~475.833~671~473.5~c~674.333~471.167~679.833~469.667~687.5~
    469~c~695.167~468.333~700.167~467~702.5~465~c~704.833~463~706~458.5~706~451.5~c~706~444.5~704~
    437.667~700~431~c~696~424.333~689.167~419.167~679.5~415.5~c~669.833~411.833~663.667~404.333~661~
    393~c~658.333~381.667~657~371.667~657~363~c~657~354.333~658.833~348.333~662.5~345~c~666.167~
    341.667~674.333~340~687~340~c~699.667~340~709.333~341.167~716~343.5~c~722.667~345.833~727.667~
    351.333~731~360~c~734.333~368.667~737.667~389.333~741~422~c~744.333~454.667~746~480~746~498~c~h~
    595~366~m~595~376.667~591~382.667~583~384~c~571.667~385.333~562.667~390.667~556~400~c~549.333~
    409.333~546~416.667~546~422~c~546~427.333~547~431~549~433~c~551~435~556~437.167~564~439.5~c~572~
    441.833~579.5~444.667~586.5~448~c~593.5~451.333~597~457~597~465~c~599~498~l~599~509.333~593.333~
    514~582~512~c~574.667~510~566.333~508.167~557~506.5~c~547.667~504.833~540.167~502~534.5~498~c~
    528.833~494~525.167~489~523.5~483~c~521.833~477~521~462.667~521~440~c~521~417.333~523~394~527~
    370~c~531~346~534.667~331~538~325~c~541.333~319~545.167~316~549.5~316~c~553.833~316~560.5~317~
    569.5~319~c~578.5~321~585~323.167~589~325.5~c~593~327.833~595~332.333~595~339~c~h~400~562~m~
    410.667~562~417.333~560.333~420~557~c~422.667~553.667~424~548~424~540~c~424~519.333~409.667~
    497.667~381~475~c~371~467.667~363.5~456.167~358.5~440.5~c~353.5~424.833~351~409~351~393~c~351~
    377~358~369~372~369~c~376.667~369~381.333~369.5~386~370.5~c~390.667~371.5~394~372~396~372~c~
    405.333~372~410~359.333~410~334~c~410~324.667~407.333~318.333~402~315~c~378~299~363~288.667~357~
    284~c~351~279.333~345.833~270.667~341.5~258~c~337.167~245.333~335~228.167~335~206.5~c~335~
    184.833~339~174~347~174~c~349.667~174~355.667~176~365~180~c~374.333~184~385~187.667~397~191~c~
    409~194.333~417~196~421~196~c~425~196~427~194.167~427~190.5~c~427~186.833~425.167~183.167~421.5~
    179.5~c~417.833~175.833~399~160.667~365~134~c~331~107.333~299.333~85.167~270~67.5~c~240.667~
    49.833~213.333~30~188~8~c~183.333~4~178~2~172~2~c~166~2~161.167~4.167~157.5~8.5~c~153.833~12.833~
    144.667~21.333~130~34~c~126.667~36.667~125~39.833~125~43.5~c~125~47.167~129.333~51.333~138~56~c~
    189.333~82.667~222.833~101.5~238.5~112.5~c~254.167~123.5~263.5~133.667~266.5~143~c~269.5~152.333~
    271~181~271~229~c~271~243~266.333~250~257~250~c~254.333~250~246.5~247.667~233.5~243~c~220.5~
    238.333~212.167~234.5~208.5~231.5~c~204.833~228.5~200.167~227~194.5~227~c~188.833~227~184.833~
    233~182.5~245~c~180.167~257~176.167~270~170.5~284~c~164.833~298~162~307~162~311~c~162~315~
    167.167~317~177.5~317~c~187.833~317~205.333~319.833~230~325.5~c~254.667~331.167~268~338~270~346~
    c~272~354~273~359~273~361~c~273~391~272.333~409.333~271~416~c~269.667~422.667~266.833~426~262.5~
    426~c~258.167~426~253~425.333~247~424~c~241~422.667~236.333~422~233~422~c~221~422~210.333~
    433.833~201~457.5~c~191.667~481.167~187~496.333~187~503~c~187~509.667~188~513.333~190~514~c~192~
    514.667~196.833~515~204.5~515~c~212.167~515~229.333~518~256~524~c~282.667~530~311~537.833~341~
    547.5~c~371~557.167~390.667~562~400~562~c~h
  }},
  论 = {{1000}{8BBA}{
    585~601~m~585~595.667~585.5~591.167~586.5~587.5~c~587.5~583.833~593.167~573.833~603.5~557.5~c~
    613.833~541.167~624.333~526.833~635~514.5~c~645.667~502.167~656~491.667~666~483~c~696~456.333~
    724.667~427.333~752~396~c~776.667~368~809.667~344.333~851~325~c~911~297~946.5~278.5~957.5~269.5~
    c~968.5~260.5~974~252.667~974~246~c~974~239.333~970.833~235~964.5~233~c~958.167~231~943~230~919~
    230~c~895~230~870.5~232.333~845.5~237~c~820.5~241.667~799.5~244.833~782.5~246.5~c~765.5~248.167~
    755.167~261~751.5~285~c~747.833~309~739.5~329.667~726.5~347~c~713.5~364.333~696.167~379.833~
    674.5~393.5~c~652.833~407.167~633.667~423.333~617~442~c~600.333~460.667~585.667~474.333~573~483~
    c~560.333~491.667~551.333~496~546~496~c~540.667~496~535.833~493.333~531.5~488~c~527.167~482.667~
    517.333~465.5~502~436.5~c~486.667~407.5~477.333~387.833~474~377.5~c~470.667~367.167~469~355.5~
    469~342.5~c~469~329.5~474~323~484~323~c~486.667~323~491.167~323.667~497.5~325~c~503.833~326.333~
    510.667~327~518~327~c~535.333~327~544~322~544~312~c~544~309.333~543.667~305.667~543~301~c~539~
    281~537~259.667~537~237~c~537~228.333~538.333~224~541~224~c~543.667~224~561.167~232.5~593.5~
    249.5~c~625.833~266.5~644.667~276.333~650~279~c~655.333~281.667~658.5~284.5~659.5~287.5~c~660.5~
    290.5~661.667~292~663~292~c~667.667~292~672.167~285.833~676.5~273.5~c~680.833~261.167~683~250.5~
    683~241.5~c~683~232.5~677.333~225~666~219~c~662~217~650~208.333~630~193~c~610~177.667~585.333~
    161.667~556~145~c~543.333~137~537~128.167~537~118.5~c~537~108.833~538.167~96.5~540.5~81.5~c~
    542.833~66.5~546.5~53.667~551.5~43~c~556.5~32.333~567.667~25.667~585~23~c~602.333~20.333~617.833~
    19~631.5~19~c~645.167~19~659.667~21.333~675~26~c~690.333~30.667~700.833~35.333~706.5~40~c~
    712.167~44.667~716.5~53~719.5~65~c~722.5~77~724~92.667~724~112~c~722~152~l~722~162~725~167~731~
    167~c~734.333~167~737.667~165.167~741~161.5~c~744.333~157.833~750~145.667~758~125~c~766~104.333~
    774.667~77.333~784~44~c~793.333~10.667~798~-11.167~798~-21.5~c~798~-31.833~795.833~-38.667~791.5~
    -42~c~787.167~-45.333~778.167~-47.333~764.5~-48~c~750.833~-48.667~731.167~-51~705.5~-55~c~
    679.833~-59~654.333~-61~629~-61~c~603.667~-61~578.5~-54~553.5~-40~c~528.5~-26~511~-10.5~501~6.5~
    c~491~23.5~484.667~55~482~101~c~479.333~147~478~177~478~191~c~478~205~478.833~219.667~480.5~235~
    c~482.167~250.333~483~262~483~270~c~483~294~478~306~468~306~c~464.667~306~460.667~304~456~300~c~
    422.667~270~395.667~248.5~375~235.5~c~354.333~222.5~336.5~215.333~321.5~214~c~306.5~212.667~
    298.5~210.833~297.5~208.5~c~296.5~206.167~293.667~199.333~289~188~c~284.333~176.667~278.667~164~
    272~150~c~265.333~136~262~123.167~262~111.5~c~262~99.833~266.667~94~276~94~c~285.333~94~306.667~
    109~340~139~c~343.333~142.333~346.333~144~349~144~c~351.667~144~353~140.333~353~133~c~353~
    125.667~349~109.333~341~84~c~333~58.667~319.5~34.167~300.5~10.5~c~281.5~-13.167~267.167~-25~
    257.5~-25~c~247.833~-25~238.167~-13~228.5~11~c~218.833~35~215~55.167~217~71.5~c~219~87.833~220~
    123.333~220~178~c~220~201.333~211.333~213~194~213~c~181.333~213~167.667~210.333~153~205~c~
    138.333~199.667~128.167~193.167~122.5~185.5~c~116.833~177.833~111.833~174~107.5~174~c~103.167~
    174~94.833~183.5~82.5~202.5~c~70.167~221.5~64~237.333~64~250~c~64~258~70.667~262.667~84~264~c~
    100.667~266~121.833~269.833~147.5~275.5~c~173.167~281.167~190.5~286.5~199.5~291.5~c~208.5~296.5~
    223~308~243~326~c~249.667~332~256.833~335~264.5~335~c~272.167~335~282.667~329.667~296~319~c~
    309.333~308.333~316~296.333~316~283~c~316~277.667~314.667~272.5~312~267.5~c~309.333~262.5~308~
    256.667~308~250~c~308~246~310.167~244~314.5~244~c~318.833~244~327.167~252~339.5~268~c~351.833~
    284~368.333~303.667~389~327~c~399~338.333~410.5~357.833~423.5~385.5~c~436.5~413.167~454.667~
    455.5~478~512.5~c~501.333~569.5~515.5~607.5~520.5~626.5~c~525.5~645.5~531.5~663.833~538.5~681.5~
    c~545.5~699.167~550.167~709.667~552.5~713~c~554.833~716.333~561.833~718~573.5~718~c~585.167~718~
    594.167~715.833~600.5~711.5~c~606.833~707.167~610~701~610~693~c~610~685~607.667~677.167~603~
    669.5~c~598.333~661.833~594.167~651.333~590.5~638~c~586.833~624.667~585~612.333~585~601~c~h~248~
    564~m~254~564~258.667~559.833~262~551.5~c~265.333~543.167~271.667~533.667~281~523~c~298.333~
    504.333~310.667~489.167~318~477.5~c~325.333~465.833~329~453.667~329~441~c~329~420.333~322.333~
    410~309~410~c~305~410~296.167~412.667~282.5~418~c~268.833~423.333~258.333~427~251~429~c~234.333~
    434.333~226~445~226~461~c~226~529.667~233.333~564~248~564~c~h
  }},
  与 = {{1000}{4E0E}{
    863~313~m~863~307~860~298.833~854~288.5~c~848~278.167~840.333~251.833~831~209.5~c~821.667~
    167.167~808.5~121.667~791.5~73~c~774.5~24.333~760~-11.5~748~-34.5~c~736~-57.5~725.5~-73.333~
    716.5~-82~c~707.5~-90.667~698.167~-95~688.5~-95~c~678.833~-95~656.167~-89.667~620.5~-79~c~
    584.833~-68.333~554~-54.333~528~-37~c~502~-19.667~489~-8.5~489~-3.5~c~489~1.5~491.667~4~497~4~c~
    502.333~4~506.667~3.667~510~3~c~544~-3.667~575~-7~603~-7~c~631~-7~653~-1.833~669~8.5~c~685~
    18.833~701.667~48~719~96~c~736.333~144~745~190.333~745~235~c~745~256.333~742.667~272.5~738~283.5~
    c~733.333~294.5~724.833~303.667~712.5~311~c~700.167~318.333~685~322~667~322~c~649~322~601~
    312.167~523~292.5~c~445~272.833~400~259.667~388~253~c~376~246.333~367.667~243~363~243~c~358.333~
    243~354.5~247.333~351.5~256~c~348.5~264.667~347~273.667~347~283~c~347~292.333~347.667~300~349~
    306~c~355~330.667~363.167~388.167~373.5~478.5~c~383.833~568.833~389~620.5~389~633.5~c~389~646.5~
    393~653~401~653~c~413~653~429.5~648~450.5~638~c~471.5~628~482~617.667~482~607~c~482~600.333~
    479.833~593.5~475.5~586.5~c~471.167~579.5~467~570.5~463~559.5~c~459~548.5~457~540.667~457~536~c~
    457~526~463.667~521~477~521~c~493~521~523.333~527.333~568~540~c~607.333~552.667~634~559~648~559~
    c~662~559~670.667~557~674~553~c~677.333~549~679~540.333~679~527~c~679~513.667~676~503.833~670~
    497.5~c~664~491.167~652~485.333~634~480~c~616~474.667~591~468.833~559~462.5~c~527~456.167~
    498.833~445.5~474.5~430.5~c~450.167~415.5~436~401.333~432~388~c~428~374.667~426~362.5~426~351.5~
    c~426~340.5~431~335~441~335~c~443.667~335~465.5~338~506.5~344~c~547.5~350~577.833~355~597.5~359~
    c~617.167~363~633.833~367~647.5~371~c~661.167~375~680.667~377~706~377~c~731.333~377~763.833~370~
    803.5~356~c~843.167~342~863~327.667~863~313~c~h~562~208~m~585.333~208~602.5~199.667~613.5~183~c~
    624.5~166.333~630~152~630~140~c~630~128~627.167~122~621.5~122~c~615.833~122~607.667~123.167~597~
    125.5~c~586.333~127.833~568.333~129~543~129~c~486.333~129~444.333~124~417~114~c~396.333~106.667~
    379.5~101.833~366.5~99.5~c~353.5~97.167~338.333~96~321~96~c~303.667~96~282.167~93.833~256.5~89.5~
    c~230.833~85.167~212.5~81~201.5~77~c~190.5~73~182.667~71~178~71~c~173.333~71~169.333~72.5~166~
    75.5~c~162.667~78.5~157.5~86.333~150.5~99~c~143.5~111.667~140~121.667~140~129~c~140~136.333~144~
    140.333~152~141~c~193.333~143.667~233.333~149.5~272~158.5~c~310.667~167.5~342.833~173.5~368.5~
    176.5~c~394.167~179.5~427.167~184.5~467.5~191.5~c~507.833~198.5~532.333~203~541~205~c~549.667~
    207~556.667~208~562~208~c~h
  }},
  算 = {{1000}{7B97}{
    745~681~m~753~681~757~669~757~645~c~757~631.667~752.333~623~743~619~c~727.667~612.333~711.667~
    603.5~695~592.5~c~678.333~581.5~667~574.333~661~571~c~654.333~568.333~651~561.333~651~550~c~651~
    543.333~652.167~537.833~654.5~533.5~c~656.833~529.167~658~524.167~658~518.5~c~658~512.833~
    653.667~506.833~645~500.5~c~636.333~494.167~629.333~491~624~491~c~611.333~491~601~510.333~593~
    549~c~591~560.333~581.333~566~564~566~c~558~566~552.833~564.5~548.5~561.5~c~544.167~558.5~535~
    553.5~521~546.5~c~507~539.5~498~536~494~536~c~490~536~488~537.5~488~540.5~c~488~543.5~492.167~
    552.667~500.5~568~c~508.833~583.333~517.5~595.833~526.5~605.5~c~535.5~615.167~552.167~637.167~
    576.5~671.5~c~600.833~705.833~614.833~726.667~618.5~734~c~622.167~741.333~625.333~745~628~745~c~
    630.667~745~634.333~742.667~639~738~c~643.667~733.333~650~729~658~725~c~666~721~670~716~670~710~
    c~670~704~664.667~696~654~686~c~621.333~655.333~605~634~605~622~c~605~617.333~608~615~614~615~c~
    620~615~632.667~620.667~652~632~c~708.667~664.667~739.667~681~745~681~c~h~467~659~m~471.667~659~
    475.667~654.667~479~646~c~482.333~637.333~484~629.5~484~622.5~c~484~615.5~480.333~609~473~603~c~
    465.667~597~456.5~587.833~445.5~575.5~c~434.5~563.167~429~555.333~429~552~c~429~545.333~434.667~
    541.167~446~539.5~c~457.333~537.833~463~526~463~504~c~463~499.333~461.667~496~459~494~c~456.333~
    492~448.833~489.167~436.5~485.5~c~424.167~481.833~412.5~480~401.5~480~c~390.5~480~383.333~
    482.333~380~487~c~376.667~491.667~373.667~499~371~509~c~366.333~523~357.5~531.833~344.5~535.5~c~
    331.5~539.167~322.167~541~316.5~541~c~310.833~541~306~537.667~302~531~c~292.667~517~282.333~507~
    271~501~c~259.667~495~245~492~227~492~c~209~492~200~496.333~200~505~c~200~510.333~204.5~518.667~
    213.5~530~c~222.5~541.333~232.5~551.333~243.5~560~c~254.5~568.667~262.833~576.5~268.5~583.5~c~
    274.167~590.5~284.833~606~300.5~630~c~316.167~654~328.5~672.167~337.5~684.5~c~346.5~696.833~352~
    705.833~354~711.5~c~356~717.167~359.333~720~364~720~c~368.667~720~375.167~716.5~383.5~709.5~c~
    391.833~702.5~396~696.667~396~692~c~396~687.333~392.667~682~386~676~c~366~659.333~351~642.833~
    341~626.5~c~331~610.167~326~599.167~326~593.5~c~326~587.833~329.833~585~337.5~585~c~345.167~585~
    357~591~373~603~c~377.667~606.333~392.667~615.833~418~631.5~c~443.333~647.167~457.333~655.667~
    460~657~c~462.667~658.333~465~659~467~659~c~h~817~198~m~827~198~834~193.5~838~184.5~c~842~175.5~
    848.5~165.833~857.5~155.5~c~866.5~145.167~871~134.333~871~123~c~871~108.333~865.333~101~854~101~
    c~850~101~846~102~842~104~c~832.667~108.667~808~112.5~768~115.5~c~728~118.5~694.667~120~668~120~
    c~660~120~655~118.167~653~114.5~c~651~110.833~648.833~98.833~646.5~78.5~c~644.167~58.167~643~
    34.333~643~7~c~643~-20.333~642.333~-43.833~641~-63.5~c~639.667~-83.167~639~-97.5~639~-106.5~c~
    639~-115.5~639.667~-125.333~641~-136~c~645~-163~l~645~-171~640.667~-176.5~632~-179.5~c~623.333~
    -182.5~616~-184~610~-184~c~600.667~-184~595~-179.5~593~-170.5~c~591~-161.5~588.667~-132.333~586~
    -83~c~583.333~-33.667~581.667~28~581~102~c~581~108.667~580.167~113.333~578.5~116~c~576.833~
    118.667~573.667~120~569~120~c~559~120~535.833~117.167~499.5~111.5~c~463.167~105.833~443.333~
    101.667~440~99~c~436.667~96.333~431.333~88.833~424~76.5~c~416.667~64.167~411.333~49.333~408~32~c~
    404.667~14.667~402.333~-4.833~401~-26.5~c~399.667~-48.167~385.167~-65.333~357.5~-78~c~329.833~
    -90.667~305.833~-97~285.5~-97~c~265.167~-97~255~-94.167~255~-88.5~c~255~-82.833~268.167~-70.333~
    294.5~-51~c~320.833~-31.667~339.333~-14.667~350~0~c~360.667~14.667~368.333~30.833~373~48.5~c~
    377.667~66.167~380~77.333~380~82~c~380~86.667~378~89~374~89~c~370~89~341.167~85~287.5~77~c~
    233.833~69~193~55~165~35~c~159.667~31.667~154.833~30~150.5~30~c~146.167~30~140.667~34.833~134~
    44.5~c~127.333~54.167~124~61.167~124~65.5~c~124~69.833~126.667~73.5~132~76.5~c~137.333~79.5~
    150.167~83.667~170.5~89~c~190.833~94.333~209.833~98.167~227.5~100.5~c~245.167~102.833~263.667~
    107~283~113~c~302.333~119~332~127~372~137~c~381.333~139~387~142.167~389~146.5~c~391~150.833~392~
    162~392~180~c~392~187.333~389.667~192~385~194~c~377~197.333~369.5~215.333~362.5~248~c~355.5~
    280.667~352~304.833~352~320.5~c~352~336.167~352.333~351.5~353~366.5~c~353.667~381.5~354~396.667~
    354~412~c~354~424.667~362.833~433.167~380.5~437.5~c~398.167~441.833~414.333~447.667~429~455~c~
    443.667~462.333~458~468~472~472~c~486~476~499~478.333~511~479~c~523~479.667~533.167~481.5~541.5~
    484.5~c~549.833~487.5~560.167~489~572.5~489~c~584.833~489~607~486~639~480~c~671~474~687~466.667~
    687~458~c~687~455.333~686~451.667~684~447~c~678.667~435~676~412~676~378~c~676~285.333~671.667~
    233.333~663~222~c~659~216.667~657~210~657~202~c~657~194~659~190~663~190~c~667~190~678.333~
    190.667~697~192~c~715.667~193.333~729.5~193.833~738.5~193.5~c~747.5~193.167~757~193~767~193~c~
    777~193~786.667~193.833~796~195.5~c~805.333~197.167~812.333~198~817~198~c~h~598~353~m~598~
    397.667~591.5~424.833~578.5~434.5~c~565.5~444.167~551.667~449~537~449~c~522.333~449~500.5~
    442.167~471.5~428.5~c~442.5~414.833~428~403.333~428~394~c~428~391.333~429.5~390~432.5~390~c~
    435.5~390~439.333~391~444~393~c~491.333~411~522.333~420~537~420~c~544.333~420~548~416~548~408~c~
    548~396.667~546~388.667~542~384~c~538~379.333~529.833~375.667~517.5~373~c~505.167~370.333~
    487.333~363.667~464~353~c~440.667~342.333~427.333~335.833~424~333.5~c~420.667~331.167~419~
    327.667~419~323~c~419~318.333~420.333~316~423~316~c~425.667~316~433~318.5~445~323.5~c~457~328.5~
    475~334.5~499~341.5~c~523~348.5~537~352~541~352~c~549.667~352~554~345.333~554~332~c~554~325.333~
    552.333~320.333~549~317~c~545.667~313.667~539~310.667~529~308~c~491.667~297.333~464.833~288.833~
    448.5~282.5~c~432.167~276.167~424~270.333~424~265~c~424~256.333~428~252~436~252~c~440~252~447~
    253.833~457~257.5~c~467~261.167~484.5~266~509.5~272~c~534.5~278~553~282~565~284~c~577~286~
    584.333~288.167~587~290.5~c~589.667~292.833~592.167~299.5~594.5~310.5~c~596.833~321.5~598~
    335.667~598~353~c~h~580~188~m~580~194~577~201.5~571~210.5~c~565~219.5~556.5~224~545.5~224~c~
    534.5~224~521.333~222.333~506~219~c~490.667~215.667~479~212.833~471~210.5~c~463~208.167~457.833~
    204.167~455.5~198.5~c~453.167~192.833~452~186.333~452~179~c~452~171.667~452.667~166.667~454~164~
    c~455.333~161.333~458~160~462~160~c~534~173~l~560~177~574.167~179.5~576.5~180.5~c~578.833~181.5~
    580~184~580~188~c~h
  }},
  法 = {{1000}{6CD5}{
    870~252~m~870~247.333~868.5~241~865.5~233~c~862.5~225~858~221~852~221~c~846~221~838.333~223.333~
    829~228~c~810.333~236.667~777.333~241~730~241~c~701.333~241~676.333~238.667~655~234~c~633.667~
    229.333~621~225.833~617~223.5~c~613~221.167~603.5~209.833~588.5~189.5~c~573.5~169.167~559.833~
    149~547.5~129~c~535.167~109~529~97.833~529~95.5~c~529~93.167~532.333~92~539~92~c~545.667~92~
    556.833~93.5~572.5~96.5~c~588.167~99.5~604.167~108~620.5~122~c~636.833~136~649.667~144.833~659~
    148.5~c~668.333~152.167~681.667~154~699~154~c~733~154~759.333~136.333~778~101~c~796.667~65.667~
    806~34.667~806~8~c~806~-2~804.5~-12.167~801.5~-22.5~c~798.5~-32.833~796~-42.667~794~-52~c~792~
    -61.333~788~-66~782~-66~c~776~-66~765.167~-60.833~749.5~-50.5~c~733.833~-40.167~717.667~-23.167~
    701~0.5~c~684.333~24.167~676~38.5~676~43.5~c~676~48.5~677.5~51.333~680.5~52~c~683.5~52.667~
    691.333~53~704~53~c~732.667~53~747~61.667~747~79~c~747~88.333~743.333~98.833~736~110.5~c~728.667~
    122.167~719~128~707~128~c~690.333~128~672.167~120.5~652.5~105.5~c~632.833~90.5~623~70.333~623~45~
    c~623~28.333~621.667~18~619~14~c~616.333~10~608.667~6.667~596~4~c~562~-2~526.167~-11.667~488.5~
    -25~c~450.833~-38.333~428.167~-48~420.5~-54~c~412.833~-60~407.333~-63~404~-63~c~397.333~-63~
    388.167~-48.5~376.5~-19.5~c~364.833~9.5~359~27~359~33~c~359~42.333~364.167~47~374.5~47~c~384.833~
    47~396.333~51.167~409~59.5~c~421.667~67.833~440.333~92.167~465~132.5~c~489.667~172.833~502~
    195.833~502~201.5~c~502~207.167~499~210~493~210~c~481~210~459.833~206~429.5~198~c~399.167~190~
    379.5~183.167~370.5~177.5~c~361.5~171.833~356~164.667~354~156~c~345.333~112.667~335.833~78.167~
    325.5~52.5~c~315.167~26.833~301.333~4.333~284~-15~c~266.667~-34.333~255.333~-49.667~250~-61~c~
    244.667~-69.667~238.667~-74~232~-74~c~225.333~-74~214.833~-64.333~200.5~-45~c~186.167~-25.667~
    175~-0.167~167~31.5~c~159~63.167~155~92.333~155~119~c~155~145.667~158~179.667~164~221~c~176~300~
    l~177.333~312.667~180~321.667~184~327~c~188~332.333~194.167~335~202.5~335~c~210.833~335~223~329~
    239~317~c~255~305~263~294.667~263~286~c~263~278.667~254.667~269.333~238~258~c~221.333~246.667~
    207~228.333~195~203~c~183~177.667~177~149.667~177~119~c~177~104.333~179.667~84.333~185~59~c~
    190.333~33.667~199.5~21~212.5~21~c~225.5~21~240.667~28.167~258~42.5~c~275.333~56.833~292.333~
    77.167~309~103.5~c~325.667~129.833~334~149~334~161~c~334~169.667~329.667~180.5~321~193.5~c~
    312.333~206.5~308~216.5~308~223.5~c~308~230.5~313.667~234.5~325~235.5~c~336.333~236.5~352~
    239.167~372~243.5~c~392~247.833~419.5~254.833~454.5~264.5~c~489.5~274.167~508.167~279.5~510.5~
    280.5~c~512.833~281.5~515~283.333~517~286~c~519~288.667~521~295.833~523~307.5~c~525~319.167~526~
    327~526~331~c~526~337.667~523.333~341~518~341~c~512.667~341~505.5~340.333~496.5~339~c~487.5~
    337.667~481~335.667~477~333~c~473~330.333~468.167~329~462.5~329~c~456.833~329~452.167~331~448.5~
    335~c~444.833~339~439.167~349~431.5~365~c~423.833~381~420~393.333~420~402~c~420~418.667~430~428~
    450~430~c~461.333~432~476.5~435~495.5~439~c~514.5~443~525.167~446.667~527.5~450~c~529.833~
    453.333~531.167~464.333~531.5~483~c~531.833~501.667~533.333~524.167~536~550.5~c~538.667~576.833~
    540~600.167~540~620.5~c~540~640.833~541.333~657.667~544~671~c~546.667~684.333~553~691~563~691~c~
    568.333~691~580.167~687.833~598.5~681.5~c~616.833~675.167~626~669.833~626~665.5~c~626~661.167~
    624.667~656~622~650~c~616.667~637.333~614~607.667~614~561~c~614~551.667~613.333~541.333~612~530~
    c~610.667~518.667~610~505.333~610~490~c~610~478.667~615.333~474.333~626~477~c~653.333~484.333~
    675.333~488~692~488~c~705.333~488~712~482.333~712~471~c~714~443~l~714~435~711.833~428~707.5~422~
    c~703.167~416~691~406.833~671~394.5~c~651~382.167~637.167~374.167~629.5~370.5~c~621.833~366.833~
    617.167~363.333~615.5~360~c~613.833~356.667~613~350~613~340~c~613~330~614.167~322.167~616.5~
    316.5~c~618.833~310.833~621.833~308~625.5~308~c~629.167~308~634.167~308.667~640.5~310~c~646.833~
    311.333~657.333~312.667~672~314~c~686.667~315.333~706.833~318.5~732.5~323.5~c~758.167~328.5~
    776.5~332.833~787.5~336.5~c~798.5~340.167~808~342~816~342~c~824~342~830.333~339.333~835~334~c~
    839.667~328.667~846.667~315.5~856~294.5~c~865.333~273.5~870~259.333~870~252~c~h~267~556~m~
    272.333~556~277.167~551.667~281.5~543~c~285.833~534.333~292~524.5~300~513.5~c~308~502.5~318.167~
    490.833~330.5~478.5~c~342.833~466.167~351.667~454.667~357~444~c~362.333~433.333~365~420.333~365~
    405~c~365~389.667~360.5~382~351.5~382~c~342.5~382~329.333~385.333~312~392~c~291.333~400.667~273~
    406.167~257~408.5~c~241~410.833~233~421~233~439~c~233~446.333~234.333~456.5~237~469.5~c~239.667~
    482.5~241~496.333~241~511~c~241~525.667~243.833~536.833~249.5~544.5~c~255.167~552.167~261~556~
    267~556~c~h
  }},
  实 = {{1000}{5B9E}{
    571~639~m~571~631.667~568.333~626.167~563~622.5~c~557.667~618.833~553~617~549~617~c~545~617~
    538.667~618.167~530~620.5~c~521.333~622.833~508~625.667~490~629~c~477.333~631~469.167~636.167~
    465.5~644.5~c~461.833~652.833~460~667~460~687~c~460~707~462~722.167~466~732.5~c~470~742.833~476~
    748~484~748~c~491.333~748~497.167~743.167~501.5~733.5~c~505.833~723.833~514~714.333~526~705~c~
    528~703.667~532.167~699~538.5~691~c~544.833~683~549.667~676.167~553~670.5~c~556.333~664.833~
    560.167~659.833~564.5~655.5~c~568.833~651.167~571~645.667~571~639~c~h~664~606~m~683.333~606~
    699.667~604~713~600~c~726.333~596~737.5~589.667~746.5~581~c~755.5~572.333~768~556~784~532~c~800~
    508~812.167~488.333~820.5~473~c~828.833~457.667~833~447~833~441~c~833~435~830.833~430.333~826.5~
    427~c~822.167~423.667~804.333~421.333~773~420~c~741.667~418.667~713.833~418~689.5~418~c~665.167~
    418~649.333~418.833~642~420.5~c~634.667~422.167~631~424.667~631~428~c~631~431.333~635.667~
    435.667~645~441~c~701~469.667~729~496~729~520~c~729~526~726.833~531.833~722.5~537.5~c~718.167~
    543.167~713.167~547.667~707.5~551~c~701.833~554.333~691.833~556~677.5~556~c~663.167~556~643.667~
    554~619~550~c~594.333~546~577~542~567~538~c~536.333~525.333~504~514.333~470~505~c~436~495.667~
    414.333~491~405~491~c~395.667~491~385.333~491.667~374~493~c~362.667~494.333~357~501~357~513~c~
    357~525~372~533.667~402~539~c~420.667~542.333~440.667~549.667~462~561~c~483.333~572.333~515.667~
    582.667~559~592~c~602.333~601.333~637.333~606~664~606~c~h~328~487~m~328~482.333~326.667~477~324~
    471~c~314.667~451~310~429.333~310~406~c~310~397.333~311~390.5~313~385.5~c~315~380.5~316~376~316~
    372~c~316~360~310.667~354~300~354~c~298~354~292.833~355.167~284.5~357.5~c~276.167~359.833~270~
    361.167~266~361.5~c~262~361.833~253.833~362~241.5~362~c~229.167~362~220.333~364.167~215~368.5~c~
    209.667~372.833~207~377.833~207~383.5~c~207~389.167~213~401.833~225~421.5~c~237~441.167~246.333~
    452.667~253~456~c~272.333~466.667~290~479.333~306~494~c~310~498~314~500~318~500~c~324.667~500~
    328~495.667~328~487~c~h~861~144~m~861~126.667~855.667~118~845~118~c~841~118~835~119~827~121~c~
    787~133~750.667~140.5~718~143.5~c~685.333~146.5~662~148~648~148~c~634~148~614.167~146.167~588.5~
    142.5~c~562.833~138.833~547.333~135.667~542~133~c~536.667~130.333~532~126.667~528~122~c~514.667~
    105.333~500.333~90.833~485~78.5~c~469.667~66.167~455.833~52.333~443.5~37~c~431.167~21.667~424~11~
    422~5~c~420~-1~419~-9~419~-19~c~419~-29~412.5~-37.5~399.5~-44.5~c~386.5~-51.5~369.167~-59.833~
    347.5~-69.5~c~325.833~-79.167~303.667~-84~281~-84~c~258.333~-84~247~-81.167~247~-75.5~c~247~
    -69.833~252.667~-61~264~-49~c~275.333~-37~298~-18.667~332~6~c~366~30.667~390.667~53~406~73~c~
    421.333~93~429~105~429~109~c~429~113~425.667~115~419~115~c~412.333~115~403.667~112.5~393~107.5~c~
    382.333~102.5~361.333~100~330~100~c~320.667~100~306.5~97.167~287.5~91.5~c~268.5~85.833~254.5~83~
    245.5~83~c~236.5~83~224.167~81.167~208.5~77.5~c~192.833~73.833~182.833~70.833~178.5~68.5~c~
    174.167~66.167~169.667~65~165~65~c~160.333~65~156.333~66.167~153~68.5~c~149.667~70.833~145.5~
    77.667~140.5~89~c~135.5~100.333~133~109.333~133~116~c~133~122.667~137~126.667~145~128~c~268~154~
    l~344.667~170.667~396.167~183~422.5~191~c~448.833~199~465.833~203.833~473.5~205.5~c~481.167~
    207.167~487.167~212.333~491.5~221~c~495.833~229.667~501.833~251.167~509.5~285.5~c~517.167~
    319.833~521~351.833~521~381.5~c~521~411.167~520.333~434~519~450~c~517.667~466~517~474.333~517~
    475~c~517~487~519.167~493.833~523.5~495.5~c~527.833~497.167~537.833~498~553.5~498~c~569.167~498~
    581.667~497~591~495~c~600.333~493~605~489.5~605~484.5~c~605~479.5~602.333~473.167~597~465.5~c~
    591.667~457.833~589~445.667~589~429~c~591~340~l~591~314.667~590.333~294.333~589~279~c~585~240~l~
    585~234~586.667~230.5~590~229.5~c~593.333~228.5~608.667~228~636~228~c~663.333~228~693.5~228.667~
    726.5~230~c~759.5~231.333~778.5~233~783.5~235~c~788.5~237~794.333~238~801~238~c~812.333~238~
    819.333~235~822~229~c~844~193~l~855.333~175~861~158.667~861~144~c~h~481~368~m~481~361.333~477.5~
    355~470.5~349~c~463.5~343~450.833~340~432.5~340~c~414.167~340~402.167~341.667~396.5~345~c~
    390.833~348.333~385~356.333~379~369~c~373~381.667~370~391.167~370~397.5~c~370~403.833~372.833~
    410.333~378.5~417~c~384.167~423.667~388.833~427~392.5~427~c~396.167~427~398.667~426.333~400~425~
    c~407.333~417.667~419~410.833~435~404.5~c~451~398.167~462.667~391.833~470~385.5~c~477.333~
    379.167~481~373.333~481~368~c~h~479~268~m~479~256~470.667~246~454~238~c~437.333~230~419.5~226~
    400.5~226~c~381.5~226~369~233.5~363~248.5~c~357~263.5~354~277.333~354~290~c~354~302.667~358.333~
    309~367~309~c~370.333~309~373.333~308.333~376~307~c~382.667~303~389.667~301~397~301~c~418.333~
    299~437.333~294.5~454~287.5~c~470.667~280.5~479~274~479~268~c~h~575~84~m~577.667~84~580.333~83~
    583~81~c~589~76.333~605.333~69.333~632~60~c~658.667~50.667~681.833~40.333~701.5~29~c~721.167~
    17.667~735~11.333~743~10~c~755~7.333~761~-13.667~761~-53~c~761~-67.667~758.333~-77.667~753~-83~c~
    747.667~-88.333~743.667~-95.667~741~-105~c~739~-110.333~735.833~-113~731.5~-113~c~727.167~-113~
    719~-106.667~707~-94~c~671~-54.667~643.333~-26.5~624~-9.5~c~604.667~7.5~590.167~24~580.5~40~c~
    570.833~56~566~67.333~566~74~c~566~80.667~569~84~575~84~c~h
  }},
  验 = {{1000}{9A8C}{
    597~567~m~597~555~610.167~533.167~636.5~501.5~c~662.833~469.833~685.333~447~704~433~c~722.667~
    419~736.333~407~745~397~c~763~376.333~796.667~352.667~846~326~c~912~290.667~951.167~268.167~
    963.5~258.5~c~975.833~248.833~982~239.5~982~230.5~c~982~221.5~970~217~946~217~c~922~217~895.167~
    219.333~865.5~224~c~835.833~228.667~813~234~797~240~c~781~246~761.667~251~739~255~c~735.667~
    255.667~732.833~258.167~730.5~262.5~c~728.167~266.833~727.333~272.333~728~279~c~728.667~285.667~
    729~294.833~729~306.5~c~729~318.167~726.333~329.5~721~340.5~c~715.667~351.5~708.167~360.5~698.5~
    367.5~c~688.833~374.5~678.5~382.333~667.5~391~c~656.5~399.667~649.667~405.667~647~409~c~631~
    430.333~614.667~445.667~598~455~c~581.333~464.333~569.333~469~562~469~c~554.667~469~548~466.167~
    542~460.5~c~536~454.833~526~442.833~512~424.5~c~498~406.167~486.833~389.5~478.5~374.5~c~470.167~
    359.5~466~349.5~466~344.5~c~466~339.5~466.833~335.333~468.5~332~c~470.167~328.667~472~327~474~
    327~c~482~327~497.5~330.5~520.5~337.5~c~543.5~344.5~569.167~350.833~597.5~356.5~c~625.833~
    362.167~644.167~365~652.5~365~c~660.833~365~666.833~358.667~670.5~346~c~674.167~333.333~676~324~
    676~318~c~676~312~673.667~306.167~669~300.5~c~664.333~294.833~659~291.667~653~291~c~637~288.333~
    622.667~281.333~610~270~c~598~259.333~580.167~254~556.5~254~c~532.833~254~517.333~250.333~510~
    243~c~507.333~240.333~503.333~239~498~239~c~487.333~239~479.833~244~475.5~254~c~471.167~264~
    465.5~272.5~458.5~279.5~c~451.5~286.5~445.833~290~441.5~290~c~437.167~290~429~282.667~417~268~c~
    405~253.333~395~242.333~387~235~c~379~227.667~375~216.667~375~202~c~375~184~370.833~164.167~
    362.5~142.5~c~354.167~120.833~345.667~91.667~337~55~c~329.667~27~321.333~-0.167~312~-26.5~c~
    302.667~-52.833~296.333~-72.667~293~-86~c~292.333~-89.333~289.333~-91~284~-91~c~266~-91~233.833~
    -79.5~187.5~-56.5~c~141.167~-33.5~118~-13~118~5~c~118~13.667~123.333~18~134~18~c~137.333~18~141~
    17.333~145~16~c~173~8~196.5~4~215.5~4~c~234.5~4~248.5~8~257.5~16~c~266.5~24~276.5~43.833~287.5~
    75.5~c~298.5~107.167~304~132.333~304~151~c~304~175~298.167~193~286.5~205~c~274.833~217~260.833~
    223~244.5~223~c~228.167~223~207.333~216.833~182~204.5~c~156.667~192.167~141.333~183.5~136~178.5~
    c~130.667~173.5~125.667~171~121~171~c~116.333~171~112.333~173~109~177~c~105.667~181~104~186~104~
    192~c~104~204~108.667~214.333~118~223~c~146.667~250.333~161~289~161~339~c~159~382~l~159~391.333~
    162.167~399.167~168.5~405.5~c~174.833~411.833~181.333~415~188~415~c~194.667~415~202.167~413.167~
    210.5~409.5~c~218.833~405.833~223~401.167~223~395.5~c~223~389.833~220.833~382.5~216.5~373.5~c~
    212.167~364.5~207.5~348.333~202.5~325~c~197.5~301.667~195~283.167~195~269.5~c~195~255.833~
    199.333~249~208~249~c~213.333~249~221~251.5~231~256.5~c~241~261.5~247.667~268.667~251~278~c~
    254.333~287.333~257.833~304.5~261.5~329.5~c~265.167~354.5~267~381~267~409~c~267~437~264.667~
    455.333~260~464~c~255.333~472.667~247.167~477~235.5~477~c~223.833~477~211.333~475.5~198~472.5~c~
    184.667~469.5~176.333~468~173~468~c~163.667~468~155.5~475~148.5~489~c~141.5~503~138~513.167~138~
    519.5~c~138~525.833~140~530~144~532~c~148~534~156~535~168~535~c~190~535~212~537.5~234~542.5~c~
    256~547.5~281~550~309~550~c~369~550~399~539~399~517~c~399~512.333~397~507.333~393~502~c~371~
    474.667~355.667~440.333~347~399~c~338.333~363~330.5~334.5~323.5~313.5~c~316.5~292.5~313~279.667~
    313~275~c~313~270.333~314.5~267.5~317.5~266.5~c~320.5~265.5~325.667~265~333~265~c~340.333~265~
    346.667~267.333~352~272~c~357.333~276.667~367.167~288.667~381.5~308~c~395.833~327.333~405.667~
    343.833~411~357.5~c~416.333~371.167~427~389.667~443~413~c~459~436.333~469.667~457~475~475~c~
    484.333~500.333~494~521.667~504~539~c~514~556.333~525.333~586~538~628~c~542.667~643.333~550~651~
    560~651~c~566~651~573.333~647.833~582~641.5~c~590.667~635.167~598.5~629.333~605.5~624~c~612.5~
    618.667~616~612.833~616~606.5~c~616~600.167~612.833~593.833~606.5~587.5~c~600.167~581.167~597~
    574.333~597~567~c~h~749~43~m~755.667~43~761~41.333~765~38~c~769~34.667~775.667~23~785~3~c~
    794.333~-17~799~-31.5~799~-40.5~c~799~-49.5~795.333~-54~788~-54~c~780.667~-54~771~-50.667~759~
    -44~c~736.333~-32~705.833~-26~667.5~-26~c~629.167~-26~590.667~-27.667~552~-31~c~513.333~-34.333~
    486.833~-38.333~472.5~-43~c~458.167~-47.667~444.667~-54~432~-62~c~419.333~-70~410.333~-74~405~
    -74~c~399.667~-74~396.333~-72~395~-68~c~389~-50~384.5~-38~381.5~-32~c~378.5~-26~377~-22~377~-20~
    c~377~-12.667~384.667~-8~400~-6~c~461.333~1.333~511.333~14~550~32~c~562.667~37.333~572.667~
    40.667~580~42~c~587.333~43.333~594.167~47.333~600.5~54~c~606.833~60.667~617.5~81.333~632.5~116~c~
    647.5~150.667~659.667~183.333~669~214~c~674.333~230.667~679.833~239~685.5~239~c~691.167~239~702~
    235.333~718~228~c~734~220.667~743.667~215.167~747~211.5~c~750.333~207.833~752~201.833~752~193.5~
    c~752~185.167~746.167~173.333~734.5~158~c~722.833~142.667~709.5~122.667~694.5~98~c~679.5~73.333~
    672~58.5~672~53.5~c~672~48.5~676.667~45.5~686~44.5~c~695.333~43.5~716.333~43~749~43~c~h~557~214~
    m~562.333~214~567.5~209.167~572.5~199.5~c~577.5~189.833~582.833~181.5~588.5~174.5~c~594.167~
    167.5~598.5~159~601.5~149~c~604.5~139~606~130.5~606~123.5~c~606~116.5~604.333~111.667~601~109~c~
    597.667~106.333~590~105~578~105~c~566~105~555.5~111.667~546.5~125~c~537.5~138.333~533~154.333~
    533~173~c~533~200.333~541~214~557~214~c~h~451~176~m~457.667~176~464.167~174.333~470.5~171~c~
    476.833~167.667~480.667~164~482~160~c~488~146~497~134~509~124~c~529~104.667~539~89.333~539~78~c~
    539~72~536.167~67.167~530.5~63.5~c~524.833~59.833~517.5~58.5~508.5~59.5~c~499.5~60.5~489.833~61~
    479.5~61~c~469.167~61~462.667~60.167~460~58.5~c~457.333~56.833~454.667~56~452~56~c~443.333~56~
    435.5~60.833~428.5~70.5~c~421.5~80.167~418~94.167~418~112.5~c~418~130.833~420.667~146~426~158~c~
    431.333~170~439.667~176~451~176~c~h~28~72~m~28~82.667~31.667~89~39~91~c~46.333~93~61~98.833~83~
    108.5~c~105~118.167~124.667~127.167~142~135.5~c~159.333~143.833~180~151.833~204~159.5~c~228~
    167.167~244.167~171~252.5~171~c~260.833~171~265~166.5~265~157.5~c~265~148.5~263~139.833~259~
    131.5~c~255~123.167~239.333~110~212~92~c~184.667~74~168.333~64~163~62~c~122.333~46~95.333~32.333~
    82~21~c~79.333~18.333~75.833~17~71.5~17~c~67.167~17~58.833~23.667~46.5~37~c~34.167~50.333~28~62~
    28~72~c~h
  }},
  报 = {{1000}{62A5}{
    299~250~m~303~252~305~256.667~305~264~c~305~308~l~305~316~302.333~319~297~317~c~287.667~313.667~
    275~310.833~259~308.5~c~243~306.167~230.833~302.5~222.5~297.5~c~214.167~292.5~208.333~290~205~
    290~c~197.667~290~186.667~302.833~172~328.5~c~157.333~354.167~150~370.167~150~376.5~c~150~
    382.833~156~387.167~168~389.5~c~180~391.833~193~395~207~399~c~221~403~240.333~409.333~265~418~c~
    289.667~426.667~303~432.167~305~434.5~c~307~436.833~308~440~308~444~c~318~655~l~318.667~667.667~
    321~677.333~325~684~c~329~690.667~336.167~694~346.5~694~c~356.833~694~366.167~692.167~374.5~
    688.5~c~382.833~684.833~387~680~387~674~c~387~668~386.333~663~385~659~c~368.333~619~360~557.667~
    360~475~c~360~459~l~389~459~l~403.667~459~413.5~454.5~418.5~445.5~c~423.5~436.5~426~425~426~411~
    c~426~397~422~384.333~414~373~c~406~361.667~390.333~350.333~367~339~c~362.333~337~360~332.667~
    360~326~c~359~302~l~359~298.667~360.333~297~363~297~c~363.667~297~369.333~300.5~380~307.5~c~
    390.667~314.5~399.167~318~405.5~318~c~411.833~318~415~315.333~415~310~c~415~304.667~413~299.333~
    409~294~c~364~236~l~361.333~232~359.5~228.167~358.5~224.5~c~357.5~220.833~356.667~205.833~356~
    179.5~c~355.333~153.167~355~123.5~355~90.5~c~355~57.5~356~29.5~358~6.5~c~360~-16.5~361~-31.667~
    361~-39~c~361~-62.333~355.333~-74~344~-74~c~336.667~-74~319.167~-66.333~291.5~-51~c~263.833~
    -35.667~232.333~-12.333~197~19~c~195~20.333~192.833~21~190.5~21~c~188.167~21~185.667~20.667~183~
    20~c~180.333~19.333~177.667~19~175~19~c~167.667~19~154.167~23.833~134.5~33.5~c~114.833~43.167~
    105~52.667~105~62~c~105~65.333~106.5~68.833~109.5~72.5~c~112.5~76.167~120.167~84.833~132.5~98.5~
    c~144.833~112.167~166.333~133.333~197~162~c~227.667~190.667~261.667~220~299~250~c~h~204~41~m~
    202.667~39~202~36.667~202~34~c~202~28~209~21.333~223~14~c~237~6.667~252.333~3~269~3~c~285.667~3~
    297~6~303~12~c~309~18~312~26.667~312~38~c~307~150~l~307~154~305.667~156~303~156~c~300.333~156~
    298~154.667~296~152~c~h~691~118~m~691~104~704.333~86.167~731~64.5~c~757.667~42.833~786.833~25.5~
    818.5~12.5~c~850.167~-0.5~876.167~-13.5~896.5~-26.5~c~916.833~-39.5~927~-49.167~927~-55.5~c~927~
    -61.833~920~-66.667~906~-70~c~892~-73.333~877.667~-75~863~-75~c~848.333~-75~820.5~-69.667~779.5~
    -59~c~738.5~-48.333~715.5~-40.833~710.5~-36.5~c~705.5~-32.167~702.667~-25.667~702~-17~c~700.667~
    7~698~24.5~694~35.5~c~690~46.5~681.333~56.333~668~65~c~654.667~73.667~644.333~78~637~78~c~
    629.667~78~619.5~73.333~606.5~64~c~593.5~54.667~581~47.167~569~41.5~c~557~35.833~546.5~32.833~
    537.5~32.5~c~528.5~32.167~520~32~512~32~c~504~32~500~25.833~500~13.5~c~500~1.167~500.833~-12~
    502.5~-26~c~504.167~-40~505~-49~505~-53~c~505~-63~502.167~-68~496.5~-68~c~490.833~-68~483.667~
    -66.5~475~-63.5~c~466.333~-60.5~460.667~-57.167~458~-53.5~c~455.333~-49.833~453.667~-42.667~453~
    -32~c~452.333~-21.333~452~20.667~452~94~c~452~167.333~454.167~252.333~458.5~349~c~462.833~
    445.667~466.167~496.833~468.5~502.5~c~470.833~508.167~475.333~512~482~514~c~558.667~536.667~
    603.167~550.667~615.5~556~c~627.833~561.333~643.833~564~663.5~564~c~683.167~564~705.167~559.333~
    729.5~550~c~753.833~540.667~766~532~766~524~c~766~516~762.333~508.333~755~501~c~733.667~479.667~
    704.333~427.333~667~344~c~664.333~338.667~659.667~336~653~336~c~646.333~336~632.5~340.333~611.5~
    349~c~590.5~357.667~573.167~366.667~559.5~376~c~545.833~385.333~538~390~536~390~c~534~390~
    532.167~389~530.5~387~c~528.833~385~526.333~372.333~523~349~c~519.667~325.667~518~306.5~518~
    291.5~c~518~276.5~522.667~269~532~269~c~534.667~269~544~273~560~281~c~600~299~628~310.833~644~
    316.5~c~660~322.167~674.167~325~686.5~325~c~698.833~325~714.167~321.333~732.5~314~c~750.833~
    306.667~761.833~301.333~765.5~298~c~769.167~294.667~771~291~771~287~c~771~278.333~762.5~256.833~
    745.5~222.5~c~728.5~188.167~712.667~160.667~698~140~c~693.333~132.667~691~125.333~691~118~c~h~
    596~401~m~619.333~401~634.167~409.833~640.5~427.5~c~646.833~445.167~650~461~650~475~c~650~
    500.333~638.333~513~615~513~c~606.333~513~594.833~510.5~580.5~505.5~c~566.167~500.5~555.333~
    487.167~548~465.5~c~540.667~443.833~537~430.167~537~424.5~c~537~418.833~537.833~414.833~539.5~
    412.5~c~541.167~410.167~548.833~407.667~562.5~405~c~576.167~402.333~587.333~401~596~401~c~h~641~
    181~m~647.667~181~655~188.167~663~202.5~c~671~216.833~675~231~675~245~c~675~265.667~667~276~651~
    276~c~642.333~276~629.167~272.167~611.5~264.5~c~593.833~256.833~585~249~585~241~c~585~233~
    592.667~221~608~205~c~623.333~189~634.333~181~641~181~c~h~596~126~m~596~133.333~587.167~146.333~
    569.5~165~c~551.833~183.667~537.833~193~527.5~193~c~517.167~193~511.667~187.333~511~176~c~
    509.667~146.667~508~126~506~114~c~502~83~l~502~72.333~506.333~67~515~67~c~521~67~536~74.667~560~
    90~c~584~105.333~596~117.333~596~126~c~h
  }},
  告 = {{1000}{544A}{
    850~246~m~850~243.333~849.167~238.333~847.5~231~c~845.833~223.667~842.833~220~838.5~220~c~
    834.167~220~829~220.667~823~222~c~773.667~236~716~243~650~243~c~543.333~243~449~227.333~367~196~
    c~338.333~184.667~303.167~179~261.5~179~c~219.833~179~180.333~168~143~146~c~138.333~143.333~
    132.833~142~126.5~142~c~120.167~142~112.833~149~104.5~163~c~96.167~177~92~186~92~190~c~92~194~
    93.333~196.667~96~198~c~98.667~199.333~120~205.5~160~216.5~c~200~227.5~225.5~234~236.5~236~c~
    247.5~238~274.333~245~317~257~c~359.667~269~387.833~277.667~401.5~283~c~415.167~288.333~426.167~
    292~434.5~294~c~442.833~296~447.667~299.167~449~303.5~c~450.333~307.833~452.833~321.667~456.5~
    345~c~460.167~368.333~462~382~462~386~c~462~390~459.167~392~453.5~392~c~447.833~392~441.333~
    390.667~434~388~c~426.667~385.333~420.667~384~416~384~c~406.667~384~401.167~387~399.5~393~c~
    397.833~399~394~407.333~388~418~c~382~428.667~378.333~434.667~377~436~c~375.667~437.333~374~438~
    372~438~c~367.333~438~354~429.5~332~412.5~c~310~395.5~289~372~269~342~c~259~326.667~249~319~239~
    319~c~229~319~218~320.5~206~323.5~c~194~326.5~188~330.167~188~334.5~c~188~338.833~190.333~
    343.333~195~348~c~211.667~362.667~228.167~384~244.5~412~c~260.833~440~283~474~311~514~c~318.333~
    523.333~322.333~532~323~540~c~323.667~548~327.333~552~334~552~c~340.667~552~350.333~547.833~363~
    539.5~c~375.667~531.167~387.5~521.167~398.5~509.5~c~409.5~497.833~417.333~492~422~492~c~426.667~
    492~435.5~494.167~448.5~498.5~c~461.5~502.833~469.5~505.5~472.5~506.5~c~475.5~507.5~477.667~
    513.667~479~525~c~483~590~l~485~622.667~486~653.333~486~682~c~484~740~l~484~748~489.667~752~501~
    752~c~513.667~752~527.167~749.833~541.5~745.5~c~555.833~741.167~564.5~737.5~567.5~734.5~c~570.5~
    731.5~572~727.833~572~723.5~c~572~719.167~570.167~713.667~566.5~707~c~562.833~700.333~559.5~
    686.833~556.5~666.5~c~553.5~646.167~552.833~625.5~554.5~604.5~c~556.167~583.5~557~562~557~540~c~
    557~532~561.333~528.667~570~530~c~599.333~536.667~619.667~540~631~540~c~642.333~540~650.667~
    537.833~656~533.5~c~661.333~529.167~664~522.667~664~514~c~664~505.333~665.5~497.5~668.5~490.5~c~
    671.5~483.5~673~477.333~673~472~c~673~466.667~668.167~460.833~658.5~454.5~c~648.833~448.167~617~
    438~563~424~c~555~422~550.667~416.833~550~408.5~c~549.333~400.167~549~381.333~549~352~c~549~
    336.667~549.833~327.5~551.5~324.5~c~553.167~321.5~557.333~320~564~320~c~644~323~l~672~323.667~
    700.333~325.333~729~328~c~799~334~l~807~334~813~331.5~817~326.5~c~821~321.5~827.5~308.667~836.5~
    288~c~845.5~267.333~850~253.333~850~246~c~h~610~165~m~638.667~165~662.833~158.167~682.5~144.5~c~
    702.167~130.833~717.333~120.5~728~113.5~c~738.667~106.5~744~99.5~744~92.5~c~744~85.5~741.333~
    79.833~736~75.5~c~730.667~71.167~726~66~722~60~c~718~54~715.333~49.333~714~46~c~701.333~18.667~
    689.667~-1.333~679~-14~c~668.333~-26.667~662~-46.667~660~-74~c~659.333~-82.667~655.833~-89.167~
    649.5~-93.5~c~643.167~-97.833~637~-99.5~631~-98.5~c~625~-97.5~618.667~-97~612~-97~c~592~-97~
    563.333~-100.5~526~-107.5~c~488.667~-114.5~465.833~-119.833~457.5~-123.5~c~449.167~-127.167~
    441.5~-129~434.5~-129~c~427.5~-129~421~-127~415~-123~c~409~-119~399.5~-109.5~386.5~-94.5~c~373.5~
    -79.5~359.667~-60.667~345~-38~c~330.333~-15.333~317.167~9~305.5~35~c~293.833~61~288~78.667~288~
    88~c~288~100.667~299.833~108~323.5~110~c~347.167~112~375.333~118.5~408~129.5~c~440.667~140.5~
    479.5~149.167~524.5~155.5~c~569.5~161.833~598~165~610~165~c~h~545~-27~m~556.333~-25~564.5~
    -21.667~569.5~-17~c~574.5~-12.333~579.167~-2.5~583.5~12.5~c~587.833~27.5~590~40.333~590~51~c~590~
    79.667~570.667~94~532~94~c~518.667~94~499.5~88~474.5~76~c~449.5~64~434.167~55.5~428.5~50.5~c~
    422.833~45.5~420~38.833~420~30.5~c~420~22.167~424.333~8.333~433~-11~c~441.667~-30.333~452.667~
    -40~466~-40~c~468~-40~471.333~-39.667~476~-39~c~h
  }},
}
}
\cs_if_exist:NT \__hitmlgrep_lisu: {\endinput}
\int_const:Nn \c__hitmlgrep_lishu_upm_int {256}
\prop_const_from_keyval:Nn \c__hitmlgrep_lishu_glyphs_prop {
  哈 = {{256}{54C8}{
    36~122~m~44~120.667~52.667~120.667~62~122~c~64.667~122~67.333~122.667~70~124~c~72.667~126.667~
    76.667~126~82~122~c~86~119.333~87.333~116~86~112~c~83.333~108~82~103.333~82~98~c~95.333~103.333~
    106.667~111.333~116~122~c~126.667~135.333~134.667~147.333~140~158~c~142.667~164.667~148.667~
    165.333~158~160~c~167.333~154.667~166.667~148~156~140~c~205.333~110.667~237.333~96.667~252~98~c~
    237.333~75.333~225.333~68~216~76~c~184~102.667~160.667~120~146~128~c~138~116~128~106~116~98~c~
    100~88.667~88.667~85.333~82~88~c~82~80~81.333~72.667~80~66~c~77.333~58~72~56~64~60~c~57.333~64~
    48.667~64.667~38~62~c~34~58~30.667~56.667~28~58~c~21.333~58~18~62~18~70~c~18~88.667~16.667~104~
    14~116~c~14~120~16.667~123.333~22~126~c~27.333~127.333~32~126~36~122~c~h~36~104~m~34.667~85.333~
    35.333~76.667~38~78~c~52.667~75.333~61.333~77.333~64~84~c~65.333~92~66~98.667~66~104~c~64.667~
    108~61.333~110~56~110~c~42.667~110~36~108~36~104~c~h~132~94~m~140~92.667~148~92.667~156~94~c~
    166.667~94~174~92~178~88~c~182~84~182~81.333~178~80~c~159.333~81.333~140~80.667~120~78~c~113.333~
    78~111.333~80~114~84~c~116.667~90.667~122.667~94~132~94~c~h~108~68~m~113.333~69.333~118.667~
    68.667~124~66~c~140~64.667~157.333~64~176~64~c~180~65.333~183.333~66.667~186~68~c~190~69.333~
    194.667~68~200~64~c~205.333~58.667~206~52.667~202~46~c~200.667~38~199.333~30~198~22~c~198~20.667~
    198~18.667~198~16~c~196.667~9.333~192~6~184~6~c~180~7.333~176.667~8.667~174~10~c~159.333~12.667~
    144.667~12.667~130~10~c~126~8.667~122.667~7.333~120~6~c~112~3.333~107.333~5.333~106~12~c~104.667~
    25.333~103.333~35.333~102~42~c~102~48.667~101.333~54~100~58~c~100~63.333~102.667~66.667~108~68~c~
    h~128~28~m~132~24~146.667~23.333~172~26~c~178.667~36.667~178.667~44.667~172~50~c~158.667~52.667~
    143.333~52.667~126~50~c~123.333~42~124~34.667~128~28~c~h
  }},
  尔 = {{256}{5C14}{
    110~158~m~116.667~154~118~148.667~114~142~c~107.333~134~107.333~129.333~114~128~c~194~128~l~
    196.667~128~200~129.333~204~132~c~216~132~221.333~126~220~114~c~220~96.667~218~85.333~214~80~c~
    208.667~73.333~204.667~74~202~82~c~206~104.667~202~116~190~116~c~144~116~l~144~52~l~144~42.667~
    144.667~33.333~146~24~c~146~12~138.667~5.333~124~4~c~110.667~2.667~98.667~8~88~20~c~84~29.333~
    83.333~34~86~34~c~91.333~31.333~96.667~28.667~102~26~c~108.667~23.333~113.333~23.333~116~26~c~
    120~30~121.333~38~120~50~c~120~116~l~88~116~l~73.333~110.667~58.667~104~44~96~c~33.333~93.333~
    26.667~95.333~24~102~c~24~103.333~24.667~104.667~26~106~c~30~107.333~35.333~109.333~42~112~c~62~
    122.667~76~133.333~84~144~c~88~149.333~92~154.667~96~160~c~100~164~104.667~163.333~110~158~c~h~
    102~90~m~107.333~84.667~108~78.667~104~72~c~101.333~66.667~96~60.667~88~54~c~73.333~42~58.667~
    32.667~44~26~c~33.333~20.667~24~18.667~16~20~c~9.333~24~8~27.333~12~30~c~24~35.333~34.667~41.333~
    44~48~c~60~58.667~72.667~69.333~82~80~c~90~90.667~96.667~94~102~90~c~h~160~88~m~162.667~88~
    168.667~85.333~178~80~c~207.333~57.333~231.333~42~250~34~c~248.667~28.667~245.333~24~240~20~c~
    228~12~217.333~12~208~20~c~197.333~33.333~186~47.333~174~62~c~167.333~68.667~161.333~75.333~156~
    82~c~153.333~86~154.667~88~160~88~c~h
  }},
  滨 = {{256}{6EE8}{
    172~68~m~193.333~65.333~218.667~64.667~248~66~c~240~46~229.333~38.667~216~44~c~184~53.333~158~
    57.333~138~56~c~111.333~53.333~91.333~48.667~78~42~c~72.667~40.667~70.667~43.333~72~50~c~77.333~
    66~84~72~92~68~c~98.667~66.667~103.333~66.667~106~68~c~107.333~76~107.333~87.333~106~102~c~
    104.667~114~110.667~118~124~114~c~142.667~114~157.333~117.333~168~124~c~174.667~125.333~179.333~
    123.333~182~118~c~188.667~111.333~184.667~107.333~170~106~c~159.333~104.667~148.667~104~138~104~
    c~134~104~130~104~126~104~c~124.667~100~125.333~96.667~128~94~c~190~94~l~196.667~92.667~200~90~
    200~86~c~201.333~82~192~80.667~172~82~c~170.667~76.667~170.667~72~172~68~c~h~38~126~m~30~128.667~
    26~133.333~26~140~c~27.333~145.333~31.333~148.667~38~150~c~43.333~150~48.667~147.333~54~142~c~
    60.667~136.667~67.333~130.667~74~124~c~74~120~72~118~68~118~c~58.667~119.333~48.667~122~38~126~c~
    h~12~92~m~6.667~96~4.667~100.667~6~106~c~7.333~112.667~10.667~115.333~16~114~c~25.333~111.333~38~
    105.333~54~96~c~63.333~89.333~64~85.333~56~84~c~36~84~21.333~86.667~12~92~c~h~68~70~m~72~68.667~
    72~64~68~56~c~61.333~45.333~53.333~35.333~44~26~c~36~19.333~28~18.667~20~24~c~16~29.333~17.333~
    35.333~24~42~c~37.333~55.333~52~64.667~68~70~c~h~108~138~m~126~140~l~130~138.667~134~142~138~150~
    c~139.333~155.333~143.333~158.667~150~160~c~156.667~158.667~161.333~154~164~146~c~166.667~
    140.667~170~138~174~138~c~196~138~l~216~146~224.667~139.333~222~118~c~222~111.333~221.333~
    105.333~220~100~c~214.667~96~210.667~96.667~208~102~c~206.667~108.667~205.333~114.667~204~120~c~
    202.667~125.333~197.333~128~188~128~c~157.333~132~128~130.667~100~124~c~94.667~122.667~92~
    115.333~92~102~c~90.667~95.333~88~92~84~92~c~81.333~97.333~79.333~104~78~112~c~78~116~78~120~78~
    124~c~80.667~140~90.667~144.667~108~138~c~h~122~44~m~127.333~49.333~133.333~50.667~140~48~c~144~
    41.333~142~35.333~134~30~c~116.667~18~100~10.667~84~8~c~78.667~8~76~10~76~14~c~h~160~36~m~
    158.667~41.333~161.333~45.333~168~48~c~173.333~48~178~45.333~182~40~c~190~30.667~200.667~20.667~
    214~10~c~215.333~8.667~214~7.333~210~6~c~190~11.333~173.333~21.333~160~36~c~h~152~82~m~126~82~l~
    124.667~76.667~125.333~72~128~68~c~152~68~l~153.333~73.333~153.333~78~152~82~c~h
  }},
  工 = {{256}{5DE5}{
    160~146~m~184~146~198.667~144.667~204~142~c~208~139.333~209.333~136.667~208~134~c~209.333~130~
    206.667~128~200~128~c~138~128~l~135.333~104~134.667~78.667~136~52~c~200~46.667~238.667~46~252~50~
    c~236~16.667~221.333~3.333~208~10~c~188~22~158~29.333~118~32~c~87.333~32~57.333~28.667~28~22~c~
    12~15.333~6~18.667~10~32~c~12.667~37.333~15.333~41.333~18~44~c~26~49.333~34~50.667~42~48~c~58~48~
    80.667~49.333~110~52~c~114~77.333~114~102.667~110~128~c~88.667~128~70~125.333~54~120~c~43.333~
    117.333~40~122~44~134~c~49.333~142~56.667~146.667~66~148~c~78~146.667~109.333~146~160~146~c~h
  }},
  业 = {{256}{4E1A}{
    102~154~m~110~154~113.333~147.333~112~134~c~112~46~l~132~46~l~132~146~l~133.333~155.333~139.333~
    158.667~150~156~c~156.667~153.333~159.333~146.667~158~136~c~156.667~126.667~156~96.667~156~46~c~
    196~44.667~228~43.333~252~42~c~242.667~23.333~232~12~220~8~c~214.667~6.667~208~7.333~200~10~c~
    178.667~19.333~150.667~24.667~116~26~c~74.667~27.333~42~22.667~18~12~c~11.333~10.667~8~12.667~8~
    18~c~9.333~34~18~42.667~34~44~c~88~46~l~88~132~l~86.667~140~87.333~146~90~150~c~92.667~154~
    96.667~155.333~102~154~c~h~42~128~m~47.333~129.333~51.333~128~54~124~c~62~101.333~72~80.667~84~
    62~c~82.667~58~80~56.667~76~58~c~52~72.667~38~90.667~34~112~c~32.667~120~35.333~125.333~42~128~c~
    h~204~122~m~214.667~114~216.667~105.333~210~96~c~198~80~182.667~68~164~60~c~161.333~58.667~
    159.333~59.333~158~62~c~174~80.667~186~100~194~120~c~195.333~122.667~198.667~123.333~204~122~c~h
  }},
  大 = {{256}{5927}{
    188~102~m~170.667~103.333~153.333~104~136~104~c~136~100~146~90~166~74~c~175.333~67.333~186~
    60.667~198~54~c~215.333~44.667~232.667~38.667~250~36~c~234~9.333~218.667~0~204~8~c~192~17.333~
    180~28.667~168~42~c~148~64.667~134.667~80~128~88~c~125.333~78.667~120~67.333~112~54~c~98.667~38~
    84.667~26.667~70~20~c~55.333~13.333~41.333~12~28~16~c~12~28~6.667~35.333~12~38~c~45.333~38~
    71.333~46~90~62~c~99.333~71.333~105.333~83.333~108~98~c~109.333~102~106~104~98~104~c~76.667~
    102.667~59.333~100.667~46~98~c~38~96.667~36~100~40~108~c~46.667~117.333~53.333~121.333~60~120~c~
    76~117.333~92~116.667~108~118~c~110.667~118~112~121.333~112~128~c~110.667~136~110~142.667~110~
    148~c~111.333~156~115.333~160~122~160~c~134~160~139.333~154~138~142~c~138~134~137.333~126~136~
    118~c~154~118~l~190~116.667~209.333~115.333~212~114~c~214.667~110~213.333~106.667~208~104~c~204~
    102.667~197.333~102~188~102~c~h
  }},
  学 = {{256}{5B66}{
    128~62~m~124~68.667~116.667~73.333~106~76~c~102~80~104~82.667~112~84~c~120~84~127.333~82~134~78~
    c~146~83.333~148~87.333~140~90~c~130.667~94~120.667~94~110~90~c~100.667~87.333~92~83.333~84~78~c~
    77.333~75.333~74~76.667~74~82~c~76.667~87.333~79.333~91.333~82~94~c~87.333~99.333~94~100.667~102~
    98~c~108.667~100.667~116~102.667~124~104~c~130.667~102.667~140~100.667~152~98~c~156~99.333~160~
    100~164~100~c~168~100~172.667~96~178~88~c~182~80~178.667~76~168~76~c~158.667~76~150.667~74.667~
    144~72~c~146.667~70.667~148.667~67.333~150~62~c~195.333~62~228.667~61.333~250~60~c~243.333~
    38.667~231.333~31.333~214~38~c~198~44.667~178~48~154~48~c~156.667~17.333~140~2~104~2~c~86.667~
    4.667~72~11.333~60~22~c~60~23.333~60.667~24~62~24~c~71.333~21.333~80~19.333~88~18~c~116~18~
    129.333~28~128~48~c~82.667~46.667~47.333~43.333~22~38~c~11.333~34~8~38.667~12~52~c~16~58.667~
    21.333~62.667~28~64~c~30.667~64~33.333~63.333~36~62~c~68~60.667~98.667~60.667~128~62~c~h~66~156~
    m~71.333~157.333~75.333~155.333~78~150~c~80.667~143.333~83.333~134.667~86~124~c~104.667~122.667~
    127.333~122.667~154~124~c~159.333~134.667~163.333~146~166~158~c~168.667~164.667~173.333~166~180~
    162~c~189.333~158~192~152.667~188~146~c~182.667~136.667~175.333~128.667~166~122~c~178~122~188~
    122.667~196~124~c~200~125.333~204.667~126.667~210~128~c~219.333~128~224.667~125.333~226~120~c~
    227.333~110.667~225.333~100~220~88~c~214.667~80~210.667~78.667~208~84~c~206.667~90.667~206~98~
    206~106~c~206~108.667~204~110~200~110~c~174.667~111.333~149.333~112~124~112~c~97.333~112~76.667~
    111.333~62~110~c~52.667~108.667~47.333~100.667~46~86~c~42~75.333~38~74~34~82~c~32.667~88.667~
    31.333~94.667~30~100~c~28.667~110.667~29.333~117.333~32~120~c~37.333~125.333~42~127.333~46~126~c~
    54~123.333~64~122~76~122~c~66.667~130~60~136.667~56~142~c~53.333~147.333~56.667~152~66~156~c~h~
    116~164~m~125.333~166.667~130.667~162.667~132~152~c~132~145.333~132~138.667~132~132~c~130.667~
    130.667~130~129.333~130~128~c~119.333~132~112~140~108~152~c~108~158.667~110.667~162.667~116~164~
    c~h
  }},
  计 = {{256}{8BA1}{
    116~114~m~121.333~111.333~134~110.667~154~112~c~155.333~128~154.667~141.333~152~152~c~153.333~
    158.667~158~162~166~162~c~176.667~159.333~181.333~152~180~140~c~178.667~130.667~178~121.333~178~
    112~c~226~112~250.667~110.667~252~108~c~249.333~98.667~244.667~91.333~238~86~c~232.667~80.667~
    226~80.667~218~86~c~208.667~90~195.333~93.333~178~96~c~178~12~l~176.667~6.667~173.333~3.333~168~
    2~c~158.667~0.667~153.333~4~152~12~c~153.333~32~154~60~154~96~c~132.667~96~115.333~92.667~102~86~
    c~99.333~84.667~96.667~86~94~90~c~96.667~104.667~104~112.667~116~114~c~h~52~134~m~46.667~138~
    44.667~142.667~46~148~c~50~156~57.333~157.333~68~152~c~77.333~144~87.333~135.333~98~126~c~99.333~
    123.333~97.333~122~92~122~c~78.667~122~65.333~126~52~134~c~h~24~108~m~29.333~104~38~102.667~50~
    104~c~55.333~106.667~60.667~108.667~66~110~c~76.667~108.667~81.333~102.667~80~92~c~74.667~77.333~
    72.667~61.333~74~44~c~74~38.667~78.667~38.667~88~44~c~94.667~48~101.333~52~108~56~c~113.333~
    58.667~115.333~58~114~54~c~108.667~42~98~29.333~82~16~c~68.667~8~58.667~6~52~10~c~46.667~14~
    44.667~18.667~46~24~c~47.333~28~49.333~32.667~52~38~c~56~52.667~57.333~68.667~56~86~c~56~88.667~
    54~90~50~90~c~35.333~90~24~88~16~84~c~9.333~81.333~6~83.333~6~90~c~8.667~99.333~14.667~105.333~
    24~108~c~h
  }},
  算 = {{256}{7B97}{
    170~86~m~139.333~87.333~110~87.333~82~86~c~80.667~80.667~84~78.667~92~80~c~114.667~78.667~138~
    78.667~162~80~c~167.333~80~170~82~170~86~c~h~82~100~m~82~94~l~110~92.667~139.333~92.667~170~94~c~
    170~100~l~139.333~101.333~110~101.333~82~100~c~h~142~62~m~142~70~l~114~70~l~114~62~l~h~170~164~m~
    175.333~162.667~178~159.333~178~154~c~195.333~148.667~208.667~144~218~140~c~230~136~236~133.333~
    236~132~c~236~126.667~233.333~124.667~228~126~c~218.667~127.333~210~129.333~202~132~c~184.667~
    138.667~176~140~176~136~c~173.333~133.333~171.333~130.667~170~128~c~167.333~128~165.333~128~164~
    128~c~161.333~130.667~159.333~134~158~138~c~150~136~l~142~133.333~134~130.667~126~128~c~123.333~
    126.667~122~127.333~122~130~c~123.333~132.667~126~134.667~130~136~c~140.667~142.667~149.333~150~
    156~158~c~160~163.333~164.667~165.333~170~164~c~h~74~158~m~79.333~163.333~84.667~164~90~160~c~
    91.333~158.667~92.667~156.667~94~154~c~98~151.333~102~148.667~106~146~c~120.667~140.667~126.667~
    137.333~124~136~c~122.667~134.667~120.667~133.333~118~132~c~100.667~137.333~92~138.667~92~136~c~
    90.667~132~87.333~129.333~82~128~c~74~130.667~70.667~135.333~72~142~c~65.333~138~59.333~134.667~
    54~132~c~46~129.333~37.333~126~28~122~c~21.333~119.333~14.667~124~8~136~c~8~138.667~16.667~
    140.667~34~142~c~42~144.667~50.667~147.333~60~150~c~66.667~154~71.333~156.667~74~158~c~h~94~70~m~
    82~70~l~78~68.667~74.667~67.333~72~66~c~65.333~64.667~62~66~62~70~c~60.667~84.667~59.333~100~58~
    116~c~55.333~122.667~57.333~126.667~64~128~c~70.667~126.667~76~125.333~80~124~c~109.333~124~
    138.667~124~168~124~c~170.667~125.333~173.333~126.667~176~128~c~180~129.333~184~128.667~188~126~
    c~192~122~193.333~118.667~192~116~c~190.667~101.333~189.333~86~188~70~c~188~67.333~184.667~66~
    178~66~c~175.333~67.333~171.333~68.667~166~70~c~166~62~l~188.667~60.667~208~60~224~60~c~238.667~
    60~246~58.667~246~56~c~247.333~52~242~44.667~230~34~c~227.333~30~222~30~214~34~c~196.667~39.333~
    180.667~42.667~166~44~c~166~10~l~164.667~6~160.667~2.667~154~0~c~146~0~142~2~142~6~c~142~46~l~
    112~46~l~109.333~32.667~100.667~20.667~86~10~c~72.667~3.333~60.667~1.333~50~4~c~44.667~5.333~
    40.667~8~38~12~c~38~14.667~38.667~16~40~16~c~48~18.667~56~20.667~64~22~c~77.333~28.667~86~37.333~
    90~48~c~75.333~49.333~58.667~48~40~44~c~32~41.333~24~39.333~16~38~c~8~36.667~8~42.667~16~56~c~20~
    61.333~25.333~63.333~32~62~c~40~59.333~60.667~59.333~94~62~c~h~170~108~m~171.333~110.667~168.667~
    112.667~162~114~c~138~115.333~114~115.333~90~114~c~84.667~114~82~112~82~108~c~111.333~106.667~
    140.667~106.667~170~108~c~h
  }},
  机 = {{256}{673A}{
    134~148~m~140.667~142.667~154.667~141.333~176~144~c~182.667~149.333~189.333~149.333~196~144~c~
    201.333~138.667~202~134~198~130~c~196.667~127.333~194~120.667~190~110~c~188.667~103.333~188~
    93.333~188~80~c~194.667~46.667~216~36~252~48~c~242.667~20~230.667~7.333~216~10~c~188~19.333~172~
    38.667~168~68~c~169.333~92~171.333~109.333~174~120~c~175.333~125.333~170.667~128.667~160~130~c~
    152~128.667~147.333~126~146~122~c~146~92~l~147.333~62.667~140.667~40.667~126~26~c~118~20.667~
    111.333~18.667~106~20~c~100.667~22.667~96~26~92~30~c~90.667~31.333~90.667~32.667~92~34~c~110.667~
    40.667~122~53.333~126~72~c~130~96~129.333~117.333~124~136~c~124~142.667~127.333~146.667~134~148~
    c~h~58~156~m~58~162.667~62~165.333~70~164~c~79.333~162.667~84~158~84~150~c~82.667~143.333~82~
    135.333~82~126~c~90~126~98.667~125.333~108~124~c~117.333~120~118~115.333~110~110~c~102~110~
    92.667~110~82~110~c~82~100~l~88.667~92~96.667~84~106~76~c~108.667~72~108~69.333~104~68~c~98.667~
    68~91.333~69.333~82~72~c~82~18~l~83.333~7.333~78.667~1.333~68~0~c~65.333~0~63.333~1.333~62~4~c~
    59.333~8~58~13.333~58~20~c~58~66~l~58~68.667~56.667~68.667~54~66~c~50~62~45.333~56.667~40~50~c~
    32~42~22.667~40.667~12~46~c~8~48.667~7.333~51.333~10~54~c~14~58~18~61.333~22~64~c~31.333~70.667~
    40~78~48~86~c~54.667~95.333~58.667~103.333~60~110~c~49.333~110~39.333~108~30~104~c~22~104~20~
    108.667~24~118~c~28~124.667~32.667~128~38~128~c~44.667~126.667~52~126~60~126~c~60~132.667~59.333~
    142.667~58~156~c~h
  }},
  科 = {{256}{79D1}{
    70~122~m~70~138~l~50~136.667~37.333~138.667~32~144~c~28~146.667~28.667~148.667~34~150~c~40.667~
    148.667~47.333~148~54~148~c~62~149.333~69.333~150.667~76~152~c~84~154.667~92~157.333~100~160~c~
    102.667~160~105.333~159.333~108~158~c~113.333~152.667~114.667~148.667~112~146~c~104~143.333~
    97.333~142~92~142~c~92~124~l~116~122~l~118.667~120.667~120~119.333~120~118~c~121.333~114~119.333~
    112~114~112~c~92~112~l~92~96~l~108~86~l~114.667~79.333~116~74.667~112~72~c~92~80~l~92~14~l~
    90.667~8.667~86~5.333~78~4~c~71.333~2.667~68~5.333~68~12~c~69.333~25.333~70~48~70~80~c~60.667~
    69.333~51.333~59.333~42~50~c~35.333~44.667~28~41.333~20~40~c~12~38.667~6~41.333~2~48~c~11.333~
    53.333~20~58.667~28~64~c~48~78.667~62~93.333~70~108~c~54~106.667~42~105.333~34~104~c~23.333~
    101.333~19.333~104~22~112~c~24.667~117.333~28~120.667~32~122~c~36~124.667~41.333~124.667~48~122~
    c~53.333~120.667~60.667~120.667~70~122~c~h~176~78~m~177.333~112.667~177.333~135.333~176~146~c~
    173.333~155.333~174.667~160.667~180~162~c~182.667~163.333~186.667~162.667~192~160~c~197.333~
    157.333~200~153.333~200~148~c~197.333~125.333~196.667~102~198~78~c~228.667~79.333~246.667~79.333~
    252~78~c~250.667~72.667~246~66~238~58~c~234~54~229.333~54~224~58~c~220~59.333~212~60.667~200~62~
    c~198.667~43.333~198.667~27.333~200~14~c~200~10~195.333~6.667~186~4~c~179.333~4~176~6~176~10~c~
    177.333~27.333~177.333~44.667~176~62~c~154.667~62~136.667~60~122~56~c~116.667~54.667~114~56~114~
    60~c~119.333~73.333~125.333~79.333~132~78~c~144~76.667~158.667~76.667~176~78~c~h~134~140~m~
    136.667~144~140.667~144.667~146~142~c~151.333~139.333~156.667~136~162~132~c~170~126~l~174~
    123.333~174~121.333~170~120~c~160.667~120~151.333~121.333~142~124~c~132.667~128~130~133.333~134~
    140~c~h~124~110~m~128~111.333~134~110~142~106~c~148.667~103.333~156~101.333~164~100~c~165.333~96~
    160~93.333~148~92~c~144~92~140~92~136~92~c~125.333~93.333~119.333~96~118~100~c~118~105.333~120~
    108.667~124~110~c~h
  }},
  与 = {{256}{4E0E}{
    72~162~m~76~166~81.333~165.333~88~160~c~92~154.667~93.333~148~92~140~c~164~140~l~200~137.333~228~
    136~248~136~c~249.333~132~246.667~126.667~240~120~c~230.667~110.667~221.333~108~212~112~c~
    185.333~120~144.667~123.333~90~122~c~86~115.333~85.333~110~88~106~c~96~98~126~96.667~178~102~c~
    186~103.333~192~104~196~104~c~198.667~104~202~103.333~206~102~c~211.333~99.333~215.333~94~218~86~
    c~219.333~78~218~66.667~214~52~c~210~38.667~206.667~29.333~204~24~c~196~12~186.667~5.333~176~4~c~
    169.333~2.667~161.333~4~152~8~c~140~13.333~130.667~20~124~28~c~124~30.667~124.667~32~126~32~c~
    131.333~28~138.667~25.333~148~24~c~166.667~21.333~179.333~28.667~186~46~c~188.667~54~190~61.333~
    190~68~c~191.333~76~188.667~81.333~182~84~c~170~85.333~140.667~85.333~94~84~c~86~82.667~78.667~
    80.667~72~78~c~68~76.667~64~78~60~82~c~54.667~88.667~52.667~94~54~98~c~55.333~102~56.667~105.333~
    58~108~c~62~116~64~124.667~64~134~c~64~152~l~65.333~157.333~68~160.667~72~162~c~h~38~66~m~56.667~
    63.333~96.667~62.667~158~64~c~164.667~61.333~167.333~58.667~166~56~c~166~50.667~162.667~48~156~
    48~c~110.667~49.333~70~48.667~34~46~c~28.667~46~22~44.667~14~42~c~7.333~40.667~4.667~43.333~6~50~
    c~8.667~55.333~12.667~60~18~64~c~23.333~68~30~68.667~38~66~c~h
  }},
  技 = {{256}{6280}{
    180~58~m~197.333~48.667~212.667~42.667~226~40~c~239.333~37.333~247.333~35.333~250~34~c~248.667~
    30~244~24~236~16~c~224~6.667~212.667~7.333~202~18~c~195.333~26~184.667~34.667~170~44~c~158~36~
    146.667~30~136~26~c~124~19.333~113.333~16.667~104~18~c~94.667~22~89.333~26.667~88~32~c~84~24~
    78.667~18~72~14~c~60~7.333~47.333~6~34~10~c~19.333~16.667~11.333~24~10~32~c~8.667~36~10~36.667~
    14~34~c~24.667~28.667~36~26.667~48~28~c~58.667~29.333~64.667~33.333~66~40~c~66~76~l~58~73.333~
    48.667~70.667~38~68~c~31.333~66.667~27.333~68.667~26~74~c~26~80.667~28.667~84.667~34~86~c~46~
    87.333~56.667~88.667~66~90~c~66~114~l~52.667~115.333~42.667~114~36~110~c~29.333~107.333~26~
    109.333~26~116~c~30~125.333~35.333~130.667~42~132~c~47.333~128~55.333~126~66~126~c~66~139.333~
    65.333~149.333~64~156~c~66.667~161.333~70~164~74~164~c~83.333~164~88.667~158.667~90~148~c~87.333~
    141.333~86.667~134~88~126~c~100~126~l~102.667~126~105.333~124.667~108~122~c~109.333~118~106.667~
    115.333~100~114~c~88~114~l~88~92~l~93.333~93.333~99.333~94~106~94~c~110~92.667~111.333~90.667~
    110~88~c~110~85.333~102.667~82.667~88~80~c~88~34~l~89.333~35.333~97.333~36.667~112~38~c~128~
    40.667~142.667~46~156~54~c~148~60.667~138~66~126~70~c~116.667~71.333~114.667~75.333~120~82~c~
    122.667~86~128.667~86.667~138~84~c~147.333~78.667~156.667~72.667~166~66~c~179.333~80.667~182~
    89.333~174~92~c~166~94.667~156.667~96~146~96~c~139.333~94.667~133.333~92.667~128~90~c~124~90~122~
    92~122~96~c~123.333~98.667~126~101.333~130~104~c~134~106.667~140~107.333~148~106~c~148~118~l~
    138.667~119.333~128.667~118~118~114~c~112.667~112.667~110.667~114.667~112~120~c~114.667~126.667~
    119.333~130.667~126~132~c~130~130.667~136.667~130~146~130~c~146~152~l~146~156~148~159.333~152~
    162~c~162.667~163.333~168.667~159.333~170~150~c~170~130~l~208~130~l~213.333~128.667~216~126~216~
    122~c~214.667~118~210.667~116.667~204~118~c~170~118~l~170~106~l~176.667~107.333~183.333~106~190~
    102~c~195.333~98~197.333~92~196~84~c~193.333~76~188~67.333~180~58~c~h
  }},
  术 = {{256}{672F}{
    124~160~m~130.667~158.667~134~154.667~134~148~c~132.667~141.333~132~134.667~132~128~c~141.333~
    128~159.333~127.333~186~126~c~200.667~124.667~206.667~121.333~204~116~c~201.333~112~196~110~188~
    110~c~134~110~l~182~78~220~58.667~248~52~c~230.667~28~214.667~21.333~200~32~c~176~53.333~153.333~
    73.333~132~92~c~132~16~l~133.333~6.667~128.667~2~118~2~c~111.333~2~107.333~6~106~14~c~107.333~
    28.667~108~52.667~108~86~c~98.667~74~86.667~62~72~50~c~56~38~41.333~31.333~28~30~c~21.333~28.667~
    14.667~31.333~8~38~c~4~40.667~4~44~8~48~c~17.333~52~27.333~55.333~38~58~c~46~62~54.667~66.667~64~
    72~c~74.667~78.667~88~92~104~112~c~76~110.667~54.667~107.333~40~102~c~33.333~99.333~31.333~
    102.667~34~112~c~39.333~122.667~45.333~128.667~52~130~c~54.667~130~58~128.667~62~126~c~75.333~
    127.333~90.667~128~108~128~c~108~140~107.333~149.333~106~156~c~108.667~162.667~114.667~164~124~
    160~c~h~182~154~m~190~148.667~191.333~144~186~140~c~176.667~136~168~134.667~160~136~c~156~
    137.333~156~140~160~144~c~170.667~156~178~159.333~182~154~c~h
  }},
  院 = {{256}{9662}{
    46~54~m~60.667~58~70~64~74~72~c~75.333~78.667~70~84.667~58~90~c~51.333~92.667~47.333~92.667~46~
    90~c~h~46~130~m~46~102~l~55.333~104.667~62~111.333~66~122~c~67.333~128.667~64~132~56~132~c~
    53.333~132~50~131.333~46~130~c~h~86~136~m~87.333~130.667~85.333~124.667~80~118~c~76~112.667~
    71.333~107.333~66~102~c~71.333~99.333~76.667~96~82~92~c~87.333~88~90~83.333~90~78~c~90~68.667~
    85.333~60.667~76~54~c~65.333~46~55.333~42~46~42~c~46~24~l~47.333~13.333~43.333~6.667~34~4~c~
    27.333~4~24~6.667~24~12~c~26.667~37.333~28~75.333~28~126~c~21.333~123.333~16~123.333~12~126~c~
    9.333~126~8~128~8~132~c~10.667~141.333~17.333~146.667~28~148~c~40~142.667~55.333~142.667~74~148~
    c~79.333~146.667~83.333~142.667~86~136~c~h~200~78~m~192~76.667~182.667~76~172~76~c~172~52~l~172~
    45.333~176~40~184~36~c~198.667~29.333~214~29.333~230~36~c~244.667~41.333~252~43.333~252~42~c~
    250.667~27.333~243.333~16~230~8~c~214~2.667~197.333~4.667~180~14~c~165.333~24.667~157.333~36~156~
    48~c~156~76~l~142~76~l~142~62~l~142~47.333~136.667~34.667~126~24~c~116.667~13.333~104.667~7.333~
    90~6~c~79.333~6~72~10~68~18~c~84~19.333~98.667~24.667~112~34~c~121.333~42~126.667~50.667~128~60~
    c~128~74~l~121.333~74~114.667~72.667~108~70~c~104~70~102~72.667~102~78~c~103.333~86~107.333~
    90.667~114~92~c~136.667~88~158.667~88~180~92~c~197.333~92~206~89.333~206~84~c~204.667~81.333~
    202.667~79.333~200~78~c~h~166~140~m~192.667~138.667~208.667~140.667~214~146~c~218~146~222~144~
    226~140~c~228.667~136~229.333~130.667~228~124~c~226.667~118.667~226~112.667~226~106~c~226~
    100.667~224.667~97.333~222~96~c~216.667~94.667~214~97.333~214~104~c~215.333~120~209.333~128~196~
    128~c~112~128~l~106.667~126.667~104~123.333~104~118~c~102.667~111.333~102~104~102~96~c~98~90.667~
    94.667~90.667~92~96~c~92~108~91.333~117.333~90~124~c~90~129.333~91.333~134.667~94~140~c~96.667~
    142.667~100~144~104~144~c~110.667~140~122.667~138.667~140~140~c~140~150~l~141.333~156.667~
    144.667~160.667~150~162~c~156.667~162~161.333~160.667~164~158~c~166.667~152.667~167.333~146.667~
    166~140~c~h~176~104~m~162.667~104~149.333~103.333~136~102~c~128~99.333~123.333~100.667~122~106~c~
    122~111.333~125.333~114.667~132~116~c~141.333~114.667~152~114.667~164~116~c~181.333~114.667~190~
    112~190~108~c~188.667~104~184~102.667~176~104~c~h
  }},
  0 = {{128}{0030}{
    64~169~m~54.667~169~46.833~161.833~40.5~147.5~c~34.167~133.167~31~114~31~90~c~31~64.667~34.167~
    45~40.5~31~c~46.833~17~54.667~10~64~10~c~74~10~81.833~17~87.5~31~c~93.167~45~96~64.667~96~90~c~
    96~114~93.333~133.167~88~147.5~c~82.667~161.833~74.667~169~64~169~c~h~64~2~m~49.333~2~37~9.667~
    27~25~c~17~40.333~12~62~12~90~c~12~116~16.833~137~26.5~153~c~36.167~169~48.667~177~64~177~c~
    78.667~177~90.833~169.333~100.5~154~c~110.167~138.667~115~117.333~115~90~c~115~62.667~110.167~
    41.167~100.5~25.5~c~90.833~9.833~78.667~2~64~2~c~h
  }},
  1 = {{128}{0031}{
    73~178~m~73~26~l~73~20.667~74.667~16.667~78~14~c~81.333~11.333~86~10~92~10~c~102~10~l~102~4~l~29~
    4~l~29~10~l~38~10~l~44.667~10~49.5~11.333~52.5~14~c~55.5~16.667~57~20.667~57~26~c~57~147~l~57~
    149.667~56.167~151.833~54.5~153.5~c~52.833~155.167~50.333~156~47~156~c~29~156~l~29~162~l~38~162~
    l~46~162~52.5~163.333~57.5~166~c~62.5~168.667~66.333~172.667~69~178~c~h
  }},
  2 = {{128}{0032}{
    93~133~m~93~145~90.333~154.167~85~160.5~c~79.667~166.833~71.667~170~61~170~c~53~170~46.167~
    167.833~40.5~163.5~c~34.833~159.167~32~153.667~32~147~c~32~143~33.167~139.667~35.5~137~c~37.833~
    134.333~39~131.667~39~129~c~39~125.667~38.167~123.167~36.5~121.5~c~34.833~119.833~32.333~119~29~
    119~c~25~119~21.833~120.167~19.5~122.5~c~17.167~124.833~16~128.667~16~134~c~16~148~21~158.667~31~
    166~c~41~173.333~51.667~177~63~177~c~79~177~90.833~173~98.5~165~c~106.167~157~110~147~110~135~c~
    110~127~108.167~119~104.5~111~c~100.833~103~95~95.333~87~88~c~67.667~69.333~52.833~54.167~42.5~
    42.5~c~32.167~30.833~26~23~24~19~c~83~19~l~89~19~94~21.333~98~26~c~102~30.667~104.667~37.667~106~
    47~c~112~47~l~106~4~l~13~4~l~13~17~l~16.333~23~21.833~30.667~29.5~40~c~37.167~49.333~47.333~
    60.333~60~73~c~71.333~84.333~79.667~95~85~105~c~90.333~115~93~124.333~93~133~c~h
  }},
  3 = {{128}{0033}{
    112~50~m~112~37.333~107.333~26.167~98~16.5~c~88.667~6.833~75.667~2~59~2~c~47~2~36.667~5.333~28~
    12~c~19.333~18.667~15~26.333~15~35~c~15~39~16.333~42.5~19~45.5~c~21.667~48.5~24.333~50~27~50~c~
    31~50~33.833~48.5~35.5~45.5~c~37.167~42.5~38~40~38~38~c~38~34.667~37.333~31.833~36~29.5~c~34.667~
    27.167~34~25~34~23~c~34~19~36.5~15.667~41.5~13~c~46.5~10.333~52~9~58~9~c~70~9~79~12.5~85~19.5~c~
    91~26.5~94~37.333~94~52~c~94~64~90.833~73.667~84.5~81~c~78.167~88.333~66.333~92~49~92~c~49~99~l~
    62.333~99~72.167~102.167~78.5~108.5~c~84.833~114.833~88~123.667~88~135~c~88~144.333~85.5~152.5~
    80.5~159.5~c~75.5~166.5~67.667~170~57~170~c~52.333~170~47.333~168.833~42~166.5~c~36.667~164.167~
    34~160.333~34~155~c~34~149.667~34.667~146.333~36~145~c~37.333~143.667~38~142~38~140~c~38~136.667~
    37.333~134~36~132~c~34.667~130~32.333~129~29~129~c~26.333~129~23.833~130~21.5~132~c~19.167~134~
    18~137.667~18~143~c~18~153~22.333~161.167~31~167.5~c~39.667~173.833~49.667~177~61~177~c~74.333~
    177~85~172.833~93~164.5~c~101~156.167~105~147.333~105~138~c~105~128~102.5~119.5~97.5~112.5~c~
    92.5~105.5~84.667~100.333~74~97~c~88.667~91.667~98.667~84.667~104~76~c~109.333~67.333~112~58.667~
    112~50~c~h
  }},
  4 = {{128}{0034}{
    92~23~m~92~18.333~93.333~15~96~13~c~98.667~11~102.333~10~107~10~c~116~10~l~116~4~l~50~4~l~50~10~
    l~61~10~l~66.333~10~70.167~11~72.5~13~c~74.833~15~76~18.333~76~23~c~76~56~l~9~56~l~9~61~l~82~177~
    l~92~177~l~92~62~l~119~62~l~119~56~l~92~56~l~h~75~152~m~18~62~l~76~62~l~76~152~l~h
  }},
  5 = {{128}{0035}{
    69~114~m~81.667~114~92~109.167~100~99.5~c~108~89.833~112~77~112~61~c~112~43~107.833~28.667~99.5~
    18~c~91.167~7.333~78.333~2~61~2~c~49~2~38.333~5.5~29~12.5~c~19.667~19.5~15~28~15~38~c~15~42~
    16.167~45.5~18.5~48.5~c~20.833~51.5~24~53~28~53~c~32~53~34.667~51.667~36~49~c~37.333~46.333~38~
    44~38~42~c~38~38~37~34.833~35~32.5~c~33~30.167~32~27.667~32~25~c~32~19.667~35.167~15.667~41.5~13~
    c~47.833~10.333~54.667~9~62~9~c~72.667~9~80.833~13.333~86.5~22~c~92.167~30.667~95~43~95~59~c~95~
    72.333~92.5~83.167~87.5~91.5~c~82.5~99.833~75~104~65~104~c~57.667~104~51.333~102.667~46~100~c~
    40.667~97.333~35.667~91.667~31~83~c~22~84~l~27~175~l~109~175~l~106~160~l~34~160~l~30~94~l~36.667~
    103.333~43.167~109~49.5~111~c~55.833~113~62.333~114~69~114~c~h
  }},
  6 = {{128}{0036}{
    31~72~m~31~52~34.5~36.5~41.5~25.5~c~48.5~14.5~57~9~67~9~c~77~9~84.667~12.667~90~20~c~95.333~
    27.333~98~41~98~61~c~98~74.333~95.167~84.667~89.5~92~c~83.833~99.333~77~103~69~103~c~61.667~103~
    54.833~100.833~48.5~96.5~c~42.167~92.167~36.333~84~31~72~c~h~70~113~m~86~113~97.5~107.667~104.5~
    97~c~111.5~86.333~115~74.333~115~61~c~115~41~110.167~26.167~100.5~16.5~c~90.833~6.833~79.667~2~
    67~2~c~49~2~35.333~8.833~26~22.5~c~16.667~36.167~12~56~12~82~c~12~112.667~17.667~136.167~29~
    152.5~c~40.333~168.833~55.667~177~75~177~c~84.333~177~91.833~174.333~97.5~169~c~103.167~163.667~
    106~159~106~155~c~106~151~105.167~148~103.5~146~c~101.833~144~99~143~95~143~c~91.667~143~89.167~
    143.833~87.5~145.5~c~85.833~147.167~85~149.667~85~153~c~85~154.333~85.167~155.667~85.5~157~c~
    85.833~158.333~86~159.667~86~161~c~86~163.667~85~165.833~83~167.5~c~81~169.167~77.333~170~72~170~
    c~60.667~170~51~164.833~43~154.5~c~35~144.167~31~121.667~31~87~c~35~95.667~40.5~102.167~47.5~
    106.5~c~54.5~110.833~62~113~70~113~c~h
  }},
  7 = {{128}{0037}{
    113~168~m~99~145.333~87.833~123.167~79.5~101.5~c~71.167~79.833~67~61~67~45~c~67~42.333~67.167~
    38.5~67.5~33.5~c~67.833~28.5~68~22.667~68~16~c~68~10.667~67.167~7~65.5~5~c~63.833~3~61~2~57~2~c~
    53.667~2~50.833~3.167~48.5~5.5~c~46.167~7.833~45~12~45~18~c~45~30.667~47.833~46.333~53.5~65~c~
    59.167~83.667~74.333~115.333~99~160~c~49~160~l~41.667~160~35.833~157.667~31.5~153~c~27.167~
    148.333~24~141.333~22~132~c~16~133~l~23~175~l~113~175~l~h
  }},
  8 = {{128}{0038}{
    25~45~m~25~34.333~28.5~25.667~35.5~19~c~42.5~12.333~51.333~9~62~9~c~74.667~9~83.833~12.333~89.5~
    19~c~95.167~25.667~98~34~98~44~c~98~52.667~94~61~86~69~c~78~77~66~84.333~50~91~c~42~85.667~
    35.833~79~31.5~71~c~27.167~63~25~54.333~25~45~c~h~113~47~m~113~34.333~108.333~23.667~99~15~c~
    89.667~6.333~77.333~2~62~2~c~48~2~36~6.333~26~15~c~16~23.667~11~33.667~11~45~c~11~56.333~13.833~
    66~19.5~74~c~25.167~82~33.333~89~44~95~c~34.667~99.667~27.5~105.5~22.5~112.5~c~17.5~119.5~15~
    127.333~15~136~c~15~147.333~19.333~157~28~165~c~36.667~173~48.667~177~64~177~c~78~177~89.333~173~
    98~165~c~106.667~157~111~147.333~111~136~c~111~128~108.5~120.5~103.5~113.5~c~98.5~106.5~90.667~
    100.333~80~95~c~91.333~88.333~99.667~81~105~73~c~110.333~65~113~56.333~113~47~c~h~97~135~m~97~
    144.333~94.333~152.5~89~159.5~c~83.667~166.5~75.333~170~64~170~c~51.333~170~42.333~166.667~37~
    160~c~31.667~153.333~29~146.333~29~139~c~29~131.667~32.833~124.5~40.5~117.5~c~48.167~110.5~59~
    104.333~73~99~c~81~103~87~108~91~114~c~95~120~97~127~97~135~c~h
  }},
  9 = {{128}{0039}{
    28~122~m~28~107.333~30.833~96.167~36.5~88.5~c~42.167~80.833~49.333~77~58~77~c~68~77~76.667~
    81.667~84~91~c~91.333~100.333~95~109~95~117~c~95~133~92.333~145.833~87~155.5~c~81.667~165.167~73~
    170~61~170~c~49.667~170~41.333~165.5~36~156.5~c~30.667~147.5~28~136~28~122~c~h~55~68~m~41.667~68~
    31~72.167~23~80.5~c~15~88.833~11~102.333~11~121~c~11~137~15.333~150.333~24~161~c~32.667~171.667~
    45~177~61~177~c~77.667~177~90.667~170.333~100~157~c~109.333~143.667~114~124.333~114~99~c~114~71~
    108.5~47.833~97.5~29.5~c~86.5~11.167~71.333~2~52~2~c~43.333~2~35.833~4~29.5~8~c~23.167~12~20~
    17.333~20~24~c~20~26.667~20.833~29.333~22.5~32~c~24.167~34.667~27~36~31~36~c~35~36~37.667~34.5~
    39~31.5~c~40.333~28.5~41~25~41~21~c~41~18.333~41.333~16.167~42~14.5~c~42.667~12.833~43.333~
    11.667~44~11~c~44.667~10.333~45.833~9.833~47.5~9.5~c~49.167~9.167~51~9~53~9~c~65~9~74.667~15.667~
    82~29~c~89.333~42.333~93.667~64.667~95~96~c~91.667~88~86.667~81.333~80~76~c~73.333~70.667~65~68~
    55~68~c~h
  }},
  年 = {{256}{5E74}{
    114~96~m~99.333~97.333~87.333~96~78~92~c~75.333~89.333~74~84~74~76~c~114~76~l~h~86~158~m~91.333~
    163.333~96~166~100~166~c~109.333~164.667~112.667~160~110~152~c~108.667~149.333~105.333~146~100~
    142~c~200~142~l~206.667~140.667~209.333~137.333~208~132~c~206.667~128~202~126~194~126~c~136~126~
    l~137.333~123.333~138~118~138~110~c~186~110~l~198~110~203.333~107.333~202~102~c~204.667~96.667~
    200.667~94.667~190~96~c~138~96~l~138~76~l~179.333~76~216.667~75.333~250~74~c~251.333~71.333~
    248.667~65.333~242~56~c~235.333~46.667~226~44~214~48~c~195.333~53.333~170~57.333~138~60~c~138~12~
    l~139.333~4~135.333~0~126~0~c~118~0~114~6~114~18~c~114~62~l~67.333~60.667~35.333~56~18~48~c~
    11.333~46.667~8.667~50~10~58~c~12.667~67.333~17.333~72.667~24~74~c~33.333~72.667~42~72.667~50~74~
    c~54~74~54.667~82~52~98~c~52~104.667~56~109.333~64~112~c~65.333~113.333~68~113.333~72~112~c~
    78.667~109.333~92.667~108.667~114~110~c~114~126~l~76~126~l~66.667~120.667~54.667~116.667~40~114~
    c~28~114~24.667~117.333~30~124~c~43.333~126.667~62~138~86~158~c~h
  }},
  春 = {{256}{6625}{
    190~144~m~195.333~144~198.667~142.667~200~140~c~198.667~134.667~196.667~132.667~194~134~c~
    176.667~135.333~156.667~135.333~134~134~c~131.333~131.333~130~128.667~130~126~c~152.667~126~
    172.667~125.333~190~124~c~192.667~124~193.333~122~192~118~c~190.667~118~189.333~117.333~188~116~
    c~165.333~114.667~144.667~114~126~114~c~123.333~111.333~122.667~109.333~124~108~c~156~106.667~
    183.333~106~206~106~c~210~104.667~212~102~212~98~c~210.667~94~208~92~204~92~c~196~93.333~188.667~
    94~182~94~c~175.333~95.333~168.667~95.333~162~94~c~196.667~72.667~226.667~60.667~252~58~c~
    238.667~35.333~226~27.333~214~34~c~203.333~40.667~191.333~50~178~62~c~178~48.667~178.667~32.667~
    180~14~c~180~8.667~177.333~4.667~172~2~c~168~0.667~163.333~1.333~158~4~c~158~6.667~157.333~9.333~
    156~12~c~133.333~13.333~114.667~12~100~8~c~94.667~4~90~2~86~2~c~82~2~79.333~4.667~78~10~c~76.667~
    23.333~76~36.667~76~50~c~76~56.667~74.667~60~72~60~c~57.333~52~42.667~46~28~42~c~22.667~40.667~
    18.667~41.333~16~44~c~10.667~49.333~8~53.333~8~56~c~10.667~57.333~18.667~60~32~64~c~53.333~
    70.667~71.333~80~86~92~c~70~90.667~57.333~88.667~48~86~c~44~87.333~42~88.667~42~90~c~43.333~98~
    47.333~102.667~54~104~c~78~104~l~82~104~86.667~104.667~92~106~c~96~108.667~98.667~112~100~116~c~
    92~116~80.667~114.667~66~112~c~63.333~112~60.667~112~58~112~c~55.333~113.333~54~115.333~54~118~c~
    55.333~120.667~58~122.667~62~124~c~68.667~124~75.333~124~82~124~c~90~124~96.667~124.667~102~126~
    c~106~134~l~70~134~l~64.667~132.667~59.333~131.333~54~130~c~48.667~128.667~46.667~131.333~48~138~
    c~50.667~142~54~144.667~58~146~c~62~146~66.667~145.333~72~144~c~108~144~l~109.333~149.333~
    110.667~154~112~158~c~113.333~162~120~161.333~132~156~c~133.333~153.333~134.667~150~136~146~c~
    154.667~144.667~172.667~144~190~144~c~h~90~74~m~104.667~72.667~120.667~72.667~138~74~c~140.667~
    74~143.333~73.333~146~72~c~148.667~72~154.667~71.333~164~70~c~156~76.667~147.333~84.667~138~94~c~
    132.667~95.333~125.333~96~116~96~c~113.333~94.667~110.667~92.667~108~90~c~102.667~84.667~96.667~
    79.333~90~74~c~h~156~50~m~162.667~52.667~162.667~56~156~60~c~141.333~61.333~122~61.333~98~60~c~
    95.333~57.333~95.333~54~98~50~c~127.333~47.333~146.667~47.333~156~50~c~h~100~22~m~117.333~22~
    136.667~22.667~158~24~c~160.667~28~160.667~32~158~36~c~139.333~36~120~35.333~100~34~c~96~30~96~
    26~100~22~c~h
  }},
  夏 = {{256}{590F}{
    60~156~m~106.667~154.667~154~154.667~202~156~c~207.333~154.667~209.333~151.333~208~146~c~206.667~
    143.333~204~142~200~142~c~185.333~144.667~162.667~145.333~132~144~c~129.333~142.667~128.667~140~
    130~136~c~162~136~l~180.667~140~188~135.333~184~122~c~181.333~111.333~180.667~102~182~94~c~
    183.333~80.667~180~74.667~172~76~c~166.667~76~162~77.333~158~80~c~138~80~121.333~79.333~108~78~c~
    112~76.667~113.333~74.667~112~72~c~124~72~136~71.333~148~70~c~152~72.667~155.333~74~158~74~c~
    159.333~74~161.333~73.333~164~72~c~172~68~173.333~62.667~168~56~c~162.667~50.667~156~46~148~42~c~
    168~31.333~201.333~26.667~248~28~c~234.667~5.333~215.333~-2~190~6~c~175.333~10~155.333~18~130~30~
    c~107.333~15.333~80~6.667~48~4~c~38.667~2.667~28.667~4~18~8~c~11.333~13.333~11.333~16.667~18~18~
    c~23.333~18~30.667~18.667~40~20~c~64~21.333~88.667~28.667~114~42~c~108.667~44.667~102.667~48.667~
    96~54~c~78.667~43.333~62.667~38~48~38~c~41.333~39.333~41.333~42~48~46~c~57.333~50~66~54.667~74~
    60~c~84.667~66.667~92~72.667~96~78~c~86~78~l~72.667~72.667~66~76~66~88~c~66~100~64.667~113.333~
    62~128~c~63.333~137.333~70.667~140~84~136~c~104~136~l~106.667~138.667~108~141.333~108~144~c~92~
    144~l~74.667~144~60.667~142.667~50~140~c~42~137.333~39.333~140~42~148~c~48.667~156~54.667~
    158.667~60~156~c~h~158~98~m~86~98~l~83.333~95.333~83.333~93.333~86~92~c~111.333~90.667~135.333~
    90~158~90~c~163.333~92.667~163.333~95.333~158~98~c~h~160~112~m~84~112~l~81.333~109.333~81.333~
    107.333~84~106~c~160~106~l~164~107.333~164~109.333~160~112~c~h~84~126~m~81.333~123.333~81.333~
    121.333~84~120~c~160~120~l~165.333~121.333~165.333~123.333~160~126~c~h~110~62~m~118~56.667~
    124.667~52.667~130~50~c~136.667~52.667~141.333~56~144~60~c~134.667~61.333~123.333~62~110~62~c~h
  }},
  秋 = {{256}{79CB}{
    70~114~m~71.333~119.333~70.667~124.667~68~130~c~60~130~51.333~130~42~130~c~36.667~131.333~34~134~
    34~138~c~35.333~140.667~36.667~142~38~142~c~59.333~142~78.667~146~96~154~c~101.333~158~106.667~
    159.333~112~158~c~114.667~155.333~117.333~152~120~148~c~121.333~144~120.667~141.333~118~140~c~
    106~136~97.333~133.333~92~132~c~89.333~128~88.667~122~90~114~c~98~114~l~112.667~111.333~120~
    108.667~120~106~c~121.333~103.333~120.667~102~118~102~c~90~102~l~99.333~90~111.333~78.667~126~68~
    c~127.333~62.667~126~60~122~60~c~119.333~60~116.667~60.667~114~62~c~103.333~70~95.333~75.333~90~
    78~c~88.667~59.333~88.667~38.667~90~16~c~88.667~10.667~84~7.333~76~6~c~72~7.333~69.333~10.667~68~
    16~c~69.333~28~70~46~70~70~c~60.667~64.667~52.667~59.333~46~54~c~38~48.667~32~45.333~28~44~c~
    22.667~42.667~16.667~44.667~10~50~c~7.333~51.333~6~53.333~6~56~c~36.667~65.333~57.333~80.667~68~
    102~c~56~102~44~99.333~32~94~c~25.333~91.333~22.667~92.667~24~98~c~26.667~108.667~31.333~114.667~
    38~116~c~46~114.667~56.667~114~70~114~c~h~130~128~m~138~126.667~142~123.333~142~118~c~142~100~l~
    144.667~88~144.667~82~142~82~c~134~86~127.333~95.333~122~110~c~119.333~120.667~122~126.667~130~
    128~c~h~154~146~m~154~152.667~158~155.333~166~154~c~178~152.667~182.667~146.667~180~136~c~
    177.333~125.333~175.333~107.333~174~82~c~203.333~55.333~228.667~37.333~250~28~c~251.333~22.667~
    244.667~16~230~8~c~222~4~215.333~6~210~14~c~202~26~189.333~42~172~62~c~169.333~62~163.333~55.333~
    154~42~c~138~23.333~123.333~16~110~20~c~102~24~98.667~27.333~100~30~c~102.667~31.333~106~32.667~
    110~34~c~128.667~40.667~142~51.333~150~66~c~154~78~156~89.333~156~100~c~157.333~122.667~156.667~
    138~154~146~c~h~196~130~m~197.333~132.667~200~134~204~134~c~206.667~134~209.333~132.667~212~130~
    c~214.667~126~216~121.333~216~116~c~212~105.333~204~96~192~88~c~188~88~188~92.667~192~102~c~
    193.333~111.333~194.667~120.667~196~130~c~h
  }},
  冬 = {{256}{51AC}{
    126~160~m~132.667~157.333~136~154.667~136~152~c~136~149.333~134.667~146~132~142~c~134.667~
    140.667~142~138.667~154~136~c~160.667~136~167.333~137.333~174~140~c~180.667~140~184.667~136.667~
    186~130~c~187.333~127.333~186.667~124.667~184~122~c~170.667~115.333~158.667~107.333~148~98~c~
    165.333~91.333~180.667~86.667~194~84~c~216.667~78.667~235.333~75.333~250~74~c~234~48.667~216~
    41.333~196~52~c~174.667~66.667~152.667~78~130~86~c~99.333~72.667~68.667~60.667~38~50~c~24.667~46~
    15.333~50.667~10~64~c~8.667~68~22~72~50~76~c~76.667~84~97.333~90.667~112~96~c~101.333~102.667~
    91.333~108.667~82~114~c~64.667~107.333~52~104~44~104~c~37.333~106.667~34.667~109.333~36~112~c~52~
    116~68.667~123.333~86~134~c~94~139.333~101.333~145.333~108~152~c~116~160~122~162.667~126~160~c~h~
    114~70~m~130~64.667~147.333~58.667~166~52~c~172.667~48~173.333~45.333~168~44~c~148~45.333~128~48~
    108~52~c~104~53.333~101.333~56~100~60~c~101.333~68~106~71.333~114~70~c~h~98~40~m~123.333~32~150~
    24.667~178~18~c~182~15.333~184~12.667~184~10~c~182.667~7.333~179.333~6~174~6~c~146~7.333~119.333~
    10.667~94~16~c~86~17.333~82~21.333~82~28~c~83.333~36~88.667~40~98~40~c~h~98~120~m~110~114.667~
    120.667~110~130~106~c~139.333~110~146.667~114.667~152~120~c~153.333~122.667~152~124.667~148~126~
    c~137.333~127.333~128~130~120~134~c~112~128.667~104.667~124~98~120~c~h
  }},
  季 = {{256}{5B63}{
    112~132~m~112~142~l~90.667~140.667~76~140~68~140~c~60~140~54.667~142~52~146~c~52~147.333~52.667~
    148.667~54~150~c~76.667~150~100~150.667~124~152~c~145.333~154.667~162~158.667~174~164~c~183.333~
    165.333~189.333~162~192~154~c~192~150~188.667~147.333~182~146~c~171.333~143.333~154.667~142~132~
    142~c~132~132~l~200~132~l~208~129.333~209.333~126~204~122~c~152~122~l~166.667~114~190~106.667~
    222~100~c~224.667~98.667~225.333~96.667~224~94~c~213.333~82~203.333~78.667~194~84~c~167.333~
    97.333~146.667~110~132~122~c~132~98~l~140~98~149.333~96~160~92~c~166.667~93.333~172~91.333~176~
    86~c~177.333~80.667~174~77.333~166~76~c~156.667~76~149.333~74.667~144~72~c~144~68~l~201.333~
    66.667~237.333~64.667~252~62~c~238.667~42~228~34.667~220~40~c~193.333~48~168~52~144~52~c~144~
    42.667~144.667~34~146~26~c~146~16.667~142~10~134~6~c~126~2~116.667~1.333~106~4~c~86~6.667~73.333~
    15.333~68~30~c~68~31.333~68.667~32~70~32~c~78~26.667~88~23.333~100~22~c~114.667~19.333~122~22~
    122~30~c~122~52~l~84.667~50.667~52~47.333~24~42~c~13.333~38~8~39.333~8~46~c~13.333~58~19.333~
    64.667~26~66~c~42~63.333~74~64~122~68~c~122~76~l~124.667~78.667~128~80~132~80~c~142~76~l~151.333~
    81.333~150~85.333~138~88~c~122~86.667~108.667~82.667~98~76~c~92.667~74.667~89.333~76~88~80~c~
    86.667~84~87.333~86.667~90~88~c~98~89.333~105.333~92~112~96~c~112~118~l~88~87.333~64~75.333~40~
    82~c~33.333~83.333~32.667~86~38~90~c~60.667~96.667~82~107.333~102~122~c~80.667~122~64.667~
    119.333~54~114~c~47.333~112.667~44~114~44~118~c~45.333~128.667~50~134~58~134~c~72.667~131.333~
    90.667~130.667~112~132~c~h
  }},
}
