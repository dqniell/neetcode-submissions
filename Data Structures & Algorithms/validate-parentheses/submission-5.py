class Solution:
    def isValid(self, s: str) -> bool:
        mapp = {
            ")": "(",
            "}": "{",
            "]": "["
        }

        stack = []
        for bracket in s:
            if bracket in mapp:                        # it's a closer
                if stack and stack[-1] == mapp[bracket]:
                    stack.pop()
                else:
                    return False
            else:                                      # it's an opener
                stack.append(bracket)

        return not stack