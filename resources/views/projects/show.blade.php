@extends('layouts.app')

@section('content')

@php
    $hasImage = fn ($path) => $path && file_exists(public_path('images/'.$path));
    $assetV = fn ($relativePath) => asset($relativePath).'?v='.hash_file('xxh64', public_path($relativePath));
    // Sentence case buat label "Back to ..." (cuma huruf depan yang kapital), tapi tetep
    // jaga "iOS" ke-stylized dengan benar, gak ikut kelindes jadi "Ios".
    $sentenceCase = fn (string $name) => str_ireplace(
        ['app store', 'testflight', 'ios'],
        ['App Store', 'TestFlight', 'iOS'],
        ucfirst(strtolower($name))
    );
    $extra = config('showcase.'.$project->slug, []);
    $team = $extra['team'] ?? [];
    // Kalau belum ada daftar kontribusi, pakai teks My Role yang sudah ada.
    $contributions = $extra['contributions'] ?? array_filter([$project->my_role]);
    $slides = $project->images->filter(fn ($image) => $hasImage($image->image_path))->values();
    // Baca rasio asli foto pertama, biar frame HP/square-nya persis ngikutin rasio fotonya sendiri.
    $slideRatio = null;
    $isLandscape = false;
    if ($slides->isNotEmpty()) {
        $size = @getimagesize(public_path('images/'.$slides->first()->image_path));
        $slideRatio = $size ? $size[0].' / '.$size[1] : null;
        // Screenshot iPad (melebar) butuh layout sendiri: foto di atas, kartu di bawah.
        $isLandscape = $mediaType === 'phone' && $size && $size[0] > $size[1];
    }
@endphp

<div class="detail-header">
    <a href="/projects/{{ $category->slug }}" class="back-link" aria-label="{{ __('Back to') }} {{ $sentenceCase($category->name) }}">
        <i class='bx bx-left-arrow-alt'></i>
    </a>
    @if ($hasImage($logo = 'projects/logos/'.$project->slug.'.png'))
        <img class="detail-logo" src="{{ $assetV('images/'.$logo) }}" alt="{{ $project->title }} logo" width="52" height="52">
    @endif
    <h1 class="detail-title">{{ $project->title }}</h1>
</div>

<div class="project-detail is-{{ $mediaType }} {{ $isLandscape ? 'is-landscape' : '' }}">
    <div class="project-detail-media">
        <div class="scroll-row project-media" data-scroll-amount="1">
            <div class="project-slides" data-scroll-row @if ($slideRatio) style="--slide-ratio: {{ $slideRatio }}" @endif>
                @forelse ($slides as $slide)
                    <div class="project-slide" style="--slide-bg: url('{{ $assetV('images/'.$slide->image_path) }}')">
                        <button type="button" class="slide-zoom" aria-label="Enlarge image {{ $loop->iteration }}">
                            <img src="{{ $assetV('images/'.$slide->image_path) }}" alt="{{ $project->title }} - {{ $loop->iteration }}" loading="lazy">
                        </button>
                    </div>
                @empty
                    <div class="project-slide img-placeholder"></div>
                @endforelse
            </div>
            @if ($slides->count() > 1)
                <button type="button" class="scroll-btn inset dir-left" data-scroll-dir="left" aria-label="Previous" hidden>
                    <i class='bx bx-chevron-left'></i>
                </button>
                <button type="button" class="scroll-btn inset dir-right" data-scroll-dir="right" aria-label="Next">
                    <i class='bx bx-chevron-right'></i>
                </button>
            @endif
        </div>

        <div class="link-buttons">
            @isset($extra['website'])
                <a href="{{ $extra['website'] }}" target="_blank">{{ __('Website') }} <i class='bx bx-link-external'></i></a>
            @endisset
            @if ($project->primary_link_url && $project->primary_link_url !== '#')
                <a href="{{ $project->primary_link_url }}" target="_blank">{{ $sentenceCase($project->primary_link_label) }} <i class='bx bx-link-external'></i></a>
            @endif
            @if ($project->secondary_link_url && $project->secondary_link_url !== '#')
                <a href="{{ $project->secondary_link_url }}" target="_blank">{{ strtoupper($project->secondary_link_label) === 'CODE' ? 'GitHub' : $sentenceCase($project->secondary_link_label) }} <i class='bx bx-link-external'></i></a>
            @endif
        </div>
    </div>

    <div class="project-detail-info">
        @if ($project->submitted_to_name)
            <p class="submitted-to">
                {{ __('Submitted to') }}
                <a href="{{ $project->submitted_to_url }}" target="_blank">{{ $project->submitted_to_name }}</a>
            </p>
        @endif

        @php
            // Curriculum Maker (curriculum/book) pakai judul poin sendiri
            $isBook = $mediaType === 'square';
            $sections = [
                [$isBook ? 'About the book' : 'About '.($mediaType === 'web' ? 'Web' : 'App'), $project->about_app],
                [$isBook ? 'The story behind it' : 'Background', $project->description],
                [$isBook ? "Who It's For & What Students Will Learn" : null, $isBook ? $project->who_its_for : null],
                [$isBook ? "What's Inside" : 'Features', $project->features],
                ['Tech Stack', $isBook ? null : $project->technologies->pluck('name')->all()],
                $team ? ['Team', $team] : ['My Role', $project->my_role],
                ['Impact', $project->impact],
            ];
        @endphp

        <div class="detail-cards">
            @foreach ($sections as [$heading, $content])
                @continue(! $heading || empty($content))
                <section class="detail-card">
                    <h2 class="detail-subheading">{{ __($heading) }}</h2>
                    @if ($heading === 'Tech Stack')
                        <div class="tag-list">
                            @foreach ($content as $tech)
                                <span>{{ $tech }}</span>
                            @endforeach
                        </div>
                    @elseif ($heading === 'Team')
                        <ul class="feature-list">
                            @foreach ($content as $member)
                                <li @class(['is-me' => $member['me'] ?? false])>
                                    {{ $member['name'] }} ({{ $member['role'] }})
                                </li>
                            @endforeach
                        </ul>
                        @if (! empty($contributions))
                            <h3 class="detail-minor">{{ __('What I did') }}</h3>
                            <ul class="feature-list">
                                @foreach ($contributions as $item)
                                    <li>{{ __($item) }}</li>
                                @endforeach
                            </ul>
                        @endif
                    @elseif (is_array($content))
                        <ul class="feature-list">
                            @foreach ($content as $feature)
                                <li>{{ __($feature) }}</li>
                            @endforeach
                        </ul>
                    @else
                        <p class="section-desc">{{ __($content) }}</p>
                    @endif
                </section>
            @endforeach
        </div>
    </div>
</div>

@if ($slides->isNotEmpty())
    <dialog class="lightbox" aria-label="{{ $project->title }} screenshots">
        <img src="" alt="">
        <button type="button" class="lightbox-close" aria-label="Close"><i class='bx bx-x'></i></button>
        @if ($slides->count() > 1)
            <button type="button" class="lightbox-nav is-prev" aria-label="Previous image"><i class='bx bx-chevron-left'></i></button>
            <button type="button" class="lightbox-nav is-next" aria-label="Next image"><i class='bx bx-chevron-right'></i></button>
        @endif
    </dialog>
@endif

@endsection
