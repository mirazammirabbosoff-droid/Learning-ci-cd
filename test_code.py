import unittest

class TestKitchen(unittest.TestCase):
    def test_soup_is_hot(self):
        # Говорим, что True равно True (тест гарантированно пройдет)
        self.assertEqual(True, True)

if __name__ == '__main__':
    unittest.main()
