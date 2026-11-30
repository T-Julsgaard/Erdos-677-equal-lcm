"""Refresh release/, the public repository, from the working files.

release/ has a minimal root (README.md, .gitignore, LICENSE, CITATION.cff)
and src/ with paper/ and verification/. Only what the paper needs to prove
its results is copied; research notes and exploratory work stay in the
working repository. release/README.md and release/.gitignore are written by
hand and kept; every other file in release/ is replaced or removed.

Run from anywhere: python build_release.py
"""
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parent
TARGET = ROOT / 'release'
PAPER = 'paper/julsgaard-erdos677'  # the working copy, without extension;
# see "Naming the paper's files" in paper-template/README.md
FIGURES = []    # names in paper/figures/, each as .pdf and .svg

V = 'src/verification'


def group(folder, names):
    """Copy root-level working files into one verification folder."""
    return [(name, f'{V}/{folder}/{name}') for name in names]


# (path in the working repository, path inside release/)
FILES = [
    ('LICENSE', 'LICENSE'),
    ('CITATION.cff', 'CITATION.cff'),
    # Paper
    (f'{PAPER}.pdf', f'src/{PAPER}.pdf'),
    (f'{PAPER}.tex', f'src/{PAPER}.tex'),
    ('paper/research-paper.sty', 'src/paper/research-paper.sty'),
    *[(f'paper/figures/{name}.{ext}', f'src/paper/figures/{name}.{ext}')
      for name in FIGURES for ext in ('pdf', 'svg')],
    # Verification: one group per claim, in folders named for what they check.
    # Shared helpers read by several folders sit directly in verification/:
    # the exact continued-fraction search and the genus-two PARI/GP helpers.
    *[(name, f'{V}/{name}') for name in [
        'search_677.py',
        'search_677_centered.py',
        'verify_677_genus2_arithmetic.gp',
        'verify_677_genus2_dyadic_arithmetic.gp',
        'verify_677_genus2_height.gp',
        'verify_677_genus2_lattice.gp',
        'verify_677_genus2_reciprocal_3.gp',
        'verify_677_genus2_reduction.gp',
    ]],
    # Magma models, Mordell-Weil bases and rank lower bounds (lengths 5 and 6).
    *group('curve_models', ['verify_677_small_length_curves.m']),
    # Length six: elliptic logarithm bound, lattice certificate and search.
    *group('length_six', [
        'verify_677_length_six.py',
        'length_six_dual_vectors.json',
    ]),
    # Length five: ranks of the S6 sextics and descent classes.
    *group('genus_two_ranks', [
        'verify_677_genus2_ranks.gp',
        'verify_677_genus2_collision_classes.gp',
    ]),
    # Length five, ratio 3: local obstruction modulo four.
    *group('ratio_three', [
        'verify_677_ratio_three_local.gp',
        'verify_677_ratio_three_dyadic.gp',
    ]),
    # Length five, ratios 2, 3/2, 4, 6, 12: heights, logarithm bounds near
    # the real cusp, lattice reduction and the search below the bound.
    *group('cusp_bounds', [
        'verify_677_ratio_two_height.gp',
        'verify_677_ratio_three_halves_height.gp',
        'verify_677_ratio_four_local.gp',
        'verify_677_ratio_four_height.gp',
        'verify_677_ratio_six_height.gp',
        'verify_677_ratio_twelve_local.gp',
        'verify_677_ratio_twelve_height.gp',
        'verify_677_ratio_two_lattice.py',
        'verify_677_ratio_three_halves_lattice.py',
        'verify_677_ratio_four_lattice.py',
        'verify_677_ratio_six_lattice.py',
        'verify_677_ratio_twelve_lattice.py',
        'verify_677_ratio_two_lattice.gp',
        'verify_677_ratio_three_halves_lattice.gp',
        'verify_677_ratio_four_lattice.gp',
        'verify_677_ratio_six_lattice.gp',
        'verify_677_ratio_twelve_lattice.gp',
    ]),
    # Length five, ratio 4/3: elliptic cover, its rank and dyadic Chabauty.
    *group('ratio_four_thirds', [
        'verify_677_cover_class_group.m',
        'verify_677_cover_rank_lower.py',
        'verify_677_cover_local_descent.gp',
        'verify_677_cover_dyadic_halves.gp',
        'verify_677_cover_rank.gp',
        'verify_677_cover_chabauty.gp',
    ]),
    # Length seven: the 49 prime-power links and the exact search.
    *group('length_seven_search', [
        'verify_677_all_edges.py',
        'verify_677_length_seven.py',
    ]),
    # Length seven: the curves, the contact bound, ranks and obstructions.
    *group('length_seven_curves', [
        'length_seven_frobenius_data.gp',
        'verify_677_length_seven_frobenius.cjs',
        'verify_677_length_seven_curves.gp',
        'verify_677_length_seven_covers.py',
        'verify_677_length_seven_ratio_five_trace.py',
        'verify_677_length_seven_cusp_contact.py',
        'verify_677_length_seven_arbitrary_contact.py',
        'verify_677_length_seven_rank_six.py',
        'verify_677_length_seven_prym_rank.py',
        'verify_677_length_seven_ratio_five_rank.py',
        'verify_677_length_seven_generalized_rank.py',
        'verify_677_length_seven_ratio_five_prym.py',
        'verify_677_length_seven_torsion.py',
        'verify_677_length_seven_cusp_units.py',
        'verify_677_length_seven_halving.py',
        'verify_677_length_seven_ratio_five_division.py',
        'verify_677_length_seven_elliptic_families.py',
    ]),
]

# Scripts in a subfolder that import the shared search modules need the
# verification folder on the module path, since Python puts the script's own
# folder there instead of the working directory.
SEARCH_PATH = (
    'import sys as _sys\n'
    'from pathlib import Path as _Path\n'
    '_sys.path.insert(0, str(_Path(__file__).resolve().parents[1]))\n'
)


def search_import(module):
    line = f'from {module} import'
    return [(line, SEARCH_PATH + line)]


# Paths stored inside copied files that must point at the release layout:
# {'path inside release/': [('old text', 'new text'), ...]}
REWRITES = {
    f'{V}/curve_models/verify_677_small_length_curves.m': [
        ('Run from this directory with magma verify_677_small_length_curves.m.',
         'Run from src/verification with magma curve_models/verify_677_small_length_curves.m.'),
    ],
    f'{V}/genus_two_ranks/verify_677_genus2_ranks.gp': [
        ('See RESEARCH.md for the descent argument.',
         'See the paper for the descent argument.'),
    ],
    f'{V}/length_six/verify_677_length_six.py': search_import('search_677'),
    f'{V}/cusp_bounds/verify_677_ratio_two_lattice.py': search_import('search_677'),
    f'{V}/cusp_bounds/verify_677_ratio_three_halves_lattice.py': search_import('search_677'),
    f'{V}/cusp_bounds/verify_677_ratio_four_lattice.py': search_import('search_677_centered'),
    f'{V}/cusp_bounds/verify_677_ratio_six_lattice.py': search_import('search_677'),
    f'{V}/cusp_bounds/verify_677_ratio_twelve_lattice.py': search_import('search_677'),
    f'{V}/length_seven_search/verify_677_all_edges.py': search_import('search_677'),
    f'{V}/length_seven_search/verify_677_length_seven.py': search_import('search_677'),
    f'{V}/length_seven_curves/verify_677_length_seven_covers.py': search_import('search_677'),
    f'{V}/length_seven_curves/verify_677_length_seven_curves.gp': [
        ('read("length_seven_frobenius_data.gp");',
         'read("length_seven_curves/length_seven_frobenius_data.gp");'),
    ],
}

HAND_WRITTEN = {'README.md', '.gitignore'}


def main():
    TARGET.mkdir(exist_ok=True)
    wanted = {dest for _, dest in FILES} | HAND_WRITTEN
    for path in sorted(TARGET.rglob('*'), reverse=True):
        rel = path.relative_to(TARGET).as_posix()
        if path.is_file() and rel not in wanted:
            path.unlink()
        elif path.is_dir() and not any(path.iterdir()):
            path.rmdir()
    for source, dest in FILES:
        out = TARGET / dest
        out.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / source, out)
    for dest, pairs in REWRITES.items():
        path = TARGET / dest
        text = path.read_text(encoding='utf-8')
        for old, new in pairs:
            assert text.count(old) == 1, f'{dest}: expected one {old!r}'
            text = text.replace(old, new)
        path.write_bytes(text.encode('utf-8'))
    missing = [name for name in HAND_WRITTEN if not (TARGET / name).exists()]
    assert not missing, f'write these by hand first: {missing}'
    print(f'{len(FILES)} files copied to release/')


if __name__ == '__main__':
    main()
