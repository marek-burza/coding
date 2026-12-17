# https://leetcode.com/problems/contains-duplicate-iii/
# #medium

from bisect import bisect_left, bisect_right, insort


class Solution:
    @staticmethod
    def __binary_search(items: list[int], value: int) -> int:
        index = bisect_left(items, value)
        if index != len(items) and items[index] == value:
            return index
        return -1

    def containsNearbyAlmostDuplicate(self, nums: list[int], k: int, t: int) -> bool:
        sorted_set: list[int] = []
        ordered: list[int] = []
        for num in nums:
            ceiling = bisect_left(sorted_set, num)
            floor = bisect_right(sorted_set, num)
            ceiling_ok = ceiling < len(sorted_set)
            ceiling_ok = ceiling_ok and sorted_set[ceiling] - num <= t
            floor_ok = floor != 0 and floor - 1 < len(sorted_set)
            floor_ok = floor_ok and num - sorted_set[floor - 1] <= t
            if ceiling_ok or floor_ok:
                return True
            ordered.append(num)
            if self.__binary_search(sorted_set, num) == -1:
                insort(sorted_set, num)
            if len(ordered) > k:
                index = self.__binary_search(sorted_set, ordered.pop(0))
                sorted_set.pop(index)
        return False


class TestCode:
    def test_1_10_20_2(self) -> None:
        nums = [1, 10, 20, 2]
        assert Solution().containsNearbyAlmostDuplicate(nums, 3, 2)

    def test_1_10_20_4(self) -> None:
        nums = [1, 10, 20, 4]
        assert not Solution().containsNearbyAlmostDuplicate(nums, 3, 2)

    def test_1_10_20_30_2(self) -> None:
        nums = [1, 10, 20, 30, 2]
        assert not Solution().containsNearbyAlmostDuplicate(nums, 3, 2)

    def test_8_7_15_1_6_1_9_15__1__3(self) -> None:
        nums = [8, 7, 15, 1, 6, 1, 9, 15]
        assert Solution().containsNearbyAlmostDuplicate(nums, 1, 3)

    def test_2147483640_2147483641__1__100(self) -> None:
        nums = [2147483640, 2147483641]
        assert Solution().containsNearbyAlmostDuplicate(nums, 1, 100)

    def test_1_2_3_1__3__0(self) -> None:
        nums = [1, 2, 3, 1]
        assert Solution().containsNearbyAlmostDuplicate(nums, 3, 0)
