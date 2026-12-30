<?php

namespace App\Http\Controllers;

use App\Models\ProjectCategory;

class ProjectCategoryController extends Controller
{
    /** Bentuk frame foto per kategori: 'phone' (portrait), 'square' (1:1), atau 'web' (landscape, default). */
    private const MEDIA_TYPES = [
        'ios-developer' => 'phone',
        'curriculum-maker' => 'square',
    ];

    /** Urutan tampil, dari yang paling berdampak. Project yang tidak disebut ikut di belakang sesuai urutan database. */
    private const PROJECT_ORDER = [
        'ios-developer' => ['Nookio', 'Digitale', 'dropTo', 'KeepFire', 'Homey', 'CODELONIZED'],
    ];

    public function show(ProjectCategory $projectCategory)
    {
        $projects = $projectCategory->projects()
            ->with(['technologies', 'images' => fn ($query) => $query->orderBy('order')])
            ->orderBy('id')
            ->get();

        $order = array_flip(self::PROJECT_ORDER[$projectCategory->slug] ?? []);
        $projects = $projects->sortBy(fn ($project) => $order[$project->title] ?? count($order))->values();

        return view('projects.category', [
            'category' => $projectCategory,
            'projects' => $projects,
            'mediaType' => self::MEDIA_TYPES[$projectCategory->slug] ?? 'web',
        ]);
    }
}
