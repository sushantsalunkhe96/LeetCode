class Solution {
    public int[] twoSum(int[] nums, int target) {
        int i;
        HashMap<Integer , Integer> hm = new HashMap<> ();

        for(i=0; i < nums.length ; i++){
            int remaining = target - nums[i];

            if(hm.containsKey(remaining)){
                return new int[]{hm.get(remaining), i};
            }
            hm.put(nums[i] , i);
        }
        
        return new int[]{};
    }
}