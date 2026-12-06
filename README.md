# Progressive Rendering using Multi-frame Sampling

[Daniel Limberger](https://orcid.org/0000-0002-9111-4809), Karsten Tausche, Johannes Linke, and [Jürgen Döllner](https://orcid.org/0000-0002-8981-8583)

*GPU Pro 7: Advanced Rendering Techniques*. CRC Press, 2016, pp. 169–186.

[![Version of record: 10.1201/b21261-15](https://img.shields.io/badge/Version_of_record-10.1201%2Fb21261--15-007ec6)](https://doi.org/10.1201/b21261-15) [![Author's version: 10.5281/zenodo.24905299](https://img.shields.io/badge/Author%27s_version-10.5281%2Fzenodo.24905299-007ec6)](https://doi.org/10.5281/zenodo.24905299)

> This chapter presents an approach that distributes sampling over multiple, consecutive frames, and, thereby, enables sampling-based, real-time rendering techniques to be implemented for most graphics hardware and systems in a less complex, straightforward way.
> This systematic, extensible schema allows developers to effectively handle the increasing implementation complexity of advanced, sophisticated, real-time rendering techniques, while improving responsiveness and reducing required hardware resources.

<p><a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-1.webp" width="24%" alt="page 1"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-2.webp" width="24%" alt="page 2"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-3.webp" width="24%" alt="page 3"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-4.webp" width="24%" alt="page 4"/></a></p>
<details><summary>Remaining 12 pages</summary><p><a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-5.webp" width="24%" alt="page 5"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-6.webp" width="24%" alt="page 6"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-7.webp" width="24%" alt="page 7"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-8.webp" width="24%" alt="page 8"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-9.webp" width="24%" alt="page 9"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-10.webp" width="24%" alt="page 10"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-11.webp" width="24%" alt="page 11"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-12.webp" width="24%" alt="page 12"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-13.webp" width="24%" alt="page 13"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-14.webp" width="24%" alt="page 14"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-15.webp" width="24%" alt="page 15"/></a> <a href="limberger2016-multi-frame-as-submitted.pdf"><img src="preview/page-16.webp" width="24%" alt="page 16"/></a></p></details>

## Contents

- [`src/`](src/) – LaTeX sources of the chapter as submitted to the editor (A K Peters book template `akpbook`)
- [`limberger2016-multi-frame-as-submitted.pdf`](limberger2016-multi-frame-as-submitted.pdf) – chapter PDF as submitted (2015-09-01)
- [`build.sh`](build.sh) – reproducible build with TeX Live 2015 (podman or docker)
- [`preview/`](preview/) – page previews for this README

Related: the poster [*Real-time Rendering of High-quality Effects using Multi-frame Sampling*](https://github.com/dl-archive/poster.2016-siggraph-multi-frame-sampling) (SIGGRAPH 2016), the C++/OpenGL showcase [cgcostume/multiframesampling](https://github.com/cgcostume/multiframesampling), and the WebGL demo [cgcostume.github.io/mfsv](https://cgcostume.github.io/mfsv/).
The chapter was reprinted in *GPU Pro 360 Guide to Rendering* (2018, [10.1201/9781351261524-32](https://doi.org/10.1201/9781351261524-32)).

## Build

```bash
./build.sh        # → build/akpbook-Engel.pdf
```

The chapter was compiled with MiKTeX 2.9 (pdfTeX 1.40.14); the TeX Live 2015 build is pixel-identical to `limberger2016-multi-frame-as-submitted.pdf` (all 16 pages).
`Limberger.tex` reads `\bibliography{limberger}` (case-insensitive on Windows), so `build.sh` builds a copy of `src/` with a lowercase alias `limberger.bib`.
The published chapter was copy-edited and typeset by the publisher (layout, wording, figure placement).
On `main`, the build produces the revised version (`v1.1-revised`); check out `v1.0-camera-ready` for the chapter as submitted.

## Versions

- [`v1.0-camera-ready`](https://github.com/dl-archive/chapter.2016-gpupro-multi-frame-sampling/tree/v1.0-camera-ready) – sources as submitted to the editor (2015-09-01)
- [`v1.1-revised`](https://github.com/dl-archive/chapter.2016-gpupro-multi-frame-sampling/tree/v1.1-revised) – author's revised version (2026-12-06): grammar, spelling and typography fixes, see [Revisions](#revisions)

## Revisions

`v1.1-revised` (2026-12-06) corrects errors in the chapter as submitted without changing its content or layout (same page breaks, line counts and figure placement).
Every page carries the note "Author's revised version (2026-12-06). Version of record: https://doi.org/10.1201/b21261-15".

- Fixes by co-author Johannes Linke from 2015-09-01 that did not make it into the submission: "high-quality" (was "hight-quality"), "3D systems and application development", "is based on the following idea", "sped up", "we currently have", "should have at least a certain surface", "multisampling", "inner and outer sphere", "for low-noise transparency", "software engineering perspective", "implemented using", "sufficient accuracy", the accumulation pass sentence merged, and missing commas.
- Spelling: "being" (was "beeing"), "Intel's", "a user's attention", "cast" (was "casted").
- Grammar and word choice: "recent graphics hardware", "a core part", "can sometimes be lessened", "the number of executions", "set up" (verb), "as a texture", "as the second input texture", "do not always reflect", "an arbitrary number", "distant from", "linearly proportional", "interactions … pose", "accommodate low-end devices", "similarly easy to adapt to", "the number of frames … depends on", and missing commas after introductory phrases.
- A leftover fragment ("and accumulation is just blitting this frame;") is replaced by "overwriting the previous average".
- Hyphenation and typography: order-independent, performance-related, well-designed, ping-pong, application-controlled, 64-sample, post-processing, shower-door, fast-converging, supersampling, "ad hoc", "screen space" (noun), "Poisson", "bokeh", "G-buffers", "128 × 128", "0.8 · 1024 ≈ 819".

## Citation

```bibtex
@Article{limberger2016-multi-frame,
  author    = {Limberger, Daniel and Tausche, Karsten and Linke, Johannes and D{\"o}llner, J{\"u}rgen},
  title     = {Progressive Rendering using Multi-frame Sampling},
  journal   = {GPU Pro 7: Advanced Rendering Techniques},
  year      = {2016},
  publisher = {CRC Press},
  pages     = {169--186},
  doi       = {10.1201/b21261-15},
  isbn      = {978-0-429160-03-5},
}
```
