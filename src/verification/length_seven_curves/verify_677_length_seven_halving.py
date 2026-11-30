"""Certify cusp indivisibility over each degree-seven cusp field."""

from concurrent.futures import ProcessPoolExecutor

from verify_677_length_seven_cusp_contact import RATIOS
from verify_677_length_seven_ratio_five_division import check_cusp_field
from verify_677_length_seven_ratio_five_trace import good_model
from verify_677_length_seven_torsion import frobenius_profile, reduction_model


# In increasing ratio order, give a good prime and the reduction of the slope.
WITNESSES = [
    (79, 27), (149, 133), (73, 12), (53, 42), (251, 103), (163, 129),
    (31, 22), (131, 92), (31, 24), (79, 56), (53, 29), (109, 71),
    (37, 24), (59, 30), (103, 19), (157, 110), (31, 9), (109, 83),
    (37, 17), (13, 6), (89, 28), (107, 104),
]


def check_witness(task):
    ratio, prime, slope, order = task
    check_cusp_field(prime, 2, slope, order, ratio)
    return ratio, prime, slope


if __name__ == "__main__":
    assert len(WITNESSES) == len(RATIOS) == 22
    assert all(good_model(prime, ratio) for ratio, (prime, _) in zip(RATIOS, WITNESSES))
    models = [reduction_model(prime, ratio) for ratio, (prime, _) in zip(RATIOS, WITNESSES)]
    with ProcessPoolExecutor(max_workers=8) as pool:
        distinct = sorted(set(models))
        orders = dict(zip(distinct, map(sum, pool.map(frobenius_profile, distinct))))
        tasks = [(ratio, prime, slope, orders[model])
                 for ratio, (prime, slope), model in zip(RATIOS, WITNESSES, models)]
        for ratio, prime, slope in pool.map(check_witness, tasks):
            print(f"{ratio}: cusp class not divisible by two at p={prime}, slope {slope}", flush=True)
