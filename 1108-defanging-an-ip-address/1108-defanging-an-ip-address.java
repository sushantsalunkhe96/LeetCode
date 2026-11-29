class Solution {
    public String defangIPaddr(String address) {
        String modAdd=address.replace(".","[.]");
        return modAdd;
    }
}