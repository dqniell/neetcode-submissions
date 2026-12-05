# Definition for singly-linked list.
# class ListNode:
#     def __init__(self, val=0, next=None):
#         self.val = val
#         self.next = next

class Solution:
    def removeNthFromEnd(self, head: Optional[ListNode], n: int) -> Optional[ListNode]:
        #counter for which node we r on
        dummy = ListNode(0, head)
        left = dummy
        right = head

        #incrememnt right to make the gap
        while n > 0 and right: 
            right = right.next
            n -= 1
        
        #while right exists, increment both
        while right: 
            left = left.next
            right = right.next
        #when right reachs null, L will be on the node to delete
        
        #delete node
        left.next = left.next.next
        return dummy.next
