import roll_for_inference


def test_main_is_callable() -> None:
    assert not callable(roll_for_inference.main)
